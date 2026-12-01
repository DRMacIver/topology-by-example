---
name: The open extension has a dispersion point iff the space is totally disconnected
kind: transfer
operator: open-extension
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.has-dispersion-point, arg1.totally-disconnected]
status: lean
lean: TopologyByExample.OpenExtension.hasDispersionPoint_iff
lean_proof: "⟨TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr, TopologyByExample.OpenExtension.hasDispersionPoint_iff.mp⟩"
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has a
[dispersion point](../properties/has-dispersion-point.md) if and only if
$X$ is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Write $p$ for the added point. The extension is
[path connected](open-extension-path-connected.md). Removing $p$ leaves a copy of $X$,
so $p$ is a dispersion point whenever $X$ is totally disconnected.

Conversely, suppose $w$ is a dispersion point. If $w=p$, its complement is
the required copy of $X$. If $w\ne p$, its complement is totally disconnected
and hence $T_1$. For each ordinary point $x$, every neighbourhood of $p$ contains $x$.
When $x\ne w$, this also holds in the complement of $w$, contrary to the
$T_1$ property there. Thus $w$ is the only ordinary point, and $X$ is a
singleton. $\blacksquare$
