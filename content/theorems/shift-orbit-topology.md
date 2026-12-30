---
name: 'Equivariant clopen lifts of mixing orbits'
kind: general
concerns:
  properties: [countable, homogeneous, extremally-disconnected, nodec, countable-pi-weight, t2, zero-dimensional]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.mixing_lift
---
## Statement

Let $G$ be a countably infinite group acting by homeomorphisms
$T_g$ on [Baire space](../spaces/baire-space/index.md) with a free
dense orbit $g\mapsto T_gx$. Suppose the action is mixing, meaning
that for any nonempty open $U,V$ all but finitely many $g$ satisfy
$T_g(U)\cap V\ne\varnothing$.

Every free ultrafilter $r$ on $\mathbb N$ determines a choice of
a topology $X_r$ on the labels $G$. In this topology every left
translation is a homeomorphism and the action remains mixing.
The space is crowded, Hausdorff, zero-dimensional, extremally
disconnected and nodec, with a countable π-base.

## Proof

Enumerate the coordinates of Baire space by $\mathbb N$. Take a
[shell ultrafilter](branch-shell-ultrafilters.md) $p$ at $x$
with prescription $r$, and at $T_gx$ take its image $p_g$ under
$T_g$. Freeness makes this assignment unambiguous. The sets
$$
U^*=\{g:U\in p_g\},\qquad U\text{ open in Baire space},
$$
form a clopen base by the
[trace theorem](clopen-traces-open-sets.md). That theorem also
gives extremal disconnectedness and continuity of the injective
orbit projection, hence the Hausdorff property. Taking a left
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
