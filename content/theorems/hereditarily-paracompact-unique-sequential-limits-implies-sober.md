---
name: "Hereditarily paracompact, Unique sequential limits implies Sober"
kind: implication
hypotheses: [hereditarily-paracompact, unique-sequential-limits]
conclusion: sober
status: lean
lean: TopologyByExample.HereditarilyParacompactSober.soberSpace
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [sober](../properties/sober.md).

## Proof

Let $X$ be hereditarily paracompact with unique sequential limits. Then
[$X$ is T₁](unique-sequential-limits-implies-t1.md). Let $F$ be a nonempty
[irreducible closed](../glossary/irreducible-closed-set.md) subset of $X$. We show that $F$ is
a single point, which is then its unique generic point.

Suppose that $F$ has more than one point. A finite T₁ space is discrete, and a discrete
space with more than one point is not irreducible, so $F$ is infinite. The subspace $F$ is
hereditarily paracompact and [hyperconnected](../properties/hyperconnected.md), so
[it is Noetherian](hereditarily-paracompact-hyperconnected-implies-noetherian.md): every
descending chain of closed subsets of $F$ stabilises. So among the infinite closed subsets of
$F$ there is a minimal one, $M$.

If an open set $G$ meets $M$, then $M \setminus G$ is a proper closed subset of $M$, so it is
finite. Let $(x_n)$ be a sequence of distinct points of $M$. For every $y \in M$ and every
open set $G$ containing $y$, only finitely many terms $x_n$ lie outside $G$. So $(x_n)$
converges to every point of the infinite set $M$, contradicting the uniqueness of sequential
limits. $\blacksquare$
