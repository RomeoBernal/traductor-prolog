
from pyswip import Prolog
import os
import subprocess

# Array Frases copiado directamente desde gramatica.pl
ORACIONES = [
    'The vision for CANADA needs to include fiscal responsibility something the liberals have lacked',
    'The economist is a globally trusted source for fact-checked reporting and analysis',
    'The capital of Guangdong province in the south of the country is a major manufacturing center',
    'We are never going to_be influenced by any political pressure',
    'The global economy showed surprising resilience during the severe shocks of the past four years and still bears significant scars',
    'These declines do not mean that the risk of recession has disappeared',
    'The plan for EUROPE needs to address structural reform',
    'The Federal Reserve is a highly influential player in interest-rate decisions and inflation',
    'Spaniards want to reduce the inequality gap and improve the pensions system',
    'The increase highlights the persistent disparities in bilateral trade which have continued to worsen since the start of the 21st century',
    'Global inflation persists despite Central Bank actions',
    'The economy is growing slower than last year',
    'Unemployment has gone down but many jobs pay less',
    'Companies are cutting jobs to save money',
    'The country exports increased during the last months',
    'The Fed may not be talking but silence does not mean inaction',
    'This score marks a significant deviation from the behavior of smaller holders who are leaning toward distribution',
    'the regulator has defended its strict policies',            
    'The reduction is 0.2 percentage points for the eurozone and is 0.4 percentage points for the European Union',
    'The unpredictability with which these measures have been implemented has a negative impact on economic activity',
    'The IMF is calling for more predictability and stability in trade policy',
    'It also admits that central banks face a dilemma between containing prices',        
    'The Vix index fell on tuesday from the highs of recent days and dropped to 43 points',
    'This is another unmistakable sign of concern among investors about the eventual slowdown in the U.S. economy',        
    'on Monday the White House made public extensive reflections',        
    'Trump was the first president to destroy jobs and seems very proud of this terrible situation',
    'Public companies are grappling with mounting losses from their Bitcoin (BTC) reserve strategies',
    'The week opened on a grim note for the cryptocurrency market',        
    'The economist further predicted that the Bitcoin strategy could lead to its downfall',
    'She agreed but the trade battle escalated',
    'TRUMPS policies are affecting the world and we are at a low point',
    'Others have remained silent or cancelled contracts',            
    'A pair of German visitors who import household_appliances and declined to_give their names',
    'We are entering a new era as the global economic system',
    'She leads the way to the workshops where the whir of sewing machines can be heard',
    'GUANGZHOU feels the pain of the trade war but challenges TRUMP'
]

def menu():
    print("\n ########################################################## ¿Qué desea hacer? ##########################################################")
    print("- 1. Analizar oración")
    print("- 2. Analizar banco de oraciones")
    print("- 3. Traducir oración")
    print("- 4. Generar árbol sintáctico de una oración (PDF, imagen o LaTeX)")
    print("- 0. Salir")
    return input("Seleccione una opción: ")

def submenu_oracion():
    print("\nOraciones disponibles:")
    for i, oracion in enumerate(ORACIONES, 1):
        print(f"{i}. {oracion}")
    try:
        seleccion = int(input("\nSeleccione el número de la oración (0 para cancelar): "))
        if seleccion == 0:
            return None
        if 1 <= seleccion <= len(ORACIONES):
            return ORACIONES[seleccion-1]
    except:
        pass
    print("Selección no válida.")
    return None

def submenu_salida():
    print("\n¿Cómo desea generar la salida?")
    print("1. PDF")
    print("2. Imagen")
    print("3. LaTeX")
    seleccion = input("Seleccione una opción: ")
    if seleccion == "1":
        return "-pdf"
    elif seleccion == "2":
        return "-img"
    elif seleccion == "3":
        return "-latex"
    else:
        print("Opción no válida.")
        return None

def traducir_frase(prolog):
    oracion = submenu_oracion()
    if not oracion:
        return

    print("\n¿Qué traducción desea realizar?")
    print("1. Traducir de inglés a español")
    print("2. Traducir de español a inglés")
    tipo_traduccion = input("Seleccione una opción: ")

    tokens = [palabra.replace(",", "") for palabra in oracion.split() if palabra.replace(",", "") != ""]
    oracion_tokenizada = "[" + ", ".join(f"'{palabra}'" for palabra in tokens) + "]"

    try:
        if tipo_traduccion == "1":
            # Traducción de inglés a español
            resultado = list(prolog.query(f"traducir_a_esp({oracion_tokenizada})."))
            if resultado:
                print("Traducción realizada correctamente.")
            else:
                print("No se pudo traducir al español.")
        elif tipo_traduccion == "2":
            # Traducción de español a inglés
            resultado = list(prolog.query(f"traducir_a_ingles({oracion_tokenizada})."))
            if resultado:
                print("Traducción realizada correctamente.")
            else:
                print("No se pudo traducir al inglés.")
        else:
            print("Opción no válida.")
    except Exception as e:
        print("Error al traducir:", e)


def generar_salida_arbol():
    oracion = submenu_oracion()
    if not oracion:
        return
    modo = submenu_salida()
    if not modo:
        return
    try:
        subprocess.run(["python", "analizador.py", modo, oracion], check=True)
        print(f"Generado correctamente en modo {modo} para la oración: {oracion}")
    except subprocess.CalledProcessError as e:
        print(f"Error al generar la salida: {e}")
    except FileNotFoundError:
        print("El archivo 'analizador.py' no se encuentra en el directorio actual.")

def main():
    prolog = Prolog()

    if os.path.exists("gramatica.pl"):
        prolog.consult("gramatica.pl")
        print("Archivo 'gramatica.pl' cargado correctamente.")
    else:
        print("Archivo 'gramatica.pl' no encontrado.")
        return

    while True:
        opcion = menu()
        if opcion == "1":
            oracion = submenu_oracion()
            if oracion:
                tokens = [palabra.replace(",", "") for palabra in oracion.split() if palabra.replace(",", "") != ""]
                oracion_tokenizada = "[" + ", ".join(f"'{palabra}'" for palabra in tokens) + "]"
                try:
                    resultado = list(prolog.query(f"analizar({oracion_tokenizada}, X)."))
                    print("Resultado: Oración válida." if resultado else "No se pudo analizar la oración.")
                except Exception as e:
                    print("Error:", e)
        elif opcion == "2":
            try:
                resultados = list(prolog.query("analizar_banco."))
                if resultados:
                    print("Se analizó el banco de oraciones correctamente.")
                else:
                    print("No se pudo analizar alguna oración del banco.")
            except Exception as e:
                print("Error al analizar el banco:", e)
        elif opcion == "3":            
            traducir_frase(prolog)
        elif opcion == "4":
            generar_salida_arbol()
        elif opcion == "0":
            print("Saliendo del programa.")
            break
        else:
            print("Opción no válida.")

if __name__ == "__main__":
    main()
