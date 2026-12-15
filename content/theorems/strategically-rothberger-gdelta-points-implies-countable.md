---
name: Strategically Rothberger spaces with Gδ points are countable
kind: implication
hypotheses: [gdelta-points, strategically-rothberger]
conclusion: countable
status: lean
lean: TopologyByExample.SatE.countable_of_strategicallyRothberger_gdeltaPoints
---
## Statement

Every strategically Rothberger space in which each point is a $G_\delta$ set is countable.

## Proof

We may assume $X$ is nonempty. Fix a winning strategy $\sigma$ for the second player in the Rothberger game: after the first player has presented the open covers $\mathcal U_0, \dots, \mathcal U_n$, the strategy selects one member $\sigma(\mathcal U_0, \dots, \mathcal U_n) \in \mathcal U_n$, and the selected sets cover $X$ in every play. For each point $x$ fix open sets $V_k(x)$ with $\bigcap_k V_k(x) = \{x\}$.

*Claim.* For every finite history $h = (\mathcal U_0, \dots, \mathcal U_{n-1})$ of open covers there is a point $x_h$ such that every open neighbourhood $W$ of $x_h$ contains $\sigma(h, \mathcal U)$ for some open cover $\mathcal U$. Otherwise each point $x$ has an open neighbourhood $W_x$ containing no response $\sigma(h, \mathcal U)$. But $\mathcal U = \{W_x : x \in X\}$ is an open cover, and its response is a member $W_y$ of it, which is contained in $W_y$, a contradiction.

*The countable tree.* Define histories $h_s$ for finite sequences $s \in \mathbb{N}^{<\omega}$ by recursion, starting from the empty history $h_\emptyset$. Given $h_s$, put $x_s = x_{h_s}$. For each $k$ the claim gives an open cover $\mathcal U_{s,k}$ with $\sigma(h_s, \mathcal U_{s,k}) \subseteq V_k(x_s)$; let $h_{s \frown k} = (h_s, \mathcal U_{s,k})$.

*Conclusion.* Suppose some point $y$ is not of the form $x_s$. Since $y \neq x_s$ and $\bigcap_k V_k(x_s) = \{x_s\}$, for each $s$ there is a $k$ with $y \notin V_k(x_s)$. Choose such a $k = f(n)$ recursively along a sequence $f \in \mathbb{N}^{\mathbb{N}}$, so that $y \notin V_{f(n)}(x_{f \restriction n})$ for all $n$. The play in which the first player presents $\mathcal U_{f\restriction n, f(n)}$ at turn $n$ is consistent with $\sigma$, and its $n$th selection lies in $V_{f(n)}(x_{f\restriction n})$, which does not contain $y$. So the selected sets do not cover $y$, contradicting that $\sigma$ is winning. Hence $X = \{x_s : s \in \mathbb{N}^{<\omega}\}$, which is countable. $\blacksquare$
