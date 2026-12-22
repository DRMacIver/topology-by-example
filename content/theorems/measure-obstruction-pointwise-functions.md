---
name: A measure obstruction to sequentiality of pointwise convergence
kind: general
concerns: {properties: [completely-regular, t1, totally-path-disconnected, sequential]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.not_sequential_of_measure_image
---
## Statement

Suppose $X$ is [completely regular](../properties/completely-regular.md)
and $q\colon X\to Z$ is continuous. Suppose $Z$ carries an outer regular
measure $\mu$ vanishing on singletons with $\mu(q(X))>0$.
Measures of arbitrary sets here mean outer measures.
If $Y$ is [$T_1$](../properties/t1.md) and has a
[nonconstant path](../properties/totally-path-disconnected.md),
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is not [sequential](../properties/sequential.md).

## Proof

Take a path between distinct $a,b\in Y$ and choose $0<r<\mu(q(X))$.
For each $g\in C_p(X,Y)$ put
$$
E_g=q(\{x:g(x)\ne b\}),\qquad
A=\{g:\mu(E_g)\le r\}.
$$
If $g_n\in A$ converges pointwise to $g$, then whenever $g(x)\ne b$
also $g_n(x)\ne b$ eventually, since $\{b\}$ is closed. Hence
$$
E_g\subseteq\bigcup_m\bigcap_{n\ge m} E_{g_n}.
$$
Enlarge each $E_{g_n}$ to a measurable set of measure at most $r$,
using the intersection of countably many measurable supersets whose
measures approach its outer measure. The intersections of the tails
of these enlarged sets increase with $m$ and have measure at most $r$.
Thus the union has measure at most $r$ and $g\in A$.

The constant $a$ is outside $A$, but belongs to its closure. Indeed,
for any finite $F\subseteq X$ choose an open $U$ containing $q(F)$
with $\mu(U)<r$. Complete regularity gives a continuous function
$X\to[0,1]$ zero on $F$ and one off $q^{-1}(U)$, by multiplying the
separating functions for the individual points. Composing with the path
from $a$ to $b$ gives a member of $A$ agreeing with $a$ on $F$.
Thus $A$ is sequentially closed but not closed. $\blacksquare$
