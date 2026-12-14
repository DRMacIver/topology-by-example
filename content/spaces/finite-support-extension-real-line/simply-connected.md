---
value: false
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_simplyConnected_real
---
## Proof

For a finite set $A \subseteq \mathbb{R}$ let $C_A$ consist of the real line and the vertices $v_F$ with $F \subseteq A$; each $C_A$ is open. Every point lies in some $C_A$, and $C_A \cup C_B \subseteq C_{A \cup B}$, so every compact set lies in a single $C_A$.

Let $p$ be the path $t \mapsto t$ along $[0, 1]$ in the real line. If a point $b$ lies in the closure of $\{a\}$, then the path that is $a$ on $[0, 1)$ and $b$ at $1$ is continuous. Since $v_{\{0,1\}}$ lies in the closures of $\{0\}$ and $\{1\}$, joining two such paths gives a path $q$ from $0$ through $v_{\{0,1\}}$ to $1$, all of whose points have support in $\{0, 1\}$. Suppose that $H$ is a homotopy from $p$ to $q$ relative to the endpoints. Its image is compact, so it lies in some $C_A$; choose $t \in (0, 1) \setminus A$.

Let $U = \mathbb{R}$ and let $V$ be the set of points whose support does not contain $t$; both are open. The image of $H$ lies in $U \cup V$, because its vertices have support in $A$. The path $p$ lies in $U$, the path $q$ lies in $V$, and $U \cap V = L \cup R$ with $L = (-\infty, t)$ and $R = (t, \infty)$ disjoint and open, $0 \in L$ and $1 \in R$. Build a two-sheeted covering of $U \cup V$ from two copies $U_0, U_1$ of $U$ and two copies $V_0, V_1$ of $V$, gluing $U_i$ to $V_i$ along $L$ and $U_i$ to $V_{1-i}$ along $R$. Lift both paths from $0$ in the sheet $U_0$, which over $L$ is glued to $V_0$. The lift of $p$ stays in $U_0$ and ends at $1$ in $U_0$. The lift of $q$ stays in $V_0$ and ends at $1$ in $V_0$, which over $R$ is glued to $U_1$. Paths homotopic relative to their endpoints have lifts with the same endpoint, a contradiction. $\blacksquare$
