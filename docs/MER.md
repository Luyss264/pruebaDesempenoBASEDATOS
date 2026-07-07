# MER of EcoMarket Riwi S.A.S.

I created a MER diagram using the tool of dbdiagram

![MER](.//MERpruebaBASEData.png)


---

| Relación | Cardinalidad | Lectura |
|----------|--------------|---------|
| Categoría – Producto | 1 : N | una categoría tiene muchos productos |
| Producto – Detalle de pedido | 1 : N | un producto está en muchos detalles |
| Pedido – Detalle de pedido | 1 : N | un pedido tiene muchos detalles |
| Cliente – Pedido | 1 : N | un cliente hace muchos pedidos |
| Ciudad – Pedido | 1 : N | una ciudad recibe muchos pedidos |
| Centro – Pedido | 1 : N | un centro despacha muchos pedidos |
| Producto – Inventario | 1 : N | un producto tiene stock en varios centros |
| Centro – Inventario | 1 : N | un centro almacena muchos productos |

