---
name: 'Lindelöf subspaces in cocountable refinements'
kind: general
concerns:
  operators: [cocountable-refinement]
  properties: [lindelof]
status: lean
lean: TopologyByExample.CocountableRefinement.isLindelof_iff
---
## Statement

A subset of $X$ is [Lindelöf](../properties/lindelof.md) in the
[cocountable refinement](../operators/cocountable-refinement.md)
if and only if it is Lindelöf in the original topology.

## Proof

Let $K$ be Lindelöf in $X$ and take a cover of $K$ by refined open
sets. For each $x\in K$ choose a member $W_x$ and a basic neighbourhood
$$
x\in U_x\setminus C_x\subseteq W_x.
$$
The $U_x$ are open in $X$ and cover $K$. Take a countable subcover.
The corresponding $W_x$ miss at most countably many points of $K$,
since each missed point lies in one of the chosen countable sets $C_x$.
Add one cover member for each missed point.

Conversely, any cover by original open sets is also a cover by refined
open sets, so a countable subcover in the refinement suffices. $\blacksquare$
