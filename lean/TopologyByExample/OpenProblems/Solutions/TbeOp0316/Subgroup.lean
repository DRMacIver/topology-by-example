/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Bounding

/-!
# Excluding nontrivial continua from a closed subgroup

Choose a closed subgroup containing a countable intersection of identity neighborhoods,
using two bounds on the size of continua through the identity. All compact connected
subsets of the subgroup through the identity together generate a relatively compact
connected subgroup. A nonconstant path in its closure would violate the second bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

omit [T2Space G] in
private theorem small_subgroup (V : ℕ → Set G) (hV : ∀ n, V n ∈ 𝓝 (1 : G)) :
    ∃ (N : Subgroup G) (W : ℕ → Set G), IsClosed (N : Set G) ∧
      (∀ n, IsOpen (W n) ∧ (1 : G) ∈ W n) ∧ (⋂ i, W i) ⊆ (N : Set G) ∧
      (N : Set G) ⊆ ⋂ n, V n := by
  let Y := {U : Set G // U ∈ 𝓝 (1 : G) ∧ IsClosed U}
  obtain ⟨Z, hZ, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hV 0)
  have step (i : ℕ) (U : Y) : ∃ B : Y, B.val ⊆ V (i + 1) ∧
      ∀ x ∈ B.val, ∀ y ∈ B.val, x * y⁻¹ ∈ U.val := by
    have h : {p : G × G | p.1 * p.2⁻¹ ∈ U.val} ∈ 𝓝 ((1 : G), (1 : G)) :=
      (continuous_fst.mul continuous_snd.inv).continuousAt (by simpa using U.prop.1)
    obtain ⟨S, hS, T, hT, hST⟩ := mem_nhds_prod_iff.mp h
    obtain ⟨B, hb, hbc, hbs⟩ :=
      exists_mem_nhds_isClosed_subset (inter_mem (hV (i + 1)) (inter_mem hS hT))
    exact ⟨⟨B, hb, hbc⟩, fun _ hx ↦ (hbs hx).1, fun x hx y hy ↦
      hST (show (x, y) ∈ S ×ˢ T from ⟨(hbs hx).2.1, (hbs hy).2.2⟩)⟩
  let L : ℕ → Y := Nat.rec ⟨Z, hZ, hc⟩ fun i U ↦ (step i U).choose
  let P := ⋂ i, (L i).val
  have he : (1 : G) ∈ P := mem_iInter.mpr fun i ↦ mem_of_mem_nhds (L i).prop.1
  have hd : ∀ x ∈ P, ∀ y ∈ P, x * y⁻¹ ∈ P := by
    intro x hx y hy
    exact mem_iInter.mpr fun i ↦ (step i (L i)).choose_spec.2 x
      (mem_iInter.mp hx (i + 1)) y (mem_iInter.mp hy (i + 1))
  refine ⟨Subgroup.ofDiv P ⟨1, he⟩ hd, fun i ↦ interior (L i).val,
    isClosed_iInter fun i ↦ (L i).prop.2,
    fun i ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (L i).prop.1⟩,
    iInter_mono fun _ ↦ interior_subset, ?_⟩
  refine iInter_mono fun i ↦ ?_
  cases i with
  | zero => exact hs
  | succ j => exact (step j (L j)).choose_spec.1

private def continuumPart (N : Subgroup G) : Set G :=
  {x | ∃ C : Set G, IsCompact C ∧ IsConnected C ∧ 1 ∈ C ∧ C ⊆ (N : Set G) ∧ x ∈ C}

omit [T2Space G] in
private theorem part_subgroup (N : Subgroup G) :
    ∃ H : Subgroup G, (H : Set G) = continuumPart N ∧ IsConnected (H : Set G) ∧ H ≤ N := by
  have he : (1 : G) ∈ continuumPart N :=
    ⟨{1}, isCompact_singleton, isConnected_singleton, rfl, singleton_subset_iff.mpr N.one_mem, rfl⟩
  have hd : ∀ x ∈ continuumPart N, ∀ y ∈ continuumPart N, x * y⁻¹ ∈ continuumPart N := by
    rintro x ⟨C, hc, hcc, hc1, hcs, hx⟩ y ⟨D, hd, hdc, hd1, hds, hy⟩
    let f (p : G × G) := p.1 * p.2⁻¹
    have hf : Continuous f := continuous_fst.mul continuous_snd.inv
    refine ⟨f '' (C ×ˢ D), (hc.prod hd).image hf,
      (hcc.prod hdc).image f hf.continuousOn, ⟨(1, 1), ⟨hc1, hd1⟩, by simp [f]⟩,
      ?_, ⟨(x, y), ⟨hx, hy⟩, rfl⟩⟩
    rintro _ ⟨p, hp, rfl⟩
    exact N.mul_mem (hcs hp.1) (N.inv_mem (hds hp.2))
  refine ⟨Subgroup.ofDiv _ ⟨1, he⟩ hd, rfl, ⟨⟨1, he⟩, ?_⟩, ?_⟩
  · apply isPreconnected_of_forall (1 : G)
    rintro x ⟨C, hc, hcc, hc1, hcs, hx⟩
    exact ⟨C, fun _ hz ↦ ⟨C, hc, hcc, hc1, hcs, hz⟩, hc1, hx, hcc.2⟩
  · rintro x ⟨C, _, _, _, hcs, hx⟩
    exact hcs hx

