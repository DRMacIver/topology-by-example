---
name: 'Paracompactness transfers along proper maps whose fibres are covered by a compact family of self-maps'
kind: general
concerns:
  properties: [paracompact, compact]
  operators: [product]
status: lean
lean: TopologyByExample.CofiniteTorus.paracompact_iff_of_family
---
## Statement

Let $q:X\to Y$ be a continuous closed surjection with compact fibres.
Suppose $H$ is [compact](../properties/compact.md) and $\Phi:H\times X\to X$ is continuous,
with
$$
q^{-1}\{q(x)\}\subseteq\{\Phi(h,x):h\in H\}
\qquad(x\in X).
$$
Then $X$ is [paracompact](../properties/paracompact.md) if and only
if $Y$ is paracompact.

## Proof

First suppose $X$ is paracompact. Pull an open cover $(U_i)$ of
$Y$ back along $q$ and refine it by a locally finite open cover
$(W_i)$ with $W_i\subseteq q^{-1}U_i$. To keep the original indices,
group together all refinement members assigned to the same $U_i$.

Write $\pi:H\times X\to X$ for the projection. The sets
$P_i=\pi(\Phi^{-1}W_i)$ are open and locally finite.
Indeed, continuous preimages preserve local finiteness. So do
images by closed maps with compact fibres, since a compact fibre
has a neighbourhood meeting only finitely many members and the
points with fibre in that neighbourhood form an open set. This
applies to $\pi$ by compactness of $H$.

If $z\in W_i$, then $q^{-1}\{q(z)\}\subseteq P_i$. Thus the sets
$$
U_i\cap\bigl(Y\setminus q(X\setminus P_i)\bigr)
$$
form an open refinement covering $Y$. Each is contained in
$q(P_i)$, so the refinement is locally finite by the same argument.

Conversely, assume $Y$ is paracompact. For an open cover of $X$,
the points of $Y$ whose fibre is covered by a given finite
subfamily form an open set. These open sets cover $Y$. Take a
locally finite open refinement, pull it back along $q$ and
intersect each member with its assigned finite subfamily. The
resulting open refinement is locally finite. This direction
requires no family of self-maps. $\blacksquare$

In particular, finitely many continuous self-maps suffice if their values
at each point include its whole fibre. They may also send points outside
their fibres.
