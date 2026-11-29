---
name: Weak local compactness passes to open continuous images
kind: general
status: lean
lean: IsOpenQuotientMap.weaklyLocallyCompactSpace
concerns:
  properties: [weakly-locally-compact]
---
## Statement

If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md) and
$f : X \to Y$ is a continuous open surjection, then $Y$ is weakly locally
compact.

## Proof

Let $y \in Y$ and choose $x$ with $f(x) = y$, a compact set $K$ and an open set
$U$ with $x \in U \subseteq K$. Then $f(K)$ is compact, since
[continuous images of compact sets are compact](continuous-image-compact.md),
and $f(U)$ is open, since $f$ is open, with $y \in f(U) \subseteq f(K)$.
$\blacksquare$
