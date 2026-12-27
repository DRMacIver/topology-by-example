---
name: 'The critical cardinal for polarized partitions of $\omega$-covers'
kind: general
concerns:
  properties: [omega-lindelof, omega-menger, menger]
status: lean
lean: TopologyByExample.PolarizedCovers.critical
references:
- source: tsaban-2003-selection-milestone
  locator: 'Problem 14.2, p. 19 of arXiv:math/0312182'
---
## Statement

The least size of a set of reals failing the
[polarized partition relation](polarized-omega-covers.md) for
$\omega$-covers is
$$
\min\{\mathfrak d,\mathfrak u\},
$$
where $\mathfrak d$ is the
[dominating number](bounding-dominating-splitting-numbers.md) and
$\mathfrak u$ is the least size of a base for a free ultrafilter
on $\mathbb N$.

## Proof

Sets of reals are $T_1$ and
[$\omega$-Lindelöf](second-countable-implies-omega-lindelof.md).
The [partition criterion](polarized-omega-covers.md) asks for the
$\omega$-Menger property and splitting finite blocks.
The [critical size for splitting](polarized-block-cardinal.md) is
$\mathfrak u$. We show that the critical size for the
$\omega$-Menger property is $\mathfrak d$.

*Below $\mathfrak d$.* Given a sequence of $\omega$-covers of $X$,
list a countable $\omega$-subcover $(U_{ij})_{j\in\mathbb N}$ for
each inning $i$. These subcovers are
[infinite](polarized-omega-blocks.md).
For each finite $F\subseteq X$, let $f_F(i)$ be the least $j$ such
that $F\subseteq U_{ij}$. If $|X|<\mathfrak d$, there are fewer than
$\mathfrak d$ such functions, since the existence of an $\omega$-cover
forces $X$ to be infinite. Take $g$ not eventually dominated by any
$f_F$. Selecting $U_{ij}$ for $j\le g(i)$ catches each finite $F$
infinitely often.

*An obstruction at $\mathfrak d$.* Take a dominating family
$D\subseteq\mathbb N^{\mathbb N}$ of size $\mathfrak d$. It embeds in
the real Cantor set by coding $f$ with the countably many bits
$[f(i)\le j]$. Each bit is continuous, and the first true bit for a
fixed $i$ recovers $f(i)$ by a finite test.

If $D$ were [Menger](../properties/menger.md), consider the ordinary
open covers $\{\{f\in D:f(i)\le j\}:j\in\mathbb N\}$ indexed by $i$.
Partition the innings into infinitely many infinite sets, and choose
finite subfamilies giving a cover on each part. Let $g(i)$ bound
the finitely many selected values of $j$ in inning $i$, using zero
when none were selected. Each $f\in D$ satisfies $f(i)\le g(i)$
infinitely often. This contradicts domination of $g+1$ by a member
of $D$. Thus the real copy fails the Menger property and hence the
[$\omega$-Menger property](omega-menger-implies-menger.md).

Failure of either condition suffices and both hold below the
smaller bound. This gives the stated minimum. $\blacksquare$
