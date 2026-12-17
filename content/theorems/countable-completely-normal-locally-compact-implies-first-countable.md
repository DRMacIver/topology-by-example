---
name: Countable completely normal locally compact spaces are first countable
kind: implication
hypotheses: [countable, completely-normal, locally-compact]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_countable_completelyNormal_locallyCompact
---
## Statement

Every [countable](../properties/countable.md) [completely normal](../properties/completely-normal.md)
[locally compact](../properties/locally-compact.md) space is
[first countable](../properties/first-countable.md).

## Proof

Write $y \le x$ when $y \in \overline{\{x\}}$. Call $y$ a strict
predecessor of $x$ if $y \le x$ and $x \not\le y$. Open sets are upward
closed. Incomparable points have disjoint open neighbourhoods by complete
normality, so any two predecessors of $x$ are comparable, since every
neighbourhood of either contains $x$.

For each strict predecessor $y$ of $x$ choose a compact neighbourhood
$K_y$ of $x$ missing $\overline{\{y\}}$. If any neighbourhood of $x$
misses all strict predecessors, also choose a compact one that does so.
For each $z$ incomparable with $x$ fix disjoint open neighbourhoods
$V_z$ of $x$ and $W_z$ of $z$.

Given an open neighbourhood $U$ of $x$, one of the chosen compact
neighbourhoods $K$ has no predecessor of $x$ in $K\setminus U$.
Indeed, if $U$ contains a strict predecessor $y$, every predecessor
outside $U$ lies below $y$, so take $K_y$. Otherwise use the extra
neighbourhood. Every point of $K\setminus U$ is now incomparable with
$x$. Finitely many $W_z$ cover this compact difference. Intersecting
$K$ with the corresponding $V_z$ gives a neighbourhood inside $U$.
Only countably many such finite intersections are possible. $\blacksquare$
