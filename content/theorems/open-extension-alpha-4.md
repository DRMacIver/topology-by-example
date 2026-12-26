---
name: 'Open extensions preserve $\alpha_4$'
kind: transfer
operator: open-extension
rule: all-implies
property: alpha-4
status: lean
lean: TopologyByExample.Alpha.openExtension_iff
lean_proof: 'TopologyByExample.Alpha.openExtension_iff.mpr h1'
---
## Statement

If $X$ has [property $\alpha_4$](../properties/alpha-4.md), then so
does its [open extension](../operators/open-extension.md).

## Proof

Let $S_n$ be countably infinite sets converging to $x$ in the extension.
At the new point every set converges, so the countably infinite union
$\bigcup_n S_n$ suffices.

If $x\in X$, each $S_n\cap X$ is countably infinite and converges to
$x$ in $X$ since $X$ is [open in the extension](open-extension-open-subspace.md).
Apply $\alpha_4$ in $X$ to obtain a countably infinite set in the union
of the traces, converging to $x$ and meeting infinitely many traces.
It converges to $x$ in the extension and meets $S_n$ for infinitely
many $n$. $\blacksquare$
