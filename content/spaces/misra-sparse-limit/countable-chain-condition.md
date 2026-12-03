---
value: false
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
---
## Proof

In $X_0 = E_0$, the cell singletons $\{a_{0,\beta}\}$ ($\beta < \omega_1$) form an uncountable family of pairwise disjoint nonempty open subsets. For each $\beta < \omega_1$, let $U_\beta \subseteq X_\omega$ be the [tail extension](results/closed-stages.md) of $\{a_{0,\beta}\}$ from $X_0$ to $X_\omega$.

Each $U_\beta$ is open in $X_\omega$ and contains $j_0(a_{0,\beta})$ (since $j_0^{-1}(U_\beta) = \{a_{0,\beta}\}$), so it is nonempty. Because one-step tail extension preserves disjointness, induction shows that the sets remain pairwise disjoint at every stage $X_k$ and hence in $X_\omega$. Thus $\{U_\beta : \beta < \omega_1\}$ is an uncountable pairwise disjoint family of nonempty open subsets of $X_\omega$, so $X_\omega$ does not satisfy the countable chain condition. $\blacksquare$
