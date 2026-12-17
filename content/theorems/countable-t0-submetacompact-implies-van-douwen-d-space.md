---
name: Countable submetacompact T₀ spaces are D-spaces
kind: implication
hypotheses: [countable, t0, submetacompact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_countable_t0_submeta
---
## Statement

Every [countable](../properties/countable.md) [submetacompact](../properties/submetacompact.md)
[T₀](../properties/t0.md) space is a [D-space](../properties/van-douwen-d-space.md).

## Proof

For each $x$ the set $F = \overline{\{x\}}$ is compact. Indeed, extend a cover
of $F$ by open sets of the ambient space to a cover of the space by adding
$X \setminus F$. Take an open cover refining this one in which only finitely
many members contain $x$. Every open set meeting $F$ contains $x$, so those
finitely many members cover $F$ and each lies in an original cover member.
Thus $F$ [has a closed point](compact-t0-nonempty-implies-has-closed-point.md),
which is closed in $X$ as well.

Fix a neighbourhood assignment $N$. Enumerate the points and, on reaching
$x$, choose a closed point $p$ in $\overline{\{x\}}$. Add $p$ to the kernel
unless some previously selected $q$ has $p \in N(q)$. Either way an assigned
open set covering $p$ also covers $x$.

Each selected $N(q)$ misses every later selection, so it meets the kernel
in only finitely many closed points. These open sets cover $X$. Every subset
of the kernel is therefore closed locally on an open cover, hence closed in
$X$. This makes the kernel closed and discrete. $\blacksquare$
