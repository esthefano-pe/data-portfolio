USE [Legacy_Restaurante]
GO
/****** Objeto: Schema [bi] Fecha de script: 28/12/2026 18:02:04 ******/
CREATE SCHEMA [bi]
GO
/****** Objeto: Table [dbo].[Fact_Ventas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fact_Ventas](
	[id_venta] [int] IDENTITY(1,1) NOT NULL,
	[id_tiempo] [int] NOT NULL,
	[id_producto_dim] [int] NOT NULL,
	[id_cliente_dim] [int] NOT NULL,
	[id_empleado_dim] [int] NOT NULL,
	[id_mesa_dim] [int] NOT NULL,
	[id_metodo_pago_dim] [int] NOT NULL,
	[id_comprobante_dim] [int] NOT NULL,
	[cantidad] [int] NULL,
	[subtotal_detalle] [decimal](10, 2) NULL,
	[total_pedido] [decimal](10, 2) NULL,
	[subtotal_comprobante] [decimal](10, 2) NULL,
	[igv] [decimal](10, 2) NULL,
	[total_comprobante] [decimal](10, 2) NULL,
	[id_detalle_origen] [int] NOT NULL,
	[id_pedido_origen] [int] NOT NULL,
	[id_hora] [tinyint] NULL,
	[id_lote_carga] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_venta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Pedidos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pedidos](
	[id_pedido] [int] IDENTITY(1,1) NOT NULL,
	[numero_mesa] [int] NULL,
	[total] [decimal](8, 2) NULL,
	[estado] [varchar](30) NULL,
	[fecha_hora] [datetime] NULL,
	[id_empleado] [int] NULL,
	[id_cocinero] [int] NULL,
	[fecha_inicio_prep] [datetime] NULL,
	[fecha_listo] [datetime] NULL,
	[fecha_entregado] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_pedido] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Detalle_Pedido] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Detalle_Pedido](
	[id_detalle] [int] IDENTITY(1,1) NOT NULL,
	[id_pedido] [int] NULL,
	[id_producto] [int] NULL,
	[cantidad] [int] NULL,
	[subtotal] [decimal](8, 2) NULL,
	[observacion] [varchar](200) NULL,
	[id_comprobante] [int] NULL,
	[pagado] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_detalle] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [dbo].[vw_Conciliacion_Ventas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[vw_Conciliacion_Ventas]
AS
SELECT
    (SELECT ISNULL(SUM(dp.subtotal), 0)
     FROM [dbo].[Detalle_Pedido] dp
     INNER JOIN [dbo].[Pedidos] p ON p.id_pedido = dp.id_pedido
     WHERE p.estado = 'Pagado') AS total_operativo_detalle,
    (SELECT ISNULL(SUM(fv.subtotal_detalle), 0)
     FROM [dbo].[Fact_Ventas] fv) AS total_datamart_detalle,
    (SELECT ISNULL(SUM(dp.subtotal), 0)
     FROM [dbo].[Detalle_Pedido] dp
     INNER JOIN [dbo].[Pedidos] p ON p.id_pedido = dp.id_pedido
     WHERE p.estado = 'Pagado')
    -
    (SELECT ISNULL(SUM(fv.subtotal_detalle), 0)
     FROM [dbo].[Fact_Ventas] fv) AS diferencia;
GO
/****** Objeto: Table [dbo].[Fact_Inventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fact_Inventario](
	[id_inventario] [int] IDENTITY(1,1) NOT NULL,
	[id_tiempo] [int] NOT NULL,
	[inventario_id] [int] NOT NULL,
	[ingrediente_id] [int] NOT NULL,
	[ubicacion] [nvarchar](100) NULL,
	[cantidad_disponible] [decimal](12, 3) NOT NULL,
	[stock_minimo] [decimal](12, 3) NOT NULL,
	[costo_unitario] [decimal](12, 2) NOT NULL,
	[costo_total] [decimal](12, 2) NOT NULL,
	[fecha_ultima_entrada] [datetime2](0) NULL,
	[dias_desde_ultima_entrada] [int] NULL,
	[id_lote_carga] [int] NULL,
	[id_ingrediente_dim] [int] NOT NULL,
	[id_ubicacion_dim] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_inventario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Ingredientes] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ingredientes](
	[IngredienteID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](150) NOT NULL,
	[Descripcion] [nvarchar](500) NULL,
	[UnidadMedida] [nvarchar](30) NOT NULL,
	[StockMinimo] [decimal](12, 3) NOT NULL,
	[CostoUnitario] [decimal](12, 2) NOT NULL,
	[Estado] [bit] NOT NULL,
	[FechaCreacion] [datetime2](0) NOT NULL,
	[FechaModificacion] [datetime2](0) NULL,
 CONSTRAINT [PK_Ingredientes] PRIMARY KEY CLUSTERED 
(
	[IngredienteID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Ingredientes_Nombre] UNIQUE NONCLUSTERED 
(
	[Nombre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [dbo].[vw_Alerta_Inventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[vw_Alerta_Inventario]
AS
SELECT
    fi.id_tiempo,
    ing.IngredienteID,
    ing.Nombre AS ingrediente,
    ing.UnidadMedida,
    fi.ubicacion,
    fi.cantidad_disponible,
    fi.stock_minimo,
    CASE
        WHEN fi.stock_minimo > 0
        THEN CAST((fi.cantidad_disponible / fi.stock_minimo) * 100.0 AS DECIMAL(10,2))
        ELSE NULL
    END AS cobertura_minimo_pct,
    fi.costo_unitario,
    fi.costo_total,
    fi.dias_desde_ultima_entrada,
    CASE
        WHEN fi.stock_minimo <= 0 THEN 'Sin referencia'
        WHEN fi.cantidad_disponible < fi.stock_minimo THEN 'Bajo mínimo'
        WHEN fi.cantidad_disponible = fi.stock_minimo THEN 'En el mínimo'
        ELSE 'Sobre mínimo'
    END AS estado_stock
FROM [dbo].[Fact_Inventario] fi
INNER JOIN [dbo].[Ingredientes] ing ON ing.IngredienteID = fi.ingrediente_id;
GO
/****** Objeto: Table [dbo].[Dim_Producto] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Producto](
	[id_producto_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_producto_origen] [int] NULL,
	[nombre] [varchar](100) NULL,
	[precio] [decimal](10, 2) NULL,
	[tipo_producto] [varchar](50) NULL,
	[disponible] [bit] NULL,
	[categoria] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_producto_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Cliente] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Cliente](
	[id_cliente_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_cliente_origen] [int] NULL,
	[tipo_documento] [varchar](20) NULL,
	[numero_documento] [varchar](20) NULL,
	[nombres_razon_social] [varchar](200) NULL,
	[direccion] [varchar](300) NULL,
	[distrito] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_cliente_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Empleado] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Empleado](
	[id_empleado_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_empleado_origen] [int] NULL,
	[nombre] [varchar](100) NULL,
	[apellido] [varchar](100) NULL,
	[dni] [varchar](20) NULL,
	[turno] [varchar](50) NULL,
	[salario] [decimal](10, 2) NULL,
	[rol] [varchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_empleado_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Tiempo] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Tiempo](
	[id_tiempo] [int] NOT NULL,
	[fecha] [date] NOT NULL,
	[anio] [int] NOT NULL,
	[trimestre] [int] NOT NULL,
	[mes] [int] NOT NULL,
	[nombre_mes] [varchar](20) NOT NULL,
	[dia] [int] NOT NULL,
	[dia_semana] [varchar](20) NOT NULL,
	[es_fin_de_semana] [bit] NOT NULL,
 CONSTRAINT [PK_Dim_Tiempo] PRIMARY KEY CLUSTERED 
(
	[id_tiempo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Mesa] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Mesa](
	[id_mesa_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_mesa_origen] [int] NULL,
	[numero] [int] NULL,
	[capacidad] [int] NULL,
	[estado] [varchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_mesa_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_MetodoPago] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_MetodoPago](
	[id_metodo_pago_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_metodo_pago_origen] [int] NULL,
	[nombre] [varchar](100) NULL,
	[descripcion] [varchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_metodo_pago_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Hora] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Hora](
	[id_hora] [tinyint] NOT NULL,
	[hora_texto] [char](5) NOT NULL,
	[franja] [varchar](10) NOT NULL,
 CONSTRAINT [PK_Dim_Hora] PRIMARY KEY CLUSTERED 
(
	[id_hora] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [bi].[vw_Ventas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW [bi].[vw_Ventas] AS
SELECT f.id_venta, f.id_pedido_origen, t.fecha, t.anio, t.trimestre, t.mes, t.nombre_mes, t.dia_semana,
       t.es_fin_de_semana, h.hora_texto, h.franja,
       p.nombre AS producto, p.categoria, c.nombres_razon_social AS cliente,
       e.nombre + ISNULL(' ' + e.apellido, '') AS empleado, m.numero AS mesa, mp.nombre AS metodo_pago,
       f.cantidad, f.subtotal_detalle               -- únicas medidas aditivas de ventas
FROM dbo.Fact_Ventas f
JOIN dbo.Dim_Tiempo t ON t.id_tiempo = f.id_tiempo
LEFT JOIN dbo.Dim_Hora h ON h.id_hora = f.id_hora
JOIN dbo.Dim_Producto p ON p.id_producto_dim = f.id_producto_dim
JOIN dbo.Dim_Cliente c ON c.id_cliente_dim = f.id_cliente_dim
JOIN dbo.Dim_Empleado e ON e.id_empleado_dim = f.id_empleado_dim
JOIN dbo.Dim_Mesa m ON m.id_mesa_dim = f.id_mesa_dim
JOIN dbo.Dim_MetodoPago mp ON mp.id_metodo_pago_dim = f.id_metodo_pago_dim;
GO
/****** Objeto: Table [dbo].[Dim_Ingrediente] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Ingrediente](
	[id_ingrediente_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_ingrediente_origen] [int] NOT NULL,
	[nombre] [nvarchar](150) NOT NULL,
	[unidad_medida] [nvarchar](30) NOT NULL,
	[stock_minimo] [decimal](12, 3) NOT NULL,
	[costo_unitario] [decimal](12, 2) NOT NULL,
	[estado] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ingrediente_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Ubicacion] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Ubicacion](
	[id_ubicacion_dim] [int] IDENTITY(1,1) NOT NULL,
	[nombre_ubicacion] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ubicacion_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[nombre_ubicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [bi].[vw_Inventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW [bi].[vw_Inventario] AS
SELECT t.fecha AS fecha_corte, i.nombre AS ingrediente, i.unidad_medida, u.nombre_ubicacion,
       f.cantidad_disponible, f.stock_minimo, f.costo_unitario, f.costo_total, f.dias_desde_ultima_entrada,
       CAST(100.0 * f.cantidad_disponible / NULLIF(f.stock_minimo, 0) AS DECIMAL(9,2)) AS cobertura_pct,
       CASE WHEN f.stock_minimo <= 0 THEN 'Sin referencia'
            WHEN f.cantidad_disponible < f.stock_minimo THEN 'Bajo mínimo'
            WHEN f.cantidad_disponible = f.stock_minimo THEN 'En el mínimo'
            ELSE 'Sobre mínimo' END AS estado_stock
FROM dbo.Fact_Inventario f
JOIN dbo.Dim_Tiempo t ON t.id_tiempo = f.id_tiempo
JOIN dbo.Dim_Ingrediente i ON i.id_ingrediente_dim = f.id_ingrediente_dim
JOIN dbo.Dim_Ubicacion u ON u.id_ubicacion_dim = f.id_ubicacion_dim;
GO
/****** Objeto: Table [dbo].[Dim_Turno] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Turno](
	[id_turno_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_turno_origen] [int] NOT NULL,
	[nombre_turno] [varchar](50) NOT NULL,
	[hora_inicio] [time](7) NOT NULL,
	[hora_fin] [time](7) NOT NULL,
	[horas_turno] [decimal](5, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_turno_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Rol] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Rol](
	[id_rol_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_rol_origen] [int] NOT NULL,
	[nombre_rol] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_rol_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Fact_Empleados] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fact_Empleados](
	[id_registro] [int] IDENTITY(1,1) NOT NULL,
	[id_tiempo] [int] NOT NULL,
	[id_empleado] [int] NOT NULL,
	[id_rol] [int] NOT NULL,
	[turno] [nvarchar](15) NULL,
	[horas_programadas] [decimal](5, 2) NULL,
	[pedidos_atendidos] [int] NOT NULL,
	[ventas_generadas] [decimal](10, 2) NOT NULL,
	[id_lote_carga] [int] NULL,
	[id_empleado_dim] [int] NOT NULL,
	[id_rol_dim] [int] NOT NULL,
	[id_turno_dim] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_registro] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [bi].[vw_Personal] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW [bi].[vw_Personal] AS
SELECT t.fecha, e.nombre + ISNULL(' ' + e.apellido, '') AS empleado, r.nombre_rol, tu.nombre_turno,
       f.horas_programadas, f.pedidos_atendidos, f.ventas_generadas      -- sin DNI ni salario
FROM dbo.Fact_Empleados f
JOIN dbo.Dim_Tiempo t ON t.id_tiempo = f.id_tiempo
JOIN dbo.Dim_Empleado e ON e.id_empleado_dim = f.id_empleado_dim
JOIN dbo.Dim_Rol r ON r.id_rol_dim = f.id_rol_dim
JOIN dbo.Dim_Turno tu ON tu.id_turno_dim = f.id_turno_dim;
GO
/****** Objeto: Table [dbo].[Fact_Pagos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fact_Pagos](
	[id_pago] [int] IDENTITY(1,1) NOT NULL,
	[id_cobro_origen] [int] NOT NULL,
	[id_pedido_origen] [int] NULL,
	[id_tiempo] [int] NOT NULL,
	[id_hora] [tinyint] NULL,
	[id_metodo_pago_dim] [int] NOT NULL,
	[id_comprobante_dim] [int] NOT NULL,
	[monto] [decimal](10, 2) NOT NULL,
	[id_lote_carga] [int] NULL,
 CONSTRAINT [PK_Fact_Pagos] PRIMARY KEY CLUSTERED 
(
	[id_pago] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Fact_Pagos_cobro] UNIQUE NONCLUSTERED 
(
	[id_cobro_origen] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [bi].[vw_Pagos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW [bi].[vw_Pagos] AS
SELECT t.fecha, h.franja, mp.nombre AS metodo_pago, f.id_pedido_origen, f.monto
FROM dbo.Fact_Pagos f
JOIN dbo.Dim_Tiempo t ON t.id_tiempo = f.id_tiempo
LEFT JOIN dbo.Dim_Hora h ON h.id_hora = f.id_hora
JOIN dbo.Dim_MetodoPago mp ON mp.id_metodo_pago_dim = f.id_metodo_pago_dim;
GO
/****** Objeto: Table [dbo].[Auditoria] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Auditoria](
	[id_auditoria] [int] IDENTITY(1,1) NOT NULL,
	[fecha] [datetime] NOT NULL,
	[id_empleado] [int] NULL,
	[usuario] [nvarchar](100) NULL,
	[accion] [varchar](40) NOT NULL,
	[entidad] [varchar](30) NULL,
	[id_entidad] [int] NULL,
	[detalle] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_auditoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Categorías] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categorías](
	[CategoriaID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](100) NOT NULL,
	[Descripcion] [nvarchar](500) NULL,
	[Estado] [bit] NOT NULL,
	[FechaCreacion] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_Categorias] PRIMARY KEY CLUSTERED 
(
	[CategoriaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Categorias_Nombre] UNIQUE NONCLUSTERED 
(
	[Nombre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Clientes] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Clientes](
	[id_cliente] [int] IDENTITY(1,1) NOT NULL,
	[tipo_documento] [varchar](20) NULL,
	[numero_documento] [varchar](20) NULL,
	[nombres_razon_social] [varchar](150) NULL,
	[direccion] [varchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_cliente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[numero_documento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Cobro] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Cobro](
	[IdCobro] [int] IDENTITY(1,1) NOT NULL,
	[IdPedido] [int] NULL,
	[Total] [decimal](10, 2) NULL,
	[MetodoPago] [int] NULL,
	[FechaHora] [datetime] NULL,
	[referencia] [varchar](50) NULL,
	[id_comprobante] [int] NULL,
	[id_cajero] [int] NULL,
	[recibido] [decimal](10, 2) NULL,
	[conciliar] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCobro] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Comprobantes] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Comprobantes](
	[id_comprobante] [int] IDENTITY(1,1) NOT NULL,
	[serie_correlativo] [varchar](20) NULL,
	[id_pedido] [int] NULL,
	[id_cliente] [int] NULL,
	[metodo_pago] [int] NULL,
	[subtotal] [decimal](8, 2) NULL,
	[igv] [decimal](8, 2) NULL,
	[total] [decimal](8, 2) NULL,
	[fecha_emision] [datetime] NULL,
	[estado] [varchar](10) NOT NULL,
	[reimpresiones] [int] NOT NULL,
	[clave_idem] [varchar](40) NULL,
	[id_cajero] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_comprobante] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Comprobante] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Comprobante](
	[id_comprobante_dim] [int] IDENTITY(1,1) NOT NULL,
	[id_comprobante_origen] [int] NULL,
	[serie_correlativo] [varchar](50) NULL,
	[tipo_comprobante] [varchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_comprobante_dim] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Dim_Tiempo_Legacy] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Tiempo_Legacy](
	[id_tiempo] [int] IDENTITY(1,1) NOT NULL,
	[fecha] [date] NOT NULL,
	[anio] [int] NOT NULL,
	[mes] [int] NOT NULL,
	[dia] [int] NOT NULL,
	[dia_semana] [varchar](20) NULL,
	[trimestre] [int] NULL,
	[es_fin_de_semana] [bit] NULL,
	[hora] [varchar](20) NULL,
	[turno] [varchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tiempo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Empleados] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Empleados](
	[id_empleado] [int] IDENTITY(1,1) NOT NULL,
	[id_rol] [int] NULL,
	[nombre] [varchar](50) NULL,
	[apellido] [varchar](50) NULL,
	[dni] [varchar](8) NULL,
	[turno] [varchar](15) NULL,
	[salario] [decimal](8, 2) NULL,
	[usuario] [varchar](30) NULL,
	[clave] [varchar](255) NULL,
	[telefono] [varchar](9) NULL,
	[email] [varchar](70) NULL,
	[activo] [bit] NOT NULL,
	[intentos_fallidos] [int] NOT NULL,
	[bloqueado] [bit] NOT NULL,
	[sesion_id] [varchar](40) NULL,
	[ultima_actividad] [datetime] NULL,
	[id_turno] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_empleado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[dni] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[ETL_Log] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ETL_Log](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[fecha] [datetime] NOT NULL,
	[filas] [int] NOT NULL,
	[estado] [varchar](10) NOT NULL,
	[mensaje] [nvarchar](400) NULL,
	[proceso] [varchar](30) NULL,
	[filas_rechazadas] [int] NOT NULL,
	[fecha_fin] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Inventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Inventario](
	[InventarioID] [int] IDENTITY(1,1) NOT NULL,
	[IngredienteID] [int] NOT NULL,
	[CantidadDisponible] [decimal](12, 3) NOT NULL,
	[Ubicacion] [nvarchar](100) NULL,
	[FechaUltimaEntrada] [datetime2](0) NULL,
	[FechaUltimaSalida] [datetime2](0) NULL,
	[FechaActualizacion] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_Inventario] PRIMARY KEY CLUSTERED 
(
	[InventarioID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Inventario_Ingrediente] UNIQUE NONCLUSTERED 
(
	[IngredienteID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Mesas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Mesas](
	[id_mesa] [int] IDENTITY(1,1) NOT NULL,
	[numero] [int] NULL,
	[capacidad] [int] NULL,
	[estado] [varchar](20) NULL,
	[codigo] [varchar](10) NULL,
	[zona] [varchar](30) NULL,
	[id_mesa_union] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_mesa] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[numero] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Métodos_Pago] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Métodos_Pago](
	[MetodoPagoID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](50) NOT NULL,
	[Descripcion] [nvarchar](250) NULL,
	[Estado] [bit] NOT NULL,
	[FechaCreacion] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_MetodosPago] PRIMARY KEY CLUSTERED 
(
	[MetodoPagoID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_MetodosPago_Nombre] UNIQUE NONCLUSTERED 
(
	[Nombre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Notificaciones] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Notificaciones](
	[id_notificacion] [int] IDENTITY(1,1) NOT NULL,
	[id_empleado] [int] NOT NULL,
	[id_pedido] [int] NOT NULL,
	[mensaje] [nvarchar](300) NOT NULL,
	[creada] [datetime] NOT NULL,
	[confirmada] [bit] NOT NULL,
	[fecha_confirmacion] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id_notificacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Productos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Productos](
	[id_producto] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [varchar](100) NULL,
	[precio] [decimal](6, 2) NULL,
	[tipo_producto] [varchar](30) NULL,
	[disponible] [bit] NULL,
	[categoria] [int] NULL,
	[stock] [int] NOT NULL,
	[descripcion] [varchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_producto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[nombre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Roles] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[id_rol] [int] IDENTITY(1,1) NOT NULL,
	[nombre_rol] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_rol] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[nombre_rol] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Turnos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Turnos](
	[id_turno] [int] IDENTITY(1,1) NOT NULL,
	[nombre_turno] [varchar](50) NOT NULL,
	[hora_inicio] [time](7) NOT NULL,
	[hora_fin] [time](7) NOT NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_turno] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[nombre_turno] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Auditoria] ADD  DEFAULT (getdate()) FOR [fecha]
GO
ALTER TABLE [dbo].[Categorías] ADD  CONSTRAINT [DF_Categorias_Estado]  DEFAULT ((1)) FOR [Estado]
GO
ALTER TABLE [dbo].[Categorías] ADD  CONSTRAINT [DF_Categorias_FechaCreacion]  DEFAULT (sysdatetime()) FOR [FechaCreacion]
GO
ALTER TABLE [dbo].[Cobro] ADD  DEFAULT (getdate()) FOR [FechaHora]
GO
ALTER TABLE [dbo].[Cobro] ADD  CONSTRAINT [DF_Cobro_conciliar]  DEFAULT ((0)) FOR [conciliar]
GO
ALTER TABLE [dbo].[Comprobantes] ADD  DEFAULT (getdate()) FOR [fecha_emision]
GO
ALTER TABLE [dbo].[Comprobantes] ADD  CONSTRAINT [DF_Comprobantes_estado]  DEFAULT ('Emitida') FOR [estado]
GO
ALTER TABLE [dbo].[Comprobantes] ADD  CONSTRAINT [DF_Comprobantes_reimp]  DEFAULT ((0)) FOR [reimpresiones]
GO
ALTER TABLE [dbo].[Detalle_Pedido] ADD  CONSTRAINT [DF_Detalle_pagado]  DEFAULT ((0)) FOR [pagado]
GO
ALTER TABLE [dbo].[Empleados] ADD  CONSTRAINT [DF_Empleados_activo]  DEFAULT ((1)) FOR [activo]
GO
ALTER TABLE [dbo].[Empleados] ADD  CONSTRAINT [DF_Empleados_intentos]  DEFAULT ((0)) FOR [intentos_fallidos]
GO
ALTER TABLE [dbo].[Empleados] ADD  CONSTRAINT [DF_Empleados_bloqueado]  DEFAULT ((0)) FOR [bloqueado]
GO
ALTER TABLE [dbo].[ETL_Log] ADD  DEFAULT (getdate()) FOR [fecha]
GO
ALTER TABLE [dbo].[ETL_Log] ADD  CONSTRAINT [DF_ETL_Log_rech]  DEFAULT ((0)) FOR [filas_rechazadas]
GO
ALTER TABLE [dbo].[Ingredientes] ADD  CONSTRAINT [DF_Ingredientes_StockMinimo]  DEFAULT ((0)) FOR [StockMinimo]
GO
ALTER TABLE [dbo].[Ingredientes] ADD  CONSTRAINT [DF_Ingredientes_CostoUnitario]  DEFAULT ((0)) FOR [CostoUnitario]
GO
ALTER TABLE [dbo].[Ingredientes] ADD  CONSTRAINT [DF_Ingredientes_Estado]  DEFAULT ((1)) FOR [Estado]
GO
ALTER TABLE [dbo].[Ingredientes] ADD  CONSTRAINT [DF_Ingredientes_FechaCreacion]  DEFAULT (sysdatetime()) FOR [FechaCreacion]
GO
ALTER TABLE [dbo].[Inventario] ADD  CONSTRAINT [DF_Inventario_CantidadDisponible]  DEFAULT ((0)) FOR [CantidadDisponible]
GO
ALTER TABLE [dbo].[Inventario] ADD  CONSTRAINT [DF_Inventario_FechaActualizacion]  DEFAULT (sysdatetime()) FOR [FechaActualizacion]
GO
ALTER TABLE [dbo].[Mesas] ADD  CONSTRAINT [DF_Mesas_estado_libre]  DEFAULT ('Libre') FOR [estado]
GO
ALTER TABLE [dbo].[Métodos_Pago] ADD  CONSTRAINT [DF_MetodosPago_Estado]  DEFAULT ((1)) FOR [Estado]
GO
ALTER TABLE [dbo].[Métodos_Pago] ADD  CONSTRAINT [DF_MetodosPago_FechaCreacion]  DEFAULT (sysdatetime()) FOR [FechaCreacion]
GO
ALTER TABLE [dbo].[Notificaciones] ADD  DEFAULT (getdate()) FOR [creada]
GO
ALTER TABLE [dbo].[Notificaciones] ADD  DEFAULT ((0)) FOR [confirmada]
GO
ALTER TABLE [dbo].[Pedidos] ADD  DEFAULT ('En preparación') FOR [estado]
GO
ALTER TABLE [dbo].[Pedidos] ADD  DEFAULT (getdate()) FOR [fecha_hora]
GO
ALTER TABLE [dbo].[Productos] ADD  CONSTRAINT [DF_Productos_stock]  DEFAULT ((100)) FOR [stock]
GO
ALTER TABLE [dbo].[Turnos] ADD  CONSTRAINT [DF_Turnos_activo]  DEFAULT ((1)) FOR [activo]
GO
ALTER TABLE [dbo].[Cobro]  WITH CHECK ADD FOREIGN KEY([IdPedido])
REFERENCES [dbo].[Pedidos] ([id_pedido])
GO
ALTER TABLE [dbo].[Cobro]  WITH CHECK ADD  CONSTRAINT [FK_Cobro_MetodosPago] FOREIGN KEY([MetodoPago])
REFERENCES [dbo].[Métodos_Pago] ([MetodoPagoID])
GO
ALTER TABLE [dbo].[Cobro] CHECK CONSTRAINT [FK_Cobro_MetodosPago]
GO
ALTER TABLE [dbo].[Comprobantes]  WITH CHECK ADD FOREIGN KEY([id_cliente])
REFERENCES [dbo].[Clientes] ([id_cliente])
GO
ALTER TABLE [dbo].[Comprobantes]  WITH CHECK ADD FOREIGN KEY([id_pedido])
REFERENCES [dbo].[Pedidos] ([id_pedido])
GO
ALTER TABLE [dbo].[Comprobantes]  WITH CHECK ADD  CONSTRAINT [FK_Comprobantes_MetodosPago] FOREIGN KEY([metodo_pago])
REFERENCES [dbo].[Métodos_Pago] ([MetodoPagoID])
GO
ALTER TABLE [dbo].[Comprobantes] CHECK CONSTRAINT [FK_Comprobantes_MetodosPago]
GO
ALTER TABLE [dbo].[Detalle_Pedido]  WITH CHECK ADD FOREIGN KEY([id_pedido])
REFERENCES [dbo].[Pedidos] ([id_pedido])
GO
ALTER TABLE [dbo].[Detalle_Pedido]  WITH CHECK ADD FOREIGN KEY([id_producto])
REFERENCES [dbo].[Productos] ([id_producto])
GO
ALTER TABLE [dbo].[Empleados]  WITH CHECK ADD  CONSTRAINT [FK_Empleados_Roles] FOREIGN KEY([id_rol])
REFERENCES [dbo].[Roles] ([id_rol])
GO
ALTER TABLE [dbo].[Empleados] CHECK CONSTRAINT [FK_Empleados_Roles]
GO
ALTER TABLE [dbo].[Empleados]  WITH CHECK ADD  CONSTRAINT [FK_Empleados_Turnos] FOREIGN KEY([id_turno])
REFERENCES [dbo].[Turnos] ([id_turno])
GO
ALTER TABLE [dbo].[Empleados] CHECK CONSTRAINT [FK_Empleados_Turnos]
GO
ALTER TABLE [dbo].[Fact_Empleados]  WITH CHECK ADD  CONSTRAINT [FK_FactEmpleados_DimEmpleado] FOREIGN KEY([id_empleado_dim])
REFERENCES [dbo].[Dim_Empleado] ([id_empleado_dim])
GO
ALTER TABLE [dbo].[Fact_Empleados] CHECK CONSTRAINT [FK_FactEmpleados_DimEmpleado]
GO
ALTER TABLE [dbo].[Fact_Empleados]  WITH CHECK ADD  CONSTRAINT [FK_FactEmpleados_DimRol] FOREIGN KEY([id_rol_dim])
REFERENCES [dbo].[Dim_Rol] ([id_rol_dim])
GO
ALTER TABLE [dbo].[Fact_Empleados] CHECK CONSTRAINT [FK_FactEmpleados_DimRol]
GO
ALTER TABLE [dbo].[Fact_Empleados]  WITH CHECK ADD  CONSTRAINT [FK_FactEmpleados_DimTiempo] FOREIGN KEY([id_tiempo])
REFERENCES [dbo].[Dim_Tiempo] ([id_tiempo])
GO
ALTER TABLE [dbo].[Fact_Empleados] CHECK CONSTRAINT [FK_FactEmpleados_DimTiempo]
GO
ALTER TABLE [dbo].[Fact_Empleados]  WITH CHECK ADD  CONSTRAINT [FK_FactEmpleados_DimTurno] FOREIGN KEY([id_turno_dim])
REFERENCES [dbo].[Dim_Turno] ([id_turno_dim])
GO
ALTER TABLE [dbo].[Fact_Empleados] CHECK CONSTRAINT [FK_FactEmpleados_DimTurno]
GO
ALTER TABLE [dbo].[Fact_Inventario]  WITH CHECK ADD  CONSTRAINT [FK_FactInventario_DimIngrediente] FOREIGN KEY([id_ingrediente_dim])
REFERENCES [dbo].[Dim_Ingrediente] ([id_ingrediente_dim])
GO
ALTER TABLE [dbo].[Fact_Inventario] CHECK CONSTRAINT [FK_FactInventario_DimIngrediente]
GO
ALTER TABLE [dbo].[Fact_Inventario]  WITH CHECK ADD  CONSTRAINT [FK_FactInventario_DimTiempo] FOREIGN KEY([id_tiempo])
REFERENCES [dbo].[Dim_Tiempo] ([id_tiempo])
GO
ALTER TABLE [dbo].[Fact_Inventario] CHECK CONSTRAINT [FK_FactInventario_DimTiempo]
GO
ALTER TABLE [dbo].[Fact_Inventario]  WITH CHECK ADD  CONSTRAINT [FK_FactInventario_DimUbicacion] FOREIGN KEY([id_ubicacion_dim])
REFERENCES [dbo].[Dim_Ubicacion] ([id_ubicacion_dim])
GO
ALTER TABLE [dbo].[Fact_Inventario] CHECK CONSTRAINT [FK_FactInventario_DimUbicacion]
GO
ALTER TABLE [dbo].[Fact_Pagos]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Pagos_Comprobante] FOREIGN KEY([id_comprobante_dim])
REFERENCES [dbo].[Dim_Comprobante] ([id_comprobante_dim])
GO
ALTER TABLE [dbo].[Fact_Pagos] CHECK CONSTRAINT [FK_Fact_Pagos_Comprobante]
GO
ALTER TABLE [dbo].[Fact_Pagos]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Pagos_Hora] FOREIGN KEY([id_hora])
REFERENCES [dbo].[Dim_Hora] ([id_hora])
GO
ALTER TABLE [dbo].[Fact_Pagos] CHECK CONSTRAINT [FK_Fact_Pagos_Hora]
GO
ALTER TABLE [dbo].[Fact_Pagos]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Pagos_Metodo] FOREIGN KEY([id_metodo_pago_dim])
REFERENCES [dbo].[Dim_MetodoPago] ([id_metodo_pago_dim])
GO
ALTER TABLE [dbo].[Fact_Pagos] CHECK CONSTRAINT [FK_Fact_Pagos_Metodo]
GO
ALTER TABLE [dbo].[Fact_Pagos]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Pagos_Tiempo] FOREIGN KEY([id_tiempo])
REFERENCES [dbo].[Dim_Tiempo] ([id_tiempo])
GO
ALTER TABLE [dbo].[Fact_Pagos] CHECK CONSTRAINT [FK_Fact_Pagos_Tiempo]
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_cliente_dim])
REFERENCES [dbo].[Dim_Cliente] ([id_cliente_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_comprobante_dim])
REFERENCES [dbo].[Dim_Comprobante] ([id_comprobante_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_empleado_dim])
REFERENCES [dbo].[Dim_Empleado] ([id_empleado_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_mesa_dim])
REFERENCES [dbo].[Dim_Mesa] ([id_mesa_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_metodo_pago_dim])
REFERENCES [dbo].[Dim_MetodoPago] ([id_metodo_pago_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD FOREIGN KEY([id_producto_dim])
REFERENCES [dbo].[Dim_Producto] ([id_producto_dim])
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Ventas_Hora] FOREIGN KEY([id_hora])
REFERENCES [dbo].[Dim_Hora] ([id_hora])
GO
ALTER TABLE [dbo].[Fact_Ventas] CHECK CONSTRAINT [FK_Fact_Ventas_Hora]
GO
ALTER TABLE [dbo].[Fact_Ventas]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Ventas_Tiempo] FOREIGN KEY([id_tiempo])
REFERENCES [dbo].[Dim_Tiempo] ([id_tiempo])
GO
ALTER TABLE [dbo].[Fact_Ventas] CHECK CONSTRAINT [FK_Fact_Ventas_Tiempo]
GO
ALTER TABLE [dbo].[Inventario]  WITH CHECK ADD  CONSTRAINT [FK_Inventario_Ingredientes] FOREIGN KEY([IngredienteID])
REFERENCES [dbo].[Ingredientes] ([IngredienteID])
GO
ALTER TABLE [dbo].[Inventario] CHECK CONSTRAINT [FK_Inventario_Ingredientes]
GO
ALTER TABLE [dbo].[Mesas]  WITH CHECK ADD  CONSTRAINT [FK_Mesas_union] FOREIGN KEY([id_mesa_union])
REFERENCES [dbo].[Mesas] ([id_mesa])
GO
ALTER TABLE [dbo].[Mesas] CHECK CONSTRAINT [FK_Mesas_union]
GO
ALTER TABLE [dbo].[Pedidos]  WITH CHECK ADD  CONSTRAINT [FK_Pedidos_Cocinero] FOREIGN KEY([id_cocinero])
REFERENCES [dbo].[Empleados] ([id_empleado])
GO
ALTER TABLE [dbo].[Pedidos] CHECK CONSTRAINT [FK_Pedidos_Cocinero]
GO
ALTER TABLE [dbo].[Pedidos]  WITH CHECK ADD  CONSTRAINT [FK_Pedidos_Empleados] FOREIGN KEY([id_empleado])
REFERENCES [dbo].[Empleados] ([id_empleado])
GO
ALTER TABLE [dbo].[Pedidos] CHECK CONSTRAINT [FK_Pedidos_Empleados]
GO
ALTER TABLE [dbo].[Pedidos]  WITH CHECK ADD  CONSTRAINT [FK_Pedidos_Mesas] FOREIGN KEY([numero_mesa])
REFERENCES [dbo].[Mesas] ([id_mesa])
GO
ALTER TABLE [dbo].[Pedidos] CHECK CONSTRAINT [FK_Pedidos_Mesas]
GO
ALTER TABLE [dbo].[Productos]  WITH CHECK ADD  CONSTRAINT [FK_Productos_Categorias] FOREIGN KEY([categoria])
REFERENCES [dbo].[Categorías] ([CategoriaID])
GO
ALTER TABLE [dbo].[Productos] CHECK CONSTRAINT [FK_Productos_Categorias]
GO
ALTER TABLE [dbo].[Categorías]  WITH CHECK ADD  CONSTRAINT [CK_Categorias_Nombre_NoVacio] CHECK  ((len(ltrim(rtrim([Nombre])))>(0)))
GO
ALTER TABLE [dbo].[Categorías] CHECK CONSTRAINT [CK_Categorias_Nombre_NoVacio]
GO
ALTER TABLE [dbo].[Ingredientes]  WITH CHECK ADD  CONSTRAINT [CK_Ingredientes_CostoUnitario_NoNegativo] CHECK  (([CostoUnitario]>=(0)))
GO
ALTER TABLE [dbo].[Ingredientes] CHECK CONSTRAINT [CK_Ingredientes_CostoUnitario_NoNegativo]
GO
ALTER TABLE [dbo].[Ingredientes]  WITH CHECK ADD  CONSTRAINT [CK_Ingredientes_Nombre_NoVacio] CHECK  ((len(ltrim(rtrim([Nombre])))>(0)))
GO
ALTER TABLE [dbo].[Ingredientes] CHECK CONSTRAINT [CK_Ingredientes_Nombre_NoVacio]
GO
ALTER TABLE [dbo].[Ingredientes]  WITH CHECK ADD  CONSTRAINT [CK_Ingredientes_StockMinimo_NoNegativo] CHECK  (([StockMinimo]>=(0)))
GO
ALTER TABLE [dbo].[Ingredientes] CHECK CONSTRAINT [CK_Ingredientes_StockMinimo_NoNegativo]
GO
ALTER TABLE [dbo].[Ingredientes]  WITH CHECK ADD  CONSTRAINT [CK_Ingredientes_UnidadMedida_NoVacia] CHECK  ((len(ltrim(rtrim([UnidadMedida])))>(0)))
GO
ALTER TABLE [dbo].[Ingredientes] CHECK CONSTRAINT [CK_Ingredientes_UnidadMedida_NoVacia]
GO
ALTER TABLE [dbo].[Inventario]  WITH CHECK ADD  CONSTRAINT [CK_Inventario_Cantidad_NoNegativa] CHECK  (([CantidadDisponible]>=(0)))
GO
ALTER TABLE [dbo].[Inventario] CHECK CONSTRAINT [CK_Inventario_Cantidad_NoNegativa]
GO
ALTER TABLE [dbo].[Métodos_Pago]  WITH CHECK ADD  CONSTRAINT [CK_MetodosPago_Nombre_NoVacio] CHECK  ((len(ltrim(rtrim([Nombre])))>(0)))
GO
ALTER TABLE [dbo].[Métodos_Pago] CHECK CONSTRAINT [CK_MetodosPago_Nombre_NoVacio]
GO
ALTER TABLE [dbo].[Productos]  WITH CHECK ADD  CONSTRAINT [CK_Productos_stock] CHECK  (([stock]>=(0)))
GO
ALTER TABLE [dbo].[Productos] CHECK CONSTRAINT [CK_Productos_stock]
GO
/****** Objeto: StoredProcedure [dbo].[sp_Cargar_FactEmpleados] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Cargar_FactEmpleados]   AS BEGIN SET NOCOUNT ON; EXEC dbo.usp_ETL_CargarPersonal;    END

GO
/****** Objeto: StoredProcedure [dbo].[sp_Cargar_FactInventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Cargar_FactInventario]  AS BEGIN SET NOCOUNT ON; EXEC dbo.usp_ETL_CargarInventario; END

GO
/****** Objeto: StoredProcedure [dbo].[sp_Cargar_FactVentas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 6. Procedimientos antiguos: ahora solo llaman a los nuevos ---------- */
CREATE   PROCEDURE [dbo].[sp_Cargar_FactVentas]      AS BEGIN SET NOCOUNT ON; EXEC dbo.usp_ETL_CargarVentas;     END

