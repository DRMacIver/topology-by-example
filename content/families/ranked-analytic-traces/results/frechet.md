---
name: 'The Fréchet–Urysohn criterion'
order: 48
status: lean
lean: TopologyByExample.RankedTrace.frechet_iff
when: [continuous]
---
## Statement

For continuous $r$, the space $L(r)$ is Fréchet–Urysohn if and
only if $X$ is Fréchet–Urysohn.

## Proof

*From the trace to the line.* By the [sequence alternative](sequence-alternative.md)
it suffices to consider $x$ in the closure of $A\cap g[K]$.
This copy is a [closed embedded](embedding.md) $X$. Take the
sequence in the copy.

*From the line to the trace.* The Fréchet–Urysohn property passes to
subspaces. Apply it to the copy with $g$ the identity. $\blacksquare$
