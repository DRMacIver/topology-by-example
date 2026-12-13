---
value: false
status: lean
lean: TopologyByExample.CorePowerTransfers.not_frechetUrysohnSpace_pi_nat_sequentialFan
---
The square $S_\omega \times S_\omega$ embeds into $S_\omega^{\mathbb{N}}$ via $(x, y) \mapsto (x, y, y, \dots)$. In $S_\omega \times S_\omega$, the set $A = \{((m, n), (n, k)) : m, n, k \in \mathbb{N}\}$ has $(v, v)$ in its closure, since every basic neighbourhood $U \times V$ of $(v, v)$ contains $(0, n) \in U$ for some $n$ and $(n, k) \in V$ for some $k$. However, no sequence $((m_i, n_i), (n_i, k_i))$ in $A$ can converge to $(v, v)$: convergence of the first coordinate to $v$ forces $\{m_i\}$ to lie in finitely many spines, so $n_i$ takes infinitely many values, preventing the second coordinate $(n_i, k_i)$ from lying in finitely many spines and thus from converging to $v$. Because the Fréchet–Urysohn property is hereditary, $S_\omega^{\mathbb{N}}$ is not Fréchet–Urysohn. $\blacksquare$
