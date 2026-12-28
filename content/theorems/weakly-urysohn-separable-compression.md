---
name: 'Countably many tests from the deleted square'
kind: general
concerns:
  properties: [separable, separable-compression]
status: lean
lean: TopologyByExample.UrysohnSeparators.Weak.compression
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 4.2(3), author copy p. 7'
    note: 'The theorem states submetrizability and hence continuous Urysohn separation.'
---
## Statement

Every separable [weakly continuously Urysohn space](continuously-urysohn-weakly.md)
admits a [separable compression](../properties/separable-compression.md).

## Proof

The square of a separable space is separable. Its open subspace
of distinct ordered pairs is therefore separable too. Choose a
countable dense subset $D$ of this subspace. For a joint separator
$\eta$, the map
$$
 z\longmapsto(\eta(p,z))_{p\in D}
$$
is continuous. If $x,y$ have the same image then the functions
$p\mapsto\eta(p,x)$ and $p\mapsto\eta(p,y)$ agree on $D$, hence
on the entire deleted square. For $x\ne y$ this contradicts their
values at $(x,y)$. The map is therefore injective. Pull back the
topology of its image in the separable metric space $\mathbb R^D$. $\blacksquare$