GO
/****** Objeto: StoredProcedure [dbo].[usp_DimTiempo_Asegurar] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Cubre desde el primer pedido/cobro hasta hoy + 1 año
CREATE   PROCEDURE [dbo].[usp_DimTiempo_Asegurar]
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @ini DATE = (SELECT MIN(x.d) FROM (SELECT CAST(MIN(fecha_hora) AS DATE) AS d FROM dbo.Pedidos
                                               UNION ALL
                                               SELECT CAST(MIN(FechaHora) AS DATE) FROM dbo.Cobro) x);
    SET @ini = ISNULL(@ini, CAST(GETDATE() AS DATE));
    DECLARE @fin DATE = DATEADD(YEAR, 1, CAST(GETDATE() AS DATE));
    EXEC dbo.usp_DimTiempo_Poblar @ini = @ini, @fin = @fin;
END
GO
/****** Objeto: StoredProcedure [dbo].[usp_DimTiempo_Poblar] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_DimTiempo_Poblar] @ini DATE, @fin DATE
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH f AS (
        SELECT @ini AS d
        UNION ALL
        SELECT DATEADD(DAY, 1, d) FROM f WHERE d < @fin
    )
    INSERT dbo.Dim_Tiempo (id_tiempo, fecha, anio, trimestre, mes, nombre_mes, dia, dia_semana, es_fin_de_semana)
    SELECT CONVERT(INT, FORMAT(f.d, 'yyyyMMdd')), f.d, YEAR(f.d), DATEPART(QUARTER, f.d), MONTH(f.d),
           CHOOSE(MONTH(f.d), 'Enero','Febrero','Marzo','Abril','Mayo','Junio','Julio',
                              'Agosto','Septiembre','Octubre','Noviembre','Diciembre'),
           DAY(f.d),
           CHOOSE(x.iso, 'Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo'),
           CASE WHEN x.iso >= 6 THEN 1 ELSE 0 END
    FROM f
    CROSS APPLY (SELECT ((DATEPART(WEEKDAY, f.d) + @@DATEFIRST - 2) % 7) + 1 AS iso) x   -- 1=lunes..7=domingo
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Tiempo t WHERE t.id_tiempo = CONVERT(INT, FORMAT(f.d, 'yyyyMMdd')))
    OPTION (MAXRECURSION 0);
END
GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_CargarInventario] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 4. INVENTARIO (foto diaria; re-ejecutable el mismo día) ---------- */
CREATE   PROCEDURE [dbo].[usp_ETL_CargarInventario]
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    DECLARE @filas INT = 0, @lote INT;
    DECLARE @id_tiempo INT = CONVERT(INT, FORMAT(GETDATE(), 'yyyyMMdd'));
    INSERT dbo.ETL_Log (filas, estado, mensaje, proceso) VALUES (0, 'INICIO', N'Foto de inventario', 'Inventario');
    SET @lote = SCOPE_IDENTITY();
    BEGIN TRY
        BEGIN TRAN;
        EXEC dbo.usp_ETL_Dimensiones;
        EXEC dbo.usp_DimTiempo_Asegurar;

        DELETE FROM dbo.Fact_Inventario WHERE id_tiempo = @id_tiempo;

        INSERT dbo.Fact_Inventario (id_tiempo, inventario_id, ingrediente_id, ubicacion, id_ingrediente_dim, id_ubicacion_dim,
                                    cantidad_disponible, stock_minimo, costo_unitario, costo_total,
                                    fecha_ultima_entrada, dias_desde_ultima_entrada, id_lote_carga)
        SELECT @id_tiempo, inv.InventarioID, i.IngredienteID, inv.Ubicacion, di.id_ingrediente_dim, du.id_ubicacion_dim,
               inv.CantidadDisponible, i.StockMinimo, i.CostoUnitario, inv.CantidadDisponible * i.CostoUnitario,
               inv.FechaUltimaEntrada,
               CASE WHEN inv.FechaUltimaEntrada IS NOT NULL THEN DATEDIFF(DAY, inv.FechaUltimaEntrada, GETDATE()) END,
               @lote
        FROM dbo.Inventario inv
        JOIN dbo.Ingredientes i     ON i.IngredienteID = inv.IngredienteID
        JOIN dbo.Dim_Ingrediente di ON di.id_ingrediente_origen = i.IngredienteID
        JOIN dbo.Dim_Ubicacion du   ON du.nombre_ubicacion = ISNULL(inv.Ubicacion, N'Sin ubicación');
        SET @filas = @@ROWCOUNT;

        UPDATE dbo.ETL_Log SET filas = @filas, estado = 'OK', fecha_fin = GETDATE() WHERE id = @lote;
        COMMIT;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        UPDATE dbo.ETL_Log SET estado = 'ERROR', mensaje = LEFT(ERROR_MESSAGE(), 400), fecha_fin = GETDATE() WHERE id = @lote;
        THROW;
    END CATCH
