---
name: 'Completely normal Noetherian spaces are $C$-spaces'
kind: implication
hypotheses: [completely-normal, noetherian]
conclusion: c-space
status: lean
lean: TopologyByExample.NormalNested.cSpace
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[Noetherian](../properties/noetherian.md) space is a
[$C$-space](../properties/c-space.md).

## Proof

Write $y\le z$ if $y\in\overline{\{z\}}$. Fix an open set $U$
and $x\in U$. Incomparable points have disjoint open neighbourhoods
by complete normality. For each point incomparable to $x$ choose
such a pair. The subspace of all these points is compact by
Noetherianity, so finitely many pairs suffice. Intersect the
neighbourhoods of $x$ in these pairs with $U$ to obtain an open
neighbourhood $V$ of $x$ consisting of points comparable to $x$.

If every point of $V$ is above $x$, then $x\in\operatorname{int}(\uparrow x)$.
Otherwise take $y\in V$ strictly below $x$. Points below $x$ form a
chain, since any two of their neighbourhoods meet at $x$.
Thus every point of $V\setminus\overline{\{y\}}$ is above $y$.
This set is an open neighbourhood of $x$, proving
$x\in\operatorname{int}(\uparrow y)$ with $y\in U$. $\blacksquare$
