---
value: false
status: lean
lean: TopologyByExample.McCordSixPointTwoSphere.not_acyclicSpace
---
## Proof

We compute the integral singular homology of $X$ using two applications of the Mayer–Vietoris sequence.

*Contractibility of cones.* Any subspace $A \subseteq X$ with a least element $b \in A$ is contractible: the map $H : I \times A \to A$ defined by $H(t, x) = x$ for $t < 1$ and $H(1, x) = b$ is continuous because for any upper set $W \subseteq X$ containing $b$ we have $W \cap A = A$ (so $H^{-1}(W \cap A) = I \times A$ is open), and for any upper set $W$ not containing $b$, $H^{-1}(W \cap A) = [0, 1) \times (W \cap A)$ is open.

*Homology of the equator.* The principal upper sets $U_- = \{x \in X : a_0^- \le x\}$ and $U_+ = \{x \in X : a_0^+ \le x\}$ are open, contractible, and cover $X$. Their intersection is the four-point subspace $E = \{a_1^-, a_1^+, a_2^-, a_2^+\}$, which is path connected since $a_1^{\pm} \le a_2^{\pm}$ and any comparable pair $x \le y$ is joined by the continuous path sending $0$ to $x$ and $(0, 1]$ to $y$. Likewise $E$ is covered by the two open contractible principal upper sets $V_- = \{x \in E : a_1^- \le x\}$ and $V_+ = \{x \in E : a_1^+ \le x\}$, whose intersection $\{a_2^-, a_2^+\}$ is a two-point discrete space. The Mayer–Vietoris sequence for $E = V_- \cup V_+$ yields $H_1(E; \mathbb{Z}) \cong \mathbb{Z}$.

*Second homology of $X$.* The Mayer–Vietoris sequence for $X = U_- \cup U_+$ gives an isomorphism $H_2(X; \mathbb{Z}) \cong H_1(E; \mathbb{Z}) \cong \mathbb{Z} \ne 0$. Hence $X$ is not acyclic. $\blacksquare$
