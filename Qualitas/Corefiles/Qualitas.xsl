<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:mad="http://www.tralix.com/metadenda/1"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:cfdi="http://www.sat.gob.mx/cfd/3"
    xmlns:ns0="http://www.sat.gob.mx/cfd/2" xmlns:implocal="http://www.sat.gob.mx/implocal"
    xmlns:tr="http://www.tralix.com/cfd/2"
    version="1.0">

    <xsl:output omit-xml-declaration="yes" encoding="UTF-8"/>
    <xsl:variable name="prefix" select="string('')"/>
    <xsl:template match="/tr:Comprobante/tr:Especiales/tr:metaAddenda">


        
            <xsl:element name="{concat($prefix,'ECFD')}">
                <xsl:attribute name="version">1.0</xsl:attribute>
                
                <!-- DOCUMENTO -->
                <xsl:element name="{concat($prefix,'Documento')}">
                    <xsl:attribute name="ID">
                    <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'IDDocumento']/@value"/>
                    </xsl:attribute>
                    
                    <!-- ENCABEZADO -->
                    <xsl:element name="{concat($prefix,'Encabezado')}">
                        <xsl:element name="{concat($prefix,'IdDoc')}">
                            <xsl:element name="{concat($prefix,'NroAprob')}">
                                <!--xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'numeroAprobacion']/@value"/-->
                                <xsl:value-of select="@noAprobacion"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'AnoAprob')}">
                                <!--xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'añoAprobación']/@value"/-->
                                <xsl:value-of select="@anoAprobacion"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Tipo')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'tipo']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Serie')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'serie']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Folio')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'folio']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Estado')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'estado']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'NumeroInterno')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'numeroInterno']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'FechaEmis')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'fechaEmision']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'IndServicio')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'indicadorServicio']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'TipoServicio')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'tipoServicioPrestado']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'FormaPago')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'formaPago']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'MedioPago')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'medioPago']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'CondPago')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'condicionesPago']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'FechaCancel')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'fechaCancelacion']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'PeriodoDesde')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'periodoDesdeInvalido']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'PeriodoHasta')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'periodoHasta']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'TermPagoCdg')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'codigoTerminoAcordado']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'TermPagoDias')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'diasAcordadosTerminoPago']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'FechaVenc')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'fechaVencimiento']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Area')}">
                                <xsl:element name="{concat($prefix,'IdArea')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'IDArea']/@value"/>
                                </xsl:element>
                                <xsl:if test="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'IDRevision']/@value != ''">
                                    <xsl:element name="IdRevision">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'IDRevision']/@value"/>
                                    </xsl:element>    
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:element>
                        
                        <!--EXEMISOR-->
                        <xsl:element name="{concat($prefix,'ExEmisor')}">
                            <xsl:element name="{concat($prefix,'RFCEmisor')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'RFCEmisor']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'NmbEmisor')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'NombreEmisor']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'CdgGLNEmisor')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'codigoGlobalEmisor']/@value"/>
                            </xsl:element>
                            
                            <xsl:for-each select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:table[@name = 'codigoInternEmisorGrid']/mad:row">
                                <xsl:element name="{concat($prefix,'CodigoExEmisor')}">
                                    <xsl:element name="{concat($prefix,'TpoCdgIntEmisor')}">
                                        <xsl:value-of select="mad:column[@name = 'tipoCodigoInternoEmisor']/@value"/>
                                    </xsl:element>
                                    
                                    <xsl:element name="{concat($prefix,'CdgIntEmisor')}">
                                        <xsl:value-of select="mad:column[@name = 'codigoInternoEmisor']/@value"/>
                                    </xsl:element>
                                </xsl:element>
                            </xsl:for-each>
                            
                            <xsl:element name="{concat($prefix,'CdgSucursal')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'codigoSucursalEmite']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'Sucursal')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'sucursalEmite']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'CdgVendedor')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:field[@name = 'codigoVendedor']/@value"/>
                            </xsl:element>
                            
                            <!--DOMFISCAL-->
                            <xsl:element name="{concat($prefix,'DomFiscal')}">
                                <xsl:element name="{concat($prefix,'Calle')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'calleEmisor']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="noExteriorEmisor" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'noExteriorEmisor']/@value"/>
                                <xsl:if test="$noExteriorEmisor != ''">
                                    <xsl:element name="{concat($prefix,'NroExterior')}">
                                        <xsl:value-of select="$noExteriorEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="noInteriorEmisor" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'noInteriorEmisor']/@value"/>
                                <xsl:if test="$noInteriorEmisor != ''">
                                <xsl:element name="{concat($prefix,'NroInterior')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'noInteriorEmisor']/@value"/>
                                </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="coloniaEmisor" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'coloniaEmisor']/@value"/>
                                <xsl:if test="$coloniaEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Colonia')}">
                                        <xsl:value-of select="$coloniaEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="localidadEmisor" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'localidadEmisor']/@value"/>
                                <xsl:if test="$localidadEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Localidad')}">
                                        <xsl:value-of select="$localidadEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="referenciaEmisor" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'referenciaEmisor']/@value"/>
                                <xsl:if test="$referenciaEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Referencia')}">
                                        <xsl:value-of select="$referenciaEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'Municipio')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'municipioEmisor']/@value"/>
                                </xsl:element>
                                <xsl:element name="{concat($prefix,'Estado')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'estadoEmisor']/@value"/>
                                </xsl:element>
                                <xsl:element name="{concat($prefix,'Pais')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'paísEmisor']/@value"/>
                                </xsl:element>
                                <xsl:element name="{concat($prefix,'CodigoPostal')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'codigoPostalEmisor']/@value"/>
                                </xsl:element>
                                <xsl:if test="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'GLNEmisor']/@value != ''">
                                    <xsl:element name="GLN">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'domiciliofiscalEmisorGroup']/mad:holder/mad:field[@name = 'GLNEmisor']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:element>
                            <!--/DOMFISCAL-->
                            
                            <!--LUGAREXPED-->
                            <xsl:element name="{concat($prefix,'LugarExped')}">
                                <xsl:element name="{concat($prefix,'Calle')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'calleEmisorLugarExpedicion']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="noExteriorEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'noExteriorEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$noExteriorEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'NroExterior')}">
                                        <xsl:value-of select="$noExteriorEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="noInteriorEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'noInteriorEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$noInteriorEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'NroInterior')}">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'noInteriorEmisorLugarExpedicion']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="coloniarEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'coloniarEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$coloniarEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'Colonia')}">
                                        <xsl:value-of select="$coloniarEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="localidadEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'localidadEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$localidadEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'Localidad')}">
                                        <xsl:value-of select="$localidadEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="referenciaEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'referenciaEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$referenciaEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'Referencia')}">
                                        <xsl:value-of select="$referenciaEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="municipioEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'municipioEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$municipioEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'Municipio')}">
                                        <xsl:value-of select="$municipioEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="estadoEmisorLugarExpedicon" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'estadoEmisorLugarExpedicon']/@value"/>
                                <xsl:if test="$estadoEmisorLugarExpedicon != ''">
                                    <xsl:element name="{concat($prefix,'Estado')}">
                                        <xsl:value-of select="$estadoEmisorLugarExpedicon"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'Pais')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'paisEmisorLugarExpedicion']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="codigoPostalEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'codigoPostalEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$codigoPostalEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'CodigoPostal')}">
                                        <xsl:value-of select="$codigoPostalEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="GLNEmisorLugarExpedicion" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:group[@name = 'lugarExpedicionGroup']/mad:holder/mad:field[@name = 'GLNEmisorLugarExpedicion']/@value"/>
                                <xsl:if test="$GLNEmisorLugarExpedicion != ''">
                                    <xsl:element name="{concat($prefix,'GLN')}">
                                        <xsl:value-of select="$GLNEmisorLugarExpedicion"/>
                                    </xsl:element>
                                </xsl:if>
                            
                            </xsl:element>
                            <!--/LUGAREXPED-->
                            
                            <!--CONTACTOEMISOR-->
                            <xsl:variable name="tipoContactoTMP" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:table[@name = 'contactoEmisorGrid']/mad:row/mad:column[@name = 'tipoContacto']/@value"/>
                            <xsl:variable name="nombreContactoTMP" select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:table[@name = 'contactoEmisorGrid']/mad:row/mad:column[@name = 'nombreContacto']/@value"/>
                            <xsl:if test="$tipoContactoTMP != '' and $nombreContactoTMP != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'emisorGroup']/mad:holder/mad:table[@name = 'contactoEmisorGrid']/mad:row">
                                    <xsl:if test="position() &lt; 6">
                                        <xsl:element name="{concat($prefix,'ContactoEmisor')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoContacto']/@value"/>
                                            </xsl:element>
                                            <xsl:element name="{concat($prefix,'Nombre')}">
                                                <xsl:value-of select="mad:column[@name = 'nombreContacto']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="descripcionContacto" select="mad:column[@name = 'descripcionContacto']/@value"/>
                                            <xsl:if test="$descripcionContacto != ''">
                                                <xsl:element name="{concat($prefix,'Descripcion')}">
                                                    <xsl:value-of select="$descripcionContacto"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="direccionContacto" select="mad:column[@name = 'direccionContacto']/@value"/>
                                            <xsl:if test="$direccionContacto != ''">
                                                <xsl:element name="{concat($prefix,'Direccion')}">
                                                    <xsl:value-of select="mad:column[@name = 'direccionContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="emailContacto" select="mad:column[@name = 'emailContacto']/@value"/>
                                            <xsl:if test="$emailContacto != ''">
                                                <xsl:element name="{concat($prefix,'eMail')}">
                                                    <xsl:value-of select="mad:column[@name = 'emailContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="extencionContacto" select="mad:column[@name = 'extencionContacto']/@value"/>
                                            <xsl:if test="$extencionContacto != ''">
                                                <xsl:element name="{concat($prefix,'Extension')}">
                                                    <xsl:value-of select="mad:column[@name = 'extencionContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="telefonoContacto" select="mad:column[@name = 'telefonoContacto']/@value"/>
                                            <xsl:if test="$telefonoContacto != ''">
                                                <xsl:element name="{concat($prefix,'Telefono')}">
                                                    <xsl:value-of select="mad:column[@name = 'telefonoContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="faxContacto" select="mad:column[@name = 'faxContacto']/@value"/>
                                            <xsl:if test="$faxContacto != ''">
                                                <xsl:element name="{concat($prefix,'Fax')}">
                                                    <xsl:value-of select="mad:column[@name = 'faxContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="GLNContacto" select="mad:column[@name = 'GLNContacto']/@value"/>
                                            <xsl:if test="$GLNContacto != ''">
                                                <xsl:element name="{concat($prefix,'GLN')}">
                                                    <xsl:value-of select="mad:column[@name = 'GLNContacto']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                            <!--/CONTACTOEMISOR-->
                            
                        </xsl:element>
                        <!--/EXEMISOR-->
                        
                        <!--EXRECEPTOR-->
                        <xsl:element name="{concat($prefix,'ExReceptor')}">
                            
                            <xsl:element name="{concat($prefix,'RFCRecep')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'RFCReceptor']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'NmbRecep')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'NombreReceptor']/@value"/>
                            </xsl:element>
                            <xsl:element name="{concat($prefix,'CdgGLNRecep')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'codigoGlobalReceptor']/@value"/>
                            </xsl:element>
                            
                            <!--CODIGOEXRECEPTOR-->
                            <xsl:variable name="tipoCodigoInternoReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'codigoInternoReceptorGrid']/mad:row/mad:column[@name = 'tipoCodigoInternoReceptor']/@value"/>
                            <xsl:variable name="codigoInternoReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'codigoInternoReceptorGrid']/mad:row/mad:column[@name = 'codigoInternoReceptor']/@value"/>
                            <xsl:if test="$tipoCodigoInternoReceptor != '' or $codigoInternoReceptor != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'codigoInternoReceptorGrid']/mad:row">
                                    <xsl:if test="position() &lt; 6">       
                                        <xsl:element name="CodigoExReceptor">
                                        <xsl:element name="{concat($prefix,'TpoCdgIntRecep')}">
                                            <xsl:value-of select="mad:column[@name = 'tipoCodigoInternoReceptor']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:element name="{concat($prefix,'CdgIntRecep')}">
                                            <xsl:value-of select="mad:column[@name = 'codigoInternoReceptor']/@value"/>
                                        </xsl:element>
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                            <!--/CODIGOEXRECEPTOR-->
                            
                            <xsl:variable name="codigoSucursalRecibe" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'codigoSucursalRecibe']/@value"/>
                            <xsl:if test="$codigoSucursalRecibe != ''">
                                <xsl:element name="{concat($prefix,'CdgSucursal')}">
                                    <xsl:value-of select="$codigoSucursalRecibe"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="sucursalRecibe" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'sucursalRecibe']/@value"/>
                            <xsl:if test="$sucursalRecibe != ''">
                                <xsl:element name="{concat($prefix,'Sucursal')}">
                                    <xsl:value-of select="$sucursalRecibe"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="contacto" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:field[@name = 'contacto']/@value"/>
                            <xsl:if test="$contacto != ''">
                                <xsl:element name="{concat($prefix,'Contacto')}">
                                    <xsl:value-of select="$contacto"/>
                                </xsl:element>                            
                            </xsl:if>
                            
                            <!--/DOMFISCALRCP-->
                            <xsl:element name="{concat($prefix,'DomFiscalRcp')}">
                                
                                <xsl:element name="{concat($prefix,'Calle')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'calleReceptor']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="noExteriorEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'noExteriorReceptor']/@value"/>
                                <xsl:if test="$noExteriorEmisor != ''">
                                    <xsl:element name="{concat($prefix,'NroExterior')}">
                                        <xsl:value-of select="$noExteriorEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="noInteriorEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'noInteriorReceptor']/@value"/>
                                <xsl:if test="$noInteriorEmisor != ''">
                                    <xsl:element name="{concat($prefix,'NroInterior')}">
                                        <xsl:value-of select="$noInteriorEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="coloniaEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'coloniaReceptor']/@value"/>
                                <xsl:if test="$coloniaEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Colonia')}">
                                        <xsl:value-of select="$coloniaEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="localidadEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'localidadReceptor']/@value"/>
                                <xsl:if test="$localidadEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Localidad')}">
                                        <xsl:value-of select="$localidadEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="referenciaEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'referenciaReceptor']/@value"/>
                                <xsl:if test="$referenciaEmisor != ''">
                                    <xsl:element name="{concat($prefix,'Referencia')}">
                                        <xsl:value-of select="$referenciaEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="municipioReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'municipioReceptor']/@value"/>
                                <xsl:if test="$municipioReceptor != ''">
                                    <xsl:element name="{concat($prefix,'Municipio')}">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'municipioReceptor']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="estadoReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'estadoReceptor']/@value"/>
                                <xsl:if test="$estadoReceptor != ''">
                                    <xsl:element name="{concat($prefix,'Estado')}">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'estadoReceptor']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'Pais')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'paisReceptor']/@value"/>
                                </xsl:element>
                                <xsl:element name="{concat($prefix,'CodigoPostal')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'codigoPostalReceptor']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="GLNEmisor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'domicilioFiscalRecepcionGroup']/mad:holder/mad:field[@name = 'GLNReceptor']/@value"/>
                                <xsl:if test="$GLNEmisor != ''">
                                    <xsl:element name="{concat($prefix,'GLN')}">
                                        <xsl:value-of select="$GLNEmisor"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                            <!--/DOMFISCALRCP-->
                            
                            <!--/LUGARRECEP-->
                            <xsl:element name="{concat($prefix,'LugarRecep')}">
                                
                                <xsl:element name="{concat($prefix,'Calle')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'calleReceptorLugarRecepcion']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="noExteriorReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'noExteriorReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$noExteriorReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'NroExterior')}">
                                        <xsl:value-of select="$noExteriorReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="noInteriorReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'noInteriorReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$noInteriorReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'NroInterior')}">
                                        <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'noInteriorReceptorLugarRecepcion']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="coloniarReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'coloniarReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$coloniarReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'Colonia')}">
                                        <xsl:value-of select="$coloniarReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="localidadReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'localidadReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$localidadReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'Localidad')}">
                                        <xsl:value-of select="$localidadReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="referenciaReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'referenciaReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$referenciaReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'Referencia')}">
                                        <xsl:value-of select="$referenciaReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="municipioReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'municipioReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$municipioReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'Municipio')}">
                                        <xsl:value-of select="$municipioReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="estadoReceptorLugarExpedicon" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'estadoReceptorLugarExpedicon']/@value"/>
                                <xsl:if test="$estadoReceptorLugarExpedicon != ''">
                                    <xsl:element name="{concat($prefix,'Estado')}">
                                        <xsl:value-of select="$estadoReceptorLugarExpedicon"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'Pais')}">
                                    <xsl:value-of select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'paisReceptorLugarRecepcion']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="codigoPostalReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'codigoPostalReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$codigoPostalReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'CodigoPostal')}">
                                        <xsl:value-of select="$codigoPostalReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="GLNReceptorLugarRecepcion" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:group[@name = 'lugarRecepcionGroup']/mad:holder/mad:field[@name = 'GLNReceptorLugarRecepcion']/@value"/>
                                <xsl:if test="$GLNReceptorLugarRecepcion != ''">
                                    <xsl:element name="{concat($prefix,'GLN')}">
                                        <xsl:value-of select="$GLNReceptorLugarRecepcion"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                            <!--/LUGARRECEP-->
                            
                            <!--CONTACTORECEPTOR-->
                            <xsl:variable name="tipoContactoReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'cotactoReceptorGrid']/mad:row/mad:column[@name = 'tipoContactoReceptor']/@value"/>
                            <xsl:variable name="nombreContactoReceptor" select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'cotactoReceptorGrid']/mad:row/mad:column[@name = 'nombreContactoReceptor']/@value"/>
                            <xsl:if test="tipoContactoReceptor != '' or $nombreContactoReceptor != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'receptorGroup']/mad:holder/mad:table[@name = 'cotactoReceptorGrid']/mad:row">
                                    <xsl:if test="position() &lt; 6">
                                        <xsl:element name="{concat($prefix,'ContactoReceptor')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoContactoReceptor']/@value"/>
                                            </xsl:element>
                                            <xsl:element name="{concat($prefix,'Nombre')}">
                                                <xsl:value-of select="mad:column[@name = 'nombreContactoReceptor']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="descripcionContactoReceptor" select="mad:column[@name = 'descripcionContactoReceptor']/@value"/>
                                            <xsl:if test="$descripcionContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'Descripcion')}">
                                                    <xsl:value-of select="$descripcionContactoReceptor"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="direccionContactoReceptor" select="mad:column[@name = 'direccionContactoReceptor']/@value"/>
                                            <xsl:if test="$direccionContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'Direccion')}">
                                                    <xsl:value-of select="mad:column[@name = 'direccionContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="emailContactoReceptor" select="mad:column[@name = 'emailContactoReceptor']/@value"/>
                                            <xsl:if test="$emailContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'eMail')}">
                                                    <xsl:value-of select="mad:column[@name = 'emailContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="extencionContactoReceptor" select="mad:column[@name = 'extencionContactoReceptor']/@value"/>
                                            <xsl:if test="$extencionContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'Extension')}">
                                                    <xsl:value-of select="mad:column[@name = 'extencionContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="telefonoContactoReceptor" select="mad:column[@name = 'telefonoContactoReceptor']/@value"/>
                                            <xsl:if test="$telefonoContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'Telefono')}">
                                                    <xsl:value-of select="mad:column[@name = 'telefonoContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="faxContactoReceptor" select="mad:column[@name = 'faxContactoReceptor']/@value"/>
                                            <xsl:if test="$faxContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'Fax')}">
                                                    <xsl:value-of select="mad:column[@name = 'faxContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            <xsl:variable name="GLNContactoReceptor" select="mad:column[@name = 'GLNContactoReceptor']/@value"/>
                                            <xsl:if test="$GLNContactoReceptor != ''">
                                                <xsl:element name="{concat($prefix,'GLN')}">
                                                    <xsl:value-of select="mad:column[@name = 'GLNContactoReceptor']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                            <!--/CONTACTORECEPTOR-->
                            
                        </xsl:element>
                        <!--/EXRECEPTOR-->
                        
                        <!--/TOTALES-->
                        <xsl:element name="{concat($prefix,'Totales')}">
                            
                            <xsl:element name="{concat($prefix,'Moneda')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'moneda']/@value"/>
                            </xsl:element>
                            
                            <xsl:variable name="factorConversion" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'factorConversion']/@value"/>
                            <xsl:if test="$factorConversion != ''">
                                <xsl:element name="{concat($prefix,'FctConv')}">
                                    <xsl:value-of select="$factorConversion"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="indicaTransaccionAsociadaListaPrecios" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'indicaTransaccionAsociadaListaPrecios']/@value"/>
                            <xsl:if test="$indicaTransaccionAsociadaListaPrecios != ''">
                                <xsl:element name="{concat($prefix,'IndLista')}">
                                    <xsl:value-of select="$indicaTransaccionAsociadaListaPrecios"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="tipoLista" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'tipoLista']/@value"/>
                            <xsl:if test="$tipoLista != ''">
                                <xsl:element name="{concat($prefix,'TipoLista')}">
                                    <xsl:value-of select="$tipoLista"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="subtota" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'subtota']/@value"/>
                            <xsl:if test="$subtota != ''">
                                <xsl:element name="{concat($prefix,'SubTotal')}">
                                    <xsl:value-of select="$subtota"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoTotalDescuento" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoTotalDescuento']/@value"/>
                            <xsl:if test="$montoTotalDescuento != ''">
                                <xsl:element name="{concat($prefix,'MntDcto')}">
                                    <xsl:value-of select="$montoTotalDescuento"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="porcentajeTotalDescuentos" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'porcentajeTotalDescuentos']/@value"/>
                            <xsl:if test="$porcentajeTotalDescuentos != ''">
                                <xsl:element name="{concat($prefix,'PctDcto')}">
                                    <xsl:value-of select="$porcentajeTotalDescuentos"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoTotalRecargos" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoTotalRecargos']/@value"/>
                            <xsl:if test="$montoTotalRecargos != ''">
                                <xsl:element name="{concat($prefix,'MntRcgo')}">
                                    <xsl:value-of select="$montoTotalRecargos"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="porcentajeTotalRecargos" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'porcentajeTotalRecargos']/@value"/>
                            <xsl:if test="$porcentajeTotalRecargos != ''">
                                <xsl:element name="{concat($prefix,'PctRcgo')}">
                                    <xsl:value-of select="$porcentajeTotalRecargos"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoBase" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoBase']/@value"/>
                            <xsl:if test="$montoBase != ''">
                                <xsl:element name="{concat($prefix,'MntBase')}">
                                    <xsl:value-of select="$montoBase"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoExento" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoExento']/@value"/>
                            <xsl:if test="$montoExento != ''">
                                <xsl:element name="{concat($prefix,'MntExe')}">
                                    <xsl:value-of select="$montoExento"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoTotalImpuestos" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoTotalImpuestos']/@value"/>
                            <xsl:if test="$montoTotalImpuestos != ''">
                                <xsl:element name="{concat($prefix,'MntImp')}">
                                    <xsl:value-of select="$montoTotalImpuestos"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoRetenciones" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoRetenciones']/@value"/>
                            <xsl:if test="$montoRetenciones != ''">
                                <xsl:element name="{concat($prefix,'MntRet')}">
                                    <xsl:value-of select="$montoRetenciones"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="saldoAnterior" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'saldoAnterior']/@value"/>
                            <xsl:if test="$saldoAnterior != ''">
                                <xsl:element name="{concat($prefix,'SaldoAnterior')}">
                                    <xsl:value-of select="$saldoAnterior"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoTotal" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoTotal']/@value"/>
                            <xsl:if test="$montoTotal != ''">
                                <xsl:element name="{concat($prefix,'VlrPagar')}">
                                    <xsl:value-of select="$montoTotal"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="valorPagarLetra" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'valorPagarLetra']/@value"/>
                            <xsl:if test="$valorPagarLetra != ''">
                                <xsl:element name="{concat($prefix,'VlrPalabras')}">
                                    <xsl:value-of select="$valorPagarLetra"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="montoPerodo" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'montoPeriodo']/@value"/>
                            <xsl:if test="$montoPerodo != ''">
                                <xsl:element name="{concat($prefix,'MontoPeriodo')}">
                                    <xsl:value-of select="$montoPerodo"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="totalArticulos" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:field[@name = 'totalArticulos']/@value"/>
                            <xsl:if test="$totalArticulos != ''">
                                <xsl:element name="{concat($prefix,'TotQtyItem')}">
                                    <xsl:value-of select="$totalArticulos"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <!--TOTSUBMONTO-->
                            <xsl:variable name="tipoMonto" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:table[@name = 'totalMontosDesglosadosGrid']/mad:row/mad:column[@name = 'tipoMonto']/@value"/>
                            <xsl:variable name="valorTotalMonto" select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:table[@name = 'totalMontosDesglosadosGrid']/mad:row/mad:column[@name = 'valorTotalMonto']/@value"/>
                            <xsl:if test="$tipoMonto != '' or $valorTotalMonto != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'totalesGroup']/mad:holder/mad:table[@name = 'totalMontosDesglosadosGrid']/mad:row">
                                    <xsl:if test="position() &lt; 21">
                                        <xsl:element name="{concat($prefix,'TotSubMonto')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoMonto']/@value"/>
                                            </xsl:element>    
                                            
                                            <xsl:element name="{concat($prefix,'Monto')}">
                                                <xsl:value-of select="mad:column[@name = 'valorTotalMonto']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="valorTotalPorcentaje" select="mad:column[@name = 'valorTotalPorcentaje']/@value"/>
                                            <xsl:if test="$valorTotalPorcentaje != ''">
                                                <xsl:element name="{concat($prefix,'Porciento')}">
                                                    <xsl:value-of select="$valorTotalPorcentaje"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                            <!--/TOTSUBMONTO-->
                            
                        </xsl:element>
                        <!--/TOTALES-->
                        
                        <!--EXIMPUESTOS-->
                        <xsl:variable name="tipoImpuesto" select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosTrasladadosGrid']/mad:row/mad:column[@name = 'tipoImpuesto']/@value"/>
                        <xsl:variable name="montoImpuesto" select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosTrasladadosGrid']/mad:row/mad:column[@name = 'montoImpuesto']/@value"/>
                        <xsl:if test="$tipoImpuesto != '' or $montoImpuesto != ''">
                            <xsl:for-each select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosTrasladadosGrid']/mad:row">
                                <xsl:if test="position() &lt; 31">
                                    <xsl:element name="{concat($prefix,'ExImpuestos')}">
                                        
                                        <xsl:element name="{concat($prefix,'TipoImp')}">
                                            <xsl:value-of select="mad:column[@name = 'tipoImpuesto']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:variable name="tasaImpuesto" select="mad:column[@name = 'tasaImpuesto']/@value"/>
                                        <xsl:if test="$tasaImpuesto != ''">
                                            <xsl:element name="{concat($prefix,'TasaImp')}">
                                                <xsl:value-of select="$tasaImpuesto"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'MontoImp')}">
                                            <xsl:value-of select="mad:column[@name = 'montoImpuesto']/@value"/>
                                        </xsl:element>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/EXIMPUESTOS-->

                        <!--EXRETENCIONES-->
                        <xsl:variable name="tipoRetencion" select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosRetenidosGrid']/mad:row/mad:column[@name = 'tipoRetencion']/@value"/>
                        <xsl:variable name="montoRetencion" select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosRetenidosGrid']/mad:row/mad:column[@name = 'montoRetencion']/@value"/>
                        <xsl:if test="$tipoRetencion != '' or $montoRetencion != ''">
                            <xsl:for-each select="mad:holder/mad:group[@name = 'impuestosGroup']/mad:holder/mad:table[@name = 'impuestosRetenidosGrid']/mad:row">
                                <xsl:if test="position() &lt; 31">
                                    <xsl:element name="{concat($prefix,'ExRetenciones')}">
                                        
                                        <xsl:element name="{concat($prefix,'TipoRet')}">
                                            <xsl:value-of select="mad:column[@name = 'tipoRetencion']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:variable name="tasaRetencion" select="mad:column[@name = 'tasaRetencion']/@value"/>
                                        <xsl:if test="$tasaRetencion != ''">
                                            <xsl:element name="{concat($prefix,'TasaRet')}">
                                                <xsl:value-of select="$tasaRetencion"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'MontoRet')}">
                                            <xsl:value-of select="mad:column[@name = 'montoRetencion']/@value"/>
                                        </xsl:element>

                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/EXRETENCIONES-->
                        
                        <!--ADUANA-->
                        <xsl:element name="{concat($prefix,'Aduana')}">
                            
                            <xsl:variable name="GLNAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'GLNAduana']/@value"/>
                            <xsl:if test="$GLNAduana != ''">
                                <xsl:element name="{concat($prefix,'GLN')}">
                                    <xsl:value-of select="$GLNAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:element name="{concat($prefix,'NmbAduana')}">
                                <xsl:value-of select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'nombreAduana']/@value"/>
                            </xsl:element>
                            
                            <xsl:variable name="ubicacionAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'ubicacionAduana']/@value"/>
                            <xsl:if test="$ubicacionAduana != ''">
                                <xsl:element name="{concat($prefix,'Ubicacion')}">
                                    <xsl:value-of select="$ubicacionAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="numeroDocumentoAduanero" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'numeroDocumentoAduanero']/@value"/>
                            <xsl:if test="$numeroDocumentoAduanero != ''">
                                <xsl:element name="{concat($prefix,'NroDcto')}">
                                    <xsl:value-of select="$numeroDocumentoAduanero"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="fechaDocumentoAduanero" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'fechaDocumentoAduanero']/@value"/>
                            <xsl:if test="$fechaDocumentoAduanero != ''">
                                <xsl:element name="{concat($prefix,'FechaDcto')}">
                                    <xsl:value-of select="$fechaDocumentoAduanero"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="lugarEmbarqueAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'lugarEmbarqueAduana']/@value"/>
                            <xsl:if test="$lugarEmbarqueAduana != ''">
                                <xsl:element name="{concat($prefix,'LugarEmbarque')}">
                                    <xsl:value-of select="$lugarEmbarqueAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="lugarDesembarqueAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'lugarDesembarqueAduana']/@value"/>
                            <xsl:if test="$lugarDesembarqueAduana != ''">
                                <xsl:element name="{concat($prefix,'LugarDesembarque')}">
                                    <xsl:value-of select="$lugarDesembarqueAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="medioTrasladoAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'medioTrasladoAduana']/@value"/>
                            <xsl:if test="$medioTrasladoAduana != ''">
                                <xsl:element name="{concat($prefix,'MedioTraslado')}">
                                    <xsl:value-of select="$medioTrasladoAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="agenteAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'agenteAduana']/@value"/>
                            <xsl:if test="$agenteAduana != ''">
                                <xsl:element name="{concat($prefix,'Agente')}">
                                    <xsl:value-of select="$agenteAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="representanteAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:field[@name = 'representanteAduana']/@value"/>
                            <xsl:if test="$representanteAduana != ''">
                                <xsl:element name="{concat($prefix,'Representante')}">
                                    <xsl:value-of select="$representanteAduana"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="tipoDocAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:table[@name = 'docRefAduanaGrid']/mad:row/mad:column[@name = 'tipoDocAduana']/@value"/>
                            <xsl:variable name="numDocAduana" select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:table[@name = 'docRefAduanaGrid']/mad:row/mad:column[@name = 'numDocAduana']/@value"/>
                            <xsl:if test="$tipoDocAduana != '' or $numDocAduana != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'aduanaGroup']/mad:holder/mad:table[@name = 'docRefAduanaGrid']/mad:row">
                                    <xsl:if test="position() &lt; 11">
                                        <xsl:element name="{concat($prefix,'DocRef')}">
                                            
                                            <xsl:element name="{concat($prefix,'TipoDoc')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoDocAduana']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:element name="{concat($prefix,'NumDoc')}">
                                                <xsl:value-of select="mad:column[@name = 'numDocAduana']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="fechaDocAduana" select="mad:column[@name = 'fechaDocAduana']/@value"/>
                                            <xsl:if test="$fechaDocAduana != ''">
                                                <xsl:element name="{concat($prefix,'FechaDoc')}">
                                                    <xsl:value-of select="mad:column[@name = 'fechaDocAduana']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                            
                        </xsl:element>
                        <!--/ADUANA-->
                        
                        <!--POLIZA-->
                        <xsl:variable name="tipoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'tipoPoliza']/@value"/>
                        <xsl:variable name="numeroPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'numeroPoliza']/@value"/>
                        <xsl:if test="$tipoPoliza != '' or $numeroPoliza != ''">
                            <xsl:element name="{concat($prefix,'Poliza')}">
                                
                                <xsl:element name="{concat($prefix,'Tipo')}">
                                    <xsl:value-of select="$tipoPoliza"/>
                                </xsl:element>
                                
                                <xsl:element name="{concat($prefix,'Numero')}">
                                    <xsl:value-of select="$numeroPoliza"/>
                                </xsl:element>
                                
                                <xsl:variable name="incisoPolizaFlotillas" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'incisoPolizaFlotillas']/@value"/>
                                <xsl:if test="$incisoPolizaFlotillas != ''">
                                    <xsl:element name="{concat($prefix,'INC')}">
                                        <xsl:value-of select="$incisoPolizaFlotillas"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroSerieVehiculoAsociadoInciso" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'numeroSerieVehiculoAsociadoInciso']/@value"/>
                                <xsl:if test="$numeroSerieVehiculoAsociadoInciso != ''">
                                    <xsl:element name="{concat($prefix,'IncNroSerie')}">
                                        <xsl:value-of select="$numeroSerieVehiculoAsociadoInciso"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="tipoClienteServicio" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'tipoClienteServicio']/@value"/>
                                <xsl:if test="$tipoClienteServicio != ''">
                                    <xsl:element name="{concat($prefix,'TpoCliente')}">
                                        <xsl:value-of select="$tipoClienteServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroReporte" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'numeroReporte']/@value"/>
                                <xsl:if test="$numeroReporte != ''">
                                    <xsl:element name="{concat($prefix,'NroReporte')}">
                                        <xsl:value-of select="$numeroReporte"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroSiniestro" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'numeroSiniestro']/@value"/>
                                <xsl:if test="$numeroSiniestro != ''">
                                    <xsl:element name="{concat($prefix,'NroSint')}">
                                        <xsl:value-of select="$numeroSiniestro"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroExpediente" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'numeroExpediente']/@value"/>
                                <xsl:if test="$numeroExpediente != ''">
                                    <xsl:element name="{concat($prefix,'NroExp')}">
                                        <xsl:value-of select="$numeroExpediente"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreContratantePoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'nombreContratantePoliza']/@value"/>
                                <xsl:if test="$nombreContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbCont')}">
                                        <xsl:value-of select="$nombreContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoContratantePoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'codigoContratantePoliza']/@value"/>
                                <xsl:if test="$codigoContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgCont')}">
                                        <xsl:value-of select="$codigoContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionContratantePoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'direccionContratantePoliza']/@value"/>
                                <xsl:if test="$direccionContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionCont')}">
                                        <xsl:value-of select="$direccionContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreAseguradoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'nombreAseguradoPoliza']/@value"/>
                                <xsl:if test="$nombreAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbAseg')}">
                                        <xsl:value-of select="$nombreAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoAseguradoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'codigoAseguradoPoliza']/@value"/>
                                <xsl:if test="$codigoAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgAseg')}">
                                        <xsl:value-of select="$codigoAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionAseguradoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'direccionAseguradoPoliza']/@value"/>
                                <xsl:if test="$direccionAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionAseg')}">
                                        <xsl:value-of select="$direccionAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreAfectadoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'nombreAfectadoPoliza']/@value"/>
                                <xsl:if test="$nombreAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbAfect')}">
                                        <xsl:value-of select="$nombreAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoAfectadoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'codigoAfectadoPoliza']/@value"/>
                                <xsl:if test="$codigoAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgAfect')}">
                                        <xsl:value-of select="$codigoAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionAfectadoPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'direccionAfectadoPoliza']/@value"/>
                                <xsl:if test="$direccionAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionAfect')}">
                                        <xsl:value-of select="$direccionAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraInicioVigenciaPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'fechaHoraInicioVigenciaPoliza']/@value"/>
                                <xsl:if test="$fechaHoraInicioVigenciaPoliza != ''">
                                    <xsl:element name="{concat($prefix,'VigDesde')}">
                                        <xsl:value-of select="$fechaHoraInicioVigenciaPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraTerminoVigenciaPoliza" select="mad:holder/mad:group[@name = 'polizaGroup']/mad:holder/mad:field[@name = 'fechaHoraTerminoVigenciaPoliza']/@value"/>
                                <xsl:if test="$fechaHoraTerminoVigenciaPoliza != ''">
                                    <xsl:element name="{concat($prefix,'VigHasta')}">
                                        <xsl:value-of select="$fechaHoraTerminoVigenciaPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--/POLIZA-->
                        
                        <!--SERVICIO-->
                        <xsl:variable name="tipoServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'tipoServicio']/@value"/>
                        <xsl:variable name="numeroServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'numeroServicio']/@value"/>
                        <xsl:if test="$tipoServicio != '' or numeroServicio != ''">
                            <xsl:element name="{concat($prefix,'Servicio')}">
                                
                                <xsl:element name="{concat($prefix,'Tipo')}">
                                    <xsl:value-of select="$tipoServicio"/>
                                </xsl:element>
                                
                                
                                <xsl:element name="{concat($prefix,'NumeroServicio')}">
                                    <xsl:value-of select="$numeroServicio"/>
                                </xsl:element>
                                
                                <xsl:variable name="numeroExpedienteServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'numeroExpedienteServicio']/@value"/>
                                <xsl:if test="$numeroExpedienteServicio != ''">
                                    <xsl:element name="{concat($prefix,'NroExp')}">
                                        <xsl:value-of select="$numeroExpedienteServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="mandanteServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'mandanteServicio']/@value"/>
                                <xsl:if test="$mandanteServicio != ''">
                                    <xsl:element name="{concat($prefix,'Mandante')}">
                                        <xsl:value-of select="$mandanteServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="ejecutorEervicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'ejecutorEervicio']/@value"/>
                                <xsl:if test="$ejecutorEervicio != ''">
                                    <xsl:element name="{concat($prefix,'Ejecutor')}">
                                        <xsl:value-of select="$ejecutorEervicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="frecuenciaServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'frecuenciaServicio']/@value"/>
                                <xsl:if test="$frecuenciaServicio != ''">
                                    <xsl:element name="{concat($prefix,'Frecuencia')}">
                                        <xsl:value-of select="$frecuenciaServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="duracionUnidadesTiempo" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'duracionUnidadesTiempo']/@value"/>
                                <xsl:if test="$duracionUnidadesTiempo != ''">
                                    <xsl:element name="{concat($prefix,'Duracion')}">
                                        <xsl:value-of select="$duracionUnidadesTiempo"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugaDondeOriginaServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'lugaDondeOriginaServicio']/@value"/>
                                <xsl:if test="$lugaDondeOriginaServicio != ''">
                                    <xsl:element name="{concat($prefix,'Origen')}">
                                        <xsl:value-of select="$lugaDondeOriginaServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugarDestinoServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'lugarDestinoServicio']/@value"/>
                                <xsl:if test="$lugarDestinoServicio != ''">
                                    <xsl:element name="{concat($prefix,'Destino')}">
                                        <xsl:value-of select="$lugarDestinoServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraInicioServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'fechaHoraInicioServicio']/@value"/>
                                <xsl:if test="$fechaHoraInicioServicio != ''">
                                    <xsl:element name="{concat($prefix,'PeriodoDesde')}">
                                        <xsl:value-of select="$fechaHoraInicioServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraFinServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'fechaHoraFinServicio']/@value"/>
                                <xsl:if test="$fechaHoraFinServicio != ''">
                                    <xsl:element name="{concat($prefix,'PeriodoHasta')}">
                                        <xsl:value-of select="$fechaHoraFinServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="razonOtorgaServicio" select="mad:holder/mad:group[@name = 'servicioGroup']/mad:holder/mad:field[@name = 'razonOtorgaServicio']/@value"/>
                                <xsl:if test="$razonOtorgaServicio != ''">
                                    <xsl:element name="{concat($prefix,'RazonServ')}">
                                        <xsl:value-of select="$razonOtorgaServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--/SERVICIO-->
                        
                        <!--VEHICULO-->
                        <xsl:variable name="tipoVehiculo" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'tipoVehiculo']/@value"/>
                        <xsl:variable name="marca" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'marca']/@value"/>
                        <xsl:variable name="modelo" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'modelo']/@value"/>
                        <xsl:variable name="año" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'año']/@value"/>
                        <xsl:variable name="color" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'color']/@value"/>
                        <xsl:variable name="numeroSerie" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'numeroSerie']/@value"/>
                        <xsl:variable name="placaVehiculo" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'placaVehiculo']/@value"/>
                        
                        <xsl:if test="
                            $tipoVehiculo != '' or 
                            $marca != '' or 
                            $modelo != '' or 
                            $año != '' or 
                            $color != '' or
                            $numeroSerie or
                            $placaVehiculo"></xsl:if>
                        <xsl:element name="{concat($prefix,'Vehiculo')}">
                            
                            <xsl:element name="{concat($prefix,'Tipo')}">
                                <xsl:value-of select="$tipoVehiculo"/>
                            </xsl:element>
                            
                            <xsl:element name="{concat($prefix,'Marca')}">
                                <xsl:value-of select="$marca"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Modelo')}">
                                <xsl:value-of select="$modelo"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Ano')}">
                                <xsl:value-of select="$año"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Color')}">
                                <xsl:value-of select="$color"/>
                            </xsl:element>
                            
                            <xsl:variable name="numeroChasis" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'numeroChasis']/@value"/>
                            <xsl:if test="$numeroChasis != ''">
                                <xsl:element name="{concat($prefix,'NroChasis')}">
                                    <xsl:value-of select="$numeroChasis"/>
                                </xsl:element>
                            </xsl:if>
                            
                            
                            <xsl:element name="{concat($prefix,'NroSerie')}">
                                <xsl:value-of select="$numeroSerie"/>
                            </xsl:element>
                            
                            <xsl:variable name="numeroMotor" select="mad:holder/mad:group[@name = 'vehiculoGroup']/mad:holder/mad:field[@name = 'numeroMotor']/@value"/>
                            <xsl:if test="$numeroMotor != ''">
                                <xsl:element name="{concat($prefix,'NroMotor')}">
                                    <xsl:value-of select="$numeroMotor"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:element name="{concat($prefix,'Placa')}">
                                <xsl:value-of select="$placaVehiculo"/>
                            </xsl:element>
                            
                        </xsl:element>
                        <!--/VEHICULO-->
                        
                        <!--LOCAL-->
                        <xsl:variable name="tipoLocal" select="mad:holder/mad:group[@name = 'localGroup']/mad:holder/mad:field[@name = 'tipoLocal']/@value"/>
                        <xsl:if test="$tipoLocal != ''">
                        <xsl:element name="{concat($prefix,'Local')}">
                            
                            <xsl:element name="{concat($prefix,'TipoLoc')}">
                                <xsl:value-of select="$tipoLocal"/>
                            </xsl:element>
                            
                            <xsl:variable name="codigoLocal" select="mad:holder/mad:group[@name = 'localGroup']/mad:holder/mad:field[@name = 'codigoLocal']/@value"/>
                            <xsl:if test="$codigoLocal != ''">
                                <xsl:element name="{concat($prefix,'CodigoLoc')}">
                                    <xsl:value-of select="$codigoLocal"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="nombreLocal" select="mad:holder/mad:group[@name = 'localGroup']/mad:holder/mad:field[@name = 'nombreLocal']/@value"/>
                            <xsl:if test="$nombreLocal != ''">
                                <xsl:element name="{concat($prefix,'NombreLoc')}">
                                    <xsl:value-of select="$nombreLocal"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:variable name="tipoSeccion" select="mad:holder/mad:group[@name = 'localGroup']/mad:holder/mad:table[@name = 'seccionGrid']/mad:row/mad:column[@name = 'tipoSeccion']/@value"/>
                            <xsl:if test="$tipoSeccion != ''">
                                <xsl:for-each select="mad:holder/mad:group[@name = 'localGroup']/mad:holder/mad:table[@name = 'seccionGrid']/mad:row">
                                    <xsl:if test="position() &lt; 6">
                                        <xsl:element name="{concat($prefix,'Seccion')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoSeccion']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="calificadorSeccion" select="mad:column[@name = 'calificadorSeccion']/@value"/>
                                            <xsl:if test="$calificadorSeccion != ''">
                                                <xsl:element name="{concat($prefix,'Calificador')}">
                                                    <xsl:value-of select="mad:column[@name = 'calificadorSeccion']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                            <xsl:variable name="numeroReferenciadoSeccion" select="mad:column[@name = 'numeroReferenciadoSeccion']/@value"/>
                                            <xsl:if test="$numeroReferenciadoSeccion != ''">
                                                <xsl:element name="{concat($prefix,'NroSec')}">
                                                    <xsl:value-of select="mad:column[@name = 'numeroReferenciadoSeccion']/@value"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                        </xsl:element>
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:if>

                        </xsl:element>
                        </xsl:if>
                        <!--/LOCAL-->
                        
                    </xsl:element>
                    <!--/ENCABEZADO-->
                    
                    <!-- DETALLE -->
                    <xsl:for-each select="mad:holder/mad:table[@name = 'detalleConceptosGrid']/mad:row">
                    <xsl:element name="{concat($prefix,'Detalle')}">
                        <xsl:element name="{concat($prefix,'NroLinDet')}">
                        <xsl:value-of select="position()"/>
                        </xsl:element>
                        
                        <!--CDGITEM-->
                        <xsl:variable name="tipoCodificacion" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'codificacionItemGrid']/mad:row/mad:column[@name = 'tipoCodificacion']/@value"/>
                        <xsl:variable name="valorCodigoItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'codificacionItemGrid']/mad:row/mad:column[@name = 'valorCodigoItem']/@value"/>
                        <xsl:if test="$tipoCodificacion != '' or $valorCodigoItem != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'codificacionItemGrid']/mad:row">
                                <xsl:if test="position() &lt; 6">
                                    <xsl:element name="{concat($prefix,'CdgItem')}">
                                        
                                        <xsl:if test="mad:column[@name = 'tipoCodificacion']/@value">
                                            <xsl:element name="{concat($prefix,'TpoCodigo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoCodificacion']/@value"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:if test="mad:column[@name = 'valorCodigoItem']/@value">
                                            <xsl:element name="{concat($prefix,'VlrCodigo')}">
                                                <xsl:value-of select="mad:column[@name = 'valorCodigoItem']/@value"/>
                                            </xsl:element>
                                        </xsl:if>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/CDGITEM-->
                        
                        <xsl:if test="mad:column[@name = 'indicadorExencionFacturacion']/@value">
                            <xsl:element name="{concat($prefix,'IndExe')}">
                                <xsl:value-of select="mad:column[@name = 'indicadorExencionFacturacion']/@value"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:if test="mad:column[@name = 'transaccionAsociadaListaPrecios']/@value">
                            <xsl:element name="{concat($prefix,'IndListaItem')}">
                                <xsl:value-of select="mad:column[@name = 'transaccionAsociadaListaPrecios']/@value"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:if test="mad:column[@name = 'tipoListaItem']/@value">
                            <xsl:element name="{concat($prefix,'TpoListaItem')}">
                                <xsl:value-of select="mad:column[@name = 'tipoListaItem']/@value"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:element name="{concat($prefix,'DscLang')}">
                            <xsl:value-of select="mad:column[@name = 'idiomaExpresaDescripcion']/@value"/>
                        </xsl:element>
                        
                        <xsl:element name="{concat($prefix,'DscItem')}">
                            <xsl:value-of select="mad:column[@name = 'descripcionItem']/@value"/>
                        </xsl:element>
                        <xsl:element name="{concat($prefix,'QtyItem')}">
                            <xsl:value-of select="mad:column[@name = 'cantidadItem']/@value"/>
                        </xsl:element>
                        
                        <!--SUBQTYITEM-->
                        <xsl:variable name="codigoDescriptivoSubcantidad" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'distribucionCantidadGrid']/mad:row/mad:column[@name = 'codigoDescriptivoSubcantidad']/@value"/>
                        <xsl:variable name="cantidadDistribuida" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'distribucionCantidadGrid']/mad:row/mad:column[@name = 'cantidadDistribuida']/@value"/>
                        <xsl:if test="$codigoDescriptivoSubcantidad != '' or $cantidadDistribuida != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'distribucionCantidadGrid']/mad:row">
                                <xsl:if test="position() &lt; 21">
                                    <xsl:element name="{concat($prefix,'SubQtyItem')}">
                                        
                                        <xsl:element name="{concat($prefix,'SubCod')}">
                                            <xsl:value-of select="mad:column[@name = 'codigoDescriptivoSubcantidad']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:element name="{concat($prefix,'SubQty')}">
                                            <xsl:value-of select="mad:column[@name = 'cantidadDistribuida']/@value"/>
                                        </xsl:element>
                                        
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/SUBQTYITEM-->
                        
                        <xsl:variable name="fechaInicioServicio" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'fechaInicioServicio']/@value"/>
                        <xsl:if test="$fechaInicioServicio != ''">
                            <xsl:element name="{concat($prefix,'FchElabor')}">
                                <xsl:value-of select="$fechaInicioServicio"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="fechaTerminoServicio" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'fechaTerminoServicio']/@value"/>
                        <xsl:if test="$fechaTerminoServicio != ''">
                            <xsl:element name="{concat($prefix,'FchVencim')}">
                                <xsl:value-of select="$fechaTerminoServicio"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="unidadMedida" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'unidadMedida']/@value"/>
                        <xsl:if test="$unidadMedida != ''">
                            <xsl:element name="{concat($prefix,'UnmdItem')}">
                                <xsl:value-of select="$unidadMedida"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="precioBrutoUnitarioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'precioBrutoUnitarioItem']/@value"/>
                        <xsl:if test="$precioBrutoUnitarioItem != ''">
                            <xsl:element name="{concat($prefix,'PrcBrutoItem')}">
                                <xsl:value-of select="$precioBrutoUnitarioItem"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:element name="{concat($prefix,'PrcNetoItem')}">
                            <xsl:value-of select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'precioNetoUnitarioItem']/@value"/>
                        </xsl:element>
                        
                        <!--OTRMNDA-->
                        <xsl:variable name="precioItemOtraMoneda" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'precioItemOtraMoneda']/@value"/>
                        <xsl:variable name="codigoOtraMoneda" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'codigoOtraMoneda']/@value"/>
                        <xsl:variable name="factorConversionPesos" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'factorConversionPesos']/@value"/>
                        <xsl:if test="precioItemOtraMoneda != '' or $cantidadDistribuida != '' or factorConversionPesos != ''">
                            
                            <xsl:element name="{concat($prefix,'OtrMnda')}">
                                <xsl:element name="{concat($prefix,'PrcOtrMon')}">
                                    <xsl:value-of select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'precioItemOtraMoneda']/@value"/>
                                </xsl:element>
                                
                                <xsl:element name="{concat($prefix,'Moneda')}">
                                    <xsl:value-of select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'codigoOtraMoneda']/@value"/>
                                </xsl:element>
                                
                                <xsl:element name="{concat($prefix,'FctConv')}">
                                    <xsl:value-of select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'factorConversionPesos']/@value"/>
                                </xsl:element>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--OTRMNDA-->
                        
                        <xsl:variable name="porcentajedeDescuento" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'porcentajedeDescuento']/@value"/>
                        <xsl:if test="$porcentajedeDescuento != ''">
                            <xsl:element name="{concat($prefix,'DescuentoPct')}">
                                <xsl:value-of select="$porcentajedeDescuento"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="montoDescuento" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'montoDescuento']/@value"/>
                        <xsl:if test="$montoDescuento != ''">
                            <xsl:element name="{concat($prefix,'DescuentoMonto')}">
                                <xsl:value-of select="$montoDescuento"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <!--SUBDSCTO-->
                        <xsl:variable name="tipoDescuentoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseDescuentoGrid']/mad:row/mad:column[@name = 'tipoDescuento']/@value"/>
                        <xsl:variable name="glosaDescuentoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseDescuentoGrid']/mad:row/mad:column[@name = 'glosaDescuento']/@value"/>
                        <xsl:variable name="porcientoDescuentoItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseDescuentoGrid']/mad:row/mad:column[@name = 'porcientoDescuentoItem']/@value"/>
                        <xsl:variable name="montoDescuentoItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseDescuentoGrid']/mad:row/mad:column[@name = 'montoDescuentoItem']/@value"/>
                        <xsl:if test="$tipoDescuentoTMP != '' or $glosaDescuentoTMP != '' or $porcientoDescuentoItemTMP != '' or montoDescuentoItemTMP != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseDescuentoGrid']/mad:row">
                                <xsl:if test="position() &lt; 6">
                                    <xsl:element name="{concat($prefix,'SubDscto')}">
                                        
                                        <xsl:variable name="tipoDescuento" select="mad:column[@name = 'tipoDescuento']/@value"/>
                                        <xsl:if test="$tipoDescuento != ''">
                                            <xsl:element name="{concat($prefix,'TipoDscto')}">
                                                <xsl:value-of select="$tipoDescuento"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:variable name="glosaDescuento" select="mad:column[@name = 'glosaDescuento']/@value"/>
                                        <xsl:if test="$glosaDescuento != ''">
                                            <xsl:element name="{concat($prefix,'GlosaDscto')}">
                                                <xsl:value-of select="$glosaDescuento"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:variable name="porcientoDescuentoItem" select="mad:column[@name = 'porcientoDescuentoItem']/@value"/>
                                        <xsl:if test="$porcientoDescuentoItem != ''">
                                            <xsl:element name="{concat($prefix,'PctDscto')}">
                                                <xsl:value-of select="$porcientoDescuentoItem"/>
                                            </xsl:element>    
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'MntDscto')}">
                                            <xsl:value-of select="mad:column[@name = 'montoDescuentoItem']/@value"/>
                                        </xsl:element>
                                        
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/SUBDSCTO-->
                        
                        <xsl:variable name="porcentajeRecargo" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'porcentajeRecargo']/@value"/>
                        <xsl:if test="$porcentajeRecargo != ''">
                            <xsl:element name="{concat($prefix,'RecargoPct')}">
                                <xsl:value-of select="$porcentajeRecargo"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="montoRecargo" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'montoRecargo']/@value"/>
                        <xsl:if test="$montoRecargo != ''">
                            <xsl:element name="{concat($prefix,'RecargoMonto')}">
                                <xsl:value-of select="$montoRecargo"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <!--SUBRECARGO-->
                        <xsl:variable name="tipoRecargoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseRecargoGrid']/mad:row/mad:column[@name = 'tipoRecargo']/@value"/>
                        <xsl:variable name="glosaRecargoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseRecargoGrid']/mad:row/mad:column[@name = 'glosaRecargo']/@value"/>
                        <xsl:variable name="porcientoRecargoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseRecargoGrid']/mad:row/mad:column[@name = 'porcientoRecargo']/@value"/>
                        <xsl:variable name="montoRecargoItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseRecargoGrid']/mad:row/mad:column[@name = 'montoRecargoItem']/@value"/>
                        <xsl:if test="$tipoRecargoTMP != '' or $glosaRecargoTMP != '' or $porcientoRecargoTMP != '' or $montoRecargoItemTMP != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseRecargoGrid']/mad:row">
                                <xsl:if test="position() &lt; 6">
                                    
                                    <xsl:element name="{concat($prefix,'SubRecargo')}">
                                        
                                        <xsl:variable name="tipoRecargo" select="mad:column[@name = 'tipoRecargo']/@value"/>
                                        <xsl:if test="$tipoRecargo != ''">
                                        <xsl:element name="{concat($prefix,'TipoRecargo')}">
                                            <xsl:value-of select="$tipoRecargo"/>
                                        </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:variable name="glosaRecargo" select="mad:column[@name = 'glosaRecargo']/@value"/>
                                        <xsl:if test="$glosaRecargo != ''">
                                        <xsl:element name="{concat($prefix,'GlosaRecargo')}">
                                            <xsl:value-of select="$glosaRecargo"/>
                                        </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:variable name="porcientoRecargo" select="mad:column[@name = 'porcientoRecargo']/@value"/>
                                        <xsl:if test="$porcientoRecargo != ''">
                                        <xsl:element name="{concat($prefix,'PctRecargo')}">
                                            <xsl:value-of select="$porcientoRecargo"/>
                                        </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'MntRecargo')}">
                                            <xsl:value-of select="mad:column[@name = 'montoRecargoItem']/@value"/>
                                        </xsl:element>
                                    </xsl:element>
                                    
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/SUBRECARGO-->
                        
                        <!--IMPUESTOSDET-->
                        <xsl:variable name="tipoImpuestoItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'impuestosTrasladadosAplicablesGrid']/mad:row/mad:column[@name = 'tipoImpuestoItem']/@value"/>
                        <xsl:variable name="montoImpuestoItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'impuestosTrasladadosAplicablesGrid']/mad:row/mad:column[@name = 'montoImpuestoItem']/@value"/>
                        <xsl:if test="tipoImpuestoItemTMP != '' or $montoImpuestoItemTMP != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'impuestosTrasladadosAplicablesGrid']/mad:row">
                                <xsl:if test="position() &lt; 31">
                                    <xsl:element name="{concat($prefix,'ImpuestosDet')}">
                                        
                                        <xsl:variable name="tipoImpuestoItem" select="mad:column[@name = 'tipoImpuestoItem']/@value"/>
                                        <xsl:if test="$tipoImpuestoItem != ''">
                                        <xsl:element name="{concat($prefix,'TipoImp')}">
                                            <xsl:value-of select="$tipoImpuestoItem"/>
                                        </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'TasaImp')}">
                                            <xsl:value-of select="mad:column[@name = 'tasaImpuestoItem']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:variable name="montoImpuestoItem" select="mad:column[@name = 'montoImpuestoItem']/@value"/>
                                        <xsl:if test="$montoImpuestoItem != ''">
                                            <xsl:element name="{concat($prefix,'MontoImp')}">
                                                <xsl:value-of select="$montoImpuestoItem"/>
                                            </xsl:element>
                                        </xsl:if>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/IMPUESTOSDET-->
                        
                        <!--RETENCIONESDET-->
                        <xsl:variable name="tipoRetencionItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'ImpuestosRetenidosAplicablesGrid']/mad:row/mad:column[@name = 'tipoRetencionItem']/@value"/>
                        <xsl:variable name="montoRetencionItemTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'ImpuestosRetenidosAplicablesGrid']/mad:row/mad:column[@name = 'montoRetencionItem']/@value"/>
                        <xsl:if test="tipoRetencionItemTMP != '' or $montoRetencionItemTMP != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'ImpuestosRetenidosAplicablesGrid']/mad:row">
                                <xsl:if test="position() &lt; 31">
                                    <xsl:element name="{concat($prefix,'RetencionesDet')}">
                                        
                                        <xsl:variable name="tipoRetencionItem" select="mad:column[@name = 'tipoRetencionItem']/@value"/>
                                        <xsl:element name="{concat($prefix,'TipoRet')}">
                                            <xsl:value-of select="$tipoRetencionItem"/>
                                        </xsl:element>
                                        
                                        <xsl:element name="{concat($prefix,'TasaRet')}">
                                            <xsl:value-of select="mad:column[@name = 'tasaRetencionItem']/@value"/>
                                        </xsl:element>
                                        
                                        <xsl:variable name="montoRetencionItem" select="mad:column[@name = 'montoRetencionItem']/@value"/>
                                        <xsl:if test="$montoRetencionItem != ''"></xsl:if>
                                        <xsl:element name="{concat($prefix,'MontoRet')}">
                                            <xsl:value-of select="$montoRetencionItem"/>
                                        </xsl:element>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/RETENCIONESDET-->
                        
                        
                        <xsl:variable name="montoBrutoLineaDetalle" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'montoBrutoLineaDetalle']/@value"/>
                        <xsl:if test="$montoBrutoLineaDetalle != ''">
                            <xsl:element name="{concat($prefix,'MontoBrutoItem')}">
                                <xsl:value-of select="$montoBrutoLineaDetalle"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="montoNetoLineaDetalle" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'montoNetoLineaDetalle']/@value"/>
                        <xsl:if test="$montoNetoLineaDetalle != ''">
                            <xsl:element name="{concat($prefix,'MontoNetoItem')}">
                                <xsl:value-of select="$montoNetoLineaDetalle"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="importeLlineaDetalle" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'importeLlineaDetalle']/@value"/>
                        <xsl:if test="$importeLlineaDetalle != ''">
                            <xsl:element name="{concat($prefix,'MontoTotalItem')}">
                                <xsl:value-of select="$importeLlineaDetalle"/>
                            </xsl:element>    
                        </xsl:if>
                        
                        <!--SUBMONTO-->
                        <xsl:variable name="tipoMontoDesglosadoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseMontos']/mad:row/mad:column[@name = 'tipoMontoDesglosado']/@value"/>
                        <xsl:variable name="valorMontoDesglosadoTMP" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseMontos']/mad:row/mad:column[@name = 'valorMontoDesglosado']/@value"/>
                        <xsl:if test="tipoMontoDesglosadoTMP != '' or $valorMontoDesglosadoTMP != ''">
                            <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'desgloseMontos']/mad:row">
                                <xsl:if test="position() &lt; 31">
                                    <xsl:element name="{concat($prefix,'SubMonto')}">
                                        
                                        <xsl:variable name="tipoMontoDesglosado" select="mad:column[@name = 'tipoMontoDesglosado']/@value"/>
                                        <xsl:if test="$tipoMontoDesglosado != ''">
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="$tipoMontoDesglosado"/>
                                            </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:variable name="valorMontoDesglosado" select="mad:column[@name = 'valorMontoDesglosado']/@value"></xsl:variable>
                                        <xsl:if test="$valorMontoDesglosado != ''">
                                        <xsl:element name="{concat($prefix,'Monto')}">
                                            <xsl:value-of select="$valorMontoDesglosado"/>
                                        </xsl:element>
                                        </xsl:if>
                                        
                                        <xsl:element name="{concat($prefix,'Porciento')}">
                                            <xsl:value-of select="mad:column[@name = 'valorPorcentajeDesglosado']/@value"/>
                                        </xsl:element>
                                    </xsl:element>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <!--/SUBMONTO-->
                        
                        <xsl:variable name="IdentificacionInmuebleRegistroPredial" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'identificacionInmuebleRegistroPredial']/@value"/>
                        <xsl:if test="$IdentificacionInmuebleRegistroPredial != ''">
                            <xsl:element name="{concat($prefix,'NroCtaPredial')}">
                                <xsl:value-of select="$IdentificacionInmuebleRegistroPredial"/>
                            </xsl:element>    
                        </xsl:if>
                        
                        
                        <xsl:variable name="tipoDocumentoReferenciado" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'tipoDocumentoReferenciado']/@value"/>
                        <xsl:if test="$tipoDocumentoReferenciado != ''">
                            <xsl:element name="{concat($prefix,'TpoDocRef')}">
                                <xsl:value-of select="$tipoDocumentoReferenciado"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="serieDocumentoReferenciado" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'serieDocumentoReferenciado']/@value"/>
                        <xsl:if test="$serieDocumentoReferenciado != ''">
                            <xsl:element name="{concat($prefix,'SerieRef')}">
                                <xsl:value-of select="$serieDocumentoReferenciado"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <xsl:variable name="folioDocumentoReferenciado" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'detalleGeneralGroup']/mad:holder/mad:field[@name = 'folioDocumentoReferenciado']/@value"/>
                        <xsl:if test="$folioDocumentoReferenciado != ''">
                            <xsl:element name="{concat($prefix,'FolioRef')}">
                                <xsl:value-of select="$folioDocumentoReferenciado"/>
                            </xsl:element>
                        </xsl:if>
                        
                        <!--ADUANAITEM-->
                        <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'camposIterablesDetalle']/mad:holder/mad:table[@name = 'aduanaItem']/mad:row">
                            <xsl:element name="{concat($prefix,'AduanaItem')}">
                                
                                <xsl:variable name="GLNAduanaItem" select="mad:column[@name = 'GLNAduanaItem']/@value"/>
                                <xsl:if test="$GLNAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'GLN')}">
                                        <xsl:value-of select="$GLNAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'NmbAduana')}">
                                    <xsl:value-of select="mad:column[@name = 'nombreAduanaItem']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="ubicacionAduanaItem" select="mad:column[@name = 'ubicacionAduanaItem']/@value"/>
                                <xsl:if test="$ubicacionAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'Ubicacion')}">
                                        <xsl:value-of select="$ubicacionAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroDocumentoAduaneroItem" select="mad:column[@name = 'numeroDocumentoAduaneroItem']/@value"/>
                                <xsl:if test="$numeroDocumentoAduaneroItem != ''">
                                    <xsl:element name="{concat($prefix,'NroDcto')}">
                                        <xsl:value-of select="$numeroDocumentoAduaneroItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaDocumentoAduaneroItem" select="mad:column[@name = 'fechaDocumentoAduaneroItem']/@value"/>
                                <xsl:if test="$fechaDocumentoAduaneroItem != ''">
                                    <xsl:element name="{concat($prefix,'FechaDcto')}">
                                        <xsl:value-of select="$fechaDocumentoAduaneroItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugarEmbarqueAduanaItem" select="mad:column[@name = 'lugarEmbarqueAduanaItem']/@value"/>
                                <xsl:if test="$lugarEmbarqueAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'LugarEmbarque')}">
                                        <xsl:value-of select="$lugarEmbarqueAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugarDesembarqueAduanaItem" select="mad:column[@name = 'lugarDesembarqueAduanaItem']/@value"/>
                                <xsl:if test="$lugarDesembarqueAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'LugarDesembarque')}">
                                        <xsl:value-of select="$lugarDesembarqueAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="medioTrasladoAduanaItem" select="mad:column[@name = 'medioTrasladoAduanaItem']/@value"/>
                                <xsl:if test="$medioTrasladoAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'MedioTraslado')}">
                                        <xsl:value-of select="$medioTrasladoAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="agenteAduanaItem" select="mad:column[@name = 'agenteAduanaItem']/@value"/>
                                <xsl:if test="$agenteAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'Agente')}">
                                        <xsl:value-of select="$agenteAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="representanteAduanaItem" select="mad:column[@name = 'representanteAduanaItem']/@value"/>
                                <xsl:if test="$representanteAduanaItem != ''">
                                    <xsl:element name="{concat($prefix,'Representante')}">
                                        <xsl:value-of select="$representanteAduanaItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="tipoDocAduanaItem" select="mad:column[@name = 'masDetallesAduanaItem']/mad:holder/mad:table[@name = 'docRefAduanaItemGrid']/mad:row/mad:column[@name = 'tipoDocAdudanaItem']/@value"/>
                                <xsl:variable name="numDocAduanaItem"  select="mad:column[@name = 'masDetallesAduanaItem']/mad:holder/mad:table[@name = 'docRefAduanaItemGrid']/mad:row/mad:column[@name = 'numDocAduanaItem']/@value"/>
                                <xsl:if test="$tipoDocAduanaItem != '' or $numDocAduanaItem != ''">
                                    <xsl:for-each select="mad:column[@name = 'masDetallesAduanaItem']/mad:holder/mad:table[@name = 'docRefAduanaItemGrid']/mad:row">
                                        <xsl:if test="position() &lt; 11">
                                            <xsl:element name="{concat($prefix,'DetDocRef')}">
                                                
                                                <xsl:element name="{concat($prefix,'TipoDoc')}">
                                                    <xsl:value-of select="mad:column[@name = 'tipoDocAdudanaItem']/@value"/>
                                                </xsl:element>
                                                
                                                <xsl:element name="{concat($prefix,'NumDoc')}">
                                                    <xsl:value-of select="mad:column[@name = 'numDocAduanaItem']/@value"/>
                                                </xsl:element>
                                                
                                                <xsl:variable name="fechaDocAduanaItem" select="mad:column[@name = 'fechaDocAduanaItem']/@value"/>
                                                <xsl:if test="$fechaDocAduanaItem != ''">
                                                    <xsl:element name="{concat($prefix,'FechaDoc')}">
                                                        <xsl:value-of select="mad:column[@name = 'fechaDocAduanaItem']/@value"/>
                                                    </xsl:element>
                                                </xsl:if>
                                                
                                            </xsl:element>
                                        </xsl:if>
                                    </xsl:for-each>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:for-each>
                        <!--ADUANAITEM-->
                        
                        <!--PolizaItem-->
                        <xsl:variable name="tipoPolizaItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'tipoPolizaItem']/@value"/>
                        <xsl:variable name="numeroPolizaItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'numeroPolizaItem']/@value"/>
                        <xsl:if test="$tipoPolizaItem != '' or $numeroPolizaItem != ''">
                            <xsl:element name="{concat($prefix,'PolizaItem')}">
                                
                                <xsl:element name="{concat($prefix,'Tipo')}">
                                    <xsl:value-of select="$tipoPolizaItem"/>
                                </xsl:element>
                                
                                <xsl:element name="{concat($prefix,'Numero')}">
                                    <xsl:value-of select="$numeroPolizaItem"/>
                                </xsl:element>
                                
                                <xsl:variable name="incisoPolizaFlotillas" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'incisoPolizaItemFlotillas']/@value"/>
                                <xsl:if test="$incisoPolizaFlotillas != ''">
                                    <xsl:element name="{concat($prefix,'INC')}">
                                        <xsl:value-of select="$incisoPolizaFlotillas"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroSerieVehiculoAsociadoInciso" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'numeroSerieVehiculoAsociadoIncisoItem']/@value"/>
                                <xsl:if test="$numeroSerieVehiculoAsociadoInciso != ''">
                                    <xsl:element name="{concat($prefix,'IncNroSerie')}">
                                        <xsl:value-of select="$numeroSerieVehiculoAsociadoInciso"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="tipoClienteServicio" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'tipoClienteServicioItem']/@value"/>
                                <xsl:if test="$tipoClienteServicio != ''">
                                    <xsl:element name="{concat($prefix,'TpoCliente')}">
                                        <xsl:value-of select="$tipoClienteServicio"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroReporte" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'numeroReporteItem']/@value"/>
                                <xsl:if test="$numeroReporte != ''">
                                    <xsl:element name="{concat($prefix,'NroReporte')}">
                                        <xsl:value-of select="$numeroReporte"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroSiniestro" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'numeroSiniestroItem']/@value"/>
                                <xsl:if test="$numeroSiniestro != ''">
                                    <xsl:element name="{concat($prefix,'NroSint')}">
                                        <xsl:value-of select="$numeroSiniestro"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="numeroExpediente" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'numeroExpedienteItem']/@value"/>
                                <xsl:if test="$numeroExpediente != ''">
                                    <xsl:element name="{concat($prefix,'NroExp')}">
                                        <xsl:value-of select="$numeroExpediente"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreContratantePoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'nombreContratantePolizaItem']/@value"/>
                                <xsl:if test="$nombreContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbCont')}">
                                        <xsl:value-of select="$nombreContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoContratantePoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'codigoContratantePolizaItem']/@value"/>
                                <xsl:if test="$codigoContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgCont')}">
                                        <xsl:value-of select="$codigoContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionContratantePoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'direccionContratantePolizaItem']/@value"/>
                                <xsl:if test="$direccionContratantePoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionCont')}">
                                        <xsl:value-of select="$direccionContratantePoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreAseguradoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'nombreAseguradoPolizaItem']/@value"/>
                                <xsl:if test="$nombreAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbAseg')}">
                                        <xsl:value-of select="$nombreAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoAseguradoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'codigoAseguradoPolizaItem']/@value"/>
                                <xsl:if test="$codigoAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgAseg')}">
                                        <xsl:value-of select="$codigoAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionAseguradoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'direccionAseguradoPolizaItem']/@value"/>
                                <xsl:if test="$direccionAseguradoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionAseg')}">
                                        <xsl:value-of select="$direccionAseguradoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreAfectadoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'nombreAfectadoPolizaItem']/@value"/>
                                <xsl:if test="$nombreAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'NmbAfect')}">
                                        <xsl:value-of select="$nombreAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="codigoAfectadoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'codigoAfectadoPolizaItem']/@value"/>
                                <xsl:if test="$codigoAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'CdgAfect')}">
                                        <xsl:value-of select="$codigoAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="direccionAfectadoPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'direccionAfectadoPolizaItem']/@value"/>
                                <xsl:if test="$direccionAfectadoPoliza != ''">
                                    <xsl:element name="{concat($prefix,'DireccionAfect')}">
                                        <xsl:value-of select="$direccionAfectadoPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraInicioVigenciaPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'fechaHoraInicioVigenciaPolizaItem']/@value"/>
                                <xsl:if test="$fechaHoraInicioVigenciaPoliza != ''">
                                    <xsl:element name="{concat($prefix,'VigDesde')}">
                                        <xsl:value-of select="$fechaHoraInicioVigenciaPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraTerminoVigenciaPoliza" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'polizaItemGroup']/mad:holder/mad:field[@name = 'fechaHoraTerminoVigenciaPolizaItem']/@value"/>
                                <xsl:if test="$fechaHoraTerminoVigenciaPoliza != ''">
                                    <xsl:element name="{concat($prefix,'VigHasta')}">
                                        <xsl:value-of select="$fechaHoraTerminoVigenciaPoliza"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--/POLIZAITEM-->
                        
                        <!--SERVICIO-->
                        <xsl:variable name="tipoServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'tipoServicioItem']/@value"/>
                        <xsl:variable name="numeroServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'numeroServicioItem']/@value"/>
                        <xsl:if test="$tipoServicioItem != '' or numeroServicioItem != ''">
                            <xsl:element name="{concat($prefix,'ServicioItem')}">
                                
                                <xsl:element name="{concat($prefix,'Tipo')}">
                                    <xsl:value-of select="$tipoServicioItem"/>
                                </xsl:element>
                                
                                
                                <xsl:element name="{concat($prefix,'NumeroServicio')}">
                                    <xsl:value-of select="$numeroServicioItem"/>
                                </xsl:element>
                                
                                <xsl:variable name="numeroExpedienteServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'numeroExpedienteServicioItem']/@value"/>
                                <xsl:if test="$numeroExpedienteServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'NroExp')}">
                                        <xsl:value-of select="$numeroExpedienteServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="mandanteServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'mandanteServicioItem']/@value"/>
                                <xsl:if test="$mandanteServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Mandante')}">
                                        <xsl:value-of select="$mandanteServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="ejecutorServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'ejecutorServicioItem']/@value"/>
                                <xsl:if test="$ejecutorServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Ejecutor')}">
                                        <xsl:value-of select="$ejecutorServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="frecuenciaServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'frecuenciaServicioItem']/@value"/>
                                <xsl:if test="$frecuenciaServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Frecuencia')}">
                                        <xsl:value-of select="$frecuenciaServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="duracionUnidadesTiempoServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'duracionUnidadesTiempoServicioItem']/@value"/>
                                <xsl:if test="$duracionUnidadesTiempoServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Duracion')}">
                                        <xsl:value-of select="$duracionUnidadesTiempoServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugaDondeOriginaServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'lugaDondeOriginaServicioItem']/@value"/>
                                <xsl:if test="$lugaDondeOriginaServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Origen')}">
                                        <xsl:value-of select="$lugaDondeOriginaServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="lugarDestinoServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'lugarDestinoServicioItem']/@value"/>
                                <xsl:if test="$lugarDestinoServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'Destino')}">
                                        <xsl:value-of select="$lugarDestinoServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraInicioServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'fechaHoraInicioServicioItem']/@value"/>
                                <xsl:if test="$fechaHoraInicioServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'PeriodoDesde')}">
                                        <xsl:value-of select="$fechaHoraInicioServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="fechaHoraFinServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'fechaHoraFinServicioItem']/@value"/>
                                <xsl:if test="$fechaHoraFinServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'PeriodoHasta')}">
                                        <xsl:value-of select="$fechaHoraFinServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="razonOtorgaServicioItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'servicioItemGroup']/mad:holder/mad:field[@name = 'razonOtorgaServicioItem']/@value"/>
                                <xsl:if test="$razonOtorgaServicioItem != ''">
                                    <xsl:element name="{concat($prefix,'RazonServ')}">
                                        <xsl:value-of select="$razonOtorgaServicioItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--/SERVICIO-->
                        
                        <!--VEHICULO-->
                        <xsl:variable name="tipoVehiculoItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'tipoVehiculoItem']/@value"/>
                        <xsl:variable name="marcaItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'marcaItem']/@value"/>
                        <xsl:variable name="modeloItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'modeloItem']/@value"/>
                        <xsl:variable name="añoItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'añoItem']/@value"/>
                        <xsl:variable name="colorItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'colorItem']/@value"/>
                        <xsl:variable name="numeroSerieItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'numeroSerieItem']/@value"/>
                        <xsl:variable name="placaVehiculoItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'placaVehiculoItem']/@value"/>
                        
                        <xsl:if test="
                            $tipoVehiculoItem != '' or 
                            $marcaItem != '' or 
                            $modeloItem != '' or 
                            $añoItem != '' or 
                            $colorItem != '' or
                            $numeroSerieItem != '' or
                            $placaVehiculoItem != ''"></xsl:if>
                        <xsl:element name="{concat($prefix,'VehiculoItem')}">
                            
                            <xsl:element name="{concat($prefix,'Tipo')}">
                                <xsl:value-of select="$tipoVehiculoItem"/>
                            </xsl:element>
                            
                            <xsl:element name="{concat($prefix,'Marca')}">
                                <xsl:value-of select="$marcaItem"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Modelo')}">
                                <xsl:value-of select="$modeloItem"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Ano')}">
                                <xsl:value-of select="$añoItem"/>
                            </xsl:element>
                            
                            
                            <xsl:element name="{concat($prefix,'Color')}">
                                <xsl:value-of select="$colorItem"/>
                            </xsl:element>
                            
                            <xsl:variable name="numeroChasisItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'numeroChasisItem']/@value"/>
                            <xsl:if test="$numeroChasisItem != ''">
                                <xsl:element name="{concat($prefix,'NroChasis')}">
                                    <xsl:value-of select="$numeroChasisItem"/>
                                </xsl:element>
                            </xsl:if>
                            
                            
                            <xsl:element name="{concat($prefix,'NroSerie')}">
                                <xsl:value-of select="$numeroSerieItem"/>
                            </xsl:element>
                            
                            <xsl:variable name="numeroMotorItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'vehiculoItemGroup']/mad:holder/mad:field[@name = 'numeroMotorItem']/@value"/>
                            <xsl:if test="$numeroMotorItem != ''">
                                <xsl:element name="{concat($prefix,'NroMotor')}">
                                    <xsl:value-of select="$numeroMotorItem"/>
                                </xsl:element>
                            </xsl:if>
                            
                            <xsl:element name="{concat($prefix,'Placa')}">
                                <xsl:value-of select="$placaVehiculoItem"/>
                            </xsl:element>
                            
                        </xsl:element>
                        <!--/VEHICULO-->
                        
                        <!--LOCAL-->
                        <xsl:variable name="tipoLocalItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'localItemGroup']/mad:holder/mad:field[@name = 'tipoLocalItem']/@value"/>
                        <xsl:if test="$tipoLocalItem != ''">
                            <xsl:element name="{concat($prefix,'Local')}">
                                
                                <xsl:element name="{concat($prefix,'TipoLoc')}">
                                    <xsl:value-of select="$tipoLocalItem"/>
                                </xsl:element>
                                
                                <xsl:variable name="codigoLocalItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'localItemGroup']/mad:holder/mad:field[@name = 'codigoLocalItem']/@value"/>
                                <xsl:if test="$codigoLocalItem != ''">
                                    <xsl:element name="{concat($prefix,'CodigoLoc')}">
                                        <xsl:value-of select="$codigoLocalItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="nombreLocalItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'localItemGroup']/mad:holder/mad:field[@name = 'nombreLocalItem']/@value"/>
                                <xsl:if test="$nombreLocalItem != ''">
                                    <xsl:element name="{concat($prefix,'NombreLoc')}">
                                        <xsl:value-of select="$nombreLocalItem"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="tipoSeccionItem" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'localItemGroup']/mad:holder/mad:table[@name = 'seccionLocalItemGrid']/mad:row/mad:column[@name = 'tipoSeccionItem']/@value"/>
                                <xsl:if test="$tipoSeccionItem != ''">
                                    <xsl:for-each select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'localItemGroup']/mad:holder/mad:table[@name = 'seccionLocalItemGrid']/mad:row">
                                        <xsl:if test="position() &lt; 6">
                                            <xsl:element name="{concat($prefix,'SeccionLoc')}">
                                                
                                                <xsl:element name="{concat($prefix,'Tipo')}">
                                                    <xsl:value-of select="mad:column[@name = 'tipoSeccionItem']/@value"/>
                                                </xsl:element>
                                                
                                                <xsl:variable name="calificadorSeccionItem" select="mad:column[@name = 'calificadorSeccionItem']/@value"/>
                                                <xsl:if test="$calificadorSeccionItem != ''">
                                                    <xsl:element name="{concat($prefix,'Calificador')}">
                                                        <xsl:value-of select="mad:column[@name = 'calificadorSeccionItem']/@value"/>
                                                    </xsl:element>
                                                </xsl:if>
                                                
                                                <xsl:variable name="numeroReferenciadoSeccionItem" select="mad:column[@name = 'numeroReferenciadoSeccionItem']/@value"/>
                                                <xsl:if test="$numeroReferenciadoSeccionItem != ''">
                                                    <xsl:element name="{concat($prefix,'NroSec')}">
                                                        <xsl:value-of select="mad:column[@name = 'numeroReferenciadoSeccionItem']/@value"/>
                                                    </xsl:element>
                                                </xsl:if>
                                                
                                            </xsl:element>
                                        </xsl:if>
                                    </xsl:for-each>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:if>
                        <!--/LOCAL-->
                        
                        <!--AREAITEM-->
                        <xsl:variable name="identificacionArea" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'areaAsociadaEmisiónRecepciónDocumentoGroup']/mad:holder/mad:field[@name = 'identificacionArea']/@value"/>
                        <xsl:if test="$identificacionArea != ''">
                        <xsl:element name="{concat($prefix,'AreaItem')}">
                            
                            <xsl:element name="{concat($prefix,'IdArea')}">
                                <xsl:value-of select="$identificacionArea"/>
                            </xsl:element>
                            
                            <xsl:variable name="identificacionTipoRevision" select="mad:column[@name = 'masDetalles']/mad:holder/mad:group[@name = 'areaAsociadaEmisiónRecepciónDocumentoGroup']/mad:holder/mad:field[@name = 'identificacionTipoRevision']/@value"/>    
                            <xsl:element name="{concat($prefix,'IdRevision')}">
                                <xsl:value-of select="$identificacionTipoRevision"/>    
                            </xsl:element>
                        </xsl:element>
                        </xsl:if>
                        <!--/AREAITEM-->
                        
                    </xsl:element>
                    </xsl:for-each>
                    <!--/DETALLE-->
                    
                    <!--DSCRCGGLOBAL-->
                    <xsl:variable name="tipoMovimientoTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'tipoMovimiento']/@value"/>
                    <xsl:variable name="codigoDescuentoRecargoTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'codigoDescuentoRecargo']/@value"/>
                    <xsl:variable name="descripcionDescuentoRecargoTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'descripcionDescuentoRecargo']/@value"/>
                    <xsl:variable name="unidadExpresaValorTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'unidadExpresaValor']/@value"/>
                    <xsl:variable name="valorDescuentoRecargoTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'valorDescuentoRecargo']/@value"/>
                    <xsl:variable name="indicaDRNoAfecto_NoFacturableTMP" select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row/mad:column[@name = 'indicaDRNoAfecto_NoFacturable']/@value"/>
                    <xsl:if test="
                        $tipoMovimientoTMP != '' or
                        $codigoDescuentoRecargoTMP != '' or
                        $descripcionDescuentoRecargoTMP != '' or
                        $unidadExpresaValorTMP != '' or
                        $valorDescuentoRecargoTMP != '' or
                        $indicaDRNoAfecto_NoFacturableTMP != ''">
                        
                        <xsl:for-each select="mad:holder/mad:table[@name = 'descuentosRecargosGlobalesGrid']/mad:row">
                            <xsl:if test="position() &lt; 100">
                                <xsl:element name="{concat($prefix,'DscRcgGlobal')}">
                                    
                                    <xsl:element name="{concat($prefix,'NroLinDR')}">
                                        <xsl:value-of select="position()"/>
                                    </xsl:element>
                                    
                                    <xsl:element name="{concat($prefix,'TpoMov')}">
                                        <xsl:value-of select="mad:column[@name = 'tipoMovimiento']/@value"/>    
                                    </xsl:element>
                                    
                                    <xsl:variable name="codigoDescuentoRecargo" select="mad:column[@name = 'codigoDescuentoRecargo']/@value"/>
                                    <xsl:if test="$codigoDescuentoRecargo != ''">
                                        <xsl:element name="{concat($prefix,'CodigoDR')}">
                                            <xsl:value-of select="$codigoDescuentoRecargo"/>
                                        </xsl:element>
                                    </xsl:if>
                                    
                                    <xsl:variable name="descripcionDescuentoRecargo" select="mad:column[@name = 'descripcionDescuentoRecargo']/@value"/>
                                    <xsl:if test="$descripcionDescuentoRecargo != ''">
                                        <xsl:element name="{concat($prefix,'GlosaDR')}">
                                            <xsl:value-of select="$descripcionDescuentoRecargo"/>
                                        </xsl:element>
                                    </xsl:if>
                                    
                                    <xsl:element name="{concat($prefix,'TpoValor')}">
                                        <xsl:value-of select="mad:column[@name = 'unidadExpresaValor']/@value"/>
                                    </xsl:element>
                                    
                                    <xsl:element name="{concat($prefix,'ValorDR')}">
                                        <xsl:value-of select="mad:column[@name = 'valorDescuentoRecargo']/@value"/>
                                    </xsl:element>
                                    
                                    <xsl:variable name="indicaDRNoAfecto_NoFacturable" select="mad:column[@name = 'indicaDRNoAfecto_NoFacturable']/@value"/>
                                    <xsl:if test="$indicaDRNoAfecto_NoFacturable != ''">
                                        <xsl:element name="{concat($prefix,'IndExeDR')}">
                                            <xsl:value-of select="$indicaDRNoAfecto_NoFacturable"/>
                                        </xsl:element>
                                    </xsl:if>
                                    
                                </xsl:element>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:if>
                    <!--/DSCRCGGLOBAL-->
                    
                    <!--REFERENCIA-->
                    <xsl:variable name="tipoDocumentoTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'tipoDocumento']/@value"/>
                    <xsl:variable name="nroSerieDocumentoTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'NroSerieDocumento']/@value"/>
                    <xsl:variable name="folioDocumentoTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'folioDocumento']/@value"/>
                    <xsl:variable name="fechaReferenciaTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'fechaReferencia']/@value"/>
                    <xsl:variable name="tipoUsoReferenciaTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'tipoUsoReferencia']/@value"/>
                    <xsl:variable name="razonExplicitaReferenciaDocumentoTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'razonExplicitaReferenciaDocumento']/@value"/>
                    <xsl:variable name="subCodificacionDocumentosReferenciaGridTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'subCodificacionDocumentosReferenciaGrid']/@value"/>
                    
                    <xsl:variable name="desgloseValoresDocumentoReferenciaGridTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'desgloseValoresDocumentoReferenciaGrid']/@value"/>
                    <xsl:variable name="IDProveedorReferenciaTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'IDProveedorReferencia']/@value"/>
                    <xsl:variable name="nombreProveedorReferenciaTMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'nombreProveedorReferencia']/@value"/>
                    <xsl:variable name="personalizado1TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado1']/@value"/>
                    <xsl:variable name="personalizado2TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado2']/@value"/>
                    <xsl:variable name="personalizado3TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado3']/@value"/>
                    <xsl:variable name="personalizado4TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado4']/@value"/>
                    <xsl:variable name="personalizado5TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado5']/@value"/>
                    <xsl:variable name="personalizado6TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado6']/@value"/>
                    <xsl:variable name="personalizado7TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado7']/@value"/>
                    <xsl:variable name="personalizado8TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado8']/@value"/>
                    <xsl:variable name="personalizado9TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado9']/@value"/>
                    <xsl:variable name="personalizado10TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado10']/@value"/>
                    <xsl:variable name="personalizado11TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado11']/@value"/>
                    <xsl:variable name="personalizado12TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado12']/@value"/>
                    <xsl:variable name="personalizado13TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado13']/@value"/>
                    <xsl:variable name="personalizado14TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado14']/@value"/>
                    <xsl:variable name="personalizado15TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado15']/@value"/>
                    <xsl:variable name="personalizado16TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado16']/@value"/>
                    <xsl:variable name="personalizado17TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado17']/@value"/>
                    <xsl:variable name="personalizado18TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado18']/@value"/>
                    <xsl:variable name="personalizado19TMP" select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row/mad:column[@name = 'personalizado19']/@value"/>
                    <xsl:if test="
                        $tipoDocumentoTMP != '' or
                        $nroSerieDocumentoTMP != '' or
                        $folioDocumentoTMP != '' or
                        $fechaReferenciaTMP != '' or
                        $tipoUsoReferenciaTMP != '' or
                        $razonExplicitaReferenciaDocumentoTMP != '' or
                        $subCodificacionDocumentosReferenciaGridTMP != '' or
                        $desgloseValoresDocumentoReferenciaGridTMP != '' or
                        $IDProveedorReferenciaTMP != '' or
                        $nombreProveedorReferenciaTMP != '' or
                        $personalizado1TMP != '' or
                        $personalizado2TMP != '' or
                        $personalizado3TMP != '' or
                        $personalizado4TMP != '' or
                        $personalizado5TMP != '' or
                        $personalizado6TMP != '' or
                        $personalizado7TMP != '' or
                        $personalizado8TMP != '' or
                        $personalizado9TMP != '' or
                        $personalizado10TMP != '' or
                        $personalizado11TMP != '' or
                        $personalizado12TMP != '' or
                        $personalizado13TMP != '' or
                        $personalizado14TMP != '' or
                        $personalizado15TMP != '' or
                        $personalizado16TMP != '' or
                        $personalizado17TMP != '' or
                        $personalizado18TMP != '' or
                        $personalizado19TMP != ''">
                        <xsl:for-each select="mad:holder/mad:table[@name = 'referenciaGrid']/mad:row">
                            <xsl:element name="{concat($prefix,'Referencia')}">
                                
                                <xsl:element name="{concat($prefix,'NroLinRef')}">
                                    <xsl:value-of select="position()"/>
                                </xsl:element>
                                <xsl:element name="{concat($prefix,'TpoDocRef')}">
                                    <xsl:value-of select="mad:column[@name = 'tipoDocumento']/@value"/>
                                </xsl:element>

                                <xsl:variable name="nroSerieDocumento" select="mad:column[@name = 'nroSerieDocumento']/@value"/>
                                <xsl:if test="$nroSerieDocumento != ''">
                                    <xsl:element name="{concat($prefix,'SerieRef')}">
                                        <xsl:value-of select="mad:column[@name = 'nroSerieDocumento']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:element name="{concat($prefix,'FolioRef')}">
                                    <xsl:value-of select="mad:column[@name = 'folioDocumento']/@value"/>
                                </xsl:element>
                                
                                <xsl:variable name="fechaReferencia" select="mad:column[@name = 'fechaReferencia']/@value"/>
                                <xsl:if test="$fechaReferencia != ''">
                                    <xsl:element name="{concat($prefix,'FechaRef')}">
                                        <xsl:value-of select="mad:column[@name = 'fechaReferencia']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="tipoUsoReferencia" select="mad:column[@name = 'tipoUsoReferencia']/@value"/>
                                <xsl:if test="$tipoUsoReferencia != ''">
                                    <xsl:element name="{concat($prefix,'CodRef')}">
                                        <xsl:value-of select="mad:column[@name = 'tipoUsoReferencia']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <xsl:variable name="razonExplicitaReferenciaDocumento" select="mad:column[@name = 'razonExplicitaReferenciaDocumento']/@value"/>
                                <xsl:if test="$razonExplicitaReferenciaDocumento != ''">
                                    <xsl:element name="{concat($prefix,'RazonRef')}">
                                        <xsl:value-of select="mad:column[@name = 'razonExplicitaReferenciaDocumento']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                                <!--SUBCODREF-->
                                <xsl:variable name="tipoDocumentoSucodificacion" select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'subCodificacionDocumentosReferenciaGrid']/mad:row/mad:column[@name = 'tipoDocumentoSucodificacion']/@value"/>
                                <xsl:variable name="folioDocumentoSubcodificado" select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'subCodificacionDocumentosReferenciaGrid']/mad:row/mad:column[@name = 'folioDocumentoSubcodificado']/@value"/>
                                <xsl:if test="$tipoDocumentoSucodificacion != '' or $folioDocumentoSubcodificado != ''">
                                    <xsl:for-each select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'subCodificacionDocumentosReferenciaGrid']/mad:row">
                                        <xsl:element name="{concat($prefix,'SubCodRef')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoDocumentoSucodificacion']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:element name="{concat($prefix,'Folio')}">
                                                <xsl:value-of select="mad:column[@name = 'folioDocumentoSubcodificado']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="fechaDocumentoSubcodificado" select="mad:column[@name = 'fechaDocumentoSubcodificado']/@value"/>
                                            <xsl:if test="$fechaDocumentoSubcodificado != ''">
                                                <xsl:element name="{concat($prefix,'Fecha')}">
                                                    <xsl:value-of select="$fechaDocumentoSubcodificado"/>
                                                </xsl:element>
                                            </xsl:if>
                                        </xsl:element>
                                    </xsl:for-each>
                                </xsl:if>
                                <!--/SUBCODREF-->
                                
                                <!--MONTOSREF-->
                                <xsl:variable name="tipoValorReferencia" select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'desgloseValoresDocumentoReferenciaGrid']/mad:row/mad:column[@name = 'tipoValorReferencia']/@value"/>
                                <xsl:variable name="porcientoValorReferencia" select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'desgloseValoresDocumentoReferenciaGrid']/mad:row/mad:column[@name = 'porcientoValorReferencia']/@value"/>
                                <xsl:if test="$tipoValorReferencia != '' or $porcientoValorReferencia != ''">
                                    <xsl:for-each select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'desgloseValoresDocumentoReferenciaGrid']/mad:row">
                                        <xsl:element name="{concat($prefix,'MontosRef')}">
                                            
                                            <xsl:element name="{concat($prefix,'Tipo')}">
                                                <xsl:value-of select="mad:column[@name = 'tipoValorReferencia']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:element name="{concat($prefix,'Porcentaje')}">
                                                <xsl:value-of select="mad:column[@name = 'porcientoValorReferencia']/@value"/>
                                            </xsl:element>
                                            
                                            <xsl:variable name="montoValorReferencia" select="mad:column[@name = 'montoValorReferencia']/@value"/>
                                            <xsl:if test="$montoValorReferencia != ''">
                                                <xsl:element name="{concat($prefix,'Monto')}">
                                                    <xsl:value-of select="$montoValorReferencia"/>
                                                </xsl:element>
                                            </xsl:if>
                                        </xsl:element>
                                    </xsl:for-each>
                                </xsl:if>
                                <!--MONTOSREF-->
                                
                                <!--PROVREF-->
                                <xsl:if test="$IDProveedorReferenciaTMP != '' or $nombreProveedorReferenciaTMP != ''">
                                    <!--<xsl:for-each select="mad:column[@name = 'doumentosReferencia']/mad:holder/mad:table[@name = 'proveedorAsociadoDocumentoReferencia']/mad:row">-->
                                        <xsl:element name="{concat($prefix,'ProvRef')}">
                                            
                                            <!--<xsl:variable name="IDProveedorReferencia" select="mad:column[@name = 'IDProveedorReferencia']/@value"/>-->
                                            <xsl:if test="$IDProveedorReferenciaTMP != ''">
                                                <xsl:element name="{concat($prefix,'ID')}">
                                                    <xsl:value-of select="$IDProveedorReferenciaTMP"/>
                                                </xsl:element>
                                            </xsl:if>
                                            
                                            <!--<xsl:variable name="nombreProveedorReferencia" select="mad:column[@name = 'nombreProveedorReferencia']/@value"/>-->
                                            <xsl:if test="$nombreProveedorReferenciaTMP != ''">
                                                <xsl:element name="{concat($prefix,'Nombre')}">
                                                    <xsl:value-of select="$nombreProveedorReferenciaTMP"/>
                                                </xsl:element>
                                            </xsl:if>
                                        </xsl:element>
                                    <!--</xsl:for-each>-->
                                </xsl:if>
                                <!--/PROVREF-->
                                
                                <xsl:variable name="personalizado1" select="mad:column[@name = 'personalizado1']/@value"/>
                                <xsl:if test="$personalizado1 != ''">
                                    <xsl:element name="{concat($prefix,'ECB01')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado1']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado2" select="mad:column[@name = 'personalizado2']/@value"/>
                                <xsl:if test="$personalizado2 != ''">
                                    <xsl:element name="{concat($prefix,'ECB02')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado2']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado3" select="mad:column[@name = 'personalizado3']/@value"/>
                                <xsl:if test="$personalizado3 != ''">
                                    <xsl:element name="{concat($prefix,'ECB03')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado3']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado4" select="mad:column[@name = 'personalizado4']/@value"/>
                                <xsl:if test="$personalizado3 != ''">
                                    <xsl:element name="{concat($prefix,'ECB04')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado4']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado5" select="mad:column[@name = 'personalizado5']/@value"/>
                                <xsl:if test="$personalizado5 != ''">
                                    <xsl:element name="{concat($prefix,'ECB05')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado5']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado6" select="mad:column[@name = 'personalizado6']/@value"/>
                                <xsl:if test="$personalizado6 != ''">
                                    <xsl:element name="{concat($prefix,'ECB06')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado6']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado7" select="mad:column[@name = 'personalizado7']/@value"/>
                                <xsl:if test="$personalizado7 != ''">
                                    <xsl:element name="{concat($prefix,'ECB07')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado7']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado8" select="mad:column[@name = 'personalizado8']/@value"/>
                                <xsl:if test="$personalizado8 != ''">
                                    <xsl:element name="{concat($prefix,'ECB08')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado8']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado9" select="mad:column[@name = 'personalizado9']/@value"/>
                                <xsl:if test="$personalizado9 != ''">
                                    <xsl:element name="{concat($prefix,'ECB09')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado9']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado10" select="mad:column[@name = 'personalizado10']/@value"/>
                                <xsl:if test="$personalizado10 != ''">
                                    <xsl:element name="{concat($prefix,'ECB10')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado10']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado11" select="mad:column[@name = 'personalizado11']/@value"/>
                                <xsl:if test="$personalizado11 != ''">
                                    <xsl:element name="{concat($prefix,'ECB11')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado11']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado12" select="mad:column[@name = 'personalizado12']/@value"/>
                                <xsl:if test="$personalizado12 != ''">
                                    <xsl:element name="{concat($prefix,'ECB12')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado13']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado13" select="mad:column[@name = 'personalizado13']/@value"/>
                                <xsl:if test="$personalizado13 != ''">
                                    <xsl:element name="{concat($prefix,'ECB13')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado13']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado14" select="mad:column[@name = 'personalizado14']/@value"/>
                                <xsl:if test="$personalizado14 != ''">
                                    <xsl:element name="{concat($prefix,'ECB14')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado14']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado15" select="mad:column[@name = 'personalizado15']/@value"/>
                                <xsl:if test="$personalizado15 != ''">
                                    <xsl:element name="{concat($prefix,'ECB15')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado15']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado16" select="mad:column[@name = 'personalizado16']/@value"/>
                                <xsl:if test="$personalizado16 != ''">
                                    <xsl:element name="{concat($prefix,'ECB16')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado16']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado17" select="mad:column[@name = 'personalizado17']/@value"/>
                                <xsl:if test="$personalizado17 != ''">
                                    <xsl:element name="{concat($prefix,'ECB17')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado7']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado18" select="mad:column[@name = 'personalizado18']/@value"/>
                                <xsl:if test="$personalizado18 != ''">
                                    <xsl:element name="{concat($prefix,'ECB18')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado18']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado19" select="mad:column[@name = 'personalizado19']/@value"/>
                                <xsl:if test="$personalizado19 != ''">
                                    <xsl:element name="{concat($prefix,'ECB19')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado19']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                <xsl:variable name="personalizado20" select="mad:column[@name = 'personalizado20']/@value"/>
                                <xsl:if test="$personalizado20 != ''">
                                    <xsl:element name="{concat($prefix,'ECB20')}">
                                        <xsl:value-of select="mad:column[@name = 'personalizado20']/@value"/>
                                    </xsl:element>
                                </xsl:if>
                                
                            </xsl:element>
                        </xsl:for-each>
                    </xsl:if>
                    <!--/REFERENCIA-->
                    
                    <!--TIMESTAMP-->
                    <xsl:element name="{concat($prefix,'TimeStamp')}">
                        <xsl:value-of select="mad:holder/mad:group[@name = 'encabezadoGroup']/mad:holder/mad:field[@name = 'fechaEmision']/@value"/>
                    </xsl:element>
                    <!--/TIMESTAMP-->
                    
                </xsl:element>
                <!-- DOCUMENTO -->
                
                <!--PERSONALIZADOS-->
                <xsl:variable name="campoString" select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoAlfanumericoGrid']/mad:row/mad:column[@name = 'campoString']/@value"/>
                <xsl:variable name="campoNumerico" select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoNumericoGrid']/mad:row/mad:column[@name = 'campoNumerico']/@value"/>
                <xsl:variable name="campoFecha" select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoTipoFechaGrid']/mad:row/mad:column[@name = 'campoFecha']/@value"/>
                <xsl:element name="{concat($prefix,'Personalizados')}">
                    
                    <!--CAMPOSTRING-->
                    <xsl:if test="$campoString != ''">
                        <xsl:for-each select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoAlfanumericoGrid']/mad:row">
                            <xsl:element name="{concat($prefix,'campoString')}">
                                
                                <xsl:variable name="nameCampoString" select="mad:column[@name = 'nombreCampoString']/@value"/>
                                <xsl:if test="$nameCampoString != ''">
                                    <xsl:attribute name="name">
                                        <xsl:value-of select="$nameCampoString"/>
                                    </xsl:attribute>
                                </xsl:if>
                                <xsl:value-of select="mad:column[@name = 'campoString']/@value"/>
                            </xsl:element>
                        </xsl:for-each>
                    </xsl:if>
                    <!--/CAMPOSTRING-->
                    
                    <!--CAMPONUMERO-->
                    <xsl:if test="$campoNumerico != ''">
                        <xsl:for-each select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoNumericoGrid']/mad:row">
                            <xsl:element name="{concat($prefix,'campoNumero')}">
                                
                                <xsl:variable name="nameCampoNumerico" select="mad:column[@name = 'nombreCampoNumerico']/@value"/>
                                <xsl:if test="$nameCampoNumerico != ''">
                                    <xsl:attribute name="name">
                                        <xsl:value-of select="$nameCampoNumerico"/>
                                    </xsl:attribute>
                                </xsl:if>
                                <xsl:value-of select="mad:column[@name = 'campoNumerico']/@value"/>
                            </xsl:element>
                        </xsl:for-each>
                    </xsl:if>
                    <!--/CAMPONUMERO-->
                    
                    <!--CAMPOFECHA-->
                    <xsl:if test="$campoFecha != ''">
                        <xsl:for-each select="mad:holder/mad:group[@name = 'personalizadosGroup']/mad:holder/mad:table[@name = 'elementoPersonalizadoTipoFechaGrid']/mad:row">
                            <xsl:element name="{concat($prefix,'campoFecha')}">
                                
                                <xsl:variable name="nameCampoFecha" select="mad:column[@name = 'nombreCampoFecha']/@value"/>
                                <xsl:if test="$nameCampoFecha != ''">
                                    <xsl:attribute name="name">
                                        <xsl:value-of select="$nameCampoFecha"/>
                                    </xsl:attribute>
                                </xsl:if>
                                <xsl:value-of select="mad:column[@name = 'campoFecha']/@value"/>
                            </xsl:element>
                        </xsl:for-each>
                    </xsl:if>
                    <!--/CAMPOFECHA-->
                    
                    <!--CUSTDETALLE-->
                    <xsl:for-each select="mad:holder/mad:group[@name='personalizadosGroup']/mad:holder/mad:table[@name='elementosPersonalizadosNivelItemGrid']/mad:row">
                        
                        <xsl:variable name="alfanumerico01" select="mad:column[@name = 'alfanumerico01']/@value"/>
                        <xsl:variable name="alfanumerico02" select="mad:column[@name = 'alfanumerico02']/@value"/>
                        <xsl:variable name="alfanumerico03" select="mad:column[@name = 'alfanumerico03']/@value"/>
                        <xsl:variable name="alfanumerico04" select="mad:column[@name = 'alfanumerico04']/@value"/>
                        <xsl:variable name="alfanumerico05" select="mad:column[@name = 'alfanumerico05']/@value"/>
                        <xsl:variable name="alfanumerico06" select="mad:column[@name = 'alfanumerico06']/@value"/>
                        <xsl:variable name="numerico01" select="mad:column[@name = 'numerico01']/@value"/>
                        <xsl:variable name="numerico02" select="mad:column[@name = 'numerico02']/@value"/>
                        <xsl:variable name="numerico03" select="mad:column[@name = 'numerico03']/@value"/>
                        <xsl:variable name="numerico04" select="mad:column[@name = 'numerico04']/@value"/>
                        <xsl:variable name="numerico05" select="mad:column[@name = 'numerico05']/@value"/>
                        <xsl:variable name="numerico06" select="mad:column[@name = 'numerico06']/@value"/>
                        <xsl:variable name="decimal01" select="mad:column[@name = 'decimal01']/@value"/>
                        <xsl:variable name="decimal02" select="mad:column[@name = 'decimal02']/@value"/>
                        <xsl:variable name="decimal03" select="mad:column[@name = 'decimal03']/@value"/>
                        <xsl:variable name="decimal04" select="mad:column[@name = 'decimal04']/@value"/>
                        <xsl:variable name="decimal05" select="mad:column[@name = 'decimal05']/@value"/>
                        <xsl:variable name="decimal06" select="mad:column[@name = 'decimal06']/@value"/>
                        <xsl:variable name="fecha01" select="mad:column[@name = 'fecha01']/@value"/>
                        <xsl:variable name="fecha02" select="mad:column[@name = 'fecha02']/@value"/>
                        
                        
                        <xsl:element name="{concat($prefix,'CustDetalle')}">
                            
                            <xsl:element name="{concat($prefix,'CustDetNroLin')}">
                                <xsl:value-of select="position()"/>
                            </xsl:element>
