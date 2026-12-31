---
name: 'A free dense orbit of a mixing action on Baire space has crowded extremally disconnected nodec refinements invariant under the group'
kind: general
concerns:
  properties: [countable, homogeneous, extremally-disconnected, nodec, countable-pi-weight, t2, zero-dimensional]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.lift_properties
---
## Statement

Let an infinite group $G$ act by homeomorphisms $T_g$ on
[Baire space](../spaces/baire-space/index.md) $P$, with
$T_{gk}=T_gT_k$. Suppose that the action is *mixing*, meaning that for
all nonempty open $U,V\subseteq P$ all but finitely many $g$ satisfy
$T_g(U)\cap V\ne\varnothing$. Let $x\in P$ have a *free dense orbit*,
meaning that $g\mapsto T_gx$ is injective with dense image.

Given a [free ultrafilter](../glossary/filter-and-ultrafilter.md) $r$ on
$\mathbb N$, choose an ultrafilter $p$ on $P$ with the three properties
of the [shell theorem](branch-shell-ultrafilters.md) for $x$ and $r$.
The *lifted orbit*, or *clopen lift* of the orbit, is the set $X_r=G$
with the topology whose basic open sets are
$$
U^*=\{g\in G:T_g^{-1}(U)\in p\},\qquad U\text{ open in }P.
$$

In $X_r$ every left translation is a homeomorphism, and for all
nonempty open $U,V$ all but finitely many $g$ satisfy
$gU\cap V\ne\varnothing$. The space $X_r$ has
[no isolated points](../properties/has-isolated-point.md). It is
[Hausdorff](../properties/t2.md),
[zero-dimensional](../properties/zero-dimensional.md),
[extremally disconnected](../properties/extremally-disconnected.md)
and [nodec](../properties/nodec.md), and it has
[countable π-weight](../properties/countable-pi-weight.md).

## Proof

Let $p_g$ be the image of $p$ under $T_g$. It converges to $T_gx$ and
contains every residual set, and $U^*=\{g:U\in p_g\}$. Since
$g\mapsto T_gx$ is injective, we may label the points of the dense
orbit by $G$. By the [trace theorem](clopen-traces-open-sets.md) the
sets $U^*$ form a clopen base. That theorem also
gives extremal disconnectedness and continuity of the injective
projection $g\mapsto T_gx$, hence the Hausdorff property. Taking a left
translate by $k$ carries $U^*$ to $(T_k U)^*$.

Every nonempty open set in the lift contains all the labels of
an ordinary nonempty open patch. Indeed a nonempty trace $U^*$
contains every label whose projection lies in $U$. This gives a
countable π-base from ordinary cylinders. It proves mixing too.
Whenever the ordinary patches meet after translation, their
intersection is nonempty open, hence meets the orbit. An isolated
label would violate mixing applied to its singleton twice.

To check [nodec](../properties/nodec.md), let $A$ be nowhere dense
in the lift. Its projection is nowhere dense. Otherwise on some
nonempty ordinary open patch the projection would be dense, and
every nonempty refined open subset over that patch would meet $A$.
Let $D$ be the complement of the closure of the projection.
For $g\notin A$, the shell ultrafilter property transported by
$T_g$ gives $V\in p_g$ open with
$\overline V\subseteq D\cup\{T_gx\}$. Its trace contains $g$ and
misses $A$, since every trace projects inside the ordinary closure.
Thus $A$ is closed. $\blacksquare$
