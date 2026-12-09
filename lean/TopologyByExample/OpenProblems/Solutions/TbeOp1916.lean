/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-1916: first-countable `ω`-narrow paratopological groups are separable

We prove `ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowHausdorffParaSeparable`
(Open Problem 3.4.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
Hausdorff case): every first-countable `ω`-narrow Hausdorff paratopological group is separable.
The answer was known: M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 17,
records it as a consequence of A. Ravsky's inequality `d(G) ≤ In(G) · πχ(G)` for paratopological
groups (Mat. Stud. 17 (2002)), extended by P. Y. Li, L. Mou and S. Wang (Topology Appl. 159
(2012), Theorem 4.2) to semitopological groups; F. Lin and C. Liu, *On paratopological groups*
(arXiv:1302.4190), Theorem 3.5, quote the separability statement directly.

The hypothesis used is one-sided: every neighbourhood `U` of `1` satisfies `C U = G` for some
countable `C`. No separation axiom is needed (`separableSpace_of_isLeftOmegaNarrow`), so the same
lemma also gives the regular case `TbeOp1493` and, since separable spaces are ccc, Open Problem
3.4.2 (`TbeOp1917`).

## Proof

Let `(Bₙ)` be a countable neighbourhood base at `1` and `Cₙ` countable with `Cₙ Bₙ = G`. Then
`D = (⋃ₙ Cₙ)⁻¹` is dense: given `x` and a neighbourhood of `x`, it contains `Bₙ x` for some `n`,
because right translation by `x` is continuous; writing `x⁻¹ = c v` with `c ∈ Cₙ`, `v ∈ Bₙ` gives
`c⁻¹ = v x ∈ Bₙ x`. Inversion is not assumed continuous anywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1916

open Set Filter Topology TopologicalSpace
open scoped Pointwise
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A first-countable left `ω`-narrow group with jointly continuous multiplication is separable:
the inverses of the countably many translating points are dense. -/
theorem separableSpace_of_isLeftOmegaNarrow (G : Type*) [Group G] [TopologicalSpace G]
    [FirstCountableTopology G] (hpara : IsParatopologicalGroup G) (hn : IsLeftOmegaNarrow G) :
    SeparableSpace G := by
  obtain ⟨B, hB⟩ := (𝓝 (1 : G)).exists_antitone_basis
  choose C hCc hCcov using fun n ↦
    hn (interior (B n)) isOpen_interior (mem_interior_iff_mem_nhds.2 (hB.mem n))
  refine ⟨⟨(⋃ n, C n)⁻¹, (countable_iUnion hCc).preimage inv_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  have hcont : Continuous fun v : G ↦ v * x :=
    hpara.comp (continuous_id.prodMk continuous_const)
  have hW : {v : G | v * x ∈ U} ∈ 𝓝 (1 : G) :=
    (hU.preimage hcont).mem_nhds (by simpa using hx)
  obtain ⟨n, -, hn'⟩ := hB.toHasBasis.mem_iff.1 hW
  have hxi : x⁻¹ ∈ ⋃ g ∈ C n, (fun y ↦ g * y) '' interior (B n) := by
    rw [hCcov n]; trivial
  simp only [mem_iUnion, mem_image] at hxi
  obtain ⟨a, ha, v, hv, hav⟩ := hxi
  have ha' : a⁻¹ = v * x := by
    rw [← inv_inv x, ← hav]; group
  refine ⟨a⁻¹, ha' ▸ hn' (interior_subset hv), ?_⟩
  simp only [Set.mem_inv, inv_inv, mem_iUnion]
  exact ⟨n, ha⟩

/-- **TBE-OP-1916**: every first-countable `ω`-narrow Hausdorff paratopological group is
separable. -/
theorem proved : At341FirstCountableOmegaNarrowHausdorffParaSeparable :=
  fun G _ _ hp _ _ hn ↦ separableSpace_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1916
