---
name: Disjoint closures in cut-point spaces
kind: implication
hypotheses: [cut-point-space]
conclusion: ~anti-urysohn
status: lean
lean: TopologyByExample.ForbiddenTriples.not_antiUrysohn_of_cutPointSpace
---
## Statement

No [cut-point space](../properties/cut-point-space.md) is
[anti-Urysohn](../properties/anti-urysohn.md).

## Proof

Choose a [closed point](cut-point-space-implies-has-closed-point.md)
$p$ and separate its complement into nonempty open sets $U,V$.
By the [splitting argument for quasi-H-closed spaces](cut-point-space-implies-not-quasi-h-closed.md),
$U\cup\{p\}$ is connected and $V$ contains a closed point $q$.

Separate the complement of $q$ into nonempty open sets $S,T$.
By connectedness we can label the sides so that $U\cup\{p\}\subseteq S$.
Then $\overline T\subseteq X\setminus S\subseteq V$, whereas
$\overline U\subseteq X\setminus V$. Thus the nonempty open sets $U,T$
have disjoint closures. $\blacksquare$
