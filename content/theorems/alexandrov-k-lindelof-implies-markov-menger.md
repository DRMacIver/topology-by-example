---
name: A space that is Alexandrov and k-Lindelöf is Markov Menger
kind: implication
hypotheses:
- alexandrov
- k-lindelof
conclusion: markov-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T642
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T642 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Alexandrov](../properties/alexandrov.md) and [is k-Lindelöf](../properties/k-lindelof.md), then $X$ [is Markov Menger](../properties/markov-menger.md).

## Proof

$X$ [is Lindelöf](k-lindelof-implies-lindelof.md), [is locally compact](alexandrov-implies-locally-compact.md), and [is weakly locally compact](locally-compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md) and [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md).

Thus $X$ [is Markov Menger](sigma-relatively-compact-implies-markov-menger.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is Alexandrov and is k-Lindelöf.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is Alexandrov and is not Markov Menger.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is k-Lindelöf and is not Markov Menger.
