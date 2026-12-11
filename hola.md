Analisis
Primero hemos analizado las protecciones que tiene tiene el binario y decidir que estrategia elegir

Para empezar comprobamos si la pila ejecutable con sfdsafsad. El resultado que vimos fue que la pila es RW pero sin ejecución indicando que el NX está activado y que no podíamso ejecutar el payload con pila.

Luego comprobamos que es ELF de 32 bits enlazadao estáticamente con fdsafew.Esto quiere decir que todo el código de la librería C viaja dentro del binario y queda en direcciones fijas.

Con nm sacamos la dirección de mprotect que es xxxx.

Por último hemos revisado el estado de ASLR con dfddsajfi y nos devolvió 2, indicando que está activado y la pila cambia de sitio en cada ejecución. Por eso no nos podíamos fiar en ninguna dirección de la pila y tuvimos que apoyar la explotación en direcciones dijas del binario.
