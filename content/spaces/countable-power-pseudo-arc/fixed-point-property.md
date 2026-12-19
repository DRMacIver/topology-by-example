---
value: true
status: lean
lean: TopologyByExample.PseudoArcConstruction.countablePower_fixedPointProperty
---
Let $P$ be the pseudo-arc and $f : P^{\mathbb N} \to P^{\mathbb N}$ continuous. Since $P$ is compact, it suffices to find, for every $\varepsilon > 0$, a point $x$ with $d(x_i, f(x)_i) < \varepsilon$ for all $i$. As $P$ is arc-like, there is a surjection $\varphi : P \to [0,1]$ whose fibres have diameter less than $\varepsilon$, so it suffices to find $x$ with $\varphi(x_i) = \varphi(f(x)_i)$ for all $i$.

Embed $P$ in the Hilbert cube $Q$ and extend $\varphi$ to $G : Q \to [0,1]$ and $x \mapsto (\varphi(f(x)_i))_i$ to $H : Q^{\mathbb N} \to [0,1]^{\mathbb N}$ (Tietze). By compactness it is enough to find, for every open neighbourhood $V$ of $P$ in $Q$, a point $y \in V^{\mathbb N}$ with $G(y_i) = H(y)_i$ for all $i$. As $Q$ is locally path connected and $P$ is connected, $V$ contains a path $\gamma$ from a point of $\varphi^{-1}(0)$ to a point of $\varphi^{-1}(1)$. The maps $t \mapsto (G(\gamma(t_i)))_i$ and $t \mapsto H((\gamma(t_i))_i)$ on $[0,1]^{\mathbb N}$ have a coincidence, because the first sends each face $t_i = 0$ or $t_i = 1$ into the corresponding face; it gives the point $y$. $\blacksquare$
