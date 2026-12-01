use pizzaria;
show tables;

use pizzaria;
select count(*) as total_clientes 
from clientes;

use pizzaria;
select count(*) as total_pizzas 
from pizzas;

use pizzaria;
select sum(quantidade) as total_pizzas_pedido_3 
from itens_pedido 
where pedido_id = 3;

use pizzaria;
select c.nome 
from pedidos p
join clientes c on p.cliente_id = c.cliente_id
where p.pedido_id = 3;

use pizzaria;
select pz.nome 
from itens_pedido ip
join pizzas pz on ip.pizza_id = pz.pizza_id
where ip.pedido_id = 3;
