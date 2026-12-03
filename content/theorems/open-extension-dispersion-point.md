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

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has a [dispersion point](../properties/has-dispersion-point.md) if and only if $X$ is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Write $p$ for the added point of $X^{\triangledown}$.

*If $X$ is totally disconnected.* The open extension $X^{\triangledown}$ is [path connected](open-extension-path-connected.md) and hence [connected](path-connected-implies-connected.md). Removing $p$ leaves a subspace homeomorphic to $X$, which is totally disconnected, so $p$ is a dispersion point of $X^{\triangledown}$.

*If $X^{\triangledown}$ has a dispersion point.* Let $w \in X^{\triangledown}$ be a dispersion point. If $w = p$, then $X^{\triangledown} \setminus \{p\}$ is homeomorphic to $X$ and is totally disconnected, so $X$ is totally disconnected. If $w \ne p$, then $w \in X$, and the subspace $X^{\triangledown} \setminus \{w\}$ is totally disconnected and hence [T₁](totally-disconnected-implies-t1.md). Because the only open neighbourhood of $p$ in $X^{\triangledown}$ is the whole space $X^{\triangledown}$, the only open neighbourhood of $p$ in $X^{\triangledown} \setminus \{w\}$ is $X^{\triangledown} \setminus \{w\}$ itself. If there were any point $x \in X$ with $x \ne w$, then every open neighbourhood of $p$ in $X^{\triangledown} \setminus \{w\}$ would contain $x$, contradicting that $X^{\triangledown} \setminus \{w\}$ is T₁. Hence $X = \{w\}$ is a one-point space, which is totally disconnected. $\blacksquare$
