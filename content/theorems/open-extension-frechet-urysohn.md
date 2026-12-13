---
name: The Fréchet–Urysohn property and open extensions
kind: transfer
operator: open-extension
rule: all-implies
property: frechet-urysohn
status: lean
lean: TopologyByExample.OpenExtension.frechet
---
## Statement

If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then the [open extension](../operators/open-extension.md) $X^{\triangledown}$ is Fréchet–Urysohn.

## Proof

For an old point $x$ in the closure of $A$, openness of $X$ gives $x\in\overline{A\cap X}$ in $X$. Choose a sequence in $A\cap X$ converging to $x$ in $X$. It also converges to $x$ in the extension. If the new point lies in the closure of $A$, the set $A$ is nonempty, and any constant sequence in $A$ converges to that point. $\blacksquare$
