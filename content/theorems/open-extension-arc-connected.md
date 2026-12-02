---
name: The open extension of a nontrivial arc connected space is arc connected
kind: transfer
operator: open-extension
clauses:
  - [~arg1.arc-connected, result.arc-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.OpenExtension.arcConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.arcConnectedSpace"
---
## Statement

If $X$ is [arc connected](../properties/arc-connected.md) and has at least two
points, then its [open extension](../operators/open-extension.md) is arc connected.

## Proof

Write $p$ for the added point. Arcs between points of $X$ remain arcs under
the continuous inclusion into its extension. For each $x\in X$, choose $y\ne x$
and an injective path $f:[0,1]\to X$ from $y$ to $x$. Define $g(0)=p$ and
$g(t)=f(t)$ for $t>0$. This map is injective. Every open set containing $p$ is
the whole extension. For any other open set $U$, its inverse image under $g$
is $f^{-1}(U)\setminus\{0\}$, which is open in $[0,1]$. Thus $g$ is an
injective path from $p$ to $x$; reversing it joins $x$ to $p$.
Every pair of distinct points is therefore joined by an injective path.
$\blacksquare$
