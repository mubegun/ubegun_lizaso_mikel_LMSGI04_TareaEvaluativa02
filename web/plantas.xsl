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

        <main id="jardinbotanico">
          <h1>PLANTAS</h1>

          <!-- Aplicar plantilla a todas las plantas -->
          <xsl:apply-templates select="jardinBotanico/plantas/planta" />
        </main>

        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>

  <!-- Plantilla para cada planta -->
  <xsl:template match="planta">
    <article class="articulo">
      <!-- Imagen de la planta (atributo foto) -->
      <img class="imagen">
        <xsl:attribute name="src">
          <xsl:text>../img/</xsl:text>
          <xsl:value-of select="@foto" />
        </xsl:attribute>
      </img>

      <!-- Icono de sol si la luminosidad es Alta -->
      <xsl:if test="luminosidad = 'Alta'">
        <img src="../img/Alta.png" class="alta-icono" ></img>
      </xsl:if>

      <!-- Nombre común con enlace a Wikipedia (atributo familia) -->
      <h2>
        <a target="_blank">
          <xsl:attribute name="href">
            <xsl:text>https://es.wikipedia.org/wiki/</xsl:text>
            <xsl:value-of select="@familia" />
          </xsl:attribute>
          <xsl:value-of select="nombreComun" />
        </a>
      </h2>

      <!-- Luminosidad -->
      <h3>
        <xsl:value-of select="luminosidad" />
      </h3>
    </article>
  </xsl:template>

</xsl:stylesheet>