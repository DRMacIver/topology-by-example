---
name: 'Ordinal sequences bounded by their tips'
kind: general
concerns:
  properties: [locally-countable, locally-compact, meta-lindelof, metrizable]
status: lean
lean: TopologyByExample.LadderSystems.InitialSystem.reflection_failure
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, pp. 26–27, conditions (6.1) and (6.2), Proposition 6.3 and Claim 6.3.1'
    note: 'The hypotheses are the disjoint-tail principle ADS⁻. The original space uses a singleton label set.'
---
## Statement

Let $\kappa$ be regular uncountable and let $S\subseteq\kappa$ be
stationary. For each $\alpha\in S$ take a strictly increasing sequence
$s_\alpha$ below $\alpha$, possibly with supremum less than $\alpha$.
Suppose that for each $\gamma<\kappa$ the sequences indexed by
$\alpha\le\gamma$ have pairwise disjoint tails.

Take $\kappa\times T$ as the nodes and label the $n$th rung
$(s_\alpha(n),t(n))$ using any $t:\mathbb N\to T$.
The resulting space is locally compact and locally countable.
Every subspace of size less than $\kappa$ is metrizable,
although the space itself is not meta-Lindelöf.

## Proof

Any two ladders occur together in a bounded family. Choose disjoint
tails and then shorten one of them to avoid also the omitted
finite part of the other. This verifies almost disjointness and
gives a [ladder system space](../families/ladder-systems/index.md).
It is [locally compact](../families/ladder-systems/values/locally-compact.md)
and [locally countable](../families/ladder-systems/values/locally-countable.md).

For any subspace of size less than $\kappa$ the tips are bounded.
Choose disjoint tails up to a bound and use the
[subspace criterion](../families/ladder-systems/results/subspaces.md).
The [pressing down argument](ladder-system-stationarity.md) still
applies to the entire system, since it only uses
$s_\alpha(n)<\alpha$ and countably many possible labels.
Hence disjoint tails on the whole system are impossible,
ruling out [meta-Lindelöfness](../families/ladder-systems/results/metric.md). $\blacksquare$