/-- Subgroup form of the path property used in the compactness argument. -/
def CompactSubgroupPaths (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (H : Subgroup G) [CompactSpace H] [ConnectedSpace H] [Nontrivial H],
    ∃ γ : C(unitInterval, H), γ 0 = 1 ∧ γ 1 ≠ 1

/-- There is a subgroup containing a countable intersection of identity neighborhoods
in which no nontrivial continuum can pass through the identity. -/
theorem subgroup_without_continua {n : ℕ} (hdim : CoveringDimLe n G)
    (paths : CompactSubgroupPaths G) :
    ∃ (N : Subgroup G) (W : ℕ → Set G),
      (∀ i, IsOpen (W i) ∧ (1 : G) ∈ W i) ∧ (⋂ i, W i) ⊆ (N : Set G) ∧
      ∀ C : Set G, IsCompact C → IsConnected C → 1 ∈ C → C ⊆ (N : Set G) →
        ∀ x ∈ C, x = 1 := by
  obtain ⟨U, hU, D, hD, _, hbound⟩ := compact_bound False (excludesProducts_of_coveringDimLe hdim)
  obtain ⟨T, hT, E, _, hE, hsmall⟩ := compact_bound True (excludesProducts_of_coveringDimLe hdim)
  obtain ⟨K, hK, hc⟩ := hE trivial
  let V (i : ℕ) := U ∩ T ∩ (K i)ᶜ
  have hV (i : ℕ) : V i ∈ 𝓝 (1 : G) := by
    refine inter_mem (inter_mem hU hT) ((hK i).isClosed.isOpen_compl.mem_nhds ?_)
    intro h
    have hh : 1 ∈ ⋃ j, K j := mem_iUnion.mpr ⟨i, h⟩
    rw [hc] at hh
    exact hh.2 rfl
  obtain ⟨N, W, hN, hW, hWN, hNV⟩ := small_subgroup V hV
  have hNU : (N : Set G) ⊆ U := fun _ hx ↦ (mem_iInter.mp (hNV hx) 0).1.1
  have hNT : (N : Set G) ⊆ T := fun _ hx ↦ (mem_iInter.mp (hNV hx) 0).1.2
  have hNE (x : G) (hx : x ∈ N) (he : x ∈ E) : x = 1 := by
    by_contra hn
    have hh : x ∈ E ∩ {1}ᶜ := ⟨he, hn⟩
    rw [← hc] at hh
    obtain ⟨i, hi⟩ := mem_iUnion.mp hh
    exact (mem_iInter.mp (hNV hx) i).2 hi
  obtain ⟨H, hH, hconn, hHN⟩ := part_subgroup N
  have hHD : (H : Set G) ⊆ D := by
    rw [hH]
    rintro x ⟨C, hC, hcc, h1, hsub, hx⟩
    let : CompactSpace C := isCompact_iff_compactSpace.mp hC
    let : ConnectedSpace C := isConnected_iff_connectedSpace.mp hcc
    exact hbound C (fun h ↦ h.elim) Subtype.val continuous_subtypeVal ⟨1, h1⟩ rfl
      (by rw [Subtype.range_coe]; exact hsub.trans hNU) ⟨⟨x, hx⟩, rfl⟩
  have hcl := H.topologicalClosure_minimal hHN hN
  let : CompactSpace H.topologicalClosure := isCompact_iff_compactSpace.mp
    (hD.of_isClosed_subset H.isClosed_topologicalClosure (closure_minimal hHD hD.isClosed))
  let : ConnectedSpace H.topologicalClosure := isConnected_iff_connectedSpace.mp hconn.closure
  refine ⟨N, W, hW, hWN, ?_⟩
  intro C hC hcc h1 hsub x hx
  have hxH : x ∈ H := by
    change x ∈ (H : Set G)
    rw [hH]
    exact ⟨C, hC, hcc, h1, hsub, hx⟩
  by_contra hne
  let : Nontrivial H.topologicalClosure :=
    ⟨⟨⟨x, H.le_topologicalClosure hxH⟩, 1, fun he ↦ hne (congrArg Subtype.val he)⟩⟩
  obtain ⟨γ, hγ, hγ1⟩ := paths H.topologicalClosure
  let f (t : unitInterval) : G := γ t
  have hf : Continuous f := continuous_subtypeVal.comp γ.continuous
  have hft : range f ⊆ T := by
    rintro _ ⟨t, rfl⟩
    exact hNT (hcl (γ t).prop)
  have h0 : f 0 = 1 := congrArg Subtype.val hγ
  have hxE := hsmall unitInterval (fun _ ↦ inferInstance) f hf 0 h0 hft (mem_range_self 1)
  exact hγ1 (Subtype.ext (hNE (f 1) (hcl (γ 1).prop) hxE))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
