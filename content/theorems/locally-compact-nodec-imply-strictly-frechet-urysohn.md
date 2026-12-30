---
name: Locally compact nodec spaces are strictly Fréchet–Urysohn
kind: implication
hypotheses: [locally-compact, nodec]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.NodecSpace.strictlyFrechet_of_locallyCompact
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[nodec](../properties/nodec.md) space is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Fix a point $x$. Take a compact neighbourhood $C$ of $x$. In $C$
[only finitely many points lack an open hyperconnected neighbourhood](nodec-compact-hyperconnected.md)
in the ambient space, and each of these exceptional points is closed.
Delete all the exceptions other than $x$ and choose a smaller compact
neighbourhood $K$ of $x$ inside what remains.

For each $y\in K\setminus\{x\}$ choose a hyperconnected open
neighbourhood $H_y$. Assign to $y$ the closed set
$$
B_y=\begin{cases}
\overline{H_y} & x\notin\overline{H_y},\\
\overline{\{y\}} & x\in\overline{H_y}.
\end{cases}
$$
It contains $y$ and misses $x$ whenever $x\notin\overline{\{y\}}$.

*Finiteness away from $x$.* For each open neighbourhood $U$ of
$x$ only finitely many different sets $B_y$ occur on $K\setminus U$.
Indeed, the compact set $K\setminus U$ is covered by finitely many
of the $H_y$. Two intersecting hyperconnected open sets have the
same closure, since their intersection is [dense in both](../properties/hyperconnected.md). This gives
only finitely many possibilities in the first case.

In the second case $H_y$ meets $U$, so $H_y\subseteq\overline U$
by hyperconnectedness. Thus $y\in K\cap\partial U$. This is a
compact discrete set, hence finite, since the boundary of an open
set is nowhere dense and [nowhere dense sets are discrete](nodec-iff-nowhere-dense-discrete.md).

*Making the selections.* Suppose $x\in\overline{A_n}$ for all $n$.
Whenever possible choose $a_n\in A_n$ with $x\in\overline{\{a_n\}}$.
Such a choice belongs to every neighbourhood of $x$.

At each remaining index there are infinitely many different $B_y$
for $y\in K\cap A_n$. Otherwise a finite union of closed sets missing
$x$ would cover $K\cap A_n$, contradicting $x\in\overline{A_n}$.
Choose $a_n$ there so that the corresponding sets $B_{a_n}$ are all
distinct, avoiding the finitely many earlier choices of sets.
By the finiteness just proved, only finitely many $a_n$ miss any
open neighbourhood of $x$. Hence $a_n\to x$. $\blacksquare$
