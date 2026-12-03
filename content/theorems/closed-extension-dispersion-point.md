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

The [closed extension](../operators/closed-extension.md) $X^+$ has a [dispersion point](../properties/has-dispersion-point.md) if and only if $X$ is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is totally disconnected.* The space $X^+$ is [path connected](closed-extension-path-connected.md) and therefore connected. Removing $p$ leaves a subspace homeomorphic to $X$, which is totally disconnected, so $p$ is a dispersion point of $X^+$.

*If $X^+$ has a dispersion point.* Let $w \in X^+$ be a dispersion point. If $w = p$, then $X \cong X^+ \setminus \{p\}$ is totally disconnected. Suppose instead that $w \ne p$, so $w \in X$. Because $X^+ \setminus \{w\}$ is totally disconnected, it is [T₁](totally-disconnected-implies-t1.md). However, every open neighbourhood in $X^+$ of any point $x \in X$ contains $p$; if there were a point $x \in X \setminus \{w\}$, then every neighbourhood of $x$ in $X^+ \setminus \{w\}$ would contain $p$, contradicting the T₁ property of $X^+ \setminus \{w\}$. Thus $X = \{w\}$ is a one-point space, and is therefore totally disconnected. $\blacksquare$
