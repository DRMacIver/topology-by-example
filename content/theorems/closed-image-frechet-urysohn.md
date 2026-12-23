---
name: Closed continuous images of Fréchet–Urysohn spaces
kind: general
status: lean
lean: TopologyByExample.TailCleanup2MainClosures.frechetUrysohnSpace_of_isClosedMap_surjective
concerns:
  properties: [frechet-urysohn]
---
## Statement

Let $f:X\to Y$ be a closed continuous surjection. If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is $Y$.

## Proof

Let $A\subseteq Y$ and $y\in\overline A$. The set $f(\overline{f^{-1}(A)})$ is closed, because $f$ is closed, and it contains $A$, because $f$ is surjective. So it contains $y$, and there is $x\in\overline{f^{-1}(A)}$ with $f(x)=y$. As $X$ is Fréchet–Urysohn, some sequence $(x_n)$ in $f^{-1}(A)$ converges to $x$. Then $(f(x_n))$ is a sequence in $A$ that converges to $y$. $\blacksquare$
