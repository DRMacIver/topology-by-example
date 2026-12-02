/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedClopenExtension

/-!
# Making a distinguished fibre avoid an open set

At a countable stage a nonisolated P-point is not the sole realization of
its signature. A matched clopen avoiding that point can be made to meet any
prescribed nonempty target clopen. The target modification only needs a
neighborhood signature fibre, rather than a P-point of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every signature has a realization distinct from a nonisolated P-point. -/
theorem SamePatterns.exists_signature_ne [CompactSpace X] [Countable ι]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) (y : Y) :
    ∃ x, signature A x = signature B y ∧ x ≠ p := by
  obtain ⟨x, hx⟩ := h.symm.exists_signature y
  by_cases hxp : x = p
  · subst x
    have hf := fibre_mem_nhds_of_pPoint A hp
    by_contra! hn
    apply hni
    apply mem_of_superset hf
    intro z hz
    exact hn z (hz.trans hx)
  · exact ⟨x, hx, hxp⟩

/-- A countable correspondence can pair a clopen avoiding the P-point
with one meeting any prescribed nonempty target clopen. -/
theorem Corresponds.extend_avoiding [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y] [PerfectSpace Y]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (B : Clopens Y) (hB : (B : Set Y).Nonempty) :
    ∃ U V, Corresponds (insert (U, V) R) ∧ p ∉ U ∧
      ((V : Set Y) ∩ (B : Set Y)).Nonempty := by
  let := hc.to_subtype
  let A₀ : R → Clopens X := fun i ↦ i.val.1
  let B₀ : R → Clopens Y := fun i ↦ i.val.2
  obtain ⟨y, hy⟩ := hB
  obtain ⟨x, hxy, hxp⟩ := hR.samePatterns.exists_signature_ne hp hni y
  obtain ⟨U, hU, hxU, hUp⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := p)).isOpen_compl hxp
  have hg := (isGδ_fibre B₀ (signature B₀ y)).inter B.isOpen.isGδ
  obtain ⟨z, hz⟩ := (hG _ hg ⟨y, rfl, hy⟩).nonempty
  have hzn := mem_interior_iff_mem_nhds.mp hz
  have hz' : z ∈ fibre B₀ (signature B₀ y) ∩ (B : Set Y) := interior_subset hz
  have hf : fibre B₀ (signature B₀ z) ∈ 𝓝 z := by
    rw [hz'.1]
    exact mem_of_superset hzn inter_subset_left
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG hR.samePatterns (⟨U, hU⟩ : Clopens X)
  obtain ⟨W, hW, hzW⟩ := MatchedCut.force_mem_of_fibre_mem_nhds hV
    (hxy.trans hz'.1.symm) hf hxU
  exact ⟨⟨U, hU⟩, W, hR.insert_of_matching hW,
    fun h ↦ hUp h rfl, z, hzW, hz'.2⟩

end TopologyByExample.ClopenPatterns
