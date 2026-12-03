---
value: false
status: lean
lean: TopologyByExample.MisraAllPairs.not_countableChainCondition
---
## Proof

In $X_0 = E_0$, the cell singletons $\{a_{0,\beta}\}$ ($\beta < \omega_1$) form an uncountable family of pairwise disjoint nonempty open subsets. For each $\beta < \omega_1$, let $U_\beta \subseteq X_\omega$ be the [canonical apex-tail extension](results/point-finite-extensions.md) of $\{a_{0,\beta}\}$ from $X_0$ to $X_\omega$.

Each $U_\beta$ is open in $X_\omega$, and since $j_0^{-1}(U_\beta) = \{a_{0,\beta}\}$, it contains $j_0(a_{0,\beta})$ and is therefore nonempty. At each attachment step, extending disjoint subsets of $X_k$ by $A(0)$ on the $a$-sheet and $B(0)$ on the $b$-sheet preserves disjointness, because $A(0)$ and $B(0)$ are disjoint in $E_0$. By induction, the extensions remain pairwise disjoint at every stage $X_k$ and hence in $X_\omega$. Thus $\{U_\beta : \beta < \omega_1\}$ is an uncountable pairwise disjoint family of nonempty open subsets of $X_\omega$, so $X_\omega$ does not satisfy the countable chain condition. $\blacksquare$
