---
value: false
status: lean
lean: TopologyByExample.BingExampleG.michael_not_extremallyDisconnected
---
## Proof

Partition $X_{\mathrm{fin}}$ into the two sets
$$
U_0 = \{x \in X_{\mathrm{fin}} : |\operatorname{supp}(x)| \text{ is even}\}, \qquad U_1 = \{x \in X_{\mathrm{fin}} : |\operatorname{supp}(x)| \text{ is odd}\}.
$$
Both $U_0$ and $U_1$ are unions of isolated singletons in $Y$, so they are disjoint open sets.

Fix any principal point $x_r \in M$ and any finite subset $F \subseteq P$. Define $y \in X_{\mathrm{fin}}$ to agree with $x_r$ on $F$ and take value $0$ outside $F$; then $y \in C(x_r, F) \cap X_{\mathrm{fin}}$. Since $P$ is infinite and $F$ is finite, choose $A \in P \setminus F$ and define $y' \in X_{\mathrm{fin}}$ to agree with $y$ everywhere except $y'(A) = 1$. Then $y' \in C(x_r, F) \cap X_{\mathrm{fin}}$ and $|\operatorname{supp}(y')| = |\operatorname{supp}(y)| + 1$, so one of $y, y'$ lies in $U_0$ and the other in $U_1$. Thus every basic neighbourhood $C(x_r, F) \cap Y$ of $x_r$ meets both $U_0$ and $U_1$, giving $x_r \in \overline{U_0} \cap \overline{U_1}$.

If $\overline{U_0}$ were open, it would be an open neighbourhood of $x_r$ disjoint from $U_1$ (since $U_0 \cap U_1 = \emptyset$ and $U_1$ is open), contradicting $x_r \in \overline{U_1}$. Hence $Y$ is not extremally disconnected. $\blacksquare$
