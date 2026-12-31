---
name: 'Compact neighbourhood closures in W-spaces from fan tightness at infinity'
kind: general
concerns:
  properties: [w-space, compact, countable-fan-tightness, locally-relatively-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.relative_of_fan
---
## Statement

Suppose $X$ is a [$W$-space](../properties/w-space.md) in which each
countable [compact](../properties/compact.md) subset has compact closure.
If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Suppose $x\in X$ has no open neighbourhood with compact closure.
Then each neighbourhood accumulates at $\infty$, since otherwise
it would lie in a closed compact subset of $X$. By
[countable tightness](countable-fan-tightness-implies-countable-tightness.md)
each neighbourhood contains a countable set accumulating at $\infty$.

Apply the [shrinking countable witnesses lemma](w-space-decreasing-witnesses.md)
to obtain decreasing sets $B_n$ eventually inside every neighbourhood
of $x$, each still accumulating at $\infty$. Choose finite
$F_n\subseteq B_n$ whose union accumulates at $\infty$.

The set $K=\{x\}\cup\bigcup_n F_n$ is countable and compact. In any
open cover of $K$ a member containing $x$ leaves only finitely many
points uncovered. The closure of $K$ in $X$ is compact by assumption,
so its complement in $X^*$ is a neighbourhood of $\infty$ missing
all the $F_n$, a contradiction. $\blacksquare$
