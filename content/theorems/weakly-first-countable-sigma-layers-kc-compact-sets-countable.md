---
name: 'Countable compact subsets in weakly first countable weakly σ-discrete KC-spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, kc-space]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_layers_of_kc
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[KC-space](../properties/kc-space.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each singleton is compact, hence closed. For any compact $K$,
the nonisolated points of $K$ form a countable set by the
[closed countably compact subspace argument](weak-base-weakly-sigma-discrete-countably-compact-traces.md),
since $K$ is closed and each point isolated in the ambient space remains
isolated in $K$. Apply the [countable trace lemma](weak-base-countable-trace.md)
to $K$ with $U=X$ and $V=K$. $\blacksquare$
