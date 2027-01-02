---
name: 'Row bounds are exactly incidence rank at most $\omega$'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.ranked_omega_iff
---
## Statement

An array $S=(S_n)$ of subsets of a set $X$ has a *row bound* if
some $g:\mathbb N\to\mathbb N$ satisfies
$$
|\{i:z\in S_i\}|\le g(n)\qquad(z\in S_n).
$$
This is equivalent to [incidence rank](alpha-incidence-compact-rank.md)
at most $\omega$.

## Proof

*From a row bound to rank $\omega$.* At each occurrence of $z$ in
$S_n$ use the number of later occurrences of $z$. This is less
than $g(n)$ and decreases strictly.

*From rank $\omega$ to a row bound.* All assigned values are
natural numbers. In a nonempty $S_n$ let $m_n$ be the largest
assigned value, which exists by the finite range condition.
Any $z\in S_n$ occurs in at most $m_n$ later rows and at most $n$
earlier rows. Thus $g(n)=n+1+m_n$ works. Set $g(n)=0$ on empty
rows. $\blacksquare$
