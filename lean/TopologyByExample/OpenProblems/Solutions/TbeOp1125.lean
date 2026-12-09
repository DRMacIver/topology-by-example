/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-1125: Hausdorff Lindelöf P-space paratopological groups are topological groups

Open Problem 4.4.4 of Arhangel'skiĭ and Tkachenko, *Topological Groups and Related Structures*
(2008), asks whether a regular paratopological group that is a Lindelöf `P`-space must be a
topological group. M. Sanchis and M. Tkachenko proved that it is, even for Hausdorff
paratopological groups (*Totally Lindelöf and totally ω-narrow paratopological groups*,
Topology Appl. 155 (2008), Theorem 5.4), as reported in M. Tkachenko's report on solutions to the
book's open problems (Questions Answers Gen. Topology 37 (2019), item 26).

The proof here needs only Hausdorffness. Let `U` be an open neighbourhood of the identity.
For every `x ∉ U`, Hausdorffness gives an open `V_x ∋ 1` with `x V_x ∩ V_x = ∅`, and continuity
of multiplication an open `W_x ∋ 1` with `W_x W_x ⊆ V_x`. The closed set `G ∖ U` is Lindelöf, so
countably many translates `x W_x` cover it, and since `G` is a `P`-space the intersection `W`
of the corresponding `W_x` is an open neighbourhood of `1`. If `w ∈ W` and `w⁻¹ ∉ U`, then
`w⁻¹ = x w'` with `w' ∈ W_x`, so `x (w' w) = 1` while both `w' w` and `1` lie in `V_x`, a
contradiction. Hence `W⁻¹ ⊆ U`: inversion is continuous at the identity, and therefore
everywhere.

The paper of Sanchis and Tkachenko was not obtained; its theorem number is taken from
Tkachenko's report (read). I. Sánchez Romero's doctoral thesis (*Grupos paratopológicos*,
Universidad Autónoma Metropolitana, 2013, Proposition 2.1.8, read) credits the Hausdorff case
to Sanchis and Tkachenko and proves the result under the weaker hypothesis `T₁`, by bounding
the symmetry number of the group. The direct argument above is our own and is not taken
from either source.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1125

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-- In a `P`-space, the intersection of a countable family of open sets is open. -/
theorem isOpen_biInter_of_isPSpace {X ι : Type*} [TopologicalSpace X] (hP : IsPSpace X)
    {r : Set ι} (hr : r.Countable) {f : ι → Set X} (hf : ∀ i ∈ r, IsOpen (f i)) :
    IsOpen (⋂ i ∈ r, f i) := by
  rcases r.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨g, rfl⟩ := hr.exists_eq_range hne
  rw [biInter_range]
  exact hP _ fun n ↦ hf _ (mem_range_self n)

section

variable {G : Type*} [Group G] [TopologicalSpace G] (hG : IsParatopologicalGroup G)
include hG

/-- In a Hausdorff paratopological group, every `x ≠ 1` has an open neighbourhood `V` of `1`
with `x V ∩ V = ∅`. -/
theorem exists_open_disjoint_translate [T2Space G] {x : G} (hx : x ≠ 1) :
    ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ ∀ v ∈ V, x * v ∉ V := by
  obtain ⟨A, B, hA, hB, hxA, h1B, hAB⟩ := t2_separation hx
  refine ⟨B ∩ (x * ·) ⁻¹' A, hB.inter (hA.preimage (continuous_mul_left' hG x)),
    ⟨h1B, by simpa using hxA⟩, fun v hv h ↦ ?_⟩
  exact Set.disjoint_left.1 hAB hv.2 h.1

