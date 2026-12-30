---
name: A final square in every neighbourhood of the diagonal
kind: general
concerns: {properties: [linearly-orderable, gdelta-diagonal]}
status: lean
lean: TopologyByExample.ChartGood.final_square
---
## Statement

Let $L$ be a nonempty linear order with the
[order topology](../properties/linearly-orderable.md). Suppose that
each nonempty set bounded above has a supremum and that every countable
set is bounded above. For every open set $U\subseteq L\times L$
containing the diagonal there is a $b\in L$ with
$[b,\infty)\times[b,\infty)\subseteq U$.

## Proof

Suppose otherwise. Start at any $b_0$. Having chosen $b_n$, choose
$x_n,y_n\ge b_n$ with $(x_n,y_n)\notin U$, and put
$b_{n+1}=\max(x_n,y_n)$. The increasing sequence $(b_n)$ has a
supremum $b$ and converges to it. Both $x_n$ and $y_n$ lie between
$b_n$ and $b_{n+1}$, so $(x_n,y_n)\to(b,b)\in U$, a contradiction. $\blacksquare$
