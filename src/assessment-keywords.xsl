<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:xlink="http://www.w3.org/1999/xlink"
                exclude-result-prefixes="xs"
                version="3.0">
    
    <xsl:output method="xml" encoding="UTF-8"/>
    
    <xsl:template match="*|@*|text()">
        <xsl:copy>
            <xsl:apply-templates select="*|@*|text()"/>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="article[sub-article[@article-type='editor-report']/front-stub//kwd]//article-meta">
        <xsl:copy>
            <xsl:apply-templates select="*[name()!='kwd-group']|@*|text()"/>
            <xsl:text>&#xa;</xsl:text>
            <kwd-group>
                <xsl:copy-of select="ancestor::article/sub-article[@article-type='editor-report']/front-stub//kwd"/>
            </kwd-group>
        </xsl:copy>
    </xsl:template>
    
</xsl:stylesheet>