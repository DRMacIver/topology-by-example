---
name: Bounded multiplicity over images of compact second countable spaces
kind: general
concerns:
  properties: [finite-dimensional, countably-metacompact, meta-lindelof, second-countable, compact]
status: lean
lean: TopologyByExample.Escape.compact_image
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md), with
[covering dimension](../properties/finite-dimensional.md) at most $d$.
Let $f:M\to X$ be continuous, with $M$
[compact](../properties/compact.md) and
[second countable](../properties/second-countable.md).
For each $x\in X$ choose an open neighbourhood $W_x$.
There is a finite family of open sets in $X$ covering $f(M)$,
each contained in some $W_x$, such that no point of $X$ belongs to
more than $(d+1)(d+2)$ members.

## Proof

Take a point-countable open refinement of the cover by the $W_x$.
Every member meeting $\overline{f(M)}$ contains the image of a
point of a fixed countable dense subset of $M$. Thus countably many
$W_x$ suffice to cover $\overline{f(M)}$. Write $D_n$ for the part
of this closure missed by the first $n$ of them, taking the whole
list once exhausted. The $D_n$ are closed and decrease to the empty
set. Each point closure misses some $D_n$. Indeed, take a point-finite
open refinement of the increasing cover by the complements of the
$D_n$. Every member meeting the closure of a point contains that
point. Only finitely many do so, and together they cover its closure.

*Bounding the number of steps.* Put $H_0=M$. Keep a point $t$ of
$H_i$ in $H_{i+1}$ precisely when
$$
\overline{f(H_i\cap O)}\cap D_n\ne\varnothing
$$
for every open neighbourhood $O$ of $t$ and every $n$.
Each $H_i$ is closed, since failure of this test holds throughout
a relative neighbourhood.

Fix a countable base for $M$. For each $i<d+2$ and each basic
open $B$ meeting $H_{i+1}$, choose a point $z_{i,B}$ of
$\overline{f(H_i\cap B)}$ as follows. List the pairs $(i,B)$ in
a finite, possibly empty, or countably infinite sequence.
At each step take the point in $D_n$ for an
index larger than all previous indices and large enough that
$D_n$ misses all earlier point closures. The new point closure
lies in $D_n$, so the closures are pairwise disjoint. They are
locally finite since every point has a neighbourhood missing a
tail of them. For each $i$, their union $F_i$ over $B$ is closed.

Choose open $U_i\supseteq F_i$ with empty common intersection.
Indeed, the complements of $\bigcup_{j\ne i} F_j$ cover $X$.
Shrink them to multiplicity at most $d+1$. Each $F_i$ remains
in the corresponding member since no other member meets it.

If an open set $V\subseteq M$ meets $H_{i+1}$, take a basic open
$B\subseteq V$ meeting $H_{i+1}$. Since $z_{i,B}\in U_i$, the open
set $V\cap f^{-1}(U_i)$ meets $H_i$. If $H_{d+2}$ were nonempty,
starting with $V=M$ and applying this observation in decreasing
order of $i$ would give a point mapping into every $U_i$.
Thus $H_{d+2}=\varnothing$.

*Covering the image.* Work backwards from $H_{d+2}$. Suppose we
have already covered $f(H_{i+1})$ by open sets refining the
assignment. Write $U$ for their union. The compact set
$L=H_i\setminus f^{-1}(U)$ misses $H_{i+1}$. If $L$ is empty
this step needs no more sets. Otherwise finitely many open
sets $O$ witnessing failure of the test cover $L$. Taking the
largest of their indices shows that $\overline{f(L)}$ misses some
$D_n$, since closure preserves finite unions. Thus finitely many
$W_x$ cover $\overline{f(L)}$. Add its complement and shrink to
multiplicity at most $d+1$. Discard the member inside the complement.
The remaining sets cover $f(L)$, so adding them gives the required
cover at this step. The $d+2$ steps together cost at most
$(d+1)(d+2)$ in multiplicity. $\blacksquare$
