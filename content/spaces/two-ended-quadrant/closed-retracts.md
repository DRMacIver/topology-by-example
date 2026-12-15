---
value: false
status: lean
lean: TopologyByExample.TwoEndedQuadrant.not_closedRetracts
---
Let $A_{\mathrm{diag}} = \{(x, x) : x \ge 0\} \cup \{r\}$, and define $\rho : Q \to Q$ by
$\rho(x, y) = (\max(x, y), \max(x, y))$ on $A$ and $\rho(c) = \rho(r) = r$. Then $\rho$ maps $Q$
into $A_{\mathrm{diag}}$ and fixes $A_{\mathrm{diag}}$ pointwise.

The map $\rho$ is continuous: on the open subspace $A$ it is $(x, y) \mapsto (\max(x, y), \max(x, y))$,
and for every basic neighbourhood $V_N$ of $r$, we have $\rho(U_N) \subseteq V_N$ and
$\rho(V_N) \subseteq V_N$ because $\max(x, y) \ge x$ and $\max(x, y) \ge y$. However,
$A_{\mathrm{diag}}$ is not closed: $c \notin A_{\mathrm{diag}}$, yet every $U_N$ contains
$(N + 1, N + 1) \in A_{\mathrm{diag}}$. Therefore $Q$ does not have
[closed retracts](../../properties/closed-retracts.md). $\blacksquare$