END

GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_CargarPagos] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 3. PAGOS (tabla Cobro: pagos divididos sin perder ningún método) ---------- */
CREATE   PROCEDURE [dbo].[usp_ETL_CargarPagos]
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    DECLARE @filas INT = 0, @rech INT = 0, @lote INT;
    INSERT dbo.ETL_Log (filas, estado, mensaje, proceso) VALUES (0, 'INICIO', N'Carga de pagos', 'Pagos');
    SET @lote = SCOPE_IDENTITY();
    BEGIN TRY
        BEGIN TRAN;
        EXEC dbo.usp_ETL_Dimensiones;
        EXEC dbo.usp_DimTiempo_Asegurar;
        DECLARE @mpg0 INT = (SELECT id_metodo_pago_dim FROM dbo.Dim_MetodoPago  WHERE id_metodo_pago_origen = -1);
        DECLARE @cmp0 INT = (SELECT id_comprobante_dim FROM dbo.Dim_Comprobante WHERE id_comprobante_origen = -1);

        SELECT @rech = COUNT(*) FROM dbo.Cobro co JOIN dbo.Pedidos p ON p.id_pedido = co.IdPedido
        WHERE (co.Total IS NULL OR ISNULL(co.FechaHora, p.fecha_hora) IS NULL)
          AND NOT EXISTS (SELECT 1 FROM dbo.Fact_Pagos f WHERE f.id_cobro_origen = co.IdCobro);

        INSERT dbo.Fact_Pagos (id_cobro_origen, id_pedido_origen, id_tiempo, id_hora,
                               id_metodo_pago_dim, id_comprobante_dim, monto, id_lote_carga)
        SELECT co.IdCobro, co.IdPedido,
               CONVERT(INT, FORMAT(ISNULL(co.FechaHora, p.fecha_hora), 'yyyyMMdd')),
               DATEPART(HOUR, ISNULL(co.FechaHora, p.fecha_hora)),
               ISNULL(dmp.id_metodo_pago_dim, @mpg0), ISNULL(dcp.id_comprobante_dim, @cmp0),
               co.Total, @lote
        FROM dbo.Cobro co
        JOIN dbo.Pedidos p ON p.id_pedido = co.IdPedido
        LEFT JOIN dbo.Dim_MetodoPago  dmp ON dmp.id_metodo_pago_origen = co.MetodoPago
        LEFT JOIN dbo.Dim_Comprobante dcp ON dcp.id_comprobante_origen = co.id_comprobante
        WHERE co.Total IS NOT NULL AND ISNULL(co.FechaHora, p.fecha_hora) IS NOT NULL
          AND NOT EXISTS (SELECT 1 FROM dbo.Fact_Pagos f WHERE f.id_cobro_origen = co.IdCobro);
        SET @filas = @@ROWCOUNT;

        UPDATE dbo.ETL_Log SET filas = @filas, filas_rechazadas = @rech, estado = 'OK', fecha_fin = GETDATE() WHERE id = @lote;
        COMMIT;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        UPDATE dbo.ETL_Log SET estado = 'ERROR', mensaje = LEFT(ERROR_MESSAGE(), 400), fecha_fin = GETDATE() WHERE id = @lote;
        THROW;
    END CATCH
