---
name: 'A D-space criterion for $T_1$ P-spaces covered by Lindelöf subspaces'
kind: general
concerns: {properties: [p-space, t1, lindelof, van-douwen-d-space]}
status: lean
lean: TopologyByExample.OrdinalTail.layers_d
---
## Statement

A $T_1$ [P-space](../properties/p-space.md) covered by at
most $\aleph_1$ Lindelöf subspaces is a
[D-space](../properties/van-douwen-d-space.md).

## Proof

Let $U_x$ be the neighbourhood assigned to $x$. Index a
cover by Lindelöf subspaces as $(L_\alpha)_{\alpha<\omega_1}$,
allowing empty sets. At stage $\alpha$ remove from $L_\alpha$
the interiors of the neighbourhoods assigned to all previously
chosen points. The remainder is closed in $L_\alpha$, hence
Lindelöf. Choose countably many points in the remainder whose
assigned neighbourhood interiors cover it.

These interiors together cover the space. Each point has a
neighbourhood meeting only countably many chosen points, since
after the stage at which it was covered no further point is
chosen in the covering interior. Each countable subset is closed
by the $T_1$ and P-space assumptions. Thus every point has a
neighbourhood missing all chosen points other than itself.
The chosen set is closed discrete and its assigned neighbourhoods
cover the space. $\blacksquare$
