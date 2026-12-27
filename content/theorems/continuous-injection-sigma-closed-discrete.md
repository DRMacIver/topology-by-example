---
name: "Continuous injections into σ-closed-discrete spaces"
kind: general
concerns: {properties: [sigma-closed-discrete]}
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.of_injective
---
## Statement

Let $f:X\to Y$ be a continuous injection. If $Y$ is
[σ-closed-discrete](../properties/sigma-closed-discrete.md), then $X$ is σ-closed-discrete.
In particular, this property passes to every subspace.

## Proof

Pull the countable cover of $Y$ back along $f$. For any discrete member
$D$ and any $x\in f^{-1}(D)$, take an open set meeting $D$ only in $f(x)$.
Its inverse image is open and meets $f^{-1}(D)$ only in $x$ by injectivity.
Closedness of each inverse image follows from continuity. $\blacksquare$
