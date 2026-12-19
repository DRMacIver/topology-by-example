---
name: Coarsening a nontrivial connected compact metrizable space
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, connected, sequential, weak-hausdorff]
status: lean
lean: TopologyByExample.CocountableAt.not_sequential_not_weakHausdorff
---
## Statement

If $X$ is a nontrivial [connected](../properties/connected.md)
[compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space, its
[cocountable coarsening](../operators/cocountable-coarsening.md)
at any mark $p$ is neither [sequential](../properties/sequential.md)
nor [weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

The space $X$ has no isolated point, so by Baire's theorem it
is uncountable. Each countable intersection of open neighbourhoods
of $p$ in the coarsening has countable complement and hence
cannot be $\{p\}$. The new topology therefore differs from
the original metrizable one.

If the new topology were sequential, the inverse identity would
be continuous by [agreement of sequences and limits](cocountable-coarsening-sequential-input.md).
If the new space were weak Hausdorff, each closed subset of the
original space would be closed in the coarsening as the continuous
image of a compact Hausdorff space. Either case would force the
two topologies to be equal. $\blacksquare$
