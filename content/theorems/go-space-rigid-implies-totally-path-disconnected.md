---
name: Rigid GO-spaces are totally path disconnected
kind: implication
hypotheses:
  - go-space
  - rigid
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnected_of_goSpace_of_rigid
---
## Statement

Every [rigid](../properties/rigid.md) [GO-space](../properties/go-space.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Fix a linear order $\le$ on $X$ making $X$ a GO-space (T₁ with a neighbourhood basis of order-convex sets at every point). Every open ray $(-\infty, z)$ is open: for $x < z$, because $X$ is T₁ there is a convex neighbourhood $V$ of $x$ contained in $X \setminus \{z\}$, and convexity forces $V \subseteq (-\infty, z)$. Symmetrically, every open ray $(z, \infty)$ is open. In particular, all closed rays $(-\infty, z]$ and $[z, \infty)$ are closed. Moreover, $X$ is [Hausdorff](go-space-implies-t2.md).

Suppose for a contradiction that $X$ is not totally path disconnected, so there is a nonconstant continuous path $\gamma : [0, 1] \to X$ between distinct points $x_0 = \gamma(0)$ and $x_1 = \gamma(1)$. Because $X$ is Hausdorff, [extracting an arc from the path](hausdorff-path-contains-arc.md) yields a continuous injection $f : [0, 1] \to X$ (in fact an embedding, since $[0, 1]$ is compact and $X$ is Hausdorff). Replacing $f(t)$ by $f(1 - t)$ if necessary, we obtain a continuous injection $g : [0, 1] \to X$ with $g(0) < g(1)$.

By connectedness of $g([a, b])$ and openness of the rays $(-\infty, z)$ and $(z, \infty)$, the intermediate value property holds: whenever $a \le b$ and $g(a) \le z \le g(b)$, there exists $u \in [a, b]$ with $g(u) = z$. It follows that $g$ is strictly increasing. First, if $a > 0$, then $g(a) \neq g(0)$ by injectivity; if $g(a) < g(0)$, then $g(a) < g(0) < g(1)$ yields $u \in [a, 1]$ with $g(u) = g(0)$, contradicting injectivity, so $g(0) < g(a)$. Now let $a < b$. If $a = 0$, the previous sentence gives $g(0) < g(b)$. If $0 < a < b$, then $g(0) < g(b)$ and $g(b) \neq g(a)$; if $g(b) < g(a)$, then $g(0) < g(b) < g(a)$ yields $u \in [0, a]$ with $g(u) = g(b)$, again contradicting injectivity. Hence the range of $g$ equals the closed order interval $J = [g(0), g(1)]$.

Because $[0, 1]$ is compact and $X$ is Hausdorff, $g$ is a homeomorphism $e : [0, 1] \xrightarrow{\sim} J$. Let $\sigma : [0, 1] \to [0, 1]$ be the endpoint-fixing homeomorphism $\sigma(t) = t^2$, and define $h : X \to X$ to be $e \circ \sigma \circ e^{-1}$ on $J$ and the identity on $X \setminus J$. Since $h$ fixes both endpoints $g(0)$ and $g(1)$, agrees with the identity on the closed sets $(-\infty, g(0)]$ and $[g(1), \infty)$, and is continuous on the closed set $J$, the pasting lemma shows that $h$ is continuous. Its inverse is defined identically using $\sigma^{-1}(t) = \sqrt{t}$, so $h$ is a self-homeomorphism of $X$. However, $h(g(1/2)) = g(1/4) \neq g(1/2)$, contradicting rigidity. $\blacksquare$
