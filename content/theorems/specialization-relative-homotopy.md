---
name: A relative homotopy from specialisation
kind: general
concerns:
  properties: [contractible, t0]
status: lean
lean: TopologyByExample.SpecializationContractions.homotopicRel_of_specializes
---
## Statement

Let $f,g:X\to Y$ be continuous maps that agree on $A\subseteq X$.
If every open neighbourhood of $g(x)$ contains $f(x)$ for every
$x\in X$, then $f$ and $g$ are homotopic relative to $A$.

## Proof

Put $H(x,t)=f(x)$ for $t<1$ and $H(x,1)=g(x)$. For an open set $U$
of $Y$ its inverse image under $H$ is
$$
(f^{-1}(U)\times[0,1))\cup(g^{-1}(U)\times[0,1]).
$$
Indeed $g^{-1}(U)\subseteq f^{-1}(U)$. This union is open and
every point of $A$ has constant track. $\blacksquare$
