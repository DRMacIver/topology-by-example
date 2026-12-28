---
name: 'Countably pracompact Q-spaces are separable'
kind: implication
hypotheses: [every-subset-gdelta, countably-pracompact]
conclusion: separable
status: lean
lean: TopologyByExample.EverySubsetGDelta.separable_of_countablyPracompact
---
## Statement

A [countably pracompact](../properties/countably-pracompact.md)
[Q-space](../properties/every-subset-gdelta.md) is
[separable](../properties/separable.md).

## Proof

Choose a dense subset $D$ whose sequences have cluster points in $X$.
Write $D=\bigcup_n F_n$ with each $F_n$ closed in $X$, using the
$G_\delta$ representation of $X\setminus D$. Each sequence in $F_n$
has a cluster point in $X$, necessarily in $F_n$ by closedness.
Thus $F_n$ is countably compact. It inherits the Q-space property
and is therefore [countable](countably-compact-every-subset-gdelta-imply-countable.md).
Consequently $D$ is countable. $\blacksquare$