END

GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_CargarPersonal] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_ETL_CargarPersonal]
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @filas INT = 0, @lote INT;
    DECLARE @estado_venta NVARCHAR(30) = N'Pagado';
    DECLARE @estado_comp  NVARCHAR(30) = N'Emitida';

    INSERT dbo.ETL_Log (filas, estado, mensaje, proceso)
    VALUES (0, 'INICIO', N'Carga de personal', 'Personal');
    SET @lote = SCOPE_IDENTITY();

    BEGIN TRY
        BEGIN TRAN;

        EXEC dbo.usp_ETL_Dimensiones;
        EXEC dbo.usp_DimTiempo_Asegurar;

        DECLARE @emp0 INT = (SELECT id_empleado_dim FROM dbo.Dim_Empleado WHERE id_empleado_origen = -1);
        DECLARE @rol0 INT = (SELECT id_rol_dim      FROM dbo.Dim_Rol      WHERE id_rol_origen = -1);
        DECLARE @tur0 INT = (SELECT id_turno_dim    FROM dbo.Dim_Turno    WHERE id_turno_origen = -1);

        DELETE FROM dbo.Fact_Empleados;

        ;WITH EventosRol AS (
            -- 1. Mesero: atiende pedido pagado y aporta la venta real
            SELECT
                CONVERT(INT, FORMAT(p.fecha_hora, 'yyyyMMdd')) AS id_tiempo,
                p.id_empleado AS id_empleado,
                CAST(1 AS INT) AS op_mesero,
                CAST(0 AS INT) AS op_cocinero,
                CAST(0 AS INT) AS op_cajero,
                CAST(ISNULL((SELECT SUM(d.subtotal) FROM dbo.Detalle_Pedido d WHERE d.id_pedido = p.id_pedido), 0) AS DECIMAL(18,2)) AS importe_venta
            FROM dbo.Pedidos p
            WHERE p.estado = @estado_venta
              AND p.fecha_hora IS NOT NULL
              AND p.id_empleado IS NOT NULL
              AND p.id_empleado <> -1

            UNION ALL

            -- 2. Cocinero: participa preparando el pedido (sin duplicar ventas)
            SELECT
                CONVERT(INT, FORMAT(p.fecha_hora, 'yyyyMMdd')) AS id_tiempo,
                p.id_cocinero AS id_empleado,
                CAST(0 AS INT) AS op_mesero,
                CAST(1 AS INT) AS op_cocinero,
                CAST(0 AS INT) AS op_cajero,
                CAST(0.00 AS DECIMAL(18,2)) AS importe_venta
            FROM dbo.Pedidos p
            WHERE p.estado = @estado_venta
              AND p.fecha_hora IS NOT NULL
              AND p.id_cocinero IS NOT NULL
              AND p.id_cocinero <> -1

            UNION ALL

            -- 3. Cajero: participa emitiendo comprobante (sin duplicar ventas)
            SELECT
                CONVERT(INT, FORMAT(c.fecha_emision, 'yyyyMMdd')) AS id_tiempo,
                c.id_cajero AS id_empleado,
                CAST(0 AS INT) AS op_mesero,
                CAST(0 AS INT) AS op_cocinero,
                CAST(1 AS INT) AS op_cajero,
                CAST(0.00 AS DECIMAL(18,2)) AS importe_venta
            FROM dbo.Comprobantes c
            WHERE c.estado = @estado_comp
              AND c.fecha_emision IS NOT NULL
              AND c.id_cajero IS NOT NULL
              AND c.id_cajero <> -1
        )
        INSERT dbo.Fact_Empleados (
            id_tiempo, id_empleado, id_rol, turno,
            id_empleado_dim, id_rol_dim, id_turno_dim,
            horas_programadas, pedidos_atendidos, ventas_generadas, id_lote_carga
        )
        SELECT
            ev.id_tiempo,
            ev.id_empleado,
            e.id_rol,
            ISNULL(dt.nombre_turno, ISNULL(e.turno, 'Sin turno')),
            de.id_empleado_dim,
            ISNULL(dr.id_rol_dim, @rol0),
            ISNULL(dt.id_turno_dim, @tur0),
            CASE
                WHEN dt.id_turno_origen IS NULL OR dt.id_turno_origen = -1 OR dt.horas_turno = 0
                THEN NULL
                ELSE dt.horas_turno
            END,
            -- Suma las operaciones reales según el rol (mesero=atendidos, cocinero=preparados, cajero=comprobantes)
            SUM(ev.op_mesero + ev.op_cocinero + ev.op_cajero),
            SUM(ev.importe_venta),
            @lote
        FROM EventosRol ev
        INNER JOIN dbo.Empleados e
            ON e.id_empleado = ev.id_empleado
           AND e.activo = 1
        LEFT JOIN dbo.Roles r
            ON r.id_rol = e.id_rol
        INNER JOIN dbo.Dim_Empleado de
            ON de.id_empleado_origen = ev.id_empleado
        LEFT JOIN dbo.Dim_Rol dr
            ON dr.id_rol_origen = e.id_rol
        LEFT JOIN dbo.Dim_Turno dt
            ON dt.id_turno_origen = e.id_turno
        WHERE LOWER(ISNULL(r.nombre_rol, '')) NOT LIKE '%admin%'
          AND LOWER(ISNULL(r.nombre_rol, '')) NOT LIKE '%gerent%'
        GROUP BY
            ev.id_tiempo,
            ev.id_empleado,
            e.id_rol,
            e.turno,
            de.id_empleado_dim,
            dr.id_rol_dim,
            dt.id_turno_dim,
            dt.id_turno_origen,
            dt.nombre_turno,
            dt.horas_turno;

        SET @filas = @@ROWCOUNT;

        UPDATE dbo.ETL_Log
        SET filas = @filas, estado = 'OK', fecha_fin = GETDATE()
        WHERE id = @lote;

        COMMIT;
        SELECT @filas AS filas_cargadas;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        UPDATE dbo.ETL_Log
        SET estado = 'ERROR', mensaje = LEFT(ERROR_MESSAGE(), 400), fecha_fin = GETDATE()
        WHERE id = @lote;
        THROW;
    END CATCH
