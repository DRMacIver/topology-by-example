---
name: Locally simply connected GO-spaces with torsion homeomorphism group are finite
kind: implication
hypotheses:
  - go-space
  - torsion-homeomorphism-group
  - locally-simply-connected
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_goSpace_of_locallySimplyConnected_of_torsionHomeo
lean_proof: "@TopologyByExample.finite_of_goSpace_of_locallySimplyConnected_of_torsionHomeo _ _ h1 h2 h3"
---
## Statement

Every [generalised ordered space](../properties/go-space.md) that is [locally simply connected](../properties/locally-simply-connected.md) and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

Let $X$ be such a space, equipped with a linear order witnessing its generalised ordered structure. Since $X$ is T₁ and has a base of order-convex neighbourhoods at every point, all open rays $(-\infty, z)$ and $(z, \infty)$ are open, all closed rays $(-\infty, z]$ and $[z, \infty)$ are closed, and $X$ is Hausdorff (distinct points $x < y$ are separated by $(-\infty, y)$ and $(x, \infty)$ if adjacent, or by $(-\infty, z)$ and $(z, \infty)$ for any $x < z < y$).

We first show that $X$ is totally path disconnected. Otherwise, since $X$ is Hausdorff, a path between distinct points [contains an arc](hausdorff-path-contains-arc.md), giving a continuous injection $f : [0, 1] \to X$. Replacing $f$ by $t \mapsto f(1 - t)$ if necessary, we obtain a continuous injection $g : [0, 1] \to X$ with $g(0) < g(1)$. By connectedness of $g([a, b])$ and openness of the rays $(-\infty, z)$ and $(z, \infty)$, the intermediate value property holds for $g$. First, $g(0) < g(a)$ for every $a > 0$: if $g(a) < g(0)$, then since $g(0) < g(1)$, the intermediate value property on $[a, 1]$ yields $u \in [a, 1]$ with $g(u) = g(0)$, contradicting injectivity. Next, $g$ is strictly increasing: given $0 < a < b$, we have $g(0) < g(b)$, so if $g(b) < g(a)$ then the intermediate value property on $[0, a]$ yields $u \in [0, a]$ with $g(u) = g(b)$, again contradicting injectivity. By the intermediate value property on $[0, 1]$, the image of $g$ is the entire closed interval $[g(0), g(1)]$.

Since $[0, 1]$ is compact and $X$ is Hausdorff, $g$ induces a homeomorphism $e : [0, 1] \to [g(0), g(1)]$. Let $s : [0, 1] \to [0, 1]$ be the squaring homeomorphism $s(t) = t^2$, which fixes $0$ and $1$. Define $h : X \to X$ by $h(z) = e(s(e^{-1}(z)))$ for $z \in [g(0), g(1)]$ and $h(z) = z$ outside $[g(0), g(1)]$, with inverse defined similarly using $s^{-1}(t) = \sqrt{t}$. Because $(-\infty, g(0)]$, $[g(0), g(1)]$, and $[g(1), \infty)$ form a finite closed cover on which $h$ and $h^{-1}$ agree at the endpoints and are continuous, $h$ is a homeomorphism of $X$. Yet for every $n \ge 1$,
$$h^n(g(\tfrac{1}{2})) = g(s^n(\tfrac{1}{2})) < g(\tfrac{1}{2}),$$
since $s(\tfrac{1}{2}) = \tfrac{1}{4} < \tfrac{1}{2}$ and $s(t) \le t$ on $[0, 1]$. Thus $h$ has infinite order, contradicting the torsion assumption.

Hence $X$ is totally path disconnected. By local simple connectedness, every point $x \in X$ has a simply connected (in particular, path-connected) open neighbourhood $S$. Total path disconnectedness forces $S = \{x\}$, so $X$ is discrete. Every [discrete space with a torsion homeomorphism group is finite](discrete-torsion-homeo-implies-finite.md). $\blacksquare$
