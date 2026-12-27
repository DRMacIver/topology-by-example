---
name: 'Stationary sets of tips prevent metrizability'
kind: general
concerns:
  properties: [metrizable, meta-lindelof, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.not_separated
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 1.5, p. 5'
    note: 'The pressing down obstruction there applies to ordinary ladders. Recording the rung number still leaves only countably many possible labels.'
---
## Statement

Let $\kappa$ be a regular uncountable cardinal and let
$S\subseteq\kappa$ be a stationary set of ordinals of countable
cofinality. For any [labelled ladders](ladder-system-ordinals.md)
on $S$ no cutoff separates all the tips. In particular their space
is neither metrizable nor meta-Lindelöf and has no point-countable basis.

## Proof

Suppose a cutoff $f$ gives pairwise disjoint tails.
The first coordinate of the first retained node at $p_\alpha$ is
$s_\alpha(f(\alpha))<\alpha$. By the pressing down lemma this
coordinate is constant on a stationary subset of $S$.
That subset is uncountable, since it is cofinal in $\kappa$.
But the second coordinate is $t(f(\alpha))$, with only countably
many possibilities. Two of the selected nodes must therefore
coincide. The topological conclusions follow from the
[common separation criterion](../families/ladder-systems/results/metric.md). $\blacksquare$
