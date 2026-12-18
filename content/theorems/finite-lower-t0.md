---
name: The finite lower Vietoris hyperspace of a T₁ space is T₀
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t1, result.t0]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

If $X$ is $T_1$, its [finite lower Vietoris hyperspace](../operators/finite-lower.md)
is $T_0$.

## Proof

Given two distinct nonempty finite subsets, label them $A,B$ so that
$A\setminus B$ is nonempty. Since $B$ is finite it is closed in $X$.
Thus $H(X\setminus B)$ is open and contains $A$ but excludes $B$.
$\blacksquare$
