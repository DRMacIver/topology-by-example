---
name: Homotopy by pointwise specialisation
kind: general
concerns:
  properties: [contractible, lc]
status: lean
lean: TopologyByExample.SpecializationContractions.homotopic_of_specializes
---
## Statement

Let $f,g:X\to Y$ be continuous maps with $g(x)\le f(x)$ in the
[specialisation preorder](../glossary/specialisation-preorder.md)
of $Y$ for every $x\in X$. Then $f$ and $g$ are
[homotopic](../glossary/homotopy-and-retract.md).

## Proof

Set $H(x,t)=f(x)$ for $0\le t<1$ and $H(x,1)=g(x)$. For any open
$U\subseteq Y$ we have $g^{-1}(U)\subseteq f^{-1}(U)$, so
$$
H^{-1}(U)=\bigl(f^{-1}(U)\times[0,1)\bigr)
\cup\bigl(g^{-1}(U)\times[0,1]\bigr).
$$
Both sets are open in $X\times[0,1]$. Thus $H$ is the required
homotopy. $\blacksquare$
