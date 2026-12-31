---
name: 'The $\alpha$-properties of a family of lines with common limits'
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, alpha-4, countable]
status: lean
lean: TopologyByExample.Alpha.OriginLines.space_iff
---
## Statement

Let $x$ be a point of a countable space $X$. As in the
[line of common limits](alpha-line-of-limits.md), put
$\mathcal I_x=\{A\subseteq X:A\to x\}$, allowing finite sets.
Write $Y_x=X\times\mathbb R$ and $U_b=\{s:(b,s)\in U\}$.

Give $Y_x$ the following topology. A set $U$ is open if every $U_b$
is open in $\mathbb R$ and, when $U$ is nonempty, for every
$A\in\mathcal I_x$ some interval $V$ about zero satisfies
$$
V\subseteq U_b \quad\text{for all but finitely many } b\in A.
$$
The interval may depend on $A$. For a nonempty intersection of two
open sets, intersect their intervals and take the union of their
finite exceptional sets. For a nonempty union use the intervals of
one nonempty member.

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), the space $Y_x$ has the
property if and only if the selection requirement holds at $x$ in $X$.

## Proof

*From the family of lines to $x$.* The set of origins indexed by any $A\in\mathcal I_x$ converges to
every point of $Y_x$. Conversely, if $S\to(a,r)$, its set of indices
belongs to $\mathcal I_x$. Indeed, for any neighbourhood $D$ of $x$
the union of the lines indexed by $D\cup\{a\}$ is an open
neighbourhood of $(a,r)$. Thus a selection on $Y_x$ for input sets
of origins gives one at $x$.

*From $x$ to the family of lines.* Suppose the requirement holds
at $x$. Fix countably infinite
$S_n\to(a,r)$ in $Y_x$. Map $Y_x$ to the line of common limits
$L_x=X\sqcup\mathbb R$ by
$$
\pi(a,t)=t\in\mathbb R,\qquad
\pi(b,t)=b\in X\quad(b\ne a).
$$
Each $\pi(S_n)$ converges to $r$. Its trace in $X$ is contained in
the set of indices of $S_n$. Its real trace converges to $r$ since
an ordinary interval on the line at $a$ together with all other
lines is open. Also each $S_n$ has finite trace on every line
indexed by $b\ne a$, since the complement of that line is open.

Fix an injection $i:X\to\mathbb N$ and a decreasing neighbourhood
base $(V_n)$ of open intervals at zero. Trim $S_n$ to $T_n$ by
keeping all points on the line at $a$, and keeping a point $(b,t)$
on another line only when $i(b)\ge n$ and $t\in V_n$. This deletes
only finitely many points. Indeed, finitely many other lines are
excluded, and the line at $a$ together with $X\times V_n$ is an
open neighbourhood of $(a,r)$. On $T=\bigcup_n T_n$ the map $\pi$
has finite fibres, since the line at $b\ne a$ contributes points
only for $n\le i(b)$.

*Lifting a selection.* Use the [selection property of $L_x$](alpha-line-of-limits.md)
on the infinite sets $\pi(T_n)$ to get $H\to r$. Take
$P=T\cap\pi^{-1}(H)$. Every point of $H$ has a preimage in $P$.
For each $n$ the image of $S_n\cap P$ contains $\pi(T_n)\cap H$.
If $\pi(T_n)\setminus H$ is finite then $S_n\setminus P$ is finite
by the finite fibres and the finite deletions. Thus the required
intersections or inclusions hold.

To check convergence take an open $U$ containing $(a,r)$. Only
finitely many points of $P$ on the line at $a$ miss $U$, since
$H\cap\mathbb R\to r$. For $H\cap X\in\mathcal I_x$ choose a common
interval about zero inside the traces $U_b$, except at finitely
many indices. These exceptional lines contribute only finitely
many points of $P$. For all large $n$, $V_n$ lies in the common
interval. Each remaining $T_n$ contributes only finitely many
points outside $U$ by convergence of $S_n$. $\blacksquare$
