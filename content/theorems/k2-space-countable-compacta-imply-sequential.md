---
name: Compactly generated spaces with only countable compact subsets are sequential
kind: implication
hypotheses: [k2-space, compact-sets-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactSetsCountable.sequential_of_compactlyGenerated
---
## Statement

Every [compactly generated](../properties/k2-space.md) space in which
[each compact subset is countable](../properties/compact-sets-countable.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $X$. By compact generation it suffices
to show that $f^{-1}(A)$ is closed for every continuous $f:K\to X$ from
a compact Hausdorff space $K$. Fix $t\in\overline{f^{-1}(A)}$.

The image $f(K)$ is compact and hence countable. Let $B$ consist of the
points of $f(K)$ omitted by some open neighbourhood of $f(t)$.
For each $y\in B$ choose such a neighbourhood $U_y$. Since $K$ is
[regular](t2-weakly-locally-compact-implies-regular.md), take a
[closed neighbourhood](../properties/regular.md) $C_y$ of $t$ inside $f^{-1}(U_y)$.

Write $B$ as the union of an increasing sequence of finite sets $F_n$.
Choose $t_n\in f^{-1}(A)$ belonging to $C_y$ for every $y\in F_n$.
Such a choice is possible since finitely many neighbourhoods of $t$
intersect in a neighbourhood of $t$.

Then $f(t_n)\to f(t)$. Indeed, given an open neighbourhood $V$ of $f(t)$,
each point $z$ of $K\setminus f^{-1}(V)$ has $f(z)\in B$ and lies outside
$C_{f(z)}$. Thus the open sets $K\setminus C_y$ cover the compact set
$K\setminus f^{-1}(V)$. Finitely many suffice, and their indices all
lie in $F_n$ for large $n$. This forces $f(t_n)\in V$ eventually.
Sequential closedness gives $f(t)\in A$, as required. $\blacksquare$
