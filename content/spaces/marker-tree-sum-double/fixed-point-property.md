---
value: true
status: lean
lean: TopologyByExample.MarkerSum.MarkerDoubleSum.fixedPointProperty
---
## Proof

Let $f \colon X \to X$ be continuous. If $f(p) = p$, there is nothing to show; suppose that $f(p) \ne p$. We show that $f$ is constant, so that the point $f(p)$ is fixed.

Let $D = F(E) \cup \{\infty\}$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md), with its point at infinity $\infty = (0, 0)$. For a node $\mu \ne \varnothing$ and $w \in E$ write $\hat{w} = (0, (w, 0)) \in Q_\mu$, and for $i \in \{0, 1\}$ define $g_{\mu, i} \colon D \to X$ by $g_{\mu, i}(F(w)) = F(v_\mu(\hat{w}), i)$ and $g_{\mu, i}(\infty) = p$. It is continuous at $\infty$ because $\lVert (v_\mu(\hat{w}), i) \rVert \ge \lVert w \rVert$. Now $X$ is a metric space, hence T₁, in which $X \setminus \{p\}$ is [totally disconnected](has-dispersion-point.md), and $f(g_{\mu, i}(\infty)) = f(p) \ne p$. A continuous map from $D$ to a T₁ space of this kind that takes $\infty$ to a point other than $p$ is [constant](../complete-erdos-dispersion-space/fixed-point-property.md). So $f$ takes the value $f(p)$ on all of $g_{\mu, i}(D)$.

The points $g_{\mu, i}(F(0)) = F(v_\mu(0), i)$ are dense in $X \setminus \{p\}$: the points $v_\nu(q)$ with $\nu \ne \varnothing$ are dense in $W$, and $v_\nu(q)$ is a limit of points $v_\nu(a_\nu(k)) = v_{\nu k}(0)$. Hence $f$ equals $f(p)$ on a dense set, and therefore everywhere. $\blacksquare$