<!--                            Alfabetico-->
                            <xsl:if test="$alfanumerico01 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_01')}">
                                    <xsl:value-of select="$alfanumerico01"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$alfanumerico02 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_02')}">
                                    <xsl:value-of select="$alfanumerico02"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$alfanumerico03 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_03')}">
                                    <xsl:value-of select="$alfanumerico03"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$alfanumerico04 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_04')}">
                                    <xsl:value-of select="$alfanumerico04"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$alfanumerico05 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_05')}">
                                    <xsl:value-of select="$alfanumerico05"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$alfanumerico06 != ''">
                                <xsl:element name="{concat($prefix,'CustDetAFN_06')}">
                                    <xsl:value-of select="$alfanumerico06"/>
                                </xsl:element>
                            </xsl:if>
                            
<!--                            Numerico-->
                            <xsl:if test="$numerico01 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_01')}">
                                    <xsl:value-of select="$numerico01"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$numerico02 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_02')}">
                                    <xsl:value-of select="$numerico02"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$numerico03 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_03')}">
                                    <xsl:value-of select="$numerico03"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$numerico04 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_04')}">
                                    <xsl:value-of select="$numerico04"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$numerico05 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_05')}">
                                    <xsl:value-of select="$numerico05"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$numerico06 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUE_06')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            
                            
<!--                            Decimal-->
                            <xsl:if test="$decimal01 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_01')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$decimal02 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_02')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$decimal03 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_03')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$decimal04 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_04')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$decimal05 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_05')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$decimal06 != ''">
                                <xsl:element name="{concat($prefix,'CustDetNUD_06')}">
                                    <xsl:value-of select="$numerico06"/>
                                </xsl:element>
                            </xsl:if>
                            
                            
                            
<!--                            Fecha-->
                            <xsl:if test="$fecha01 != ''">
                                <xsl:element name="{concat($prefix,'CustDetFEC_01')}">
                                    <xsl:value-of select="$fecha01"/>
                                </xsl:element>
                            </xsl:if>
                            <xsl:if test="$fecha02 != ''">
                                <xsl:element name="{concat($prefix,'CustDetFEC_02')}">
                                    <xsl:value-of select="$fecha02"/>
                                </xsl:element>
                            </xsl:if>
                            
                        </xsl:element>
                    </xsl:for-each>
                    <!--/CUSTDETALLE-->
                        
                </xsl:element>
                
                <!--PERSONALIZADOS-->
                
            </xsl:element>
        
    </xsl:template>
</xsl:stylesheet>
