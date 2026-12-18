---
name: The lattice of compact open sets is not homogeneous
status: lean
lean: TopologyByExample.BabelCubeRefinement.connectedBabelCube_exists_dense_and_nondense_compact_open
order: 19
---
## Statement

There exist nonempty compact open subsets $U_1, U_2, U_3 \subseteq \mathcal{C}$ such that $U_1$ is
proper and dense in $\mathcal{C}$ while $U_2$ and $U_3$ are disjoint. In particular, no
self-homeomorphism of $\mathcal{C}$ carries $U_1$ onto $U_2$.

## Proof

Choose a factor of $\mathcal{C}$ homeomorphic to the [Sierpiński space](../../sierpinski-space/index.md),
whose open sets are $\emptyset$, $\{1\}$, and $\{0, 1\}$, and let $U_1$ be the preimage of $\{1\}$
under the projection to that factor. Then $U_1$ is nonempty, proper, compact, and open. Given any
nonempty open subset $W \subseteq \mathcal{C}$ and a point $x \in W$, replacing the Sierpiński
coordinate of $x$ by $1$ yields a point $y \in U_1$ whose closure contains $x$; because $W$ is
open, $y \in W$. Hence $U_1$ is dense in $\mathcal{C}$.

Next choose a factor of $\mathcal{C}$ homeomorphic to the three-point connected T₀ space
$V = \{0, 1, 2\}$ whose nontrivial open sets are $\{1\}$, $\{2\}$, and $\{1, 2\}$. Let $U_2$ and
$U_3$ be the preimages of $\{1\}$ and $\{2\}$ under projection to that factor. Both $U_2$ and $U_3$
are nonempty, compact, open, and disjoint.

If $e : \mathcal{C} \to \mathcal{C}$ were a homeomorphism with $e(U_1) = U_2$, then $U_2$ would be
dense in $\mathcal{C}$ and would therefore meet the nonempty open set $U_3$, contradicting
$U_2 \cap U_3 = \emptyset$. $\blacksquare$

By Stone duality for spectral spaces, self-homeomorphisms of $\mathcal{C}$ correspond to lattice
automorphisms of its bounded distributive lattice of compact open subsets. Because $U_1$ and $U_2$
generate isomorphic three-element bounded sublattices $\{\emptyset, U_i, \mathcal{C}\}$ yet lie in
different orbits of the automorphism group, this lattice is not ultrahomogeneous and therefore not
isomorphic to the Fraïssé limit of finite bounded distributive lattices.
