---
name: 'Recording a dominating list in compact columns'
kind: general
status: lean
lean: TopologyByExample.ColumnSequences.initialSegments_profile
---
## Statement

Let $(f_i)_{i<\omega_1}$ be a
[dominating family](../axioms/dominating-number-aleph-one.md)
in $\mathbb N^{\mathbb N}$. For each $i$ enumerate the indices at
most $i$ as $e_i(0),e_i(1),\ldots$ with repetitions allowed. In the
[space with sequences over compact columns](../families/column-sequences/index.md)
take
$$
h_i=f_i,\qquad p_i(n)(t)=f_{e_i(t)}(n)\quad(t<n).
$$
Then avoidance holds for every finite selection but the heights
have no common eventual bound.

## Proof

Given finite $D_n\subseteq K_n$, choose $b(n)$ greater than every
finite coordinate occurring among the points of $D_n$. Choose $j$
so that $b(n)\le f_j(n)$ eventually. At indices where this inequality
holds, put
$$
U_n=\{q\in K_n:\ \forall t<n,\ q(t)\ne f_j(n)\}.
$$
This clopen set contains $D_n$, since a singleton at a finite value
is clopen in $\omega+1$. At other indices take $U_n=K_n$.

If $i\ge j$, then $j$ appears among the first $n$ entries of $e_i$
for all sufficiently large $n$. Thus $p_i(n)$ eventually has a
coordinate equal to $f_j(n)$ and so eventually misses $U_n$.
There are only countably many $i<j$. A common eventual bound $g$
on their height functions exists by diagonalization. These $U_n$
and $g$ give avoidance.

A common eventual bound on the whole dominating list is impossible.
If $g$ were one, some $f_i$ would eventually dominate $n\mapsto g(n)+1$. $\blacksquare$
