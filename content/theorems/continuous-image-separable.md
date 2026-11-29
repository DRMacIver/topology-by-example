---
name: Continuous images of separable spaces are separable
kind: general
status: lean
lean: DenseRange.separableSpace
concerns:
  properties: [separable]
---
## Statement

If $X$ is separable and $f : X \to Y$ is continuous with dense image, then $Y$
is separable.

## Proof

Let $D \subseteq X$ be countable and dense. Then $f(D)$ is countable, and its
closure contains $f(\overline{D}) = f(X)$ by continuity, hence contains
$\overline{f(X)} = Y$. $\blacksquare$
