/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero complementation and the real box product

A closed continuous map into a P-space detects an obstruction to cozero
complementation. We apply this to the nabla quotient, using a one-sided
variant of the box in Christopher Sorg's answer to MathOverflow 510295.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- A closed continuous map into a P-space sends exteriors of cozero sets
to closed sets when the domain is cozero complemented. -/
theorem CozeroComplementedSpace.closed_exterior {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [h : CozeroComplementedSpace X] [PSpace Y]
    {q : X → Y} (hq : Continuous q) (hc : IsClosedMap q) {U : Set X} (hu : IsCozero U) :
    IsClosed (q '' (closure U)ᶜ) := by
  obtain ⟨V, hv, hd, hden⟩ := h.out U hu
  have hs : V ⊆ (closure U)ᶜ := by
    intro x hx h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h V hv.isOpen hx
    exact disjoint_left.mp hd hz' hz
  have ht : (closure U)ᶜ ⊆ closure V := by
    intro x hx
    have := hden x
    rw [closure_union] at this
    exact this.resolve_left hx
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  have hcl : IsClosed (q '' V) := by
    obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
    have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
    rw [he', image_iUnion, ← isOpen_compl_iff, compl_iUnion]
    exact PSpace.isOpen_iInter _ fun i ↦ (hc _ (ho i).isClosed_compl).isOpen_compl
  have hsame : q '' V = q '' (closure U)ᶜ := by
    refine subset_antisymm (image_mono hs) ?_
    exact (image_mono ht).trans ((image_closure_subset_closure_image hq).trans
      hcl.closure_subset)
  exact hsame ▸ hcl

namespace BoxRealPower

/-- The box-open positive orthant has the zero sequence in its closure. -/
private theorem zero_closure : (⟨fun _ ↦ 0⟩ : Space) ∈ closure positiveSequences := by
  refine mem_closure_iff.mpr fun W hw hx ↦ ?_
  obtain ⟨_, ⟨U, ho, rfl⟩, hu, hs⟩ := basis.exists_subset_of_mem_open hx hw
  have h (i : ℕ) : ∃ t ∈ U i, 0 < t := by
    have hc : (0 : ℝ) ∈ closure (Ioi 0) := by rw [closure_Ioi]; exact le_rfl
    exact mem_closure_iff.mp hc (U i) (ho i) (hu i)
  choose x hx hx' using h
  exact ⟨⟨x⟩, hs hx, hx'⟩

/-- The countable real box product is not cozero complemented. -/
theorem not_cozero : ¬CozeroComplementedSpace Space := by
  intro h
  let U : Set Space := {x | ∀ i, 0 ≤ x.coord i}ᶜ
  have hu : IsCozero U := by
    have hc : IsClosed {x : ℕ → ℝ | ∀ i, 0 ≤ x i} :=
      by
        rw [ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
    unfold IsCozero U
    rw [compl_compl]
    exact (isZeroSet_of_closed_perfectlyNormal hc).preimage continuous_toProduct
  have hs : positiveSequences ⊆ (closure U)ᶜ := by
    intro x hx hc
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ isOpen_positiveSequences hx
    exact hy' (fun i ↦ (hy i).le)
  have : PSpace Nabla := by
    constructor
    intro s h
    obtain ⟨V, ho, rfl⟩ := h.eq_iInter_nat
    exact nabla_isOpen_iInter V ho
  have hc := CozeroComplementedSpace.closed_exterior isQuotientMap_toNabla.continuous
    isClosedMap_toNabla hu
  let z : Space := ⟨fun _ ↦ 0⟩
  have hz : z ∈ toNabla ⁻¹' (toNabla '' (closure U)ᶜ) :=
    (hc.preimage isQuotientMap_toNabla.continuous).closure_subset_iff.mpr
      (hs.trans (subset_preimage_image toNabla _)) zero_closure
  obtain ⟨x, hx, he⟩ := hz
  obtain ⟨n, hn⟩ : EventuallyEqual x z := Quotient.exact he
  have he' : x.coord n = 0 := hn n le_rfl
  apply hx
  refine mem_closure_iff.mpr fun W hw hxW ↦ ?_
  obtain ⟨_, ⟨V, ho, rfl⟩, hv, hs⟩ := basis.exists_subset_of_mem_open hxW hw
  have hc : (0 : ℝ) ∈ closure (Iio 0) := by rw [closure_Iio]; exact le_rfl
  obtain ⟨t, ht, hlt⟩ := mem_closure_iff.mp hc _ (ho n) (he' ▸ hv n)
  refine ⟨coordinateLine x n t, hs ?_, fun hy ↦ ?_⟩
  · intro i
    by_cases hi : i = n
    · simpa [coordinateLine, hi] using ht
    · simpa [coordinateLine, hi] using hv i
  · exact (not_lt.mpr (show 0 ≤ t by simpa [coordinateLine] using hy n)) hlt

end BoxRealPower

end TopologyByExample
