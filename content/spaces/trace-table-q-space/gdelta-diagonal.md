---
value: false
status: lean
lean: TopologyByExample.TraceQSpace.not_gdeltaDiagonal
---
## Proof

Suppose the diagonal is the intersection of open sets $G_n$ in $X^2$.
For each $x$ and $n$ choose an open neighbourhood $U_{x,n}$ of $x$
with $U_{x,n}\times U_{x,n}\subseteq G_n$. Apply the
[neighbourhood argument](sigma-discrete.md) with $I=X\times\mathbb N$,
$s_{x,n}=x$, colour $n$ and no specified labels.

It gives a set $S$ of size greater than $\mathfrak c$ and a countable
set $R$ of representatives such that for each $n$ the sets $U_{x,n}$
with $(x,n)\in R$ cover $S$. Choose two distinct points $y,z$ of
$S$ with identical membership in all the representatives' neighbourhoods.
This is possible since there are only $\mathfrak c$ membership patterns.
For every $n$ some $U_{x,n}$ contains both, so $(y,z)$ belongs to
every $G_n$, a contradiction. $\blacksquare$
