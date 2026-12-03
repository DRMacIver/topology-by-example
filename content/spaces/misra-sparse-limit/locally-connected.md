---
value: false
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
---
## Proof

Let $O \subseteq X_\omega$ be the [tail extension](results/closed-stages.md) of the whole initial stage $X_0$ to $X_\omega$. Then $O$ is an open neighbourhood of $j_0(x)$ for every $x \in X_0$. Fix $x \in X_0$; we show that no connected open neighbourhood of $j_0(x)$ is contained in $O$.

Suppose $C$ is an open neighbourhood of $j_0(x)$ with $C \subseteq O$. Then $j_0^{-1}(C)$ is a nonempty open subset of $X_0 = E_0$, so it contains some cell $d_\beta$ belonging to a cell strand $(d_\gamma)_{\gamma < \omega_1}$ of $X_0$. Since $j_1(i_0(d_\beta)) = j_0(d_\beta) \in C$, the preimage $j_1^{-1}(C)$ is an open neighbourhood of $i_0(d_\beta)$ in $X_1$. In $X_1$, the copy of $E_0$ attached along the successor pair $(d_\beta, d_{\beta+1})$ has its apex $a$ identified with $i_0(d_\beta)$, so the preimage of $j_1^{-1}(C)$ in that copy is an open neighbourhood of $a$ and therefore contains a cell $z$ of that copy. Let $y \in X_1$ be the image of $z$. Then $y \in j_1^{-1}(C)$ and $y \notin i_0(X_0)$ (in particular, $y \ne i_0(x)$). Since $\{z\}$ is clopen in $E_0$ and contains neither apex, $W = \{y\}$ is clopen in $X_1$, with $y \in W$ and $i_0(x) \notin W$.

Write $O_1 = j_1^{-1}(O)$. Both $O_1 \cap W$ and $O_1 \setminus W$ are open in $X_1$ and disjoint. Let $U, V \subseteq X_\omega$ be their tail extensions from stage $1$ to $X_\omega$. Then $U$ and $V$ are disjoint open subsets of $X_\omega$. Because one-step tail extension commutes with binary unions and iterating from stage $1$ agrees with the extension of $X_0$ from stage $0$ on every stage $X_k$ ($k \ge 1$), we have $U \cup V = O$.

Since $C \subseteq O$, the sets $C \cap U$ and $C \cap V$ are disjoint open subsets of $C$ covering $C$. They are nonempty: $j_1(y) \in C \cap U$ (as $y \in j_1^{-1}(C) \cap W \subseteq O_1 \cap W$) and $j_0(x) = j_1(i_0(x)) \in C \cap V$ (as $i_0(x) \in j_1^{-1}(C) \setminus W \subseteq O_1 \setminus W$). Hence $C$ is not connected, and $X_\omega$ is not locally connected. $\blacksquare$
