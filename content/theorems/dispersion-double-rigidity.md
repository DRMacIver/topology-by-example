---
name: Rigidity of a double away from a dispersion point
kind: transfer
operator: dispersion-double
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.rigid, arg1.subsingleton, result.rigid]
  - [~arg1.t1, ~arg1.has-dispersion-point, ~result.rigid, arg1.subsingleton, arg1.rigid]
status: lean
lean: TopologyByExample.DispersionDouble.rigid
lean_proof: >-
  ⟨fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.rigid hn),
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ Classical.byContradiction (fun hr ↦ TopologyByExample.DispersionDouble.not_rigid hn hr h0))⟩
---
## Statement

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
The [double](../operators/dispersion-double.md) is
[rigid](../properties/rigid.md) if and only if $X$ is.

## Proof

If $X$ is not rigid, the same point is used in each copy, so the
interchange of the two copies is a nonidentity homeomorphism.

Suppose $X$ is rigid. Write $L,R$ for the copies and $g$ for their
common point. The two punctured copies are the two nondegenerate
[components of the complement of $g$](dispersion-double-connectedness.md).
Let a homeomorphism send $g$ to $t\in L\setminus\{g\}$. Since $R$
remains connected and meets $L\setminus\{t\}$, the latter must be
disconnected. Thus $t$ must be the dispersion point of $L$.
But one of the two nondegenerate components left after deleting $t$
misses $R$ and so lies in the totally disconnected $L\setminus\{t\}$.
The same argument applies to $R$, so every homeomorphism fixes $g$.

The two components can therefore only be preserved or interchanged.
An interchange would induce a self-homeomorphism of $X$ sending
$a$ to $b$, impossible since these are distinct. Thus both copies
are preserved, and rigidity fixes them pointwise.
