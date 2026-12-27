---
name: 'Approximating every entry at once'
order: 4
status: lean
lean: TopologyByExample.RankedP.approx_hull
---
## Statement

Use the admission rule for $\Gamma$.
Let $T$ be a set of sequences of labels. There is a set $M$ of
at most $\mathfrak c$ labels with the following property.
Suppose $t\in T$ has every entry admitted and outside $M$.
There are admitted $b_i$ of the same respective ranks as $t_i$
such that for any countable set $H$ of labels some $u\in T$
satisfies
$$
u_i\in M\setminus H,\qquad S(u_i)\cap H=S(b_i)\cap H
\quad(i\in\mathbb N).
$$

## Proof

Use the [closure lemma](hull.md) to keep in $M$ the children
of its labels. For each countable $K\subseteq M$ consider
all $v\in T$ with entries outside $K$. For each pattern
$(S(v_i)\cap K)_i$ keep the entries of one such sequence
in $M$. There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$
patterns, so the two requirements fit in one rule.

[Truncate](admission.md) each $t_i$ to $M$ at its original
rank, obtaining $b_i$. For a given $H$ choose the representative
$u$ for the pattern of $t$ on $K=H\cap M$. Its entries lie in
$M$ and avoid $K$, so avoid $H$. All their children are in $M$,
and all children of $b_i$ are there too. Agreement on $K$ now
gives agreement on $H$. $\blacksquare$
