---
name: Finite support extensions of P-spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.p-space, result.p-space]
status: lean
lean: instance
lean_proof: "fun _ ↦ inferInstance"
---
## Statement

If $X$ is a [P-space](../properties/p-space.md), so is its [finite support
extension](../operators/finite-support-extension.md) $F(X)$.

## Proof

Let $U$ be the intersection of countably many open sets $U_n$ of $F(X)$. Its trace on $X$ is the
intersection of the open traces of the $U_n$, so it is open in the P-space $X$. If $v_A\in U$, then
every $U_n$ contains all points with support contained in $A$, and so does $U$. Hence $U$ is open.
$\blacksquare$
