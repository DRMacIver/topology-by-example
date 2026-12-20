---
name: Finite lower Vietoris hyperspaces preserve weak local compactness
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.weakly-locally-compact, result.weakly-locally-compact]
status: lean
lean: TopologyByExample.FiniteLower.weaklyLocallyCompact
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.weaklyLocallyCompact X _ h'
---
## Statement

If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md),
then so is its [finite lower Vietoris hyperspace](../operators/finite-lower.md).

## Proof

Take a point $A$ in the hyperspace and choose $x\in A$. Let $C$ be a
compact neighbourhood of $x$. Then $H(C)$ is
[compact](finite-lower-locally-compact.md) and contains the open
neighbourhood $H(\operatorname{int} C)$ of $A$. $\blacksquare$
