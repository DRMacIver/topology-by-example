---
name: 'Compact neighbourhood closures in W-spaces from $\alpha_4$ at infinity'
kind: general
concerns:
  properties: [w-space, compact, sequential, alpha-4, locally-relatively-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.relative_at_of_four
---
## Statement

Let $X$ be a [$W$-space](../properties/w-space.md) in which every
countable [compact](../properties/compact.md) set has compact closure.
Suppose its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [sequential](../properties/sequential.md) and has
[$\alpha_4$](../properties/alpha-4.md). At each point of $X$ with
a base of closed neighbourhoods, there is an open neighbourhood
with compact closure, as required for
[local relative compactness](../properties/locally-relatively-compact.md).

## Proof

Suppose $x$ has a closed neighbourhood base but no open neighbourhood
with compact closure. In any neighbourhood of $x$ choose a closed
neighbourhood $F$. It cannot be compact since it contains the closure
of its interior. Thus $F$ fails to be closed in $X^*$. By sequentiality
some sequence in $F$ converges outside it, necessarily to $\infty$.

Containing such a sequence is a property inherited by supersets and
witnessed by a countable set. The [shrinking countable witnesses lemma](w-space-decreasing-witnesses.md)
therefore gives decreasing sets $B_n$ eventually inside every
neighbourhood of $x$, with a sequence converging to $\infty$ in each.
By [diagonal selection](alpha-4-subsequence-diagonal.md), choose
strictly increasing $n_i$ and $x_i\in B_{n_i}$ with $x_i\to\infty$.

Yet $x_i\to x$ in $X$, so $\{x\}\cup\{x_i:i\in\mathbb N\}$ is
countable and compact. Its closure in $X$ is compact by hypothesis.
The complement of this closure in $X^*$ contradicts $x_i\to\infty$. $\blacksquare$
