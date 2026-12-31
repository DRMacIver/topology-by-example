---
name: 'Characters vanishing on a finite set'
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.detect
order: 1
---
## Statement

Consider an intermediate matrix in the
[construction](construction.md). A *character* here is a continuous
homomorphism from the current ambient cube into the discrete group
$F=\mathbb Z/2\mathbb Z$. Fix a [block](../index.md) $K$. An initial
row $n$ is *rich for $K$* if for arbitrarily large $l$ there is a
character vanishing on $K$ and taking value one at $e_{nl}$.

If $n$ is rich for $K$, then for any finite set $S$ of points and
any $k\in\mathbb N$ there is such a character with $l\ge k$ which
also vanishes on $S$. Its kernel contains all points vanishing on
some finite set of current coordinates.

## Proof

For each $i$ choose a character $m_i$ vanishing on $K$ and detecting
$e_{n,l_i}$, where $l_i\ge i$. Only finitely many restrictions to
$S$ are possible, so some infinite set of indices has a common
restriction. Fix $a$ in that set.

The sequence $e_{nl}$ converges to zero as $l\to\infty$ by
continuity of its row map. Thus $m_a$ vanishes on its tail.
Choose $b$ from the same infinite set so large that $l_b\ge k$
and $m_a(e_{n,l_b})=0$. Then $m_a+m_b$ vanishes on $K\cup S$
and takes value one at $e_{n,l_b}$. Its kernel is a neighbourhood
of zero, giving the finite set of coordinates.
$\blacksquare$
