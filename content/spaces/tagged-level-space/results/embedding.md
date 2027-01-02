---
name: 'A subspace of the tagged level compactum'
order: 3
status: lean
lean: TopologyByExample.TaggedLevels.Space.embedding
---
## Statement

The map sending $0$ to $\infty$ and each positive integer to itself
is a topological embedding of the tagged level space into the
[tagged level compactum](../../tagged-level-compactum/index.md).

## Proof

The map is injective and all positive integers are isolated in both
spaces. A neighbourhood of $\infty$ misses only points of finitely
many traces and finitely many further integers among the natural
points, by the [compact cover argument](../../tagged-level-compactum/results/convergence.md).
Conversely, each trace together with its tip is compact, so one may
omit any finite collection of traces and finitely many extra integers
in a neighbourhood of $\infty$. Adding back any desired isolated
integers preserves openness. This gives exactly the
[neighbourhoods at $0$](neighbourhoods.md) as preimages. $\blacksquare$
