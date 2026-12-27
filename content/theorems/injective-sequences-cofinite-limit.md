---
name: 'Convergence along every injective sequence gives a cofinite limit'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.SplitSequences.cofinite_limit
---
## Statement

Let $X$ be an infinite set, $Y$ a [Hausdorff space](../properties/t2.md)
and $f:X\to Y$ a map such that $f(x_i)$ converges for every sequence
of distinct points $x_i$ in $X$. Then there is $y\in Y$ such that
$f(x)$ belongs to any given neighbourhood of $y$ for all but
finitely many $x$.

## Proof

Fix one injective sequence $(x_i)$ and let $y$ be the limit
of its images. Let $U$ be a neighbourhood of $y$. The set
$X\setminus f^{-1}[U]$ contains at most finitely many of the $x_i$.
If this set were infinite, one could choose distinct $z_i$ in it
avoiding every $x_i$. Interleave the sequences $x_i,z_i$.
The images must converge, and their even subsequence shows that
the limit is $y$, by uniqueness. But all odd terms miss $U$. $\blacksquare$
