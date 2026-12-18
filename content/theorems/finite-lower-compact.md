---
name: Compactness of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.compact, result.compact]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

If $X$ is compact, so is its
[finite lower Vietoris hyperspace](../operators/finite-lower.md).

## Proof

The singleton map $x\mapsto\{x\}$ is continuous since the preimage
of $H(U)$ is $U$. From an open cover take finitely many members covering
the compact image of this map. Every nonempty finite set contains a
singleton, and open families are upward closed under inclusion, so these
same members cover the hyperspace. $\blacksquare$
