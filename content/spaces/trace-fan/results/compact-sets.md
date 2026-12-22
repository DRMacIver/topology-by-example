---
name: Compact subsets containing the tip
order: 2
status: lean
lean: TopologyByExample.TraceFan.compact_cap
---
## Statement

For $B\subseteq Y$, the set $B\cup\{\infty\}$ is compact if and only
if $B$ is small.

## Proof

*Small sets give compact sets.* Let $B\setminus A(s)$ be finite for
some finite $s$. In an open cover of $B\cup\{\infty\}$ take a member
containing $\infty$. It omits only finitely many points of each
$A_\alpha$ for $\alpha\in s$, so only finitely many points of $B$
remain to cover.

*Compact sets give small sets.* If $B$ is not small, it contains an
infinite orthogonal set $D$. Then $X\setminus D$ together with the
singletons of points of $D$ covers $B\cup\{\infty\}$ with no finite
subcover. $\blacksquare$
