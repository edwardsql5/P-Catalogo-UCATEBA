<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <div class="grid-cards">
      <xsl:for-each select="catalogo/hamburguesa">
        <article class="card">
          <div>
            <div class="card-header">
              <h2><xsl:value-of select="nombre"/></h2>
              <span class="badge"><xsl:value-of select="categoria"/></span>
            </div>
            <p><xsl:value-of select="ingredientes"/></p>
          </div>
          <div>
            <p class="meta-info">
              <strong>Peso:</strong> <xsl:value-of select="peso_gramos"/> g | 
              <strong>Calorías:</strong> <xsl:value-of select="calorias"/> kcal
            </p>
            <p class="price">$<xsl:value-of select="format-number(precio, '0.00')"/></p>
          </div>
        </article>
      </xsl:for-each>
    </div>
  </xsl:template>
</xsl:stylesheet>