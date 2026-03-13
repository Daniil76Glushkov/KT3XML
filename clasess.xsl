<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html>
  <body>
      <pre>
          <xsl:apply-templates/>
      </pre>
  </body>
</html>
</xsl:template>

<xsl:template match="timeTable">
Комплекс Курская: всего занятий <xsl:value-of select="count(lessons/lesson[@complex='КУ'])"/>

Комплекс ВДНХ: всего занятий <xsl:value-of select="count(lessons/lesson[@complex='ВТ'])"/>

Занятий в 10:00 <xsl:value-of select="count(lessons/lesson[time='10:00'])"/>

Занятий в 15:30 <xsl:value-of select="count(lessons/lesson[time='15:30'])"/>

Занятий в 17:20 <xsl:value-of select="count(lessons/lesson[time='17:20'])"/>

<xsl:variable name="first" select="lessons/lesson[1]"/>
Первое занятие: <xsl:value-of select="$first/thema"/> состоялось <xsl:value-of select="$first/date"/>

<xsl:variable name="last" select="lessons/lesson[last()]"/>
Последнее занятие: <xsl:value-of select="$last/thema"/> состоялось <xsl:value-of select="$last/date"/>

Занятий по DTD <xsl:value-of select="count(lessons/lesson[contains(thema, 'DTD')])"/>

Чётных занятий на Курской <xsl:value-of select="count(lessons/lesson[@complex='КУ' and @no mod 2 = 0])"/>

Нечётных занятий на ВДНХ <xsl:value-of select="count(lessons/lesson[@complex='ВТ' and @no mod 2 = 1])"/>
</xsl:template>

</xsl:stylesheet>