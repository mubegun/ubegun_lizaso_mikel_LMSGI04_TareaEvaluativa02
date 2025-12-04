<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.0">
<!-- 
  LMSGI - Lenguajes de Marcas y Sistemas de Gestión de Información
  LMSGI04 Tarea evaluativa 2. XSLT. (60%)
  Autor: Mikel Ubegun Lizaso
  Fecha: 04-12-25
-->
  <!-- Variable para almacenar el mes a filtrar -->
  <xsl:variable name="mesFiltro">11</xsl:variable>
  
  <!-- Plantilla principal -->
  <xsl:template match="/">
    <html lang="es">
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <meta name="description" content="Página principal" />
        <title>Jardín botánico</title>
      </head>
      <body>
        <header>
          <img src="../img/logotipo.png" alt="Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main>
          <h1>Actividades del mes <xsl:value-of select="$mesFiltro"/></h1>
          
          <!-- Aplicar plantilla a actividades -->
          <xsl:apply-templates select="jardinBotanico/actividades/actividad[substring(fechaHora, 6, 2) = $mesFiltro]">
          </xsl:apply-templates>
        </main>
        
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>


    </html>
  </xsl:template>
  
  <!-- Plantilla para cada actividad -->
  <xsl:template match="actividad">
    <article class="actividades">
      <!-- Título con nombre y total de responsables -->
      <h4>
        <xsl:value-of select="titulo"/> - <xsl:value-of select="count(responsables/responsable)"/> 
        <xsl:choose>
          <xsl:when test="count(responsables/responsable) = 1">Responsable</xsl:when>
          <xsl:otherwise>Responsables</xsl:otherwise>
        </xsl:choose>
      </h4>
      
      <!-- Fecha (extraer de fechaHora) -->
      <h2>
        Fecha: <xsl:value-of select="substring(fechaHora, 1, 10)"/>
      </h2>
      
      <!-- Hora (extraer de fechaHora) -->
      <h2>
        Hora: <xsl:value-of select="substring(fechaHora, 12, 5)"/>
      </h2>
      
      <!-- Ubicación (atributo sala) -->
      <h2>
        Lugar: <xsl:value-of select="@sala"/>
      </h2>
      
      <!-- Listado de responsables con emails -->
      <ul>
        <xsl:apply-templates select="responsables/responsable"/>
      </ul>
    </article>
  </xsl:template>
  
  <!-- Plantilla para cada responsable -->
  <xsl:template match="responsable">
    <li>
      <xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/>
    </li>
  </xsl:template>
  
</xsl:stylesheet>