END;
GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_CargarVentas] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 2. VENTAS (conserva nombre y salida que lee el panel) ---------- */
CREATE   PROCEDURE [dbo].[usp_ETL_CargarVentas]
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    DECLARE @filas INT = 0, @rech INT = 0, @lote INT;
    DECLARE @estado_venta   NVARCHAR(30) = N'Pagado';    -- 'Entregado' = servido pero aún sin cobro
    DECLARE @estado_anulado NVARCHAR(10) = N'Anulada';   -- hoy todos los comprobantes están 'Emitida'

    INSERT dbo.ETL_Log (filas, estado, mensaje, proceso) VALUES (0, 'INICIO', N'Carga de ventas', 'Ventas');
    SET @lote = SCOPE_IDENTITY();
    BEGIN TRY
        BEGIN TRAN;
        EXEC dbo.usp_ETL_Dimensiones;
        EXEC dbo.usp_DimTiempo_Asegurar;

        DECLARE @cli0 INT = (SELECT id_cliente_dim     FROM dbo.Dim_Cliente     WHERE id_cliente_origen = -1);
        DECLARE @mes0 INT = (SELECT id_mesa_dim        FROM dbo.Dim_Mesa        WHERE id_mesa_origen = -1);
        DECLARE @mpg0 INT = (SELECT id_metodo_pago_dim FROM dbo.Dim_MetodoPago  WHERE id_metodo_pago_origen = -1);
        DECLARE @cmp0 INT = (SELECT id_comprobante_dim FROM dbo.Dim_Comprobante WHERE id_comprobante_origen = -1);
        DECLARE @emp0 INT = (SELECT id_empleado_dim    FROM dbo.Dim_Empleado    WHERE id_empleado_origen = -1);

        -- Rechazos documentados: líneas de pedidos pagados sin fecha o con cantidad no positiva
        SELECT @rech = COUNT(*)
        FROM dbo.Pedidos p JOIN dbo.Detalle_Pedido d ON d.id_pedido = p.id_pedido
        WHERE p.estado = @estado_venta
          AND (p.fecha_hora IS NULL OR d.cantidad <= 0)
          AND NOT EXISTS (SELECT 1 FROM dbo.Fact_Ventas f WHERE f.id_detalle_origen = d.id_detalle);

        ;WITH base AS (
            SELECT p.id_pedido, p.numero_mesa, p.id_empleado, p.fecha_hora, p.total AS total_pedido,
                   d.id_detalle, d.id_producto, d.cantidad, d.subtotal,
                   c.id_comprobante, c.id_cliente AS c_cliente, c.subtotal AS c_subtotal,
                   c.igv AS c_igv, c.total AS c_total,
                   ISNULL(co.MetodoPago, c.metodo_pago) AS metodo
            FROM dbo.Pedidos p
            JOIN dbo.Detalle_Pedido d ON d.id_pedido = p.id_pedido
            OUTER APPLY (SELECT TOP 1 c0.* FROM dbo.Comprobantes c0
                         WHERE c0.id_comprobante = d.id_comprobante
                            OR (d.id_comprobante IS NULL AND c0.id_pedido = p.id_pedido)
                         ORDER BY c0.id_comprobante DESC) c
            OUTER APPLY (SELECT TOP 1 MetodoPago FROM dbo.Cobro
                         WHERE IdPedido = p.id_pedido
                           AND (c.id_comprobante IS NULL OR id_comprobante = c.id_comprobante)
                         ORDER BY IdCobro DESC) co
            WHERE p.estado = @estado_venta
              AND p.fecha_hora IS NOT NULL
              AND d.cantidad > 0
              AND (c.estado IS NULL OR c.estado <> @estado_anulado)
              AND NOT EXISTS (SELECT 1 FROM dbo.Fact_Ventas f WHERE f.id_detalle_origen = d.id_detalle)
        )
        INSERT dbo.Fact_Ventas (id_tiempo, id_hora, id_producto_dim, id_cliente_dim, id_empleado_dim, id_mesa_dim,
                                id_metodo_pago_dim, id_comprobante_dim, cantidad, subtotal_detalle,
                                total_pedido, subtotal_comprobante, igv, total_comprobante,
                                id_detalle_origen, id_pedido_origen, id_lote_carga)
        SELECT CONVERT(INT, FORMAT(b.fecha_hora, 'yyyyMMdd')),
               DATEPART(HOUR, b.fecha_hora),
               dp.id_producto_dim,
               ISNULL(dc.id_cliente_dim, @cli0),
               ISNULL(de.id_empleado_dim, @emp0),       -- pedidos sin empleado -> 'Sin asignar'
               ISNULL(dm.id_mesa_dim, @mes0),
               ISNULL(dmp.id_metodo_pago_dim, @mpg0),
               ISNULL(dcp.id_comprobante_dim, @cmp0),
               b.cantidad, b.subtotal,
               -- importes de cabecera solo en la primera línea: así SUM() no los multiplica
               CASE WHEN ROW_NUMBER() OVER (PARTITION BY b.id_pedido ORDER BY b.id_detalle) = 1 THEN b.total_pedido END,
               CASE WHEN ROW_NUMBER() OVER (PARTITION BY b.id_pedido, b.id_comprobante ORDER BY b.id_detalle) = 1 THEN b.c_subtotal END,
               CASE WHEN ROW_NUMBER() OVER (PARTITION BY b.id_pedido, b.id_comprobante ORDER BY b.id_detalle) = 1 THEN b.c_igv END,
               CASE WHEN ROW_NUMBER() OVER (PARTITION BY b.id_pedido, b.id_comprobante ORDER BY b.id_detalle) = 1 THEN b.c_total END,
               b.id_detalle, b.id_pedido, @lote
        FROM base b
        JOIN dbo.Dim_Producto dp ON dp.id_producto_origen = b.id_producto
        LEFT JOIN dbo.Dim_Cliente     dc  ON dc.id_cliente_origen = b.c_cliente
        LEFT JOIN dbo.Dim_Empleado    de  ON de.id_empleado_origen = b.id_empleado
        LEFT JOIN dbo.Dim_Mesa        dm  ON dm.id_mesa_origen = b.numero_mesa
        LEFT JOIN dbo.Dim_MetodoPago  dmp ON dmp.id_metodo_pago_origen = b.metodo
        LEFT JOIN dbo.Dim_Comprobante dcp ON dcp.id_comprobante_origen = b.id_comprobante;
        SET @filas = @@ROWCOUNT;

        UPDATE dbo.ETL_Log SET filas = @filas, filas_rechazadas = @rech, estado = 'OK', fecha_fin = GETDATE() WHERE id = @lote;
        COMMIT;
        SELECT @filas AS filas;                       -- lo lee el botón del panel de administrador
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        UPDATE dbo.ETL_Log SET estado = 'ERROR', mensaje = LEFT(ERROR_MESSAGE(), 400), fecha_fin = GETDATE() WHERE id = @lote;
        THROW;
    END CATCH
