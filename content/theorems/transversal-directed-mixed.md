---
name: 'Failure of both transversal dichotomies at the tuple of grid corners'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.mixed
---
## Statement

Let $I$ be nonempty. Take [groupwise dense ideals directed modulo
finite sets for families of size below $\mathfrak b$](transversal-directed-bounds.md)
on $\mathbb N$, one $\mathcal J_i$ for each $i\in I$, whose
intersection consists of the finite sets. For each $i$ fix a
sequence $(L_{i,\xi})_{\xi<\mathfrak b}$ in $\mathcal J_i$ with
$E\subseteq^*L_{i,\xi}$ for each $E\in\mathcal J_i$ and all
sufficiently large $\xi$ depending on $E$.

Form the [grid spaces $Y_i$](transversal-directed-grid.md) using
these sequences and a common choice of
[strips and test indices](transversal-directed-strips.md).
At the tuple of corners in $\prod_{i\in I}Y_i$, both the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies fail.

## Proof

Let $x_i=(0,0)$ for every $i$. Map $d\in\mathbb N^2$ to the tuple
$p(d)$ with value $d$ in each coordinate. This map is injective
since $I$ is nonempty.

If $p[A]\to x$, projection to coordinate $i$ gives $A\to x_i$
in $Y_i$. Conversely, suppose $A\to x_i$ in every $Y_i$. For
any basic neighbourhood of $x$ there are only finitely many
coordinate conditions, each violated by only finitely many
$d\in A$. Their union accounts for every point of $p[A]$ outside
that neighbourhood. Thus $p[A]\to x$.

This is exactly the convergence equivalence required for the
[common grid obstruction](transversal-directed-joint.md).
$\blacksquare$
