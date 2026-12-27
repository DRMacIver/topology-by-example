---
name: 'Connected neighbourhoods at a point fixed during a deformation'
kind: general
concerns: {properties: [locally-connected]}
status: lean
lean: TopologyByExample.HasConnectedBasisAt.of_deformation
---
## Statement

Let $f:X\to Y$ and $g:Y\to X$ be continuous. Suppose $H:T\times X\to X$
is continuous, $T$ is compact and connected, and two slices of $H$
are $g\circ f$ and the identity. Fix $x\in X$ with $H(t,x)=x$ for all $t$.
If $f(x)$ has a basis of connected neighbourhoods in $Y$, then $x$
has one in $X$.

## Proof

Neighbourhoods need not be open. Given an open neighbourhood $U$ of $x$, compactness of $T$ gives an
open neighbourhood $V$ of $x$ with $H(T\times V)\subseteq U$.
Choose a connected neighbourhood $C$ of $f(x)$ inside $g^{-1}(U)$.
Start with $g(C)$ and adjoin the track $H(T\times\{v\})$ for every
$v\in V\cap f^{-1}(C)$. Each track is connected and meets $g(C)$
at $g(f(v))$. The union is connected, lies in $U$ and contains the
neighbourhood $V\cap f^{-1}(C)$ of $x$. $\blacksquare$
