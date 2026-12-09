---
name: Contractible spaces are aspherical
kind: implication
hypotheses:
- contractible
conclusion: aspherical
status: lean
lean: TopologyByExample.CWComplexes.contractible_aspherical
---
## Statement

Every [contractible](../properties/contractible.md) space is [aspherical](../properties/aspherical.md).

## Proof

Given a contraction $H \colon I \times X \to X$ to a basepoint $x$, any continuous map $(I^n, \partial I^n) \to (X, x)$ ($n \ge 2$) is homotopic relative to $\partial I^n$ to a fixed map depending only on $H$ and the distance to $\partial I^n$, so $\pi_n(X, x)$ is trivial. $\blacksquare$
