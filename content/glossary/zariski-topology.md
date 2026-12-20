---
name: Zariski topology
aliases: [prime spectrum, Spec]
topics: [order-and-domain, basics]
summary: The topology on the set of prime ideals of a commutative ring whose closed sets are the zero loci of ideals.
---
## Definition

Let $R$ be a commutative ring with unity, and let $\operatorname{Spec}(R)$ denote the set of all prime ideals of $R$. For each subset $E \subseteq R$, define
$$V(E) = \{\mathfrak{p} \in \operatorname{Spec}(R) : E \subseteq \mathfrak{p}\}.$$
The **Zariski topology** on $\operatorname{Spec}(R)$ is the topology whose closed sets are precisely the sets $V(E)$ as $E$ ranges over subsets (equivalently, ideals) of $R$. They satisfy $V(R) = \emptyset$, $V(\{0\}) = \operatorname{Spec}(R)$, $\bigcap_{i} V(I_i) = V\bigl(\bigcup_i I_i\bigr)$, and $V(I) \cup V(J) = V(I \cap J) = V(IJ)$.

For each $f \in R$, the complement $D(f) = \operatorname{Spec}(R) \setminus V(\{f\}) = \{\mathfrak{p} \in \operatorname{Spec}(R) : f \notin \mathfrak{p}\}$ is a *principal open set*; these sets form a base of compact open sets for the Zariski topology.

## Topological structure

In $\operatorname{Spec}(R)$, the [specialisation order](specialisation-preorder.md) is reverse inclusion of prime ideals: $\mathfrak{p} \le_\tau \mathfrak{q} \iff \mathfrak{q} \subseteq \mathfrak{p}$, because $\overline{\{\mathfrak{p}\}} = V(\mathfrak{p})$. The [irreducible closed sets](irreducible-closed-set.md) are precisely the sets $V(\mathfrak{p})$ for $\mathfrak{p} \in \operatorname{Spec}(R)$, each with unique generic point $\mathfrak{p}$.

Consequently, $\operatorname{Spec}(R)$ is always a [spectral](../properties/spectral.md) space (compact, [sober](../properties/sober.md), with a base of compact open sets closed under finite intersections). Conversely, Hochster's theorem states that every spectral space is homeomorphic to $\operatorname{Spec}(R)$ for some commutative ring $R$. Examples include the [prime ideal topology](../spaces/prime-ideal-topology/index.md) on $\operatorname{Spec}(\mathbb{Z})$ and [$\operatorname{Spec}(\mathbb{R})$](../spaces/spec-reals/index.md).
