<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0"
    xmlns="http://www.w3.org/1999/xhtml">

    <xsl:output method="xhtml" html-version="5" omit-xml-declaration="yes" include-content-type="no"
        indent="yes"/>

    <xsl:template match="/">

        <html>
            <head>
                <title>Skyrim</title>
                <link rel="stylesheet" type="text/css" href="style.css"/>
            </head>
            <body>
                <xsl:apply-templates/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="QuestEvent">
        <strong>
            <xsl:apply-templates/>
        </strong>
    </xsl:template>

    <xsl:template match="paragraph | cover">
        <p>
            <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="(paragraph//* | cover//*)[not(@ref)]">
        <span class="{name()}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
    
    <xsl:template match="paragraph//*[@ref] | cover//*[@ref]">
        <span class="{preceding::cast/*[@id=current()/@ref]/@alignment ! string()}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="cast"/>
    

</xsl:stylesheet>
