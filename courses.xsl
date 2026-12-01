<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <!-- Ключи для поиска -->
    <xsl:key name="coursesByTeacher" match="course" use="teachers/teacher"/>
    <xsl:key name="coursesByKeyword" match="course" use="keywords/keyword"/>

    <!-- Основной шаблон -->
    <xsl:template match="/">
        <html>
            <head>
                <title>Наши курсы</title>
                <!-- Заставляем браузер использовать UTF-8 -->
                <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
            </head>
            <body>
                <h1>Наши курсы</h1>

                <!-- 1. Курсы Борисова И.О. -->
                <h3>Курсы, которые читает Борисов И.О.</h3>
                <ul>
                    <xsl:for-each select="key('coursesByTeacher', 'Борисов И.О.')">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

                <!-- 2. Курсы с темой XML -->
                <h3>Курсы, которые используют XML</h3>
                <ul>
                    <xsl:for-each select="key('coursesByKeyword', 'XML')">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

                <!-- 3. Курсы Борисова И.О. с темой XSLT (составной запрос через предикат) -->
                <h3>Курсы Борисова И.О., в которых есть тема XSLT</h3>
                <ul>
                    <xsl:for-each select="key('coursesByKeyword', 'XSLT')[teachers/teacher = 'Борисов И.О.']">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>