---
name: 'Monotonically normal $k_1$-spaces of countable tightness are sequential'
kind: implication
hypotheses: [monotonically-normal, k1-space, countable-tightness]
conclusion: sequential
status: lean
lean: TopologyByExample.AlphaMonotone.sequential
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
[$k_1$-space](../properties/k1-space.md) of
[countable tightness](../properties/countable-tightness.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in such a space $X$. Each compact
subspace $K$ is [monotonically normal](subspace-monotonically-normal.md)
and inherits countable tightness. Indeed, a countable subset
witnessing closure at a point of $K$ for a set contained in $K$
still witnesses closure in $K$. Apply the
[neighbourhood selection theorem](monotone-normality-local-selection.md)
to the identity on $K$, using $K$ itself as the countably compact
neighbourhood at each point. Thus $K$ is strictly Fréchet–Urysohn.

If $x$ belongs to the closure of $A\cap K$ in $K$, apply strict
Fréchet selection with each input equal to $A\cap K$. This gives
a sequence converging to $x$ in $K$, hence in $X$. Thus $x\in A$
and $A\cap K$ is closed in $K$. The $k_1$ property makes $A$ closed
in $X$. $\blacksquare$
