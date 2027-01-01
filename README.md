# Addendas CFDI

Biblioteca de **addendas para facturación electrónica mexicana (CFD / CFDI)**, organizada por la empresa que las solicita. Reúne las transformaciones para **XSA**, la plataforma de Tralix, junto con guías, layouts, ejemplos y esquemas de validación.

| Contenido | Cantidad |
|---|---:|
| Empresas | 46 |
| Addendas (`.xao`, `.xsl`) | 25 |
| Conectores (`.xconv`) | 14 |
| Adaptadores (`.xsa`) | 14 |
| Esquemas (`.xsd`) | 52 |
| Ejemplos | 37 |

**Contenido:** [Qué es una addenda](#qué-es-una-addenda) · [Cómo funciona](#cómo-funciona-en-xsa) · [Estructura](#estructura) · [Tipos de archivo](#tipos-de-archivo) · [Qué tiene cada empresa](#qué-tiene-cada-empresa) · [Detalle](#detalle-por-empresa) · [Usar una addenda](#usar-una-addenda-en-un-proyecto) · [Notas](#notas) · [Agregar](#agregar-una-empresa)

## Qué es una addenda

Es información comercial que el **receptor** de la factura pide dentro del XML: número de pedido, proveedor, entrada de almacén, tienda, etc. Va en el nodo `cfdi:Addenda`, **no tiene efectos fiscales** y el SAT no la valida, pero el cliente puede rechazar la factura si falta o está mal.

No es lo mismo que un **complemento** (Pagos, Carta Porte, Comercio Exterior), que sí define el SAT y forma parte del comprobante timbrado.

## Cómo funciona en XSA

```text
TXT del emisor
      │
      ▼
Conector (.xconv)        convierte el TXT en XML
      │
      ▼
Adaptador (.xsa)         genera el XML de Tralix con los datos de la addenda
      │
      ▼
XSA  ◄── Addenda (.xao)  arma el nodo que pide la empresa
      │
      ▼
CFDI con cfdi:Addenda    se valida con el esquema (.xsd), si existe
```

1. El **conector** convierte el TXT en XML.
2. El **adaptador** genera el comprobante de Tralix y coloca los datos de la addenda.
3. El **`.xao`** lee esos datos y arma el nodo con el formato que pide la empresa.
4. El **XSD**, si existe, sirve para validar el resultado.

## Estructura

```
Empresa/
├── Corefiles/       Conector_Empresa.xconv, Adaptador_Empresa.xsa, Empresa.xao
├── Documentación/   guías de la empresa y layout de integración
├── Ejemplos/        archivos de entrada o XML de muestra
└── XSD/             esquemas de validación
```

Solo existen las carpetas que tienen contenido. `Esquemas compartidos` guarda el esquema AMECE 7.1, que no pertenece a una sola empresa.

## Tipos de archivo

| Extensión | Qué es |
|---|---|
| `.xao` | Addenda: XSLT que arma el nodo final. Qualitas la tiene como `.xsl` |
| `.xconv` | Conector: convierte el TXT del emisor en XML |
| `.xsa` | Adaptador: XSLT que genera el comprobante de Tralix |
| `.xsd` | Esquema de validación de la addenda |
| `Layout *.xls`, `*.xlsx` | Campos que debe entregar el emisor |
| `.html` con `.png` | Documentación navegable de un esquema |
| `.wsdl` | Definición de servicio web (Envases Universales) |

## Qué tiene cada empresa

La versión indica para qué esquema de Tralix se escribieron los core files.

| Empresa | Conector | Adaptador | Addenda | Documentación | Ejemplos | XSD | Versión |
|---|:-:|:-:|:-:|:-:|:-:|:-:|---|
| [AHMSA](#ahmsa) | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Alpura](#alpura) | ✔ | ✔ | En el adaptador | ✔ |  |  | CFDI 3.3 |
| [Aluprint](#aluprint) |  |  | ✔ | ✔ |  | ✔ | CFD 2.x / CFDI 3.2 |
| [Amazon](#amazon) |  |  |  |  | ✔ |  | — |
| [CEMEX](#cemex) |  |  | ✔ | ✔ |  |  | CFD 2.x / CFDI 3.2 |
| [Chrysler](#chrysler) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [City Club](#city-club) |  |  |  | ✔ |  | ✔ | — |
| [Comercial Mexicana](#comercial-mexicana) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Coppel](#coppel) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Costco](#costco) |  |  |  | ✔ |  |  | — |
| [Crisa](#crisa) |  |  | ✔ |  |  | ✔ | CFD 2.x / CFDI 3.2 |
| [Cuahutemoc](#cuahutemoc) |  |  | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Dantrade](#dantrade) |  |  |  | ✔ |  |  | — |
| [Elektra](#elektra) |  |  | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Envases Universales](#envases-universales) |  |  |  | ✔ |  | ✔ | — |
| [Extra](#extra) |  |  |  | ✔ | ✔ | ✔ | — |
| [Farmacias Guadalajara](#farmacias-guadalajara) |  |  |  | ✔ |  |  | — |
| [Ferromexicana](#ferromexicana) |  |  |  | ✔ | ✔ | ✔ | — |
| [Home Depot](#home-depot) |  |  | ✔ |  |  |  | CFD 2.x / CFDI 3.2 |
| [Industria Aceitera](#industria-aceitera) |  |  |  | ✔ | ✔ | ✔ | — |
| [INSABI](#insabi) |  |  |  | ✔ |  |  | — |
| [Iusacell](#iusacell) |  |  | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [La Costeña](#la-costeña) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Lamosa](#lamosa) |  |  | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Linea](#linea) |  |  |  | ✔ |  | ✔ | — |
| [Liverpool](#liverpool) |  |  |  | ✔ | ✔ |  | — |
| [Lowes](#lowes) |  |  |  | ✔ |  | ✔ | — |
| [Mabe](#mabe) | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Modelo](#modelo) |  |  |  | ✔ |  | ✔ | — |
| [Nadro](#nadro) |  |  |  | ✔ |  |  | — |
| [OXXO](#oxxo) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Pemex](#pemex) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Pilgrims](#pilgrims) |  |  |  | ✔ |  | ✔ | — |
| [Pullman](#pullman) |  |  |  |  |  | ✔ | — |
| [Qualitas](#qualitas) | ✔ | ✔ | ✔ | ✔ | ✔ |  | CFD 2.x / CFDI 3.2 |
| [Rassini](#rassini) |  |  | ✔ | ✔ |  |  | CFD 2.x / CFDI 3.2 |
| [Sabritas](#sabritas) |  |  | ✔ | ✔ | ✔ | ✔ | CFDI 3.3 |
| [San Luis Metal Forming](#san-luis-metal-forming) |  |  |  | ✔ |  |  | — |
| [Sanofi](#sanofi) |  |  |  | ✔ | ✔ | ✔ | — |
| [Soriana](#soriana) | ✔ | ✔ | ✔ | ✔ |  | ✔ | CFD 2.x / CFDI 3.2 |
| [Tiendas 3B](#tiendas-3b) |  |  |  | ✔ |  | ✔ | — |
| [TV Azteca](#tv-azteca) |  |  | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Vitro](#vitro) |  |  | ✔ |  |  |  | CFD 2.x / CFDI 3.2 |
| [Volkswagen](#volkswagen) | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | CFD 2.x / CFDI 3.2 |
| [Walmart](#walmart) | ✔ | ✔ | ✔ | ✔ |  |  | CFD 2.x / CFDI 3.2 |
| [ZF](#zf) |  |  |  | ✔ |  |  | — |

- **Juego completo** (conector, adaptador y addenda): AHMSA, Chrysler, Comercial Mexicana, Coppel, La Costeña, Mabe, OXXO, Pemex, Qualitas, Soriana, Volkswagen, Walmart.
- **Solo la addenda:** Aluprint, CEMEX, Crisa, Cuahutemoc, Elektra, Home Depot, Iusacell, Lamosa, Rassini, Sabritas, TV Azteca, Vitro. Falta integrar sus datos en el conector y el adaptador del emisor.
- **Addenda dentro del adaptador:** Alpura. Tiene conector y adaptador, y no usa `.xao`.
- **Sin addenda desarrollada:** Amazon, City Club, Costco, Dantrade, Envases Universales, Extra, Farmacias Guadalajara, Ferromexicana, Industria Aceitera, INSABI, Linea, Liverpool, Lowes, Modelo, Nadro, Pilgrims, Pullman, San Luis Metal Forming, Sanofi, Tiendas 3B, ZF.

## Detalle por empresa

### AHMSA

- **[Corefiles](<./AHMSA/Corefiles>):** `Adaptador_AHMSA.xsa`, `AHMSA.xao`, `Conector_AHMSA.xconv`
- **[Documentación](<./AHMSA/Documentación>):** `Layout AHMSA.xls`
- **[Ejemplos](<./AHMSA/Ejemplos>):** `Ejemplo AHMSA.txt`
- **[XSD](<./AHMSA/XSD>):** `AHM.xsd`

### Alpura

- **[Corefiles](<./Alpura/Corefiles>):** `Adaptador_Alpura.xsa`, `Conector_Alpura.xconv`
- **[Documentación](<./Alpura/Documentación>):** `1_5 Guia pre captura Remision Proveedor.pdf`, `Cancelacion_Envios_x_Adelantado.pdf`, `Comunicado adopción proveedores.pdf`, `Comunicado incorporación en CFDI.pdf`, `Guía implementación jun21.pdf`, `Layout Alpura 3.3.xlsx`

### Aluprint

- **[Corefiles](<./Aluprint/Corefiles>):** `Aluprint.xao`
- **[Documentación](<./Aluprint/Documentación>):** `Guía Aluprint.doc`, `Presentación Aluprint.pptx`
- **[XSD](<./Aluprint/XSD>):** `Aluprint CfdiV3.xsd`, `Aluprint V3.xsd`

### Amazon

- **[Ejemplos](<./Amazon/Ejemplos>):** `Ejemplo Amazon.xml`

### CEMEX

- **[Corefiles](<./CEMEX/Corefiles>):** `CEMEX.xao`
- **[Documentación](<./CEMEX/Documentación>):** `Diccionario de Datos CEMEX-SAPOC.xlsx`, `Manual validador para CFD terceros.docx`

### Chrysler

- **[Corefiles](<./Chrysler/Corefiles>):** `Adaptador_Chrysler.xsa`, `Chrysler.xao`, `Conector_Chrysler.xconv`
- **[Documentación](<./Chrysler/Documentación>):** `EFID_CdM.pdf`, `EFID_Overview.pdf`, `Layout Chrysler.xls`
- **[Ejemplos](<./Chrysler/Ejemplos>):** `Ejemplo Chrysler.txt`

### City Club

- **[Documentación](<./City Club/Documentación>):** `ManualFacturacionElectronicaPERSONALADMINISTRATIVO1.pdf`, `ManualFacturacionElectronicaSistemas.pdf`, `Presentacion Facturación.pptx`
- **[XSD](<./City Club/XSD>):** `Esquema Extemporanea.xsd`

### Comercial Mexicana

- **[Corefiles](<./Comercial Mexicana/Corefiles>):** `Adaptador_Comercial_Mexicana.xsa`, `Comercial_Mexicana.xao`, `Conector_Comercial_Mexicana.xconv`
- **[Documentación](<./Comercial Mexicana/Documentación>):** `Layout Comercial Mexicana.xls`
- **[Ejemplos](<./Comercial Mexicana/Ejemplos>):** `Ejemplo Comercial Mexicana.txt`

### Coppel

- **[Corefiles](<./Coppel/Corefiles>):** `Adaptador_Coppel.xsa`, `Conector_Coppel.xconv`, `Coppel.xao`
- **[Documentación](<./Coppel/Documentación>):** `Layout campos Coppel.xlsx`, `Layout Coppel.xls`
- **[Ejemplos](<./Coppel/Ejemplos>):** `Ejemplo Coppel.txt`

### Costco

- **[Documentación](<./Costco/Documentación>):** `Documentación Costco México V4-10-2013.pdf`, `Layout Costco (2).xls`, `Layout Costco.xls`

### Crisa

- **[Corefiles](<./Crisa/Corefiles>):** `Crisa.xao`
- **[XSD](<./Crisa/XSD>):** `INVOIC-AMECE-XMLCFD2_2-XSD-V7.xsd`

### Cuahutemoc

- **[Corefiles](<./Cuahutemoc/Corefiles>):** `CCM.xao`
- **[Documentación](<./Cuahutemoc/Documentación>):** `Layout CCM.xls`, `Proceso para integrarse a Facturacion Electronica CCM.pdf`
- **[Ejemplos](<./Cuahutemoc/Ejemplos>):** `Ejemplo_CCM.xml`
- **[XSD](<./Cuahutemoc/XSD>):** `Cfdv2_Femsav4.xsd`

### Dantrade

- **[Documentación](<./Dantrade/Documentación>):** `Danone_Entities_And_Requirements 2021.xlsx`, `I0000[EN] Invoice Format Dantrade XML [baVel (.xml)].v2.5.7.pdf`

### Elektra

- **[Corefiles](<./Elektra/Corefiles>):** `Elektra.xao`
- **[Documentación](<./Elektra/Documentación>):** **Compras Internas** (`AddendaFacturaCOMPRAS.html`, `AddendaNotaCreditoCOMPRAS.html`, `AddendaNotaDebitoCOMPRAS.html`); **Expansión Operativa** (`AddendaFacturaEXPANSION.html`, `AddendaNotaCreditoEXPANSION.html`, `AddendaNotaDebitoEXPANSION.html`); **Fletes** (`AddendaFacturaFLETE.html`, `AddendaNotaCreditoFLETE.html`, `AddendaNotaDebitoFLETE.html`); **Honorarios** (`AddendaFacturaHONORARIOS.html`); **Marketing** (`AddendaFacturaMKT.html`, `AddendaNotaCreditoMKT.html`, `AddendaNotaDebitoMKT.html`); **Producto** (`AddendaFacturaLINEA.html`, `AddendaNotaCreditoLINEA.html`, `AddendaNotaDebitoLINEA.html`); **Servicios Internos** (`AddendaFacturaSERVICIOS.html`, `AddendaFacturaTRASLADO.html`, `AddendaNotaCreditoSERVICIOS.html`, `AddendaNotaCreditoTRASLADO.html`, `AddendaNotaDebitoSERVICIOS.html`, `AddendaNotaDebitoTRASLADO.html`) y 110 imágenes
- **[Ejemplos](<./Elektra/Ejemplos>):** `Ejemplo EKT.xml`
- **[XSD](<./Elektra/XSD>):** `FacturaCOMPRAS.xsd`, `FacturaEXPANSION.xsd`, `FacturaFLETE.xsd`, `FacturaHONORARIOS.xsd`, `FacturaLINEA.xsd`, `FacturaMKT.xsd`, `FacturaSERVICIOS.xsd`, `FacturaTRASLADO.xsd`, `NotaCreditoCOMPRAS.xsd`, `NotaCreditoEXPANSION.xsd`, `NotaCreditoFLETE.xsd`, `NotaCreditoLINEA.xsd`, `NotaCreditoMKT.xsd`, `NotaCreditoSERVICIOS.xsd`, `NotaCreditoTRASLADO.xsd`, `NotaDebitoCOMPRAS.xsd`, `NotaDebitoEXPANSION.xsd`, `NotaDebitoFLETE.xsd`, `NotaDebitoLINEA.xsd`, `NotaDebitoMKT.xsd`, `NotaDebitoSERVICIOS.xsd`, `NotaDebitoTRASLADO.xsd`

### Envases Universales

- **[Corefiles](<./Envases Universales/Corefiles>):** `ConfigRecFE.wsdl`
- **[Documentación](<./Envases Universales/Documentación>):** `EUM V5 - cliente.xls`, `GEN Manual 290911.docx`, `Layout Envases Universales.xls`
- **[XSD](<./Envases Universales/XSD>):** `EU.xsd`

### Esquemas compartidos

- **[XSD](<./Esquemas compartidos/XSD>):** `INVOIC-AMECE-XML-XSD-V7.1.xsd`

### Extra

- **[Documentación](<./Extra/Documentación>):** `Guía de llenado actualizada TE 0204.xlsx`, `Layout Extra AMECE VF.xlsx`, `PRESENTACION A PROVEEDORES PROCESO FACTURACION ELECTRONICA VF.2.pptx`
- **[Ejemplos](<./Extra/Ejemplos>):** `FFAC109906.txt`
- **[XSD](<./Extra/XSD>):** `Extra VF.xsd`

### Farmacias Guadalajara

- **[Documentación](<./Farmacias Guadalajara/Documentación>):** `Guia de Implementacion FE-FRAGUA.pdf`

### Ferromexicana

- **[Documentación](<./Ferromexicana/Documentación>):** `Guía Implantación Ferro.pdf`, `Introducción a proveedores v2.pdf`
- **[Ejemplos](<./Ferromexicana/Ejemplos>):** `AAA010101AAA_SOPO_68209_FCO930823DF0.xml`, `AAA010101AAA_SOPO_68211_FME7303132T1.xml`
- **[XSD](<./Ferromexicana/XSD>):** `Ferromexicana.xsd`

### Home Depot

- **[Corefiles](<./Home Depot/Corefiles>):** `Home_Depot.xao`

### Industria Aceitera

- **[Documentación](<./Industria Aceitera/Documentación>):** `Guía Industria Aceitera.pdf`, `Layout Industria Aceitera.xls`
- **[Ejemplos](<./Industria Aceitera/Ejemplos>):** `SampleFile2.xml`
- **[XSD](<./Industria Aceitera/XSD>):** `IA.xsd`

### INSABI

- **[Documentación](<./INSABI/Documentación>):** `Lineamientos_FONSABI_2021.pdf`

### Iusacell

- **[Corefiles](<./Iusacell/Corefiles>):** `Iusacell.xao`
- **[Documentación](<./Iusacell/Documentación>):** `AddendaFacturaIUSACELL.html`, `Iusacell.xls`, `Layout Iusacell (2).xls`, `Layout Iusacell.xls`, `Sociedades GS.xlsx` y 5 imágenes
- **[Ejemplos](<./Iusacell/Ejemplos>):** `Ejemplo iusa (2).xml`, `Ejemplo iusa.xml`, `EjemploIUSA.xml`
- **[XSD](<./Iusacell/XSD>):** `FacturaIUSACELL.xsd`

### La Costeña

- **[Corefiles](<./La Costeña/Corefiles>):** `Adaptador_La_Costeña.xsa`, `Conector_La_Costeña.xconv`, `La_Costeña.xao`
- **[Documentación](<./La Costeña/Documentación>):** `Layout La Costeña.xls`
- **[Ejemplos](<./La Costeña/Ejemplos>):** `Ejemplo_cfdi.txt`, `Ejemplo_datos_minimos.txt`

### Lamosa

- **[Corefiles](<./Lamosa/Corefiles>):** `Lamosa.xao`
- **[Documentación](<./Lamosa/Documentación>):** `Layout Factura V2.xlsx`, `Layout NotaCredito.xlsx`, `PlantasLamosa.xlsx`
- **[Ejemplos](<./Lamosa/Ejemplos>):** `Ejemplo Lamosa.xml`
- **[XSD](<./Lamosa/XSD>):** `LAMOSA_Factura.xsd`, `LAMOSA_NotaCredito.xsd`

### Linea

- **[Documentación](<./Linea/Documentación>):** `AddendaFacturaLINEA.html`, `Layout Linea.xls`
- **[XSD](<./Linea/XSD>):** `FacturaLINEA.xsd`

### Liverpool

- **[Documentación](<./Liverpool/Documentación>):** `Campos requeridos CFD y CFDI. (SAT-LIVERPOOL-AMECE).xls`, `Catalogo_regimenes_fiscales.pdf`, `Catalogo_regimenes_fiscales.xlsx`, `Layout Liverpool.xlsx`, `Manual CAST Proveedor.pdf`, `Manual Proveedor F.E. Consignación.pdf`, `Manual Proveedor F.E. Firme.pdf`, `Preguntas Frecuentes F.E.pdf`
- **[Ejemplos](<./Liverpool/Ejemplos>):** `Ejemplo-CFDI (Liverpool).xml`, `Guía XML.xml`

### Lowes

- **[Documentación](<./Lowes/Documentación>):** `Layout Lowes.xls`, `Lowes PP Guia de Implementacion v1.pdf`
- **[XSD](<./Lowes/XSD>):** `Lowes.xsd`

### Mabe

- **[Corefiles](<./Mabe/Corefiles>):** `Adaptador_Mabe.xsa`, `Conector_Mabe.xconv`, `Mabe.xao`
- **[Documentación](<./Mabe/Documentación>):** `Anexo H. Datos requeridos Mabe.xlsb`, `GUÍA RAPIDA DE FACTURACIÓN ELECTRÓNICA DE PROVEEDORES MABE 2025.pdf`, `Layout Mabe.xls`
- **[Ejemplos](<./Mabe/Ejemplos>):** `ANEXO J. EJEMPLO NOTA CREDITO 4.0.xml`, `ANEXO J. EJEMPLO XML AGENTE ADUANAL 4.0.xml`, `ANEXO J. EJEMPLO XML PROVEEDOR DIRECTO 4.0.xml`, `ANEXO J. EJEMPLO XML PROVEEDOR INDIRECTO 4.0.xml`, `ANEXO J. EJEMPLO XML TALLER SERVICIO 4.0.xml`, `ANEXO J. EJEMPLO XML TRANSPORTISTA 3.3 CPP.xml`, `Ejemplo Mabe.txt`
- **[XSD](<./Mabe/XSD>):** `Anexo I. mabev1.xsd`

### Modelo

- **[Documentación](<./Modelo/Documentación>):** `Guia de campos.xls`, `Información para la generación.docx`, `Layout Modelo.xls`, `Mapeo Campos SAP-XML.xlsx`
- **[XSD](<./Modelo/XSD>):** `Modelo.xsd`

### Nadro

- **[Documentación](<./Nadro/Documentación>):** `Layout Nadro.xls`

### OXXO

- **[Corefiles](<./OXXO/Corefiles>):** `Adaptador_OXXO.xsa`, `Conector_OXXO.xconv`, `OXXO.xao`
- **[Documentación](<./OXXO/Documentación>):** `Layout OXXO.xls`
- **[Ejemplos](<./OXXO/Ejemplos>):** `Ejemplo OXXO.txt`

### Pemex

- **[Corefiles](<./Pemex/Corefiles>):** `Adaptador_Pemex.xsa`, `Conector_Pemex.xconv`, `Pemex.xao`
- **[Documentación](<./Pemex/Documentación>):** `Layout Pemex.xls`
- **[Ejemplos](<./Pemex/Ejemplos>):** `Ejemplo Pemex.txt`

### Pilgrims

- **[Documentación](<./Pilgrims/Documentación>):** `Definición 01.pdf`, `Ejemplo Proceso 01.docx`, `Layout Pilgrims.xls`
- **[XSD](<./Pilgrims/XSD>):** `Pilgrims.xsd`

### Pullman

- **[XSD](<./Pullman/XSD>):** `Pullman.xsd`

### Qualitas

- **[Corefiles](<./Qualitas/Corefiles>):** `Adaptador_Qualitas.xsa`, `Conector_Qualitas.xconv`, `Qualitas.xsl`
- **[Documentación](<./Qualitas/Documentación>):** `Layout Qualitas.xls`
- **[Ejemplos](<./Qualitas/Ejemplos>):** `Ejemplo Qualitas.txt`

### Rassini

- **[Corefiles](<./Rassini/Corefiles>):** `Rassini.xao`
- **[Documentación](<./Rassini/Documentación>):** `Guía Rassini.pdf`

### Sabritas

- **[Corefiles](<./Sabritas/Corefiles>):** `Sabritas.xao`
- **[Documentación](<./Sabritas/Documentación>):** `Guía de Implementación Final.docx`, `Guía de Implementación Final.pdf`, `Layout Sabritas EN.xls`, `Layout Sabritas.xls`, `PEPSICO Sensibilización proveedores oct 2013 v1.pdf`
- **[Ejemplos](<./Sabritas/Ejemplos>):** `Ejemplo Sabritas 1.xml`, `Ejemplo Sabritas 2.xml`, `Ejemplo Sabritas 7.xml`
- **[XSD](<./Sabritas/XSD>):** `Pepsico.xsd`

### San Luis Metal Forming

- **[Documentación](<./San Luis Metal Forming/Documentación>):** `Definicion COSMA Mexicov1.xlsx`, `Portal_Manual_Proveedores Facturacion Electronica.doc`, `Sistema de Recepcion Facturacion Electronica Magna 2014.pptx`

### Sanofi

- **[Documentación](<./Sanofi/Documentación>):** `Guia_GuiaADD-Sanofi-150113.pdf`
- **[Ejemplos](<./Sanofi/Ejemplos>):** `EjemploSanofi_Sample.xml`
- **[XSD](<./Sanofi/XSD>):** `Sanofi.xsd`

### Soriana

- **[Corefiles](<./Soriana/Corefiles>):** `Adaptador_Soriana.xsa`, `Conector_Soriana.xconv`, `Soriana.xao`
- **[Documentación](<./Soriana/Documentación>):** `Ejemplo Reverse.doc`, `Layout Soriana.xls`, `ManualFacturacionElectronicaPERSONALADMINISTRATIVO1.pdf`, `ManualFacturacionElectronicaSistemas.pdf`, `Presentacion Facturación.pptx`
- **[XSD](<./Soriana/XSD>):** `DSCrgRemProvReverse.xsd`, `Esquema Extemporanea.xsd`, `Soriana sin remisión.xsd`

### Tiendas 3B

- **[Documentación](<./Tiendas 3B/Documentación>):** `Guia de campos.xls`, `Información para la generación.docx`, `Layout Tiendas 3B.xls`, `Mapeo Campos SAP-XML.xlsx`
- **[XSD](<./Tiendas 3B/XSD>):** `3B.xsd`

### TV Azteca

- **[Corefiles](<./TV Azteca/Corefiles>):** `TV Azteca Productos.xao`
- **[Documentación](<./TV Azteca/Documentación>):** `Manual Tv Azteca Tercero.docx`
- **[Ejemplos](<./TV Azteca/Ejemplos>):** `Ejemplo TVA.xml`
- **[XSD](<./TV Azteca/XSD>):** `TVazteca_Productos.xsd`

### Vitro

- **[Corefiles](<./Vitro/Corefiles>):** `Vitro V1.1.xao`

### Volkswagen

- **[Corefiles](<./Volkswagen/Corefiles>):** `Adaptador_Volkswagen_PMT.xsa`, `Adaptador_Volkswagen_PSV.xsa`, `Conector_Volkswagen_PMT.xconv`, `Conector_Volkswagen_PSV.xconv`, `Volkswagen_PMT.xao`, `Volkswagen_PSV.xao`
- **[Documentación](<./Volkswagen/Documentación>):** `Layout Volkswagen PMT.xls`, `Layout Volkswagen PSV.xls`, `Presentación proveedores materiales PMT.ppt`, `Tabla de definición PMT.xls`
- **[Ejemplos](<./Volkswagen/Ejemplos>):** `Ejemplo Volkswagen PMT (2).txt`, `Ejemplo Volkswagen PMT.txt`, `Ejemplo Volkswagen PSV.txt`
- **[XSD](<./Volkswagen/XSD>):** `PMT.xsd`, `PSV.xsd`, `Volkswagen_PMT_Intf.xsd`

### Walmart

- **[Corefiles](<./Walmart/Corefiles>):** `Adaptador_Walmart.xsa`, `Conector_Walmart.xconv`, `Walmart.xao`
- **[Documentación](<./Walmart/Documentación>):** `Layout Walmart.xls`

### ZF

- **[Documentación](<./ZF/Documentación>):** `Guía ZF México.docx`

## Usar una addenda en un proyecto

1. Revisa la guía y el layout en `Documentación`, y **confirma con la empresa que sean vigentes**.
2. Copia el `.xao` al proyecto del emisor, en `Corefiles/Addendas`.
3. Agrega los campos al conector del emisor y los nodos a su adaptador. Los que están aquí sirven como referencia.
4. Comprueba el namespace de Tralix del `.xao`. Si el proyecto es 4.0, debe leer `http://www.tralix.com/cfd/40`.
5. Genera una factura de prueba, valida la addenda contra el XSD y envíala al portal de pruebas de la empresa, si lo tiene.

Los proyectos por emisor están en [TralixXsaProjects](https://github.com/eduardoayalasoto/TralixXsaProjects).

## Notas

- **Ningún core file está hecho para CFDI 4.0.** Casi todos leen `cfd/2`; Alpura y Sabritas usan `cfd/33`. Hay que adaptarlos antes de usarlos en un proyecto 4.0.
- **Comercial Mexicana, Coppel y Soriana** comparten el mismo conector y adaptador. Un cambio en uno puede aplicar a los demás.
- **Modelo y Tiendas 3B** comparten guía, lista de campos y mapeo.
- **Linea y Elektra (Producto)** usan el mismo esquema de factura. El HTML de Linea no muestra sus imágenes, que faltaban en el original.
- **Costco, Iusacell y Volkswagen** tienen archivos con `(2)`: son versiones distintas, no copias.
- Los HTML y sus PNG conservan su nombre original porque están enlazados entre sí.

## Agregar una empresa

1. Crea la carpeta con el nombre comercial, sin palabras como "Addenda" o "Paquete".
2. Usa `Corefiles`, `Documentación`, `Ejemplos` y `XSD`.
3. Nombra los archivos `Conector_Empresa.xconv`, `Adaptador_Empresa.xsa`, `Empresa.xao` y `Layout Empresa.xls`.
4. Actualiza la tabla y el detalle de este README.

**No subas** facturas reales, constancias fiscales, CURP, certificados (`.cer`, `.key`) ni contraseñas; usa RFC de prueba en los ejemplos. Mantén el repositorio **privado**, porque contiene manuales que las empresas comparten con sus proveedores.
