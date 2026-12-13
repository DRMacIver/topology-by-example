---
name: 'Well-based spaces of countable tightness are first countable'
kind: implication
hypotheses: [well-based, countable-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.tight
---
## Statement

Well-based spaces of countable tightness are first countable.

## Proof

Fix $x$ and let $A$ be the set of points omitted by some neighbourhood
of $x$. If $x\notin\overline A$, then $X\setminus A$ is the least
neighbourhood of $x$. Otherwise choose a countable $C\subseteq A$ with
$x\in\overline C$. For each $y\in C$ choose a member $B_y$ of the
well-ordered base omitting $y$. Every basic neighbourhood $V$ meets
$C$, say at $y$. Then $V$ cannot be contained in $B_y$, so $B_y\subseteq V$.
Thus the $B_y$ form a countable base. $\blacksquare$
