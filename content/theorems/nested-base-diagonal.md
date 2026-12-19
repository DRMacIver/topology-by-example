---
name: Refining diagonal neighbourhoods to equivalence relations
kind: general
concerns: {properties: [strongly-collectionwise-normal, ultranormal]}
status: lean
lean: TopologyByExample.StrongLocalNested.diagonal
---
## Statement

Suppose $X$ has a base $\mathcal B$ in which any two intersecting members
are comparable by inclusion. Every neighbourhood of the diagonal in
$X\times X$ then contains an equivalence relation which is itself a
neighbourhood of the diagonal.

## Proof

For a neighbourhood $R$ of the diagonal, put
$$
S=\bigcup\{U\times U:U\in\mathcal B,\ U\times U\subseteq R\}.
$$
Each $(x,x)$ has a basic square neighbourhood contained in $R$,
since we can start with an open rectangle in $R$ and choose a basic
neighbourhood of $x$ inside the intersection of its sides. Thus $S$
is open and contains the diagonal.

The relation $S$ is symmetric. If $(x,y)$ and $(y,z)$ belong to $S$,
take basic squares in the union witnessing this. The corresponding
basic open sets both contain $y$, so one contains the other. The larger
square contains $(x,z)$, proving transitivity. $\blacksquare$
