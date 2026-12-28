---
name: 'Nonreflection and small metrizable subspaces'
kind: general
concerns:
  properties: [locally-compact, locally-countable, meta-lindelof, metrizable, pseudonormal]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.of_nonreflection
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 1.5, p. 5'
    note: 'The proposition treats the ordinary ladders for $\kappa\ge\aleph_2$. The disjoint-tail argument also yields pseudonormality and allows labels.'
---
## Statement

Let $\kappa$ be regular uncountable. Let $S\subseteq\kappa$ be a
stationary set of ordinals of countable cofinality. Assume that
for every limit ordinal $\gamma<\kappa$ some closed cofinal subset
of $\gamma$ misses $S$.

For any [labelled ladders](ladder-system-ordinals.md) on $S$, all
bounded sets of tips admit disjoint tails. The space is pseudonormal
and every subspace of cardinality less than $\kappa$ is metrizable,
but the whole space is not meta-Lindelöf.

## Proof

At a limit bound $\gamma$ take the given closed cofinal set $C$.
If $C$ approached a tip $\alpha<\gamma$ from below, $\alpha$
would be the supremum of the nonempty set $C\cap\alpha$, contradicting
closedness and disjointness from $S$. At a successor bound use the
singleton consisting of its predecessor. At zero use the empty set.
Thus the [gap criterion](ladder-system-gaps.md) applies.

Now use [screening on bounded sets](ladder-system-screening.md) and
[metrizability of small subspaces](ladder-system-bounds.md).
[Stationarity](ladder-system-stationarity.md) rules out meta-Lindelöfness. $\blacksquare$