/-- For every `x ≠ 1` there is an open neighbourhood `W` of `1` such that `x * (a * b) ≠ 1`
whenever `a, b ∈ W`. -/
theorem exists_open_mul_ne_one [T2Space G] {x : G} (hx : x ≠ 1) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ a ∈ W, ∀ b ∈ W, x * (a * b) ≠ 1 := by
  obtain ⟨V, hVo, h1V, hV⟩ := exists_open_disjoint_translate hG hx
  obtain ⟨W, hW, hWV⟩ := exists_mul_subset hG (hVo.mem_nhds h1V)
  refine ⟨interior W, isOpen_interior, mem_interior_iff_mem_nhds.2 hW, fun a ha b hb h ↦ ?_⟩
  exact hV _ (hWV a (interior_subset ha) b (interior_subset hb)) (h ▸ h1V)

/-- **Sanchis–Tkachenko.** In a Hausdorff paratopological group that is a Lindelöf `P`-space,
every neighbourhood of the identity contains the inverses of some neighbourhood of the
identity. -/
theorem exists_inv_subset [T2Space G] [LindelofSpace G] (hP : IsPSpace G) {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ W ∈ 𝓝 (1 : G), ∀ w ∈ W, w⁻¹ ∈ U := by
  wlog hUo : IsOpen U generalizing U
  · obtain ⟨W, hW, hWU⟩ := this (interior_mem_nhds.2 hU) isOpen_interior
    exact ⟨W, hW, fun w hw ↦ interior_subset (hWU w hw)⟩
  have hne : ∀ x : ↥Uᶜ, (x : G) ≠ 1 := fun x h ↦ x.property (h ▸ mem_of_mem_nhds hU)
  choose W hWo h1W hW using fun x : ↥Uᶜ ↦ exists_open_mul_ne_one hG (hne x)
  obtain ⟨r, hr, hcover⟩ := hUo.isClosed_compl.isLindelof.elim_countable_subcover
    (fun x : ↥Uᶜ ↦ ((x : G)⁻¹ * ·) ⁻¹' W x)
    (fun x ↦ (hWo x).preimage (continuous_mul_left' hG _))
    (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, by simpa using h1W ⟨y, hy⟩⟩)
  refine ⟨⋂ x ∈ r, W x, (isOpen_biInter_of_isPSpace hP hr fun x _ ↦ hWo x).mem_nhds
    (mem_iInter₂.2 fun x _ ↦ h1W x), fun w hw ↦ ?_⟩
  by_contra hwU
  obtain ⟨x, hxr, hx⟩ := mem_iUnion₂.1 (hcover hwU)
  apply hW x _ hx w (mem_iInter₂.1 hw x hxr)
  simp [mul_assoc]

/-- **Sanchis–Tkachenko.** A Hausdorff paratopological group that is a Lindelöf `P`-space is a
topological group. -/
theorem isTopologicalGroup [T2Space G] [LindelofSpace G] (hP : IsPSpace G) :
    IsTopologicalGroup G := by
  have : ContinuousMul G := ⟨hG⟩
  have hleft : ∀ x₀ : G, 𝓝 x₀ = map (fun x ↦ x₀ * x) (𝓝 1) := fun x₀ ↦ by
    simpa using ((Homeomorph.mulLeft x₀).map_nhds_eq 1).symm
  have hright : ∀ x₀ : G, 𝓝 x₀ = map (fun x ↦ x * x₀) (𝓝 1) := fun x₀ ↦ by
    simpa using ((Homeomorph.mulRight x₀).map_nhds_eq 1).symm
  refine IsTopologicalGroup.of_nhds_one' ?_ ?_ hleft hright
  · rw [← nhds_prod_eq]
    change Tendsto (fun p : G × G ↦ p.1 * p.2) _ _
    simpa using hG.tendsto ((1 : G), (1 : G))
  · intro U hU
    obtain ⟨W, hW, hWU⟩ := exists_inv_subset hG hP hU
    exact mem_map.2 (mem_of_superset hW fun w hw ↦ hWU w hw)

end

/-- **TBE-OP-1125** holds: a regular `T₁` paratopological group that is a Lindelöf `P`-space
is a topological group. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup := by
  intro G _ _ hG _ _ _ hP
  exact isTopologicalGroup hG hP

end TopologyByExample.OpenProblems.Solutions.TbeOp1125
