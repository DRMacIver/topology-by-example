---
name: The Fréchet–Urysohn property and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.frechet_reflect"
status: lean
lean: TopologyByExample.ClosedExtension.frechet_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is Fréchet–Urysohn.

## Proof

Let $A\subseteq X$ and $x\in\overline A$ in $X$. Then $x$ lies in the closure of $A$ in the extension as well. A sequence in $A$ converging to $x$ in the extension converges to $x$ in the subspace. $\blacksquare$
