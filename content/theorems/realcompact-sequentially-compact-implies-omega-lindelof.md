---
name: A space that is realcompact and sequentially compact is ω-Lindelöf
kind: implication
hypotheses:
- realcompact
- sequentially-compact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T156
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T156 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is realcompact](../properties/realcompact.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is countably compact](sequentially-compact-implies-countably-compact.md), [is pseudocompact](countably-compact-implies-pseudocompact.md), and [is compact](realcompact-pseudocompact-implies-compact.md). It follows that $X$ [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md), [is Hausdorff](realcompact-implies-hausdorff.md), and [is T₁](t2-implies-t1.md).

It follows that $X$ [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is ω-Menger](k-menger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is not ω-Lindelöf and is realcompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is sequentially compact.
* [The circle](../spaces/circle/index.md) is realcompact and is sequentially compact.
