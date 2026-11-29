---
value: true
status: lean
lean: TopologyByExample.ArensFort.instRegularSpace
---
## Proof

We use the [equivalent form](../../properties/regular.md) of regularity: every
neighbourhood $W$ of a point $x$ contains a closed neighbourhood of $x$.

- If $p \in W$, then $W$ itself is closed, since
  [every set containing $p$ is closed](results/sets-containing-p-closed.md).
- If $p \notin W$, then $x \ne p$, so $\{x\}$ is open. It is also closed, since
  its complement contains $p$. So $\{x\} \subseteq W$ is a closed neighbourhood
  of $x$.

$\blacksquare$
