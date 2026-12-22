---
name: The double lower Vietoris extension of a T₁ space is T₀
kind: transfer
operator: double-lower
clauses:
  - [~arg1.t1, result.t0]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

If $X$ is $T_1$, then its [double lower Vietoris extension](../operators/double-lower.md)
is $T_0$.

## Proof

Each sheet is $T_0$ by the corresponding results for the
[finite lower hyperspace](finite-lower-t0.md) and the
[private extension](private-extension-basis.md).
The base is $T_1$. Points in different copies are distinguished
by one of the two open sheets. $\blacksquare$
