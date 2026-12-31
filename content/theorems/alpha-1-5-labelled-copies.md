---
name: 'Recovering $\alpha_1$ when finitely many fibres lose their labels'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, has-nontrivial-convergent-sequence]
  operators: [wedge-of-copies, product]
status: lean
lean: TopologyByExample.Alpha.one_of_labelled_copies
---
## Statement

Let $f:X\times L\to Z$ and $r:Z\to X$ be continuous, with
$r(f(a,b))=a$. Suppose that for all but finitely many $a\in X$,
the map $b\mapsto f(a,b)$ is injective. If $L$ has a
[convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md)
and $Z$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md), then $X$
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $S_n$ be countably infinite sets converging to $x$. Delete the
finitely many exceptional points from each $S_n$, obtaining sets
$T_n$ still converging to $x$. Put $D_n=\bigcup_{i\le n}T_i$.
Take distinct $b_k\to b$ in $L$. Enumerate all pairs $(n,a)$ with
$a\in D_n$ without repetitions as $(n_k,a_k)$, and set
$$R_n=\{f(a_k,b_k):n_k=n\}.$$

All the images are distinct. Equality of two images would give
equality of the first coordinates by applying $r$, and then equality
of the labels by the choice of $T_i$. Thus the sets $R_n$ are
pairwise disjoint and countably infinite. Each converges to $f(x,b)$,
since the first coordinates on that row enumerate $D_n$ without
repetition and the second coordinates are a subsequence of $(b_k)$.

Choose an amalgamation tending to $f(x,b)$ and containing all but
finitely many points of $R_n$ for infinitely many $n$. Its image under
$r$ converges to $x$ and lies in the union of the $S_i$. For each $i$
it contains almost all of $S_i$, since it contains almost all of some
$D_n$ with $n\ge i$. $\blacksquare$
