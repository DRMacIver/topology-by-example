---
name: 'The exact test for cofinite capture on every row at a product point'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.allRowsAt_pi_iff
---
## Statement

Fix $x\in X=\prod_{i\in I}X_i$. Write $R(x)$ for the set of indices
where $x_i$ has a proper neighbourhood, one different from $X_i$.
Then [cofinite capture on every row](transversal-all-rows.md) holds
at $x$ if and only if it holds at every $x_i$ and $|R(x)|<\mathfrak b$,
the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

*From the coordinates to the product.* On the set $X$ take the
topology $\tau_i$ induced by $\pi_i:X\to X_i$ for each $i\in R(x)$.
Cofinite capture on every row
[passes to these induced topologies](transversal-all-rows-inducing.md)
at $x$.

A set $A\subseteq X$ converges to $x$ in $\tau_i$ exactly when
for every neighbourhood $U$ of $x_i$ the set
$$
 \{z\in A\mid z_i\notin U\}
$$
is finite. The same test is automatic for $i\notin R(x)$.
The tests together give convergence in the product, since each
basic neighbourhood restricts finitely many coordinates. Conversely,
each test follows by considering just that coordinate. This also
covers $R(x)=\emptyset$. The
[common refinement theorem](transversal-all-rows-joint.md) now
applies to the $|R(x)|$ topologies.

*From the product to the coordinates and the bound.* Varying just
coordinate $i$ embeds $X_i$ into $X$, taking $x_i$ to $x$. Passage
to induced topologies gives the assertion at $x_i$. Cofinite capture
on every row implies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
at $x$ by restricting to disjoint rows. Thus the
[obstruction at the given point](transversal-groupwise-obstruction.md)
forces $|R(x)|<\mathfrak b$. $\blacksquare$
