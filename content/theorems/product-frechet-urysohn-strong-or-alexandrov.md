---
name: Strong selection from a Fréchet–Urysohn product
kind: transfer
operator: product
clauses:
  - [~result.frechet-urysohn, arg1.strongly-frechet-urysohn, arg2.alexandrov]
exchange: true
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_product_frechet
---
## Statement

Suppose the [product](../operators/product.md) $X\times Y$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md). Then either $X$ is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
or $Y$ is [Alexandrov](../properties/alexandrov.md).
The same holds with the factors exchanged.

## Proof

Assume $Y$ is not Alexandrov. Take decreasing sets $A_n\subseteq X$ with
$x\in\bigcap_n\overline{A_n}$. The copy $\{x\}\times Y$ shows that $Y$ is
Fréchet–Urysohn. Choose $y\in Y$ for which the intersection $K$ of all
neighbourhoods of $y$ is not a neighbourhood. As $y\in\overline{Y\setminus K}$,
there are $y_n\in Y\setminus K$ converging to $y$.

The set $S=\bigcup_n A_n\times\{y_n\}$ has $(x,y_n)$ in its closure for
each $n$, hence also $(x,y)$. Choose $(u_i,y_{k(i)})\in S$ converging
to $(x,y)$, with $u_i\in A_{k(i)}$. The indices $k(i)$ tend to infinity.
Indeed, each of $y_0,\ldots,y_m$ is missed by some neighbourhood of $y$,
so their finite list is missed by a single neighbourhood. Eventually
$k(i)>m$. For each $n$ choose $i(n)\ge n$ with $k(i(n))\ge n$.
Then $u_{i(n)}\in A_n$ and $u_{i(n)}\to x$. $\blacksquare$
