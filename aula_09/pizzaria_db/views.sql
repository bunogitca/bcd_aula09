use pizzaria;
create view vw_detalhes_pedidos as
select 
    p.pedido_id,
    c.nome as nome_cliente,
    pi.nome as nome_pizza,
    ip.quantidade,
    ip.valor as preco_unitario,
    (ip.quantidade * ip.valor) as subtotal
from Pedidos p
inner join Clientes c on p.cliente_id = c.cliente_id
inner join Itens_Pedido ip on p.pedido_id = ip.pedido_id
inner join Pizzas pi on ip.pizza_id = pi.pizza_id;

select * from vw_detalhes_pedidos;

use pizzaria;
create view vw_valor_total_pedidos as
select 
    p.pedido_id,
    c.nome as nome_cliente,
    sum(ip.quantidade * ip.valor) as valor_total
from Pedidos p
inner join Clientes c on p.cliente_id = c.cliente_id
inner join Itens_Pedido ip on p.pedido_id = ip.pedido_id
group by p.pedido_id, c.nome;

select * from vw_valor_total_pedidos;

use pizzaria;
create view vw_quantidade_pizzas_pedidos as
select 
    p.pedido_id,
    c.nome as nome_cliente,
    sum(ip.quantidade) as total_pizzas
from Pedidos p
inner join Clientes c on p.cliente_id = c.cliente_id
inner join Itens_Pedido ip on p.pedido_id = ip.pedido_id
group by p.pedido_id, c.nome;

select * from vw_quantidade_pizzas_pedidos;