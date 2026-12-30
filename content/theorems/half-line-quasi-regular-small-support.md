---
name: 'Quasi-regular spaces with half-line charts have homeomorphisms supported in an interval'
kind: general
concerns:
  properties: [locally-half-line, quasi-regular]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.motions
---
## Statement

Let $X$ be a nonempty [quasi-regular](../properties/quasi-regular.md) space
that is [locally a Euclidean half-line](../properties/locally-half-line.md).
There are a homeomorphism $f$ from $\mathbb R$ onto an open subspace of $X$
and reals $a<b$ with the following property. Whenever $a\le c<d\le b$, the
set $f([c,d])$ is closed in $X$, and for every increasing bijection
$e:\mathbb R\to\mathbb R$ fixing $c$ and $d$ there is a homeomorphism
$g:X\to X$ with $g(f(t))=f(e(t))$ for $t\in[c,d]$ that fixes every point
outside $f([c,d])$.

## Proof

The image of a chart around a point of $X$ is a nonempty relatively open
subset of $[0,\infty)$, so it contains a nonempty open interval of positive
reals. This gives $f$ with open image $U$. By quasi-regularity choose a
nonempty open $V$ with $\overline V\subseteq U$, and then $a<b$ with
$f([a,b])\subseteq V$.

Let $a\le c<d\le b$. The compact set $f([c,d])$ is closed in the Hausdorff
subspace $U$, and its closure in $X$ lies in $\overline V\subseteq U$.
So it is closed in $X$.

Define $g$ by $g(f(t))=f(e(t))$ on $f([c,d])$ and by the identity on
$X\setminus f((c,d))$. Both sets are closed and the definitions agree at
$f(c)$ and $f(d)$, so $g$ is continuous. The same construction with
$e^{-1}$ gives a continuous inverse. $\blacksquare$
