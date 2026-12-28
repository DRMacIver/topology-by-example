---
name: Strong Fréchet selection in duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~arg1.t1, ~result.strongly-frechet-urysohn, arg1.strongly-frechet-urysohn]
  - [~arg1.t1, ~arg1.strongly-frechet-urysohn, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.UncountableDuplicate.strong_iff
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.UncountableDuplicate.strong_iff.mp,
  fun _ ↦ TopologyByExample.UncountableDuplicate.strong_iff.mpr⟩
---
## Statement

For a [T₁](../properties/t1.md) space $X$, the
[duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The property passes to the subspace $i(X)$. Conversely, assume $X$
is strongly Fréchet–Urysohn. At a leaf the constant sequence suffices.
Consider an original point $i(x)$.

For a subset $A$ of the duplicate, form $P_x(A)$ from $\pi(A)$ by
retaining $x$ only when $i(x)\in A$ or $A$ contains infinitely many
leaves over $x$. If $i(x)\in\overline A$ then $x\in\overline{P_x(A)}$.
Indeed, when $x$ is removed, delete the finitely many leaves of $A$
over $x$ from the inverse image of any neighbourhood of $x$. The
result is still a neighbourhood of $i(x)$ and must meet $A$.

Given decreasing sets $A_n$ whose closures contain $i(x)$, the sets
$P_x(A_n)$ are decreasing. Choose $v_n\in P_x(A_n)$ tending to $x$.
Lift $v_n$ to $u_n\in A_n$ in succession. When $v_n=x$, take $i(x)$
if available, and otherwise take a leaf over $x$ not chosen earlier.
This is possible by the definition of $P_x$.

Each leaf over $x$ occurs at most once. Each leaf over $y\ne x$ is
eventually avoided since $X$ is T₁ and $v_n\to x$. Thus $u_n$ eventually
avoids each finite set of leaves and $\pi(u_n)\to x$, which gives
$u_n\to i(x)$. $\blacksquare$
