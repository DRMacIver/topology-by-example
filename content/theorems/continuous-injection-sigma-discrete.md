---
name: "Continuous injections into σ-discrete spaces"
kind: general
concerns: {properties: [sigma-discrete]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.of_injective
---
## Statement

Let $f:X\to Y$ be a continuous injection. If $Y$ is
[σ-discrete](../properties/sigma-discrete.md), then $X$ is σ-discrete.
In particular, this property passes to every subspace.

## Proof

Pull the countable cover of $Y$ back along $f$. For any discrete member
$D$ and any $x\in f^{-1}(D)$, take an open set meeting $D$ only in $f(x)$.
Its inverse image is open and meets $f^{-1}(D)$ only in $x$ by injectivity. $\blacksquare$
