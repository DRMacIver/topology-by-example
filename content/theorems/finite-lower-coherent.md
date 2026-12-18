---
name: Coherence of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [result.coherent]
status: lean
lean: instance
---
## Statement

Every [finite lower Vietoris hyperspace](../operators/finite-lower.md)
is [coherent](../properties/coherent.md).

## Proof

Write $F=\mathcal F_-(X)$. The union map $j(A,B)=A\cup B$ is continuous since
$$j^{-1}(H(U))=(H(U)\times F)\cup(F\times H(U)).$$
For any two upward closed families $K,L$ we have $j(K\times L)=K\cap L$.
Indeed each union belongs to both families, and $A=A\cup A$ gives
the reverse inclusion. If $K,L$ are compact and saturated then they
are upward closed, since all open sets are. Their intersection is
therefore a continuous image of a compact set. $\blacksquare$
