---
name: Iliadis absolute
arity: 1
lean: TopologyByExample.IliadisAbsolute.Space {arg1}
notation: E({arg1})
phrase: the Iliadis absolute of {arg1}
---
## Definition

Let $\mathrm{RO}(X)$ be the complete Boolean algebra of regular open subsets of a space $X$, and let $S(\mathrm{RO}(X))$ be its Stone space of ultrafilters, realised as the closed subspace of Boolean homomorphisms $\mathrm{RO}(X) \to \{0, 1\}$ in $\{0, 1\}^{\mathrm{RO}(X)}$. The **Iliadis absolute** (or **Gleason cover**) $E(X)$ is the subspace of $X \times S(\mathrm{RO}(X))$ consisting of all pairs $(x, u)$ such that $u(A) = 1$ whenever $A \in \mathrm{RO}(X)$ and $x \in A$.

## Notes

The first-coordinate projection $\pi : E(X) \to X$ is a closed continuous surjection with compact fibres, while the second-coordinate projection embeds $E(X)$ densely into the compact extremally disconnected space $S(\mathrm{RO}(X))$ whenever $X$ is regular and Hausdorff. Consequently, $E(X)$ is [Hausdorff, regular, and extremally disconnected](../theorems/iliadis-absolute-separation.md) for regular Hausdorff $X$, preserves [$\sigma$-compactness and non-compactness](../theorems/iliadis-absolute-compactness.md), preserves and reflects the [countable chain condition](../theorems/iliadis-absolute-ccc.md) (and preserves non-separability), and has [cardinality at most $2^{\mathfrak{c}}$](../theorems/iliadis-absolute-cardinality.md) whenever $X$ is Hausdorff, ccc, and of weight at most $\mathfrak{c}$.
