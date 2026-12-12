---
value: true
status: lean
lean: instance
---
Every open set is upper and meets any directed set whose supremum
it contains by the [directed supremum calculation](d-space.md).
Conversely let $U$ be Scott open and $p=(h,A)\in U$.

If $h=0$, approximate $p$ by height-zero points copying the first
$n$ coordinates of $A$ and omitting every letter thereafter.
This increasing chain has supremum $p$. Once a term belongs to $U$,
its upper set is a neighbourhood of $p$ inside $U$.

Suppose $h>0$. Use a chain targeting $p$ with the empty reference
sequence. Some term $q=(s,B)$ belongs to $U$, with $0<s<h$.
Choose $s<v<t<h$ and an integer $m\ge1$ with $1/m<t-v$.
If $U$ is not a neighbourhood of $p$, choose $y_i\notin U$ of height
above $t$ whose omissions $C^i_j$ satisfy $C^i_j\subseteq A_j$ for
$j<m(i+1)$.

Take the diagonal union
$$
E_j=\bigcup_{i\le\lfloor j/m\rfloor}C^i_j.
$$
There are at most $2^{\lfloor j/m\rfloor}$ terms in the union,
each of size less than $c_j(t)$, so $|E_j|<c_j(v)$. Choose a
[reference sequence](index.md) fitting $s$ and containing $E_j$
for all sufficiently large $j$.

Now take the chain targeting $q$ with that reference. All sufficiently
late terms belong to $U$. Pick such a term with cutoff $k$ large enough
for the reference to contain every $E_j$ with $j\ge k$. Set
$i=\lfloor k/m\rfloor$. Below $k$ the term omits $B_j$, which contains
$A_j$ and hence $C^i_j$ since $k<m(i+1)$. From $k$ onwards the term
omits at least $E_j$, which again contains $C^i_j$ since $mi\le k$.
The term has height less than $s$, so it lies below $y_i$.
Upperness gives $y_i\in U$, a contradiction. $\blacksquare$
