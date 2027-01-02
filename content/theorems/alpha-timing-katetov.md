---
name: 'The Katětov order and the timing of convergent choices'
kind: general
concerns:
  properties: [alpha-2, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Timing.static_iff
---
## Statement

Fix a point $x$ in a space $X$. An *offer* is a set containing
the terms of some sequence converging to $x$. For a family $P$ of
subsets of $\mathbb N$, write $S_P(x)$ if for every list of offers
$(A_n)$ there is an $H\in P$ and a sequence $u_n\to x$ with
$u_n\in A_n$ for $n\in H$. One may put $u_n=x$ elsewhere.

A *timing ideal* $I$ is a proper ideal on $\mathbb N$ containing
all finite sets. Write $I^+$ for its complement in
$\mathcal P(\mathbb N)$. The *Katětov order* is given by
$$
 J\le_K I\quad\Longleftrightarrow\quad
 \exists f:\mathbb N\to\mathbb N\quad
 \forall B\in J\quad f^{-1}[B]\in I.
$$
This formula also makes sense if either ideal is $\mathcal P(\mathbb N)$.

A set *converges* to $x$ if each neighbourhood of $x$ misses only
finitely many of its points. A *row* is a countably infinite set
converging to $x$. For an array $s=(s_n)$ of rows its *hit ideal*
$T(s)$ consists of the sets $H$ for which a single converging set
meets $s_n$ for every $n\in H$. A finite set may serve as witness.
Equivalently, restrict the witness to the union of the rows and
adjoin one row to obtain a countably infinite witness.

Then
$$
 S_{I^+}(x)\quad\Longleftrightarrow\quad
 T(s)\not\le_K I\text{ for every array }s.
$$

## Proof

*Successful replies exclude reductions.* Suppose $S_{I^+}(x)$
holds. If $f$ witnesses $T(s)\le_K I$,
offer $s_{f(n)}$ at time $n$. Each row can be enumerated by a
converging sequence. For a successful $H\notin I$ the range of the
reply sequence converges and hits every row indexed by $f[H]$.
Consequently $f[H]\in T(s)$ and $H\subseteq f^{-1}[f[H]]\in I$,
a contradiction. This argument allows infinite repetition of a row.

*From the absence of reductions to replies.* By considering the
identity map we have
$T(s)\not\subseteq I$ for every array. Given offers, mark each
time at which some available point lies in every neighbourhood of $x$.
Use such a point whenever that time needs a reply. If all times
are marked we are done. At each unmarked time a sequence witnessing
the offer has infinite range, since a single neighbourhood can
exclude any finite set of points outside the intersection of all
neighbourhoods. Use these ranges as rows and fill the marked
positions with copies of one row.

Thin the rows to disjoint infinite subrows by visiting every row
infinitely often and choosing a fresh point on each visit. Some
converging set hits these subrows at a set of times outside $I$.
Use one such hit at each successful unmarked time. They are distinct,
so only finitely many replies lie outside any given neighbourhood
of $x$. $\blacksquare$

## Reindexing and endpoint rules

If $I\le_K J$, then $S_{J^+}(x)\Rightarrow S_{I^+}(x)$ by
composition of reductions. The [converse for implications on all
spaces](alpha-timing-implications.md) holds under
[$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).

For any $P$ containing $\mathbb N$, the same marked-time argument
shows that $S_P(x)$ follows if the hit ideal of each disjoint array
contains some member of $P$. In the other direction, offer the rows
themselves. The range of the replies witnesses the required hits.

For the finite-set ideal the rule is therefore
[$\alpha_4$](../properties/alpha-4.md). Hitting infinitely many
disjoint rows gives infinitely many distinct points. Requiring a
reply at every time gives [$\alpha_2$](../properties/alpha-2.md).
Indeed $\alpha_2$ gives hits on every row, and conversely one
can force infinitely many distinct hits per row by offering disjoint
infinite subrows of each row at infinitely many times.
$\blacksquare$
