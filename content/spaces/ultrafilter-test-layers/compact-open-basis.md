---
value: true
status: lean
lean: TopologyByExample.TestLayerColumns.prespectral
---
The ultrafilter space $Q$ is compact. If a cover by basic clopens
$\widehat A$ had no finite subcover, the complements of the sets $A$
would have the finite intersection property. An ultrafilter extending
them would be missed by the cover. Thus $Q$ has a compact open basis.
Each closed subspace $K_i$ inherits such a basis by restriction.
The same holds for the sum $B$ of their copies.

Let $U$ be open in $X$. At points of $U\cap Q$ use the compact open
basis of $Q$. For $x\in U\cap B$, choose a compact open neighbourhood
$V$ of $p(x)$ in $Q$ contained in $U$. Since $p$ is continuous on each
summand, it is continuous. Choose a compact open neighbourhood $W$ of
$x$ in $B$ contained in $(U\cap B)\cap p^{-1}(V)$. Then $V\cup W$ is
a compact open neighbourhood of $x$ in $X$ contained in $U$.
$\blacksquare$

Thus $X$ is [locally compact](../../theorems/compact-open-basis-implies-locally-compact.md)
and [core-compact](../../theorems/locally-compact-implies-core-compact.md).
Together with [well-filteredness](sober.md), local compactness gives
the [Baire property](../../theorems/locally-compact-well-filtered-implies-baire.md).
