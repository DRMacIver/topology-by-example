---
value: true
status: lean
lean: TopologyByExample.MarkerSum.MarkerRigidSum.fixedPointProperty
---
## Proof

Let $f \colon X \to X$ be continuous. If $f(p) = p$, there is nothing to show; suppose that $f(p) \ne p$. We show that $f$ is constant, so that the point $f(p)$ is fixed.

Let $D = F(E) \cup \{\infty\}$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md), with its point at infinity $\infty = (0, 0)$. For a node $\mu \ne \varnothing$ and $w \in E$ write $\hat{w} = (0, (w, 0)) \in Q_\mu$, and define $g_\mu \colon D \to X$ by $g_\mu(F(w)) = F(v_\mu(\hat{w}))$ and $g_\mu(\infty) = p$. It is continuous at $\infty$ because $\lVert v_\mu(\hat{w}) \rVert \ge \lVert w \rVert$. Now $X$ is a metric space, hence T₁, in which $X \setminus \{p\}$ is [totally disconnected](has-dispersion-point.md), and $f(g_\mu(\infty)) = f(p) \ne p$. A continuous map from $D$ to a T₁ space of this kind that takes $\infty$ to a point other than $p$ is [constant](../complete-erdos-dispersion-space/fixed-point-property.md). So $f$ takes the value $f(p)$ on all of $g_\mu(D)$.

The points $g_\mu(F(0)) = F(v_\mu(0))$, $\mu \ne \varnothing$, are dense in $X \setminus \{p\}$: the points $v_\nu(q)$ with $\nu \ne \varnothing$ are dense in $W$, and $v_\nu(q)$ is a limit of points $v_\nu(a_\nu(k)) = v_{\nu k}(0)$. Hence $f$ equals $f(p)$ on a dense set, and therefore everywhere. $\blacksquare$
