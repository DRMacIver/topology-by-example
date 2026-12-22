---
name: The lattice of compact open sets is not homogeneous
status: lean
lean: TopologyByExample.BabelCubeRefinement.babelCube_exists_dense_and_nondense_compact_open
order: 14
---
## Statement

There exist nonempty compact open subsets $U_1, U_2, U_3 \subseteq \mathcal{B}$ such that $U_1$ is
proper and dense in $\mathcal{B}$ while $U_2$ and $U_3$ are disjoint. In particular, no
self-homeomorphism of $\mathcal{B}$ carries $U_1$ onto $U_2$.

## Proof

Choose a factor of $\mathcal{B}$ homeomorphic to the [Sierpiński space](../../sierpinski-space/index.md),
whose open sets are $\emptyset$, $\{1\}$, and $\{0, 1\}$, and let $U_1$ be the preimage of $\{1\}$
under the projection to that factor. Then $U_1$ is nonempty, proper, compact, and open. Given any
nonempty open subset $W \subseteq \mathcal{B}$ and a point $x \in W$, replacing the Sierpiński
coordinate of $x$ by $1$ yields a point $y \in U_1$ whose closure contains $x$; because $W$ is
open, $y \in W$. Hence $U_1$ is dense in $\mathcal{B}$.

Next choose a factor of $\mathcal{B}$ homeomorphic to the three-point connected T₀ space
$V = \{0, 1, 2\}$ whose nontrivial open sets are $\{1\}$, $\{2\}$, and $\{1, 2\}$. Let $U_2$ and
$U_3$ be the preimages of $\{1\}$ and $\{2\}$ under projection to that factor. Both $U_2$ and $U_3$
are nonempty, compact, open, and disjoint.

If $e : \mathcal{B} \to \mathcal{B}$ were a homeomorphism with $e(U_1) = U_2$, then $U_2$ would be
dense in $\mathcal{B}$ and would therefore meet the nonempty open set $U_3$, contradicting
$U_2 \cap U_3 = \emptyset$. $\blacksquare$

Although [every nonempty compact open subset of $\mathcal{B}$ is homeomorphic to $\mathcal{B}$](compact-open-sets.md),
different nonempty proper compact open subsets need not be equivalent under a global
self-homeomorphism of $\mathcal{B}$. In particular, the bounded distributive lattice of compact open
subsets of $\mathcal{B}$ is not ultrahomogeneous, unlike the Fraïssé limit of finite bounded
distributive lattices.
