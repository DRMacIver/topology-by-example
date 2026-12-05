---
value: true
status: lean
lean: TopologyByExample.CompactDispersionCantor.hasDispersionPoint
---
## Proof

We show that $X$ is connected and that $X \setminus \{p\}$ is totally disconnected.

*Claim 1: Every clopen subset $W \subseteq Y$ containing $(x, y)$ also contains $(x, c_{\top})$.* Fix $x \in C$. Because the inclusion $\iota_x : C \to Y$, $\iota_x(z) = (x, z)$, is continuous, the sets $S_1 = \{z \in C : (x, z) \in W\}$ and $S_2 = \{z \in C : (x, z) \notin W\}$ are closed subsets of the compact space $C$, so $g(S_1)$ and $g(S_2)$ are compact and hence closed subsets of $\mathbb{R}$ whose union is $g(C) = I$. If $t \in g(S_1) \cap g(S_2)$, choose $y_1 \in S_1$ and $y_2 \in S_2$ with $g(y_1) = g(y_2) = t$. Openness of $W$ at $(x, y_1)$ and of $Y \setminus W$ at $(x, y_2)$ gives open neighbourhoods $A_1, A_2 \subseteq C$ of $x$ and $J_1, J_2 \subseteq \mathbb{R}$ of $t$ such that $(A_1 \setminus \{x\}) \times g^{-1}(J_1) \subseteq W$ and $(A_2 \setminus \{x\}) \times g^{-1}(J_2) \subseteq Y \setminus W$. Because $C$ has no isolated points, $A_1 \cap A_2$ contains some $x' \ne x$, and then $(x', y_1) \in W \cap (Y \setminus W)$, a contradiction. Thus $g(S_1)$ and $g(S_2)$ are disjoint closed sets covering the connected interval $I$. Since $g(y) \in g(S_1)$, we obtain $I \subseteq g(S_1)$; in particular $1 \in g(S_1)$, and since $g^{-1}(\{1\}) = \{c_{\top}\}$, this gives $(x, c_{\top}) \in W$.

*Connectedness of $X$.* Let $U \subseteq X$ be clopen. Then $q^{-1}(U)$ and $q^{-1}(X \setminus U)$ are clopen in $Y$. If $p \notin U$, then $q^{-1}(U)$ avoids $C \times \{c_{\top}\}$, so Claim 1 forces $q^{-1}(U) = \emptyset$ and hence $U = \emptyset$. If $p \in U$, applying the same argument to $X \setminus U$ gives $X \setminus U = \emptyset$ and hence $U = X$.

*Total disconnectedness of $Y$ and $X \setminus \{p\}$.* First, $(Y, \tau)$ is totally disconnected: the first projection $\pi_1 : (Y, \tau) \to C$ is continuous (for open $A \subseteq C$, taking $B = C$ and $J = \mathbb{R}$ shows $A \times C$ is open in $\tau$), so any connected subset $S \subseteq Y$ maps into a single point $x \in C$. For any two points $(x, y_1), (x, y_2) \in S$ with $y_1 \ne y_2$, pick $k \in \mathbb{N}$ with $y_1(k) \ne y_2(k)$; then the open sets $\{(x', y') : x' = x \implies y'(k) = y_1(k)\}$ and $\{(x', y') : x' = x \implies y'(k) \ne y_1(k)\}$ cover $S$, are disjoint on $S$, and separate $(x, y_1)$ from $(x, y_2)$, contradicting connectedness of $S$.

Now let $S \subseteq X \setminus \{p\}$ be connected, and set $S' = q^{-1}(S) \subseteq Y \setminus T$. Because $Y \setminus T = C \times g^{-1}(\mathbb{R} \setminus \{1\})$ is open in $Y$ and $q$ restricts to a bijection from $Y \setminus T$ onto $X \setminus \{p\}$, for every open $V \subseteq Y$ the image $q(V \cap (Y \setminus T))$ has preimage $V \cap (Y \setminus T)$ and is therefore open in $X$. Consequently $S'$ is connected in $Y$, hence has at most one point, so $S = q(S')$ has at most one point. Thus $p$ is a dispersion point of $X$. $\blacksquare$
