---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_extremallyDisconnected
---
Define two subsets $U_0, U_1 \subseteq X$ by the parity of the size of finite supports:
$$U_0 = \{y \in X : |\operatorname{supp}(y)| \text{ is finite and even}\}, \qquad U_1 = \{y \in X : |\operatorname{supp}(y)| \text{ is finite and odd}\}.$$
No principal point has finite support, so $U_0$ and $U_1$ consist entirely of isolated points and are therefore open in $X$; moreover $U_0 \cap U_1 = \emptyset$.

We show that $x_0 \in \overline{U_0} \cap \overline{U_1}$. Let $C(x_0, F)$ be any basic finite-coordinate cylinder around $x_0$, where $F \subseteq P$ is finite, and put $G = \{A \in F : x_0(A) = 1\}$. Let $y \in X$ have $\operatorname{supp}(y) = G$; then $y \in C(x_0, F)$ and $|\operatorname{supp}(y)| = |G|$. Since $P$ is infinite and $F$ is finite, choose some $B \in P \setminus F$, and let $z \in X$ have $\operatorname{supp}(z) = G \cup \{B\}$; then $z \in C(x_0, F)$ and $|\operatorname{supp}(z)| = |G| + 1$. Because $|G|$ and $|G| + 1$ have opposite parity, one of $y$ and $z$ belongs to $U_0$ and the other to $U_1$. Thus every neighbourhood of $x_0$ meets both $U_0$ and $U_1$, so $x_0 \in \overline{U_0} \cap \overline{U_1}$.

In an extremally disconnected space, disjoint open sets have disjoint closures (if $U_0 \cap U_1 = \emptyset$, then $U_1 \subseteq X \setminus \overline{U_0}$, which is closed because $\overline{U_0}$ is open, so $\overline{U_1} \subseteq X \setminus \overline{U_0}$). Hence $X$ is not extremally disconnected. $\blacksquare$
