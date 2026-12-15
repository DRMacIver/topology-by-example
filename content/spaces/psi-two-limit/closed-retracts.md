---
value: false
status: lean
lean: TopologyByExample.SatW2PsiTwoLimit.not_closedRetracts
---
## Proof

Define $\rho \colon \Psi_2 \to \Psi_2$ by
$$
\rho(a_{m, k}) = d_{\max(m, k), \max(m, k)}, \qquad
\rho(b_{n, k}) = d_{\max(n, k), \max(n, k)}, \qquad
\rho(d_{m, n}) = d_{\max(m, n), \max(m, n)},
$$
and $\rho(p_m) = \rho(q_n) = \rho(c) = \rho(r) = r$. Then $\rho$ maps $\Psi_2$ onto $A = \{r\} \cup \{d_{n, n} : n \in \mathbb{N}\}$ and fixes $A$ pointwise.

To see that $\rho$ is continuous, let $U \subseteq \Psi_2$ be open. If any limit point belongs to $\rho^{-1}(U)$, then $r \in U$, so $V_N \subseteq U$ for some $N \in \mathbb{N}$. Whenever $\max(i, j) \ge N$, we have $d_{\max(i, j), \max(i, j)} \in V_N \subseteq U$. Thus $\rho^{-1}(U)$ contains all but finitely many points of each $A_m$ and $B_n$ (all indices $\ge N$), and contains $U_N$ and $V_N$. Hence $\rho^{-1}(U)$ is open.

However, $A$ is not closed: every basic neighbourhood $U_N$ of $c$ contains $d_{N, N} \in A$, so $c \in \overline{A} \setminus A$. Thus $\Psi_2$ does not have closed retracts. $\blacksquare$
