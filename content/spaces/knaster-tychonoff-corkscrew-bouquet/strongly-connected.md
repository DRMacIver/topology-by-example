---
value: false
status: lean
lean: TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_stronglyConnectedSpace
---
## Proof

Define $g : B(D) \to \mathbb{R}$ by $g(a) = 0$, $g(\beta(x)) = 1$ for all $x \in D$, and $g(\pi(x, z)) = \min(1, 2 d(z, p) / d_0)$ for all $x \in D$ and $z \in K^{\circ}$. At $a$, for any $\eta > 0$, every point in the open ball $A(\min(d_0 / 2, \eta d_0 / 2))$ maps into $[0, \eta)$; at any $\beta(x)$, the triangle inequality gives $d(z, p) \ge d_0 / 2$ on the open collar $N(D, d_0 / 2)$, so $g$ is constant equal to $1$ there; and on each open fibre $\pi(x, K^{\circ})$, $g$ is continuous because $z \mapsto d(z, p)$ is continuous. Thus $g$ is continuous. Because $D$ is nonempty, choosing $x \in D$ gives $g(a) = 0 \ne 1 = g(\beta(x))$, so $B(D)$ is not strongly connected. $\blacksquare$
