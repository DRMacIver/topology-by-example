---
property: countable-chain-condition
when: [ccc]
value: true
status: lean
lean: TopologyByExample.Layered.ccc
lean_proof: "TopologyByExample.Layered.ccc h_ccc"
---
Let $\mathcal S$ be a family of pairwise disjoint nonempty open sets of $X_\ell$. Each $S\in\mathcal S$ contains a nonempty set $U_S\cap X_{\ge p_S}$ with $U_S$ open in $X$. If $p_S=p_{S'}$ and $S\ne S'$, then $U_S\cap U_{S'}=\varnothing$, since otherwise this open set would contain points of the
layer of $p_S$, and these would belong to both $S$ and $S'$. So for each $p$ there are only countably many $S$ with $p_S=p$. As $P$ is countable, $\mathcal S$ is countable. $\blacksquare$
