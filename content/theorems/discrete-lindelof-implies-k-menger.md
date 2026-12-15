---
name: A space that is discrete and Lindelöf is k-Menger
kind: implication
hypotheses:
- discrete
- lindelof
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T585
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T585 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is discrete](../properties/discrete.md) and [is Lindelöf](../properties/lindelof.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is weakly locally compact](discrete-implies-weakly-locally-compact.md), [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md).

Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is discrete and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) is discrete and is Lindelöf.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Menger and is Lindelöf.
