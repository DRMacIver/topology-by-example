---
value: false
status: lean
lean: TopologyByExample.Wild.WRP2.hspace
---
Write $M$ for the [real projective plane](../real-projective-plane/index.md), $A$ for the attached [oscillating mapping cylinder](../oscillating-cylinder/index.md), which is [contractible](../oscillating-cylinder/contractible.md), $v$ for the point where they meet, and $Y$
for the whole space. Let $i\colon M\to Y$ be the inclusion and $r\colon Y\to M$ the
retraction that is the identity on $M$ and collapses $A$ to $v$. Suppose that $Y$
admits an [H-space structure](../../properties/h-space.md): a multiplication $\mu$ and a
point $e$ with $\mu(e,e)=e$, such that $y\mapsto\mu(e,y)$ and $y\mapsto\mu(y,e)$ are
homotopic to the identity relative to $\{e\}$. We construct such a structure on $M$.

Put $p=r(e)$. The fibre $r^{-1}(p)$ is $\{p\}$ if $p\ne v$ and is $A$ if $p=v$; in
either case it is path-connected, so it contains a path $\gamma$ from $i(p)$ to $e$.
Since $M$ is [bihomogeneous](../real-projective-plane/bihomogeneous.md), hence [homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), a homeomorphism of $M$ carries a vertex of a [finite CW structure](../real-projective-plane/cw-complex.md) to $p$, so $p$ is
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
argument applies to $\nu(\cdot,p)$. So $M$ admits an H-space structure. This contradicts the fact that the [real projective plane admits no H-space structure](../real-projective-plane/h-space.md). $\blacksquare$
