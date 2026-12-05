---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneNatTail.normalSpace
---
We first show that for every closed subset $F \subseteq X$, its image $\pi(F) \subseteq I$ is closed in the Euclidean topology on $I$.

*Closedness of the image of $F \cap B$.* Write $S_\alpha = \{t \in I : (t, \alpha) \in F\}$ for each $\alpha \in \omega_1$. Since $F \cap B$ is closed in $B$, the sets $S_\alpha$ satisfy $S_\alpha \subseteq S_\beta$ for $\alpha \le \beta$ (by downward closure of $B \setminus F$) and $\overline{S_\alpha} \subseteq S_{\alpha + 1}$ in $I$ (if $t \notin S_{\alpha + 1}$, then openness of $B \setminus F$ at $(t, \alpha + 1)$ gives a Euclidean open neighbourhood $V \ni t$ with $V \times \{\alpha\} \subseteq B \setminus F$, so $t \notin \overline{S_\alpha}$). Putting $C_\alpha = \overline{S_\alpha}$ and $O_\alpha = I \setminus C_\alpha$ gives a decreasing $\omega_1$-chain of Euclidean open subsets of $I$. Fix a countable base $\mathcal{B}$ for $I$. For each $E \in \mathcal{B}$ not contained in every $O_\gamma$, choose $\gamma_E \in \omega_1$ with $E \not\subseteq O_{\gamma_E}$, and otherwise set $\gamma_E = 0$. Since $\mathcal{B}$ is countable, there is $\alpha_0 \in \omega_1$ with $\gamma_E \le \alpha_0$ for all $E \in \mathcal{B}$. Then $O_\alpha = O_{\alpha_0}$ and $C_\alpha = C_{\alpha_0}$ for all $\alpha \ge \alpha_0$, whence $\pi(F \cap B) = \bigcup_{\alpha \in \omega_1} S_\alpha = C_{\alpha_0}$ is closed in $I$.

*Closedness of $\pi(F)$.* If $F \cap \mathbb{N} = \emptyset$, then $\pi(F) = \pi(F \cap B)$ is closed in $I$. If $F \cap \mathbb{N} \ne \emptyset$, then $\pi(F) = \pi(F \cap B) \cup \{0\}$, which is a union of two closed subsets of $I$ and is therefore closed in $I$.

*Separation.* Now let $F_1$ and $F_2$ be disjoint closed subsets of $X$. By the preceding claim, $\pi(F_1)$ and $\pi(F_2)$ are closed subsets of $I$. We verify that $\pi(F_1) \cap \pi(F_2) = \emptyset$. Suppose $t = \pi(x_1) = \pi(x_2)$ with $x_1 \in F_1$ and $x_2 \in F_2$.
- *Case $x_1 = (t, \alpha_1) \in B$ and $x_2 = (t, \alpha_2) \in B$.* Putting $\gamma = \max(\alpha_1, \alpha_2)$, monotonicity gives $(t, \gamma) \in F_1 \cap F_2$, contradicting $F_1 \cap F_2 = \emptyset$.
- *Case $x_1 = (t, \alpha_1) \in B$ and $x_2 = n_2 \in \mathbb{N}$.* Then $t = 0$ and $n_2 \in X \setminus F_1$. By condition (3) for the open set $X \setminus F_1$, there is a Euclidean open neighbourhood $V \subseteq I$ of $0$ with $V \times \omega_1 \subseteq X \setminus F_1$, contradicting $(0, \alpha_1) \in F_1$.
- *Case $x_1 = n_1 \in \mathbb{N}$ and $x_2 = (t, \alpha_2) \in B$.* Exchanging the roles of $F_1$ and $F_2$ gives a contradiction in the same way.
- *Case $x_1 = n_1 \in \mathbb{N}$ and $x_2 = n_2 \in \mathbb{N}$.* Putting $m = \max(n_1, n_2)$, condition (2) for the open sets $X \setminus F_1$ and $X \setminus F_2$ implies $m \in F_1 \cap F_2$, contradicting $F_1 \cap F_2 = \emptyset$.

Thus $\pi(F_1)$ and $\pi(F_2)$ are disjoint closed subsets of the normal space $I$, so there exist disjoint Euclidean open subsets $W_1, W_2 \subseteq I$ with $\pi(F_1) \subseteq W_1$ and $\pi(F_2) \subseteq W_2$. By continuity of $\pi$, the sets $\pi^{-1}(W_1)$ and $\pi^{-1}(W_2)$ are disjoint open subsets of $X$ containing $F_1$ and $F_2$. Hence $X$ is normal. $\blacksquare$
