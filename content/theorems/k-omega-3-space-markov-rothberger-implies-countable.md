---
name: A space that is a $k_{\omega,3}$-space and Markov Rothberger is countable
kind: implication
hypotheses:
- k-omega-3-space
- markov-rothberger
conclusion: countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T698
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T698 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is countable](../properties/countable.md).

## Proof

$X$ [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md), [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md).

Thus $X$ [is countable](t1-markov-rothberger-implies-countable.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not countable and is a $k_{\omega,3}$-space.
* [The right order topology on $\mathbb{R}$](../spaces/right-order-reals/index.md) is not countable and is Markov Rothberger.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Markov Rothberger.
