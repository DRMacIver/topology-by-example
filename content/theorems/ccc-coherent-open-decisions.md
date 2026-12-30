---
name: 'In a ccc space, coherent decisions through all countable stages reduce to one stage'
kind: general
concerns:
  properties: [countable-chain-condition]
status: lean
lean: TopologyByExample.NodecMartin.collapse
---
## Statement

Suppose $X$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md).
Let $(U_\alpha)$ and $(W_\alpha)$ be families of open sets indexed
by $\alpha<\omega_1$ with the $W_\alpha$ nonempty and pairwise
intersecting. Suppose $W_\alpha$ decides each $U_\beta$ for
$\beta\le\alpha$, meaning that $W_\alpha$ lies in
$\overline{U_\beta}$ or misses $U_\beta$. Then one $W_\alpha$
decides all the $U_\beta$.

## Proof

For each $\beta$ put $V_\beta=U_\beta$ when $W_\beta$ misses
$U_\beta$ and $V_\beta=X\setminus\overline{U_\beta}$ otherwise.
For $\alpha\ge\beta$ the decisions of $W_\alpha,W_\beta$ on
$U_\beta$ must agree. Indeed, if one misses the test and the
other lies in its closure, their nonempty open intersection would
both miss and meet it. So $W_\alpha$ misses $V_\beta$.

Choose a countable subfamily of the $V_\beta$ with union dense
in their whole union. Such a subfamily exists since this union
is an [open subspace with the countable chain condition](open-subspace-countable-chain-condition.md)
and hence [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md). Take $\alpha$ above its indices. Then $W_\alpha$
misses the subunion and, being open, misses every $V_\beta$.
This suffices to decide all tests. $\blacksquare$
