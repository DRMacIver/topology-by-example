---
name: Separation in finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t1, result.t-d]
  - [~result.t0, arg1.t1]
status: lean
lean: TopologyByExample.FiniteLower.t1Space_of_t0Space
lean_proof: '⟨fun h ↦ by let := h; infer_instance, fun h ↦ @TopologyByExample.FiniteLower.t1Space_of_t0Space X _ h⟩'
---
## Statement

If $X$ is $T_1$ then its [finite lower Vietoris hyperspace](../operators/finite-lower.md)
is [$T_D$](../properties/t-d.md). If the hyperspace is $T_0$ then $X$ is $T_1$.

## Proof

*If $X$ is $T_1$.* For each finite nonempty $A$ the sets contained in
$A$ form a closed family, the complement of $H(X\setminus A)$.
Intersecting it with the open family
$$
 \bigcap_{x\in A} H\bigl(X\setminus(A\setminus\{x\})\bigr)
$$
leaves exactly $A$. This proves $T_D$. It also shows that the
[specialisation order](../glossary/specialisation-preorder.md)
is inclusion. Every open family is upward closed, and $H(X\setminus A)$
contains every set that is not a subset of $A$.

*If the hyperspace is $T_0$.* Suppose $y\in\overline{\{x\}}$.
Every open set meeting $\{x,y\}$ contains $x$. The two points
$\{x,y\}$ and $\{x\}$ therefore belong to the same subbasic opens,
so they are equal. Thus $y=x$, proving $T_1$. $\blacksquare$
