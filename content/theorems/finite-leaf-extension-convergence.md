---
name: Sequences in the private sequence extension of a T₁ space
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.t1, ~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~arg1.t1, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.t1, ~result.sequential, arg1.sequential]
  - [~arg1.t1, ~arg1.sequential, result.sequential]
status: lean
lean: TopologyByExample.FiniteLeafExtension.frechet_iff
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteLeafExtension.frechet_iff.mp,
  fun h ↦ by let := h; exact TopologyByExample.FiniteLeafExtension.frechet_iff.mpr,
  fun h ↦ by let := h; exact TopologyByExample.FiniteLeafExtension.sequential_iff.mp,
  fun h ↦ by let := h; exact TopologyByExample.FiniteLeafExtension.sequential_iff.mpr⟩
---
## Statement

For $T_1$ spaces $X$, the [private sequence extension](../operators/finite-leaf-extension.md)
preserves and reflects sequentiality and the Fréchet–Urysohn property.

## Proof

Let $A$ be a subset of the extension. Suppose $x\in X$ lies in
$\overline A$ but no sequence from $A$ converges to $x$. Then $x\notin A$
and only finitely many $d(x,n)$ belong to $A$. Deleting those points
from each expanded neighbourhood of $x$ shows that $x\in\overline B$
in $X$, where $B=\pi(A)\setminus\{x\}$.

Whenever a sequence in $\pi(A)$ converges to $y$ without taking the
value $y$, arbitrary lifts of its terms to $A$ converge to $y$ in the
extension. Indeed the sequence eventually avoids any finite set of
points distinct from $y$ by the $T_1$ property. Thus the lifts eventually
avoid every finite set of exceptions.

If $X$ is Fréchet–Urysohn, a sequence in $B$ converging to $x$ now gives
a contradiction. At an added point of $\overline A$ the constant
sequence suffices.

Suppose instead that $X$ is sequential and $A$ is sequentially closed.
If a sequence in $B$ converges to $y\notin B$, its lifts converge to
$y$, giving $y\in A$. Then $y\in\pi(A)$ and $y\ne x$, a contradiction.
Thus $B$ is sequentially closed and hence closed, contradicting
$x\in\overline B$. This proves that $A$ is closed.

Both properties pass to the closed subspace $X$. $\blacksquare$
