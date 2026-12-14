---
value: false
status: lean
lean: TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hspace
---
Suppose the space admits a multiplication $\mu$ with homotopy unit $e$.
Let $P$ be the product, let $r$ be the retraction collapsing the interval
onto $P$, let $i$ be the inclusion of $P$ and write $p=r(e)$. The fibre
$r^{-1}(p)$ is either $\{p\}$ or the whole interval, so it contains a path
$\gamma$ from $p$ to $e$. Every point of the two-sphere is a vertex of
some cell decomposition of it, and since the real projective three-space is a
[topological group](../real-projective-three-space/admits-topological-group-structure.md), translating a cell decomposition of it
makes any of its points a vertex. So $p$ is a vertex of a product cell
decomposition of $P$, and $P$ and $\{p\}$ have the homotopy extension
property: there is a homotopy $H$ from $i$ to a map $j$ with
$H(p,t)=\gamma(t)$ for all $t$, so that $j(p)=e$. Since $\gamma$ stays in
$r^{-1}(p)$, the homotopy $rH$ runs from $ri$, the identity, to $rj$
relative to $p$.

Put $\nu(x,y)=r(\mu(j(x),j(y)))$. Then $\nu(p,p)=r(\mu(e,e))=r(e)=p$.
Applying $r$ to a homotopy from $\mu(e,\cdot)$ to the identity relative to
$e$, evaluated along $j$, gives a homotopy from $\nu(p,\cdot)$ to $rj$
relative to $p$, and following it with $rH$ reversed gives one to the
identity relative to $p$. The same holds for $\nu(\cdot,p)$. So $\nu$ is a
multiplication on $P$ with homotopy unit $p$. Since
[a product admits an H-space structure only if both factors do](../../theorems/product-h-space.md),
this contradicts the
[absence of an H-space structure on the two-sphere](../sphere/h-space.md). $\blacksquare$
