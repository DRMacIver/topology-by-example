---
name: 'The unrestricted full dichotomy at a product point and the groupwise density number'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFullAt_pi_iff_of_groupwise
---
## Statement

Fix $x\in X=\prod_{i\in I}X_i$. Put
$$
 \begin{aligned}
 R(x)&=\{i\mid x_i\text{ has a neighbourhood different from }X_i\},\\
 J(x)&=\{i\mid \text{cofinite capture on every row fails at }x_i\}.
 \end{aligned}
$$
The [capture condition](transversal-all-rows.md) concerns arbitrary
rows, including overlaps. Suppose that
$$
 |R(x)|<\mathfrak b\quad\Longrightarrow\quad |J(x)|<\mathfrak g,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

Then the [unrestricted full dichotomy](transversal-overlap.md) holds
at $x$ if and only if it holds at every $x_i$ and $|R(x)|<\mathfrak b$.

## Proof

*From the coordinates to the product.* We use the
[passage to induced topologies](transversal-overlap-inducing.md)
at individual points. Indeed, suppose $f:Z\to Y$ induces the
topology of $Z$ and the unrestricted dichotomy holds at $f(z)$.
Give $\mathbb N$ the indiscrete topology. The map
$(w,n)\mapsto f(w)$ induces the topology of $Z\times\mathbb N$.
The [fibre multiplicity test](transversal-full-fibres.md) gives
the ordinary full dichotomy at $(z,0)$. Applying the same test to
the first projection, whose fibres are infinite, gives the
unrestricted dichotomy at $z$.

Give $X$ the separate topologies induced by $\pi_i$ for $i\in R(x)$.
Each has the unrestricted dichotomy at $x$. Also,
[cofinite capture on every row lifts](transversal-all-rows-inducing.md)
from $x_i$, so failures occur only at indices in $J(x)$. These
topologies [jointly test convergence at $x$](transversal-groupwise-all-rows.md).
The assumed implication now gives the two bounds needed for the
[common refinement theorem](transversal-groupwise-joint.md).

*From the product to the coordinates and the bound.* Holding the
other coordinates fixed at their values in $x$ embeds each factor
into $X$. The pointwise passage to induced topologies gives the
unrestricted dichotomy at $x_i$. The unrestricted dichotomy at $x$
includes the disjoint test, so the
[local obstruction](transversal-groupwise-obstruction.md) forces
$|R(x)|<\mathfrak b$. $\blacksquare$
