---
name: 'First countability from weak first countability in countably paracompact Fréchet–Urysohn nodec spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, frechet-urysohn, nodec, compact-sets-countable]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.first_of_weak_nodec
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and
[nodec](../properties/nodec.md).
If [all compact subsets are countable](../properties/compact-sets-countable.md),
then $X$ is [first countable](../properties/first-countable.md).

## Proof

By [the nodec selection theorem](weak-countably-paracompact-nodec-alpha-1.md),
$X$ has $\alpha_1$ and hence $\alpha_4$.
Since [subspaces are nodec](subspace-nodec.md), every countably compact
subspace is [compact](nodec-countably-compact-imply-compact.md), so is
countable by hypothesis.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
