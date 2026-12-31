---
name: 'Countable tightness, sequentiality and radial properties at infinity'
kind: general
concerns:
  properties: [countably-compact, compact, countable-tightness, sequential, pseudoradial, radial, countably-paracompact, normal, r0, alpha-4, countable-fan-tightness, countable-strong-fan-tightness]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.cover_transfers
---
## Statement

Suppose every closed [countably compact](../properties/countably-compact.md)
subspace of $X$ is [compact](../properties/compact.md). Write $X^*$
for the [one-point compactification](../operators/one-point-compactification.md)
of $X$.

* [Countable tightness](../properties/countable-tightness.md),
  [sequentiality](../properties/sequential.md) and
  [pseudoradiality](../properties/pseudoradial.md) each pass from $X$
  to $X^*$.
* If $X$ is [countably paracompact](../properties/countably-paracompact.md)
  or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md),
  then [radiality](../properties/radial.md) also passes to $X^*$.
  Under this additional hypothesis, if $X^*$ has
  [$\alpha_4$](../properties/alpha-4.md), then
  [countable fan tightness](../properties/countable-fan-tightness.md)
  and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  each pass to $X^*$.

## Proof

For countable tightness use the [closed $\omega$-bounded subspace
test](one-point-tightness-closed-omega-bounded-test.md). Such a subspace
is countably compact, since each sequence has a cluster point in the
compact closure of its range.

For sequentiality or pseudoradiality, take a set $A\subseteq X^*$
which contains the limits of all its sequences or all its transfinite
sequences, respectively. The trace $F=A\cap X$ is closed in $X$
by the corresponding property of $X$. If $\infty\in A$, this already
makes $A$ closed. Otherwise $F=A$. If $F$ were noncompact, it would
fail countable compactness. A sequence in $F$ without a cluster point
in $F$ also has none in $X$, since $F$ is closed. It eventually
avoids each compact set, since infinitely many visits to a compact
set would give a cluster point. It therefore converges to $\infty$,
a contradiction. Thus $F$ is closed and compact in $X$, hence closed
in $X^*$.

For the remaining properties, ordinary points use the open subspace
$X$. Under the additional hypothesis every set accumulating at
$\infty$ [contains a sequence converging there](one-point-closed-countably-compact-escape.md).
This gives radiality at $\infty$.

For either fan property, suppose $\infty\in\overline{A_n}$ for every
$n$. Choose a sequence in each $A_n$ converging to $\infty$. By
[$\alpha_4$](alpha-4-subsequence-diagonal.md), we can take one point
from each of infinitely many distinct rows, in order, to obtain a
sequence converging to $\infty$. Choose any one point in each
remaining $A_n$. The chosen points still have $\infty$ in their
closure, as required. $\blacksquare$
