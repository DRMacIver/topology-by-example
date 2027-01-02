---
name: "KC square, Paracompact implies Sober"
kind: implication
hypotheses: [kc-square, paracompact]
conclusion: sober
status: lean
lean: TopologyByExample.KCSquareSober.soberSpace_of_paracompactSpace
---
## Statement

Every [paracompact](../properties/paracompact.md) space with a [KC square](../properties/kc-square.md) is [sober](../properties/sober.md).

## Proof

Let $X$ be paracompact, and suppose that every compact subset of $X \times X$ is closed.
Then [every compact subset of $X$ is closed](kc-square-implies-kc.md), so points are closed in
$X$. Let $F$ be a nonempty [irreducible closed](../glossary/irreducible-closed-set.md)
subset of $X$. We show that $F$ is a single point, which is then its unique generic point.

The subspace $F$ is [paracompact](closed-subspace-paracompact.md) and
[hyperconnected](../properties/hyperconnected.md), so
[it is compact](paracompact-hyperconnected-implies-compact.md). Its diagonal
$\Delta = \{(z, z) : z \in F\}$ is the image of $F$ under a continuous map, so it is compact,
and therefore closed in $X \times X$.

Suppose that $x$ and $y$ are distinct points of $F$. Then $(x, y) \notin \Delta$, so there are
open sets $U \ni x$ and $V \ni y$ of $X$ such that $U \times V$ misses $\Delta$, that is,
$U \cap V \cap F = \emptyset$. So $U \cap F$ and $V \cap F$ are disjoint nonempty open subsets
of $F$, contradicting irreducibility. $\blacksquare$