END

GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_Dimensiones] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 1. DIMENSIONES + miembros especiales ---------- */
CREATE   PROCEDURE [dbo].[usp_ETL_Dimensiones]
AS
BEGIN
    SET NOCOUNT ON;

    /* Miembros especiales (-1): evitan perder ventas con datos faltantes */
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Cliente WHERE id_cliente_origen = -1)
        INSERT dbo.Dim_Cliente (id_cliente_origen, tipo_documento, numero_documento, nombres_razon_social)
        VALUES (-1, 'N/A', 'N/A', 'Cliente No Identificado');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Mesa WHERE id_mesa_origen = -1)
        INSERT dbo.Dim_Mesa (id_mesa_origen, numero, capacidad, estado) VALUES (-1, NULL, NULL, 'No aplica: Delivery');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_MetodoPago WHERE id_metodo_pago_origen = -1)
        INSERT dbo.Dim_MetodoPago (id_metodo_pago_origen, nombre, descripcion)
        VALUES (-1, 'No registrado', 'Pedido sin cobro registrado');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Comprobante WHERE id_comprobante_origen = -1)
        INSERT dbo.Dim_Comprobante (id_comprobante_origen, serie_correlativo, tipo_comprobante)
        VALUES (-1, 'N/A', 'Sin comprobante');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Empleado WHERE id_empleado_origen = -1)
        INSERT dbo.Dim_Empleado (id_empleado_origen, nombre) VALUES (-1, 'Sin asignar');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Rol WHERE id_rol_origen = -1)
        INSERT dbo.Dim_Rol (id_rol_origen, nombre_rol) VALUES (-1, 'Sin rol');
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Turno WHERE id_turno_origen = -1)
        INSERT dbo.Dim_Turno (id_turno_origen, nombre_turno, hora_inicio, hora_fin, horas_turno)
        VALUES (-1, 'Sin turno', '00:00', '00:00', 0);
    IF NOT EXISTS (SELECT 1 FROM dbo.Dim_Ubicacion WHERE nombre_ubicacion = N'Sin ubicación')
        INSERT dbo.Dim_Ubicacion (nombre_ubicacion) VALUES (N'Sin ubicación');

    /* Producto */
    UPDATE d SET nombre = LTRIM(RTRIM(p.nombre)), precio = p.precio, tipo_producto = p.tipo_producto,
                 disponible = p.disponible, categoria = c.Nombre
    FROM dbo.Dim_Producto d
    JOIN dbo.Productos p ON p.id_producto = d.id_producto_origen
    LEFT JOIN dbo.[Categorías] c ON c.CategoriaID = p.categoria;
    INSERT dbo.Dim_Producto (id_producto_origen, nombre, precio, tipo_producto, disponible, categoria)
    SELECT p.id_producto, LTRIM(RTRIM(p.nombre)), p.precio, p.tipo_producto, p.disponible, c.Nombre
    FROM dbo.Productos p LEFT JOIN dbo.[Categorías] c ON c.CategoriaID = p.categoria
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Producto d WHERE d.id_producto_origen = p.id_producto);

    /* Cliente (distrito no existe en la fuente: queda NULL) */
    UPDATE d SET tipo_documento = c.tipo_documento, numero_documento = c.numero_documento,
                 nombres_razon_social = c.nombres_razon_social, direccion = c.direccion
    FROM dbo.Dim_Cliente d JOIN dbo.Clientes c ON c.id_cliente = d.id_cliente_origen;
    INSERT dbo.Dim_Cliente (id_cliente_origen, tipo_documento, numero_documento, nombres_razon_social, direccion)
    SELECT c.id_cliente, c.tipo_documento, c.numero_documento, c.nombres_razon_social, c.direccion
    FROM dbo.Clientes c
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Cliente d WHERE d.id_cliente_origen = c.id_cliente);

    /* Empleado: NO se copian dni ni salario ni clave */
    UPDATE d SET nombre = e.nombre, apellido = e.apellido, turno = t.nombre_turno, rol = r.nombre_rol
    FROM dbo.Dim_Empleado d
    JOIN dbo.Empleados e ON e.id_empleado = d.id_empleado_origen
    LEFT JOIN dbo.Roles r ON r.id_rol = e.id_rol
    LEFT JOIN dbo.Turnos t ON t.id_turno = e.id_turno;
    INSERT dbo.Dim_Empleado (id_empleado_origen, nombre, apellido, turno, rol)
    SELECT e.id_empleado, e.nombre, e.apellido, t.nombre_turno, r.nombre_rol
    FROM dbo.Empleados e
    LEFT JOIN dbo.Roles r ON r.id_rol = e.id_rol
    LEFT JOIN dbo.Turnos t ON t.id_turno = e.id_turno
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Empleado d WHERE d.id_empleado_origen = e.id_empleado);

    /* Mesa */
    UPDATE d SET numero = m.numero, capacidad = m.capacidad, estado = m.estado
    FROM dbo.Dim_Mesa d JOIN dbo.Mesas m ON m.id_mesa = d.id_mesa_origen;
    INSERT dbo.Dim_Mesa (id_mesa_origen, numero, capacidad, estado)
    SELECT m.id_mesa, m.numero, m.capacidad, m.estado FROM dbo.Mesas m
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Mesa d WHERE d.id_mesa_origen = m.id_mesa);

    /* Método de pago */
    UPDATE d SET nombre = m.Nombre, descripcion = m.Descripcion
    FROM dbo.Dim_MetodoPago d JOIN dbo.[Métodos_Pago] m ON m.MetodoPagoID = d.id_metodo_pago_origen;
    INSERT dbo.Dim_MetodoPago (id_metodo_pago_origen, nombre, descripcion)
    SELECT m.MetodoPagoID, m.Nombre, m.Descripcion FROM dbo.[Métodos_Pago] m
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_MetodoPago d WHERE d.id_metodo_pago_origen = m.MetodoPagoID);

    /* Comprobante (B = Boleta, F = Factura) */
    UPDATE d SET serie_correlativo = c.serie_correlativo,
                 tipo_comprobante = CASE LEFT(c.serie_correlativo, 1) WHEN 'B' THEN 'Boleta' WHEN 'F' THEN 'Factura' ELSE 'Otro' END
    FROM dbo.Dim_Comprobante d JOIN dbo.Comprobantes c ON c.id_comprobante = d.id_comprobante_origen;
    INSERT dbo.Dim_Comprobante (id_comprobante_origen, serie_correlativo, tipo_comprobante)
    SELECT c.id_comprobante, c.serie_correlativo,
           CASE LEFT(c.serie_correlativo, 1) WHEN 'B' THEN 'Boleta' WHEN 'F' THEN 'Factura' ELSE 'Otro' END
    FROM dbo.Comprobantes c
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Comprobante d WHERE d.id_comprobante_origen = c.id_comprobante);

    /* Rol */
    UPDATE d SET nombre_rol = r.nombre_rol FROM dbo.Dim_Rol d JOIN dbo.Roles r ON r.id_rol = d.id_rol_origen;
    INSERT dbo.Dim_Rol (id_rol_origen, nombre_rol)
    SELECT r.id_rol, r.nombre_rol FROM dbo.Roles r
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Rol d WHERE d.id_rol_origen = r.id_rol);

    /* Turno (desde la tabla Turnos; si HoraFin <= HoraInicio el turno cruza la medianoche) */
    UPDATE d SET nombre_turno = t.nombre_turno, hora_inicio = t.hora_inicio, hora_fin = t.hora_fin,
                 horas_turno = CAST(CASE WHEN t.hora_fin = t.hora_inicio THEN 0 WHEN t.hora_fin > t.hora_inicio
                                         THEN DATEDIFF(MINUTE, t.hora_inicio, t.hora_fin)
                                         ELSE DATEDIFF(MINUTE, t.hora_inicio, t.hora_fin) + 1440 END / 60.0 AS DECIMAL(5,2))
    FROM dbo.Dim_Turno d JOIN dbo.Turnos t ON t.id_turno = d.id_turno_origen;
    INSERT dbo.Dim_Turno (id_turno_origen, nombre_turno, hora_inicio, hora_fin, horas_turno)
    SELECT t.id_turno, t.nombre_turno, t.hora_inicio, t.hora_fin,
           CAST(CASE WHEN t.hora_fin = t.hora_inicio THEN 0 WHEN t.hora_fin > t.hora_inicio
                     THEN DATEDIFF(MINUTE, t.hora_inicio, t.hora_fin)
                     ELSE DATEDIFF(MINUTE, t.hora_inicio, t.hora_fin) + 1440 END / 60.0 AS DECIMAL(5,2))
    FROM dbo.Turnos t
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Turno d WHERE d.id_turno_origen = t.id_turno);

    /* Ingrediente */
    UPDATE d SET nombre = i.Nombre, unidad_medida = i.UnidadMedida, stock_minimo = i.StockMinimo,
                 costo_unitario = i.CostoUnitario, estado = i.Estado
    FROM dbo.Dim_Ingrediente d JOIN dbo.Ingredientes i ON i.IngredienteID = d.id_ingrediente_origen;
    INSERT dbo.Dim_Ingrediente (id_ingrediente_origen, nombre, unidad_medida, stock_minimo, costo_unitario, estado)
    SELECT i.IngredienteID, i.Nombre, i.UnidadMedida, i.StockMinimo, i.CostoUnitario, i.Estado
    FROM dbo.Ingredientes i
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Dim_Ingrediente d WHERE d.id_ingrediente_origen = i.IngredienteID);

    /* Ubicación (valores distintos de Inventario.Ubicacion) */
    INSERT dbo.Dim_Ubicacion (nombre_ubicacion)
    SELECT DISTINCT inv.Ubicacion FROM dbo.Inventario inv
    WHERE inv.Ubicacion IS NOT NULL
      AND NOT EXISTS (SELECT 1 FROM dbo.Dim_Ubicacion u WHERE u.nombre_ubicacion = inv.Ubicacion);
