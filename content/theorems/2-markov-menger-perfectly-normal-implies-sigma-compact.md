---
name: A space that is 2-Markov Menger and perfectly normal is σ-compact
kind: implication
hypotheses:
- 2-markov-menger
- perfectly-normal
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T143
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T143 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is 2-Markov Menger](../properties/2-markov-menger.md) and [is perfectly normal](../properties/perfectly-normal.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is completely normal](perfectly-normal-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is R₀](perfectly-normal-implies-r0.md). It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md).

It follows that $X$ [is strategically Menger](2-markov-menger-implies-strategically-menger.md), [is Menger](strategically-menger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md). It follows that $X$ [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).

Thus $X$ [is σ-compact](regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is 2-Markov Menger and is perfectly normal.
* [The fortissimo space of cardinality $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) is 2-Markov Menger and is not σ-compact.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is perfectly normal and is not σ-compact.
