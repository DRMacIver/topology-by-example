---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerMADPsi.completelyRegularSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerMADPsi.completelyRegularSpace required_pos_ch
---
## Proof

Let $F \subseteq X$ be closed and let $x \in X \setminus F$. We construct a continuous function $f : X \to [0, 1]$ with $f(x) = 0$ and $f(y) = 1$ for every $y \in F$.

*Case $x \in M^{\circ}$.* Because $M^{\circ}$ is open in $X$ and metrizable, pick $0 < \delta < d(x, p_0) / 3$ with $B_M(x, \delta) \cap F = \emptyset$. Define $f(z) = \min(d(z, x) / \delta, 1)$ for $z \in M^{\circ}$ and $f(y) = 1$ for $y \in D$. Because $f$ is identically $1$ on the collar $C(D, \delta, 1)$ and continuous on $M^{\circ}$, $f$ is continuous on $X$ with $f(x) = 0$ and $f|_F = 1$.

*Case $x \in D$.* Since $X \setminus F$ is open in $X$, there exist an open neighbourhood $U \subseteq D$ of $x$, a radius $\varepsilon > 0$, and a scale function $s : \mathbb{N}^2 \to (0, 1]$ with $C(U, \varepsilon, s) \cap F = \emptyset$. Because [the MAD Ψ-space is zero-dimensional](../mad-psi-space/zero-dimensional.md) and hence completely regular, there exists a continuous function $g : D \to [0, 1]$ with $g(x) = 0$ and $g(y) = 1$ for all $y \in D \setminus U$. Define $f : X \to [0, 1]$ by $f(y) = g(y)$ for $y \in D$,
$$f(z) = \max\left(g(d_n),\; \min\left(\frac{d(z, c_{\langle n, k \rangle})}{s(n, k)\, r_{\langle n, k \rangle}},\, 1\right)\right)$$
for $z \in B_M(c_{\langle n, k \rangle}, s(n, k) r_{\langle n, k \rangle})$ when $d(c_{\langle n, k \rangle}, p_0) < \varepsilon$, and $f(z) = 1$ at all remaining points of $M^{\circ}$. On each closed ball $\overline{B}_M(c_{\langle n, k \rangle}, s(n, k) r_{\langle n, k \rangle}) \subseteq A_{\langle n, k \rangle}$, the radial term reaches $1$ on the boundary, so $f$ is continuous on $M^{\circ}$. At any $y \in D$ and $\eta > 0$, choosing an open neighbourhood $V \subseteq D$ of $y$ on which $|g - g(y)| < \eta$ and taking the collar $C(V, \varepsilon, \eta s)$, every point $z$ of that collar satisfies $g(d_n) \le f(z) \le \max(g(d_n), \eta)$ (with $f(z) = 1$ if $d(c_{\langle n, k \rangle}, p_0) \ge \varepsilon$ does not occur inside the collar), giving $|f(z) - g(y)| < \eta$ at every $y \in D$ once $s$ is scaled to $\min(s(n, k), \eta)$. Finally, $f(x) = g(x) = 0$ and $f(y) = 1$ on $X \setminus C(U, \varepsilon, s) \supseteq F$. $\blacksquare$
