---
value: true
status: lean
lean: TopologyByExample.KhalimskyFan.instLocallyPathConnectedSpace
---
We show that every point has a neighbourhood base of path-connected open sets.

*Even ray points.* For $(i, 2k)$, the open singleton $\{(i, 2k)\}$ is path-connected and is the smallest neighbourhood of $(i, 2k)$.

*Odd ray points.* For $(i, 2k + 1)$, the smallest open neighbourhood is $V = \{(i, 2k), (i, 2k + 1), (i, 2k + 2)\}$. For $m \in \{2k, 2k + 2\}$, the map $\gamma : I \to V$ sending $0 \mapsto (i, 2k + 1)$ and $(0, 1] \mapsto (i, m)$ is continuous: any open set containing $(i, 2k + 1)$ also contains $(i, m)$ (preimage $I$), while an open set containing $(i, m)$ but not $(i, 2k + 1)$ has open preimage $(0, 1]$. Thus $V$ is path-connected.

*The limit point $\infty$.* Every neighbourhood of $\infty$ contains a basic open neighbourhood $B(f) = \{\infty\} \cup \{(i, n) : n \ge 2 f(i)\}$. Define $\kappa : [0, \infty) \to \mathbb{N}$ by $\kappa(x) = 2\lfloor x \rfloor - 1$ when $x$ is a positive integer and $\kappa(x) = 2\lfloor x \rfloor$ otherwise. For each $i$, the map $x \mapsto (i, \kappa(x))$ is continuous on $[0, \infty)$: it is locally constant away from positive integers, and at a positive integer $k$ every open neighbourhood of $(i, 2k - 1)$ contains $\{(i, 2k - 2), (i, 2k - 1), (i, 2k)\}$, which contains the image of $(k - 1, k + 1)$.

For any $(i, m) \in B(f)$, choose $x_0 > f(i)$ with $\kappa(x_0) = m$ (namely $x_0 = m / 2 + 1 / 2$ if $m$ is even, and $x_0 = (m + 1) / 2$ if $m$ is odd). Define $\gamma : I \to B(f)$ by $\gamma(0) = \infty$ and $\gamma(t) = (i, \kappa(x_0 + 1 / t - 1))$ for $t \in (0, 1]$. Then $\gamma(1) = (i, m)$, $\gamma$ stays in $B(f)$ because $x_0 + 1 / t - 1 > f(i)$ implies $\kappa(x_0 + 1 / t - 1) \ge 2 f(i)$, and $\gamma$ is continuous on $(0, 1]$ by composition and at $0$ because $\kappa(x) \to \infty$ as $x \to \infty$. Hence $B(f)$ is path-connected. $\blacksquare$
