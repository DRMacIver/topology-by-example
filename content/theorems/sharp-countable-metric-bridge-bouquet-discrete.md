---
name: Metrizability and the size of neighbourhoods in sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, result.metrizable]
  - [~result.homogeneous, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.LiphamSharp.metrizable_of_discrete
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LiphamSharp.metrizable_of_discrete X _ _
  TopologyByExample.MetricBridge.cFrame.closed,
  fun h ↦ by simpa [TopologyByExample.MetricBridge.size_nat] using
  TopologyByExample.LiphamSharp.size_of_homogeneous X
  TopologyByExample.MetricBridge.cFrame.closed h⟩
---
## Statement

For nonempty $X$ the [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md)
is metrizable if $X$ is discrete, and homogeneity of the bouquet implies $|X|\le\mathfrak c$.

## Proof

Write $Y$ for the model, $R$ for the set of shared ports and $\pi$ for the projection
onto $Y$. Write $i_x$ for the inclusion of the copy at $x$.

Suppose $X$ is discrete. Take a [development](metrizable-implies-developable.md) of $Y$.
In each cover replace every member $U$ meeting $R$ by $\pi^{-1}(U)$, and every other
member by all the sets $i_x(U)$. These sets are open, since even at the port attached to
$x$ we may use $\{x\}$ as an open neighbourhood in $X$.

At a shared port, a neighbourhood contains the inverse image of a neighbourhood in $Y$.
Choose a stage of the development for which all cover members containing the port
lie in the latter neighbourhood. All members of the corresponding cover of the bouquet
containing the port then lie in the given neighbourhood. At any other point $i_x(y)$
with neighbourhood $W$, choose a stage where all members containing $y$ lie in
$i_x^{-1}(W)\setminus R$, a neighbourhood since $R$ is closed. The lifted members containing
$i_x(y)$ then belong to this one copy and lie in $W$. This gives a development of the bouquet.
The bouquet is [paracompact Hausdorff](sharp-countable-metric-bridge-bouquet-separation.md),
hence collectionwise normal, so [Bing's criterion](collectionwise-normal-t1-developable-implies-metrizable.md)
gives metrizability.

Every neighbourhood of a shared port contains all points $i_x(z)$ for some fixed $z$
outside the ports. Indeed it contains $\pi^{-1}(U)$ for some open neighbourhood $U$ in $Y$,
and no nonempty open set lies in the discrete set of ports since $Y$ is nondegenerate,
connected and Hausdorff. Thus such a neighbourhood has cardinality at least $|X|$.
A point outside the ports has a neighbourhood in one copy, of size at most
[$|Y|=\mathfrak c$](../spaces/countable-metric-bridge-tree/cardinality-c.md).
Homogeneity carries this neighbourhood to one at a shared port, giving
$|X|\le\mathfrak c$. $\blacksquare$
