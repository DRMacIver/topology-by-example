---
name: Unbounded evaluations near the identity of a free group
kind: general
concerns:
  operators: [free-topological-group, free-abelian-topological-group]
  properties: [functionally-hausdorff, discrete, second-category, nowhere-locally-compact, first-countable]
status: lean
lean: TopologyByExample.MarkovFree.obstruction_of_abelianization
---
## Statement

Suppose $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
and not [discrete](../properties/discrete.md). Let $G$ be the
[free topological group](../operators/free-topological-group.md) $F(X)$
or the [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$. The norms of the
[evaluation functionals](free-group-bounded-evaluations.md) $T_g$ are
unbounded on every nonempty open subset of $G$. Consequently $G$ is
[meagre](../properties/second-category.md),
[nowhere locally compact](../properties/nowhere-locally-compact.md)
and fails to be [first countable](../properties/first-countable.md).

More generally, let $G$ be a topological group with a continuous map
$i\colon X\to G$ and a continuous homomorphism $\pi\colon G\to A(X)$
such that $\pi(i(x))=\iota(x)$, the generator at $x$. The conclusions
hold with $T_{\pi(g)}$ in place of $T_g$.

## Proof

For $F(X)$ take $\pi$ to be abelianisation and for $A(X)$ take the
identity. Write $S_g=T_{\pi(g)}$. Choose a nonisolated point $x\in X$.
For every positive integer $n$ and neighbourhood $U$ of the identity,
continuity of the map
$$
y\longmapsto (i(x)i(y)^{-1})^n
$$
gives some $y\ne x$ whose image $w$ belongs to $U$.

For a bounded continuous real function $f$ we have
$S_w(f)=n(f(x)-f(y))$. This gives $\lVert S_w\rVert\le 2n$.
A continuous function into $[0,1]$ taking $x$ to zero and $y$ to one
can be rescaled to take the values $1,-1$ respectively while staying
in $[-1,1]$. Thus $\lVert S_w\rVert=2n$. Since
$S_{gw}=S_g+S_w$, the triangle inequality gives unbounded norms
on every translate of an identity neighbourhood.

The sets $\{g:\lVert S_g\rVert\le m\}$ are closed by continuity of $\pi$
and the [closed sublevel property](free-group-bounded-evaluations.md).
They have empty interior and cover $G$ as $m$ runs over the natural
numbers, so $G$ is meagre. Compact sets have bounded norms since
their images under $\pi$ are compact. Thus they have empty interior.

Finally, if $(U_n)$ were a decreasing countable neighbourhood base
at the identity, we could choose $g_n\in U_n$ with $\lVert S_{g_n}\rVert>n$.
Then $g_n$ would converge to the identity. The sequence together with
its limit would be a compact set with unbounded norms, a contradiction.
$\blacksquare$
