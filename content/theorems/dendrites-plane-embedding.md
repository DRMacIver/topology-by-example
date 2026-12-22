---
name: Every dendrite embeds in the plane
kind: general
status: lean
lean: TopologyByExample.DendriteSpace.exists_plane_embedding
references:
- source: nadler-continuum-theory
  locator: 10.37, pp. 181–185
---
## Statement

Every [dendrite](dendrite-hereditary-unicoherence.md) admits a closed topological embedding into $\mathbb{R}^2$.

## Proof

Let $X$ be a dendrite, and fix a compatible metric $d$ on $X$. Because $X$ is compact and metrizable, it is separable and completely metrizable, so it is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md) and [injectively path connected](peano-continua-injectively-path-connected.md). Choose a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $X$, put $a = d_0$, and for each $n \in \mathbb{N}$ let $H_n = H(\{d_0, \dots, d_n\})$ be the [rooted arc hull](finite-arc-hull-approximation.md) with [first-point retraction](dendrite-first-point-map-continuous.md) $r_n = r_{H_n} : X \to H_n$.

*Uniform approximation by $r_n$.* Given $\eta > 0$, [finite-hull approximation](finite-arc-hull-approximation.md) and compactness of $X$ together with [uniformly small paths](compact-locally-path-connected-small-paths.md) yield $\delta > 0$ such that any finite $\delta$-net $G$ satisfies $d(r_{H(G)}(x), x) < \eta / 2$ for all $x \in X$. Because $(d_n)$ is dense and $X$ is compact, there is $N \in \mathbb{N}$ such that $\{d_0, \dots, d_N\}$ is a $\delta$-net. Then for every $n \ge N$, $d(r_n(x), x) < \eta / 2$ for all $x \in X$, so points in the same fibre of $r_n$ have distance less than $\eta$.

*Extending finite-hull embeddings.* We consider embeddings $e_n : H_n \to \mathbb{R}^2$ whose image lies in a finite union of affine lines in $\mathbb{R}^2$. Start at $n = 0$ by mapping the singleton $H_0 = \{a\}$ to $(0, 0)$. Given such an embedding $e_n : H_n \to \mathbb{R}^2$ and a tolerance $\varepsilon > 0$, we extend $e_n$ to $H_{n+1}$ while keeping $\|e_{n+1} \circ r_{n+1} - e_n \circ r_n\|_\infty < \varepsilon$. If $d_{n+1} \in H_n$, then $H_{n+1} = H_n$ and $e_{n+1} = e_n$ already works.

Otherwise put $p = r_n(d_{n+1}) \in H_n$; then $H_{n+1} = H_n \cup [p, d_{n+1}]$ with $H_n \cap [p, d_{n+1}] = \{p\}$. Choose a unit vector $v = (1, s)/\sqrt{1 + s^2}$ not parallel to any of the finitely many affine lines covering $e_n(H_n)$. Every old line through $e_n(p)$ meets the ray $\{e_n(p) + t v : t \ge 0\}$ only at $e_n(p)$, and the finitely many old lines not through $e_n(p)$ stay at positive distance from $e_n(p)$. Hence for sufficiently small $\ell \in (0, \varepsilon)$, the segment $\{e_n(p) + t v : 0 \le t \le \ell\}$ meets $e_n(H_n)$ only at $e_n(p)$.

Parametrising the arc $[p, d_{n+1}]$ homeomorphically by this segment (sending $p$ to $e_n(p)$) and keeping $e_n$ on $H_n$ yields a continuous injection $e_{n+1} : H_{n+1} \to \mathbb{R}^2$ whose image is covered by one additional affine line. Because [nested first-point retractions commute](nested-dendrite-retractions.md), every $x \in X$ satisfies $r_n(r_{n+1}(x)) = r_n(x)$, so $e_{n+1}(r_{n+1}(x))$ and $e_n(r_n(x))$ either coincide (when $r_{n+1}(x) \in H_n$) or lie on the new segment of length $\ell$ (when $r_{n+1}(x) \in [p, d_{n+1}]$, in which case $r_n(x) = p$); thus $\|e_{n+1}(r_{n+1}(x)) - e_n(r_n(x))\| \le \ell < \varepsilon$.

*Plane embedding.* Consider the family $\mathcal{F}$ of all continuous maps $e_n \circ r_n : X \to \mathbb{R}^2$ arising from such finite-line embeddings $e_n : H_n \to \mathbb{R}^2$. Given $e_n \circ r_n \in \mathcal{F}$, $\varepsilon > 0$, and $\eta > 0$, choose $N \ge n$ so that fibres of $r_N$ have diameter less than $\eta$. Iterating the extension step $N - n$ times with per-step tolerances summing to less than $\varepsilon$ produces an embedding $e_N : H_N \to \mathbb{R}^2$ such that $e_N \circ r_N \in \mathcal{F}$ lies within uniform distance $\varepsilon$ of $e_n \circ r_n$ and has fibres of diameter less than $\eta$ (since $e_N$ is injective). The [small-fibre embedding criterion](small-fiber-embedding-criterion.md) therefore yields a continuous injection $e : X \to \mathbb{R}^2$, which is a closed embedding because $X$ is compact and $\mathbb{R}^2$ is Hausdorff. $\blacksquare$
