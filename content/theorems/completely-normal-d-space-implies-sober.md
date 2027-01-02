---
name: "Completely normal, $d$-space implies Sober"
kind: implication
hypotheses: [completely-normal, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.CompletelyNormalDSpaceSober.soberSpace_of_completelyNormal_dSpace
---
## Statement

Every [completely normal](../properties/completely-normal.md) [$d$-space](../properties/d-space.md) is [sober](../properties/sober.md).

## Proof

Let $X$ be a completely normal $d$-space, and write $x \le y$ if $x \in \overline{\{y\}}$.
Let $F$ be a nonempty [irreducible closed](../glossary/irreducible-closed-set.md) subset of
$X$; irreducibility means that two open sets that both meet $F$ have a common point in
$F$.

*Any two points $x, y \in F$ are comparable.* If neither $x \le y$ nor $y \le x$, then
$\{x\}$ and $\{y\}$ are separated, so there are disjoint open sets $U \ni x$ and
$V \ni y$. Both meet $F$ and they have no common point, a contradiction.

So $F$ is a nonempty chain for $\le$, and in particular directed. Since $X$ is a
$d$-space, $F$ has a least upper bound $s$ with $s \in \overline{F} = F$. Every $x \in F$
satisfies $x \le s$, that is, $x \in \overline{\{s\}}$, so $F = \overline{\{s\}}$. The
generic point $s$ is unique because a $d$-space is T₀. $\blacksquare$
