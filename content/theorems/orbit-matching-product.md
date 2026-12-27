---
name: 'A product chart from uniquely matched orbits'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.exists_homeomorph_graph_of_uniqueOrbitMatching
---
## Statement

Let $(b,x)\mapsto F_b(x)$ be continuous from $P\times X$ to $X$, for
$P$ Hausdorff and $X$ metric. Let $D\subseteq P$ be compact, let $a\in P$,
and let $K_b$ be nonempty compact sets varying continuously on $D$ for
the Hausdorff metric. Fix $\delta\in\mathbb R$. Suppose that, for each $b\in D$, the condition
$$
d(F_a^n(x),F_b^n(y))\le\delta\qquad(n\ge0)
$$
gives a unique match in either direction between $K_a$ and $K_b$.
Then sending $(b,x)$ to $(b,y)$ by this match is a homeomorphism
from $D\times K_a$ to $\{(b,y):b\in D,\ y\in K_b\}$.

## Proof

Both spaces are compact Hausdorff. For compactness of the second,
take an open cover and cover each fibre by finitely many open
rectangles refining the cover. Their union still covers all the
fibres over a neighbourhood of that parameter, by upper semicontinuity.
Use compactness of $D$.

Matching is a closed relation between the two spaces. Equality of
parameters is closed, as is each of the distance inequalities.
Both projections from the relation are continuous bijections between
compact Hausdorff spaces and hence homeomorphisms. $\blacksquare$
