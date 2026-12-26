---
name: 'Countably compact nodec spaces are sequentially compact'
kind: implication
hypotheses: [countably-compact, nodec]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.NodecSpace.seqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[nodec](../properties/nodec.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Suppose a sequence has no convergent subsequence. We first show that
each subsequence has a closed nonisolated cluster point. Take any
cluster point $x$ of that subsequence, using countable compactness.
If $\{x\}$ is not closed, the nodec condition makes
$I=\operatorname{int}\overline{\{x\}}$ nonempty. In particular $x\in I$,
since every nonempty open subset of $\overline{\{x\}}$ meets $\{x\}$.

Infinitely many terms lie in $I$. The subsequence of these terms
cannot converge to $x$, so some term $y$ in $I$ lies outside an open
neighbourhood $U$ of $x$. Every neighbourhood of $y$ contains $x$,
so $y$ is also a cluster point. If $\{y\}$ were not closed then
$\operatorname{int}\overline{\{y\}}$ would likewise contain $y$,
hence $x$. This would force $y\in U$, a contradiction. Thus we can
always take a closed cluster point. No cluster point can be isolated,
since that would give a constant subsequence.

Starting with the given sequence, choose such a cluster point $x_0$.
Take an open neighbourhood $U_0$ of $x_0$ missing infinitely many
terms, and continue with those terms. Repeat to obtain $x_n,U_n$.
No later cluster point lies in $U_n$. Hence the $x_n$ are distinct,
and deleting the finitely many earlier closed points from $U_n$
isolates $x_n$ in $D=\{x_n:n\in\mathbb N\}$.

The set $D$ is nowhere dense. Otherwise a nonempty open subset of
$\overline D$ meets $D$ at some $x_n$. Intersect it with an open set
isolating $x_n$ in $D$. The resulting open neighbourhood lies in
$\overline{\{x_n\}}=\{x_n\}$, contrary to the choice of $x_n$.
Thus $D$ is closed by the nodec condition. This infinite closed
discrete set contradicts
[limit point compactness](countably-compact-implies-limit-point-compact.md). $\blacksquare$
