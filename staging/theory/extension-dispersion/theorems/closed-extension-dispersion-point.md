---
name: The closed extension has a dispersion point iff the space is totally disconnected
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.has-dispersion-point, arg1.totally-disconnected]
status: lean
lean: TopologyByExample.ClosedExtension.hasDispersionPoint_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr, TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mp⟩"
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has a
[dispersion point](../properties/has-dispersion-point.md) if and only if
$X$ is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Write $p$ for the added point. The extension is
[path connected](closed-extension-path-connected.md). Removing $p$ leaves a copy of $X$,
so $p$ is a dispersion point whenever $X$ is totally disconnected.

Conversely, suppose $w$ is a dispersion point. If $w=p$, its complement is
the required copy of $X$. If $w\ne p$, its complement is totally disconnected
and hence $T_1$. For each ordinary point $x$, every neighbourhood of $x$ contains $p$.
When $x\ne w$, this also holds in the complement of $w$, contrary to the
$T_1$ property there. Thus $w$ is the only ordinary point, and $X$ is a
singleton. $\blacksquare$
