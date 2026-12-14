---
value: false
status: lean
lean: TopologyByExample.SphereManifolds.RealProjectivePlane.hspace
---
Write $M$ for the [product](../sphere-cross-rp2/index.md) $S^2\times\mathbb{R}P^2$, $A$ for the attached interval, $v$ for the point where they meet, and $Y$
for the whole space. Let $i\colon M\to Y$ be the inclusion and $r\colon Y\to M$ the
retraction that is the identity on $M$ and collapses $A$ to $v$. Suppose that $Y$
admits an [H-space structure](../../properties/h-space.md): a multiplication $\mu$ and a
point $e$ with $\mu(e,e)=e$, such that $y\mapsto\mu(e,y)$ and $y\mapsto\mu(y,e)$ are
homotopic to the identity relative to $\{e\}$. We construct such a structure on $M$.

Put $p=r(e)$. The fibre $r^{-1}(p)$ is $\{p\}$ if $p\ne v$ and is $A$ if $p=v$; in
either case it is path-connected, so it contains a path $\gamma$ from $i(p)$ to $e$.
Since the two-sphere and the real projective plane are bihomogeneous ([sphere](../sphere/bihomogeneous.md), [projective plane](../real-projective-plane/bihomogeneous.md)), hence [homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), their product $M$ is [homogeneous](../../theorems/product-homogeneous.md), and a homeomorphism of $M$ carries a vertex of a [finite CW structure](../../theorems/product-cw-complex-locally-compact.md) to $p$, so $p$ is
a vertex of some finite CW structure on $M$, and $(M,\{p\})$ has the homotopy
extension property. Extending the homotopy $t\mapsto\gamma(t)$ of $i$ on $\{p\}$ gives
a homotopy $J_t$ from $J_0=i$ to a map $j=J_1\colon M\to Y$ with $J_t(p)=\gamma(t)$, so
$j(p)=e$. Since $r(\gamma(t))=p$ for all $t$, the maps $r\circ J_t$ form a homotopy
from $r\circ i=\mathrm{id}_M$ to $r\circ j$ relative to $\{p\}$.

Define $\nu(x,y)=r(\mu(j(x),j(y)))$ on $M$. Then $\nu(p,p)=r(\mu(e,e))=r(e)=p$.
Applying $r$ to the homotopy from $\mu(e,\cdot)$ to the identity, evaluated at
$j(x)$, gives a homotopy from $\nu(p,\cdot)$ to $r\circ j$ that fixes $p$, because
$j(p)=e$; following it by the homotopy from $r\circ j$ to $\mathrm{id}_M$ above shows
that $\nu(p,\cdot)$ is homotopic to the identity relative to $\{p\}$. The same
argument applies to $\nu(\cdot,p)$. So $M$ admits an H-space structure. Writing $p=(s_0,q_0)$, the multiplication $(a,b)\mapsto\pi_1(\nu((a,q_0),(b,q_0)))$ on $S^2$, where $\pi_1$ is the first projection, has unit $s_0$, and applying $\pi_1$ to the unit homotopies of $\nu$ restricted to $S^2\times\{q_0\}$ shows that it is an H-space structure. This contradicts the fact that the [two-sphere admits no H-space structure](../sphere/h-space.md). $\blacksquare$
