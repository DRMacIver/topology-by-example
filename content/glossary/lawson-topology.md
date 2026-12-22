---
name: Lawson topology
aliases: [patch topology, co-compact topology]
topics: [order-and-domain, compactness]
summary: The refinement of the Scott topology by the lower topology on a poset, and the analogous patch topology on a general space.
---
## Definition

Let $(P, \le)$ be a partially ordered set. The **Lawson topology** $\lambda(P)$ on $P$ is the join of the [Scott topology](scott-topology.md) $\sigma(P)$ and the [lower topology](alexandrov-topology.md) $\omega(P)$: it is the coarsest topology containing all Scott-open subsets of $P$ and all complements $P \setminus \uparrow x$ of principal upper sets for $x \in P$.

Because the lower topology separates points from elements below them and the Scott topology separates points from elements not above them, the Lawson topology on any poset is [T₁](../properties/t1.md); on any continuous [dcpo](dcpo.md) it is [Hausdorff](../properties/t2.md).

## Co-compact and patch topologies

For an arbitrary topological space $(X, \tau)$:

- The **co-compact topology** $\tau^k$ has as its closed sets the intersections of families of compact [saturated](specialisation-preorder.md) subsets of $(X, \tau)$ (or, in spaces that are [coherent](../properties/coherent.md), the complements of compact saturated sets form a base for $\tau^k$).
- The **patch topology** $\tau^{\mathrm{patch}}$ is the join of $\tau$ and $\tau^k$.

On a [spectral](../properties/spectral.md) space, the patch topology is a [Stone space](../properties/stone-space.md), and the original topology can be recovered from the patch topology together with the specialisation order.
