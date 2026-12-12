---
name: Countable core-compact Scott spaces are locally compact
kind: implication
hypotheses: [countable, core-compact, scott]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CountableScott.locallyCompactSpace
---
## Statement

Every [countable](../properties/countable.md)
[core-compact](../properties/core-compact.md) space with the
[Scott topology](../properties/scott.md) is
[locally compact](../properties/locally-compact.md).

## Proof

For $x$ in an open set $U$, choose an open $V$ containing $x$ with
$V\ll U$. By [finite approximation](countable-scott-finite-approximation.md)
some finite $F\subseteq U$ satisfies $V\subseteq\uparrow F\subseteq U$,
where the last inclusion holds since $U$ is upward closed. Every open
cover of $\uparrow F$ has a finite subfamily covering $F$. Its union is
upward closed and so covers $\uparrow F$. Thus $\uparrow F$ is a compact
neighbourhood of $x$ inside $U$. $\blacksquare$
