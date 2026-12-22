---
name: 'Compact T₀ spaces are D-spaces'
kind: implication
hypotheses: [compact, t0]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_compact_t0
---
## Statement

Every [compact](../properties/compact.md) [$T_0$](../properties/t0.md)
space is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Let $N$ be a neighbourhood assignment. The sets $N(x)$ for closed
points $x$ cover the space. Indeed, if their complement were nonempty,
it would be a compact $T_0$ space and so have a closed point.
This point would also be closed in the whole space, a contradiction.

By compactness finitely many of the sets suffice. The corresponding
closed points form a closed discrete set, since every subset is a
finite union of closed singletons. $\blacksquare$
