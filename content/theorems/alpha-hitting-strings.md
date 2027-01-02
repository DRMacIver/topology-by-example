---
name: 'Two small hitting assertions separated by the string iteration'
kind: general
status: lean
lean: TopologyByExample.Alpha.StringPrinciples.separation
---
## Statement

Consider the following five assertions, which hold together in
[one model obtained by iterating a forcing on strings](alpha-hitting-certificate.md).

1. Every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
   family of subsets of $\mathbb N$, viewed in Cantor space, has
   an [$\omega$-splitting](alpha-hitting-splitting.md) subfamily
   of size at most $\aleph_1$.
2. Some [$\omega$-hitting family](alpha-hitting-comparison.md)
   of infinite subsets of $\mathbb N$ has no hitting subfamily of
   size at most $\aleph_1$.
3. The continuum $\mathfrak c$ equals $\aleph_2$.
4. The [bounding number](bounding-dominating-splitting-numbers.md)
   satisfies $\aleph_1<\mathfrak b$.
5. The [covering number for category](../axioms/meagre-covering-aleph-one.md)
   satisfies $\aleph_1<\operatorname{cov}(\mathcal M)$.

Under these five assumptions, every nonmeagre family has a hitting
subfamily of size below $\mathfrak b$. Some $\omega$-hitting
family of infinite sets has no such subfamily.

## Proof

*Nonmeagre families.* By the first assertion choose a subfamily
of size at most $\aleph_1$ in which, for each sequence of infinite
sets, some member splits every term. Apply this to the constant sequence on each
infinite set. The chosen family is hitting, and the fourth
assertion gives the strict size bound.

*An $\omega$-hitting family.* Since
[$\mathfrak b\le\mathfrak c$](bounding-dominating-splitting-numbers.md),
the third and fourth assertions give
$$
 \mathfrak b=\mathfrak c=\aleph_2.
$$
Every family of size below $\mathfrak b$ therefore has size
at most $\aleph_1$. The family in the second assertion has no
hitting subfamily of that size. $\blacksquare$

The positive conclusion also forces
[$\mathfrak p<\mathfrak b$](alpha-hitting-pseudo-intersection.md).
Together the conclusions
[separate two implications between $\alpha$-properties](alpha-hitting-implications.md).
