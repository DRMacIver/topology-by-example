---
name: A space that is Markov k-Rothberger and regular is strongly paracompact
kind: implication
hypotheses:
- markov-k-rothberger
- regular
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T181
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T181 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is Markov k-Rothberger](../properties/markov-k-rothberger.md) and [is regular](../properties/regular.md), then $X$ [is strongly paracompact](../properties/strongly-paracompact.md).

## Proof

$X$ [is hemicompact](markov-k-rothberger-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). Thus $X$ [is strongly paracompact](regular-lindelof-implies-strongly-paracompact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Markov k-Rothberger and is regular.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is Markov k-Rothberger and is not strongly paracompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is regular and is not strongly paracompact.
