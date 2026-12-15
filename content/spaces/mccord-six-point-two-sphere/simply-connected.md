---
value: true
status: lean
lean: TopologyByExample.McCordSixPointTwoSphere.simplyConnectedSpace
---
## Proof

As in the proof that $X$ is [not acyclic](acyclic.md), $X$ is covered by the two contractible open sets $U_- = \{x \in X : a_0^- \le x\}$ and $U_+ = \{x \in X : a_0^+ \le x\}$, whose intersection $E = U_- \cap U_+$ is nonempty and path connected.

Fix a basepoint $x_0 \in E$. For each $x \in X$, choose a path $p_x$ from $x_0$ to $x$ lying in $E$ if $x \in E$, in $U_-$ if $x \in U_- \setminus U_+$, and in $U_+$ if $x \in U_+ \setminus U_-$. Every point of $X$ is joined to $x_0$ by $p_x$, so $X$ is path connected.

By the Lebesgue number lemma, every path $\gamma$ in $X$ can be subdivided into finitely many segments, each contained in $U_-$ or in $U_+$. For a segment $\sigma$ from $a$ to $b$ contained in $U_-$, the paths $p_a$, $p_b$, and $\sigma$ all lie in the contractible (hence simply connected) subspace $U_-$, so $p_a \cdot \sigma$ is homotopic to $p_b$ in $U_-$ and hence in $X$; thus $[\sigma] = [p_a]^{-1} \cdot [p_b]$ in the fundamental groupoid of $X$. The same holds for segments in $U_+$. Multiplying along the subdivision cancels the intermediate terms and shows that $[\gamma] = [p_a]^{-1} \cdot [p_b]$ for every path $\gamma$ from $a$ to $b$. Hence any two paths with the same endpoints are homotopic, and $X$ is simply connected. $\blacksquare$