END

GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_Reconstruir] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_ETL_Reconstruir]
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRAN;
        DELETE FROM dbo.Fact_Ventas;   DELETE FROM dbo.Fact_Pagos;
        DELETE FROM dbo.Fact_Empleados; DELETE FROM dbo.Fact_Inventario;
        DELETE FROM dbo.Dim_Producto;  DELETE FROM dbo.Dim_Cliente;     DELETE FROM dbo.Dim_Comprobante;
        DELETE FROM dbo.Dim_Empleado;  DELETE FROM dbo.Dim_Mesa;        DELETE FROM dbo.Dim_MetodoPago;
        DELETE FROM dbo.Dim_Rol;       DELETE FROM dbo.Dim_Turno;       DELETE FROM dbo.Dim_Ingrediente;
        DELETE FROM dbo.Dim_Ubicacion; DELETE FROM dbo.Dim_Tiempo;
        COMMIT;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        THROW;
    END CATCH
    EXEC dbo.usp_ETL_Todo;     -- vuelve a crear miembros especiales, calendario, dimensiones y hechos
END

GO
/****** Objeto: StoredProcedure [dbo].[usp_ETL_Todo] Fecha de script: 28/12/2026 18:02:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ---------- 7. Orquestador (orden de carga de la Fase 5) y reconstrucción total ---------- */
CREATE   PROCEDURE [dbo].[usp_ETL_Todo]
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.usp_ETL_CargarVentas;
    EXEC dbo.usp_ETL_CargarPagos;
    EXEC dbo.usp_ETL_CargarInventario;
    EXEC dbo.usp_ETL_CargarPersonal;
END

GO
