---
name: Bihomogeneity of homogeneous metrizable strongly locally homogeneous spaces
kind: implication
hypotheses: [metrizable, homogeneous, strongly-locally-homogeneous]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.bihomogeneous_of_metrizable_homogeneous_slh
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[metrizable](../properties/metrizable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Any two points in distinct components admit a
[clopen separator](strongly-locally-homogeneous-implies-connected-quasicomponents.md).
If $x\in U$, $y\notin U$ for a clopen set $U$ and $f(x)=y$, the clopen
set $V=U\setminus f^{-1}[U]$ contains $x$ and misses its image.
Interchange $V$ and $f[V]$ by $f$ and its inverse, fixing the rest.

If there is a pair of distinct points in a single component,
[all components are open](homogeneous-slh-nontrivial-component-implies-open-components.md).
Each inherits [strong local homogeneity](open-subspace-strongly-locally-homogeneous.md)
and is therefore [strongly 2-homogeneous](connected-metrizable-slh-implies-strongly-2-homogeneous.md).
An interchange within a component extends by the identity elsewhere.
$\blacksquare$
