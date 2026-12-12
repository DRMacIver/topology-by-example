---
value: true
status: lean
lean: TopologyByExample.PointedExtension.irrational_homogeneous
---
Fix $x\in\mathbb R$. By [countable dense homogeneity of the Euclidean line](../real-line/countable-dense-homogeneous.md),
a Euclidean homeomorphism carries $\mathbb Q\cup\{x\}$ onto $\mathbb Q$.
Translating by the negative of the image of $x$ gives a homeomorphism $h$
with $h(x)=0$ and with $h(t)$ rational exactly when $t$ is rational for $t\ne x$.

This is a homeomorphism in the pointed topology too. At a centre other than
$x$, take a Euclidean neighbourhood missing $x$. There $h$ preserves both
rationality and irrationality. At $x$ itself the basic neighbourhoods include
the centre regardless of its rationality. Thus at every point $h$ takes a
neighbourhood base onto a neighbourhood base at its image. Since every $x$
can be moved to $0$, any point can be moved to any other. $\blacksquare$
