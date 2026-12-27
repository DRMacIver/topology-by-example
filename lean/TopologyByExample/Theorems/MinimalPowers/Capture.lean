/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Cyclic
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038

/-!
# Primary elements meet an essential countably compact subgroup

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {x : K} {G : Subgroup K}

theorem Primary.metrizable (hx : Primary p x) (hp : p.Prime) :
    TopologicalSpace.MetrizableSpace (cyclic x) := by
  let S := Set.range (fun χ : Chars K ↦ orderOf (χ x))
  choose χ hχ using (fun i : S ↦ i.property)
  let f (y : cyclic x) (i : S) := χ i y.val
  have hf : Continuous f := continuous_pi fun i ↦ (χ i).continuous.comp continuous_subtypeVal
  have hi : Injective f := by
    intro y z h
    refine Subtype.ext (eq_of_chars fun ψ ↦ ?_)
    let i : S := ⟨orderOf (ψ x), ψ, rfl⟩
    have hd : orderOf (ψ x) ∣ orderOf (χ i x) := dvd_of_eq (hχ i).symm
    have hu : χ i (y.val / z.val) = 1 := by
      rw [map_div, div_eq_one]
      exact congrFun h i
    have he := hx.kernel hp ((cyclic x).div_mem y.property z.property) hd hu
    rwa [map_div, div_eq_one] at he
  have : CompactSpace (cyclic x) :=
    isCompact_iff_compactSpace.mp (Subgroup.zpowers x).isClosed_topologicalClosure.isCompact
  exact (hf.isClosedEmbedding hi).isEmbedding.metrizableSpace

theorem Primary.closed_inter (hx : Primary p x) (hp : p.Prime)
    (hc : IsCountablyCompact (G : Set K)) : IsClosed (↑(G ⊓ cyclic x) : Set K) := by
  have : TopologicalSpace.MetrizableSpace (cyclic x) := hx.metrizable hp
  let f := Subtype.val (p := fun y ↦ y ∈ cyclic x)
  have hu : IsClosed (f ⁻¹' (G : Set K)) := by
    apply IsSeqClosed.isClosed
    intro s y hs ht
    exact seq_closed hc (fun i ↦ hs i) (continuous_subtypeVal.continuousAt.tendsto.comp ht)
  have he : (↑(G ⊓ cyclic x) : Set K) = f '' (f ⁻¹' (G : Set K)) := by
    ext y
    exact ⟨fun hy ↦ ⟨⟨y, hy.2⟩, hy.1, rfl⟩, by rintro ⟨z, hz, rfl⟩; exact ⟨hz, z.property⟩⟩
  rw [he]
  exact (Subgroup.zpowers x).isClosed_topologicalClosure.isClosedEmbedding_subtypeVal.isClosedMap
    _ hu

/-- Essentiality forces an open subgroup of every cyclic pro-p group
into G. The exponent here may depend on the generator. -/
theorem Primary.captured (hx : Primary p x) (hp : p.Prime)
    (hc : IsCountablyCompact (G : Set K)) (he : Essential G) :
    ∃ n : ℕ, x ^ (p ^ n) ∈ G := by
  by_cases h : x = 1
  · exact ⟨0, by simp [h]⟩
  have hn : cyclic x ≠ ⊥ := fun e ↦ h (Subgroup.mem_bot.mp (e ▸ mem_cyclic x))
  obtain ⟨y, hy, hyG, hy'⟩ := he (cyclic x) inferInstance
    (Subgroup.zpowers x).isClosed_topologicalClosure hn
  obtain ⟨χ, hχ⟩ := OpenProblems.Solutions.CompactAbelian.charsSeparate_of_compact K y hy'
  obtain ⟨i, hi⟩ := hx.char_order hp χ
  refine ⟨i, ?_⟩
  by_contra hG
  have hh : x ^ (p ^ i) ∉ G ⊓ cyclic x := fun h ↦ hG h.1
  obtain ⟨ψ, hψ, hne⟩ := exists_char_of_notMem _ (hx.closed_inter hp hc) hh
  obtain ⟨j, hj⟩ := hx.char_order hp ψ
  rcases le_total i j with hl | hl
  · have hd : orderOf (χ x) ∣ orderOf (ψ x) := by rw [hi, hj]; exact pow_dvd_pow p hl
    exact hχ (hx.kernel hp hy hd (hψ _ ⟨hyG, hy⟩))
  rw [map_pow] at hne
  apply hne
  rw [← orderOf_dvd_iff_pow_eq_one, hj]
  exact pow_dvd_pow p hl

end TopologyByExample.MinimalPowers
