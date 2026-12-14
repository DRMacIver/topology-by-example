---
value: false
status: lean
lean: TopologyByExample.Cylinders.realProjectiveThreeSpaceCircle
---
Write the space as $C = X \times [0, 1]$, fix a metric on $X$ and give $C$ the maximum metric, and let $n$ be the dimension of the manifold with boundary $C$. We show that no homeomorphism of $C$ takes an interior point of $C$ to a point of the lower end $X \times \{0\}$; the map $t \mapsto 1 - t$ gives the same for the upper end.

*A point of the lower end can be missed by arbitrarily small perturbations of the identity.* For $s > 0$ the map $f_s(x, t) = (x, \max(t, s))$ is a self-map of $C$ whose distance from the identity is at most $s$. Its image lies in $X \times [s, 1]$, so it omits the whole lower end.

*An interior point cannot be missed by any sufficiently small perturbation of the identity.* Let $c$ be an interior point of $C$ and choose a chart around it in which $c$ is the origin of a closed cube $Q = [-1, 1]^n$. The preimage of $Q$ is compact, so it has a compact neighbourhood $N$ inside the chart domain and some $\varepsilon > 0$ such that every point within $\varepsilon$ of the preimage of $Q$ lies in $N$. The chart is uniformly continuous on $N$, so there is $\delta \in (0, \varepsilon]$ such that every map $f \colon C \to C$ within distance $\delta$ of the identity takes $Q$ into $N$ and satisfies $\lVert f(v) - v \rVert_\infty < 1$ for $v \in Q$ (in chart coordinates). Fix such an $f$. Then $v \mapsto v - f(v)$ maps $Q$ into $Q$, and by Brouwer's fixed-point theorem it has a fixed point $v$, which satisfies $f(v) = 0$. So $c$ lies in the image of $f$.

*Conclusion.* Suppose a homeomorphism $h$ of $C$ takes an interior point $c$ to a point $q$ of the lower end. Since $C$ is compact, $h^{-1}$ is uniformly continuous, so the maps $h^{-1} \circ f_s \circ h$ approach the identity as $s \to 0$. Each of them omits $h^{-1}(q) = c$, which contradicts the previous paragraph once $h^{-1} \circ f_s \circ h$ is within $\delta$ of the identity. $\blacksquare$
