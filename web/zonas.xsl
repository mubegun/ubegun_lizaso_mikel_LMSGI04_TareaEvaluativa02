<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.0">
  <!-- 
  LMSGI - Lenguajes de Marcas y Sistemas de Gestión de Información
  LMSGI04 Tarea evaluativa 2. XSLT. (60%)
  Autor: Mikel Ubegun Lizaso
  Fecha: 04-12-25
-->
  <xsl:output method="html" encoding="UTF-8" indent="yes" />

  <!-- Plantilla principal -->
  <xsl:template match="/">
    <html lang="es">
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8" />
        <meta name="description" content="Página principal" />
        <title>titulo de la web</title>
      </head>
      <body>
        <header>
          <img src="../img/logotipo.png" alt="Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>

        <main>
          <h1>ZONAS</h1>
          <table>
            <tr>
              <th>ZONA</th>
              <th>Ubicación</th>
              <th>Horario</th>
            </tr>

            <!-- Filtrar zonas con horario de apertura <= 10:00 -->
            <xsl:apply-templates
              select="jardinBotanico/zonas/zona[number(substring-before(horarioapertura, ':')) &lt; 10 or (number(substring-before(horarioapertura, ':')) = 10 and number(substring-after(horarioapertura, ':')) = 0)]" />
          </table>
        </main>

        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>

  <!-- Plantilla para cada zona -->
  <xsl:template match="zona">
    <tr>
      <td>
        <xsl:value-of select="nombre" />
      </td>

      <!-- Ubicación: marcar en azul si contiene "Exterior" -->
      <td>
        <xsl:attribute name="class">
          <xsl:if test="contains(ubicacion, 'Exterior')">azul</xsl:if>
        </xsl:attribute>
        <xsl:value-of select="ubicacion" />
      </td>

      <!-- Horario -->
      <td>
        <xsl:value-of select="horarioapertura" /> - <xsl:value-of select="horariocierre" />
      </td>
    </tr>
  </xsl:template>

</xsl:stylesheet>