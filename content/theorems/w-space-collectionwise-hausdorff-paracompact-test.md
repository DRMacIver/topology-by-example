---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces with closed specialisations are paracompact'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, almost-lindelof, has-closed-point, paracompact]
status: lean
lean: TopologyByExample.WSpace.para_of_almost
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If every point specialises to a [closed point](../properties/has-closed-point.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

If $X$ is empty, the empty refinement suffices. Otherwise fix an open
cover. Choose for each $x$ a closed specialisation $p$
and a member $U_x$ containing $p$. By [separating $p$ from the
complement of $U_x$](w-space-collectionwise-hausdorff-separation.md)
there is an open neighbourhood $V_x$ of $p$, hence of $x$, whose
closure lies in $U_x$.

Take countably many $V_x$ whose closures cover $X$. The corresponding
$U_x$ cover $X$, proving the Lindelöf property. Thus we can choose
countably many $V_{x_n}$ themselves covering $X$, repeating members
if necessary. The open sets
$$
U_{x_n}\setminus\bigcup_{i<n}\overline{V_{x_i}}
$$
cover $X$, since each point is covered at the first index for which
it lies in $\overline{V_{x_n}}$. This refinement is locally finite
because $V_{x_n}$ misses every later member. $\blacksquare$
