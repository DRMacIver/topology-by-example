---
name: Rigid chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~arg1.separable, ~arg1.t2, result.rigid]
  - [~arg1.countable, ~arg1.t0, result.rigid]
status: lean
lean: TopologyByExample.ChainExtension.rigid_of_separable
lean_proof: >-
  ⟨fun h k ↦ by let := h; let := k; exact TopologyByExample.ChainExtension.rigid_of_separable,
  fun h k ↦ by let := h; let := k; exact TopologyByExample.ChainExtension.rigid_of_countable⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) of a
[separable](../properties/separable.md) [Hausdorff](../properties/t2.md)
space is [rigid](../properties/rigid.md). So is the chain extension of a
[countable](../properties/countable.md) [$T_0$](../properties/t0.md) space.

## Proof

The empty space is rigid, so let $X$ be nonempty. A countable space is
separable, and in that case every point of $X$ is some $d_m$. Write $C(X)$
for the chain extension and $r$ for the collapse. Write $p\le q$ if $q$
belongs to every open set containing $p$. Homeomorphisms preserve this
relation. In the chain $C_n$ it is the given order, and $d_n$ lies
below every point of $C_n$. The points above $(n,i)$ are exactly the
$(n,j)$ with $j\ge i$. Applying $r$ shows that
$x\le (n,i)$ for a point $x\in X$ implies $x\le d_n$ in $X$.

*The isolated points are the tops of the chains.* Each top
$t_n=(n,2n)$ is isolated. Every nonempty open set contains some
$t_n$, since its trace on $X$, if nonempty, contains a term of the dense
sequence. Hence there are no other isolated points.

*The top of a chain determines its index.* Let $L_n$ be the set of
points $p\le t_n$ for which any two points above $p$ are comparable.
It contains $C_n$. We claim that $L_n\subseteq C_n\cup\{d_n\}$. Let
$x\in L_n\cap X$, so $x\le d_n$. If $X$ is Hausdorff then $x=d_n$.
If $X$ is countable then $x=d_m$ for some $m$. Both $t_m$ and
$t_n$ lie above $x$, and distinct tops are incomparable, so $m=n$.
In either case $L_n$ has $2n+1$ or $2n+2$ points. These ranges
are disjoint for different $n$.

Let $h$ be a homeomorphism of $C(X)$ onto itself. It permutes the isolated
points and maps $L_n$ onto the corresponding set for $h(t_n)$. Hence
$h(t_n)=t_n$ and $h(L_n)=L_n$.

*All chain points are fixed.* There are $2n+1-i$ points above $(n,i)$,
and at least $2n+2$ above $d_n$. Since $h$ preserves $L_n$ and the number
of points above a given point, $h(n,i)=(n,i)$.

*All points of $X$ are fixed.* It follows that $h$ maps $X$ onto itself.
Applying $h$ and then $r$ to $d_n\le(n,0)$ gives $h(d_n)\le d_n$. If $X$
is Hausdorff, then $h(d_n)=d_n$ for every $n$. Thus $h$ is the identity on
a dense subset of $X$, and hence on $X$. If $X$ is countable, then
$h(x)\le x$ for every $x\in X$. The same holds for $h^{-1}$, so
$x\le h(x)$, and $h(x)=x$ since $X$ is $T_0$. $\blacksquare$
