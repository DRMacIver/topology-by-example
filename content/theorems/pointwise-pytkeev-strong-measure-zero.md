---
name: The Pytkeev property of pointwise convergence forces strong measure zero in real images
kind: general
concerns: {operators: [pointwise-function-space], properties: [pytkeev]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.strongMeasureZero_of_pytkeev
references:
  - source: simon-tsaban-2006-pytkeev
    locator: 'Theorem 18 (Miller), p. 8'
    note: 'The case of subsets of the real line'
---
## Statement

Suppose the [space of continuous real functions with pointwise convergence](../operators/pointwise-function-space.md)
$C_p(X)$ has the [Pytkeev property](../properties/pytkeev.md).
For every continuous $f\colon X\to\mathbb R$, the image $f[X]$ has
[strong measure zero](delta-strong-measure-zero.md).

## Proof

Given a sequence of positive radii, reserve disjoint blocks of $n+1$
radii for $n=0,1,\ldots$ and write $r_n$ for the smallest in block $n$.
We shall cover the image using at most $n+1$ balls of radius $r_n$
at each level $n$. Enlarging them to the reserved radii and placing
any unused balls arbitrarily will then suffice.

Cover $[-n,n]$ by finitely many balls of radius $r_n/2$. For each
choice of at most $n$ of their centres, take a continuous real function
on the line which is zero on the corresponding closed balls of radius
$r_n/2$ and one outside the open balls of radius $r_n$. Such a function
exists by Urysohn’s lemma. Compose these functions with $f$ to form a
finite family $A_n\subseteq C_p(X)$. For each $g\in A_n$, the image
of $\{x:g(x)<1\}$ is covered by the balls of radius $r_n$ about the
chosen centres.

Every finite subset of $X$ has at most $n$ points and maps into
$[-n,n]$ for some sufficiently large $n$. Choosing one centre for
each point gives a member of $A_n$ vanishing on that finite set.
Thus zero lies in the closure of $\bigcup_n A_n$. If zero belongs to
some $A_n$, that level alone suffices.

Otherwise there are infinite subfamilies $B_i$ of the union such that
every neighbourhood of zero contains some $B_i$. Choose $g_i\in B_i$
at strictly increasing levels $n_i$, possible because each level is
finite. For every $x$, the neighbourhood $\{g:g(x)<1\}$ contains
some $B_i$. Hence the balls for the $g_i$ cover the whole image.
$\blacksquare$
