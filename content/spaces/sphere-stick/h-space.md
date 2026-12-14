---
value: false
status: lean
lean: TopologyByExample.SphereStick.noHSpace
---
Suppose the space admits a multiplication $\mu$ with homotopy unit $e$.
Let $r$ be the retraction collapsing the interval onto the sphere, let
$i$ be the inclusion of the sphere and write $p=r(e)$. The fibre
$r^{-1}(p)$ is either $\{p\}$ or the whole interval, so it contains a path
$\gamma$ from $p$ to $e$. Every point of the sphere is a vertex of some
cell decomposition of it, so the sphere and $\{p\}$ have the homotopy
extension property: there is a homotopy $H$ from $i$ to a map $j$ with
$H(p,t)=\gamma(t)$ for all $t$, so that $j(p)=e$. Since $\gamma$ stays in
$r^{-1}(p)$, the homotopy $rH$ runs from $ri$, the identity, to $rj$
relative to $p$.

Put $\nu(x,y)=r(\mu(j(x),j(y)))$. Then $\nu(p,p)=r(\mu(e,e))=r(e)=p$.
Applying $r$ to a homotopy from $\mu(e,\cdot)$ to the identity relative to
$e$, evaluated along $j$, gives a homotopy from $\nu(p,\cdot)$ to $rj$
relative to $p$, and following it with $rH$ reversed gives one to the
identity relative to $p$. The same holds for $\nu(\cdot,p)$. So $\nu$ is a
multiplication on the sphere with homotopy unit $p$, contrary to the
[absence of such a multiplication](../sphere/h-space.md) on the sphere. $\blacksquare$
