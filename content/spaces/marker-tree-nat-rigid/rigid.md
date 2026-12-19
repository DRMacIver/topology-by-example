---
value: true
status: lean
lean: TopologyByExample.MarkerNat.MarkerRigidNat.rigidSpace
---
## Proof

The argument is written for every base $Z$ allowed in the [definition](index.md) that is totally separated; here $Z = \mathbb{N}$. Let $g$ be a homeomorphism of $X$. [Every homeomorphism of a T₁ space with a dispersion point](../../theorems/t1-dispersion-implies-hfpp.md) and more than one point fixes that point, so $g(p) = p$. Hence $f = F^{-1} \circ g \circ F$ is a homeomorphism of $W$, and it suffices to show that $f$ is the identity.

*$f$ preserves each marker.* A homeomorphism maps quasi-components onto quasi-components, preserving their number of points. The [quasi-components of $W$](has-dispersion-point.md) are single points and the sets $M_\mu = v_\mu(R_\mu)$, $\mu \ne \varnothing$, where $M_\mu$ has $m(\mu) \ge 2$ points. Since $\mu \mapsto m(\mu)$ is injective, $f(M_\mu) = M_\mu$.

*A continuous $f \colon W \to W$ with $f(M_\mu) \subseteq M_\mu$ for all $\mu \ne \varnothing$ is the identity.* The points $y = v_\nu(q)$ with $\nu \ne \varnothing$ are dense in $W$, so it suffices that $f$ fixes each of them. Suppose that $\varepsilon = \lVert f(y) - y \rVert > 0$, and choose $\delta \in (0, \varepsilon/3)$ such that $\lVert f(z) - f(y) \rVert < \varepsilon/3$ whenever $\lVert z - y \rVert < \delta$. The tails of $(a_\nu(k))_k$ are dense in $Q_\nu$, and only finitely many $k$ satisfy $1/m(\nu k) \ge \varepsilon/3$. So some $k$ satisfies both $\lVert a_\nu(k) - q \rVert < \delta$ and $1/m(\nu k) < \varepsilon/3$. The point $\alpha = v_\nu(a_\nu(k)) = v_{\nu k}(0)$ lies in $M_{\nu k}$, hence so does $f(\alpha)$. Every point of $M_{\nu k}$ is within $1/m(\nu k)$ of $\alpha$, because the points of $R_m$ have norm at most $1/m$. Therefore
$$\lVert f(y) - y \rVert \le \lVert f(y) - f(\alpha) \rVert + \lVert f(\alpha) - \alpha \rVert + \lVert \alpha - y \rVert < \varepsilon,$$
a contradiction. $\blacksquare$
