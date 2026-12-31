/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Selecting witnesses over open sets

If a compact relation projects onto a set with interior, one can choose
witnesses which return to every neighbourhood of one fixed witness over
a nonempty open set. A minimal compact surjection supplies the choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

theorem select {B Y : Type} [TopologicalSpace B] [TopologicalSpace Y]
    [T2Space B] [Inhabited Y] {K : Set (B × Y)} (hk : IsCompact K)
    (hp : (interior (Prod.fst '' K)).Nonempty) :
    ∃ (y : Y) (σ : B → Y), ∀ U ∈ 𝓝 y, ∃ W : Set B, IsOpen W ∧ W.Nonempty ∧
      ∀ b ∈ W, (b, σ b) ∈ K ∧ σ b ∈ U := by
  classical
  let P := Prod.fst '' K
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let q : K → P := fun p ↦ ⟨p.val.1, mem_image_of_mem _ p.property⟩
  have hq : Continuous q := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have hs : Surjective q := by
    rintro ⟨b, p, h, rfl⟩
    exact ⟨⟨p, h⟩, rfl⟩
  obtain ⟨E, _, he, hmin⟩ := exists_compact_surjective_zorn_subset hq hs
  let r : E → B := fun p ↦ p.val.val.1
  let s : E → Y := fun p ↦ p.val.val.2
  have hr : Continuous r := continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have ht : Continuous s := continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hE (b : B) (hb : b ∈ P) : ∃ z : E, r z = b := by
    obtain ⟨z, hz, heq⟩ := (show (⟨b, hb⟩ : P) ∈ q '' E by rw [he]; trivial)
    exact ⟨⟨z, hz⟩, congrArg Subtype.val heq⟩
  obtain ⟨b₀, hb₀⟩ := hp
  obtain ⟨z₀, hz₀⟩ := hE b₀ (interior_subset hb₀)
  let σ (b : B) := if h : b ∈ P then s (hE b h).choose else default
  refine ⟨s z₀, σ, fun U hU ↦ ?_⟩
  let V := s ⁻¹' interior U ∩ r ⁻¹' interior P
  have ho : IsOpen V := (isOpen_interior.preimage ht).inter (isOpen_interior.preimage hr)
  have hn : V.Nonempty := ⟨z₀, mem_interior_iff_mem_nhds.mpr hU, by
    change r z₀ ∈ interior P
    rwa [hz₀]⟩
  have hc : IsClosed (r '' Vᶜ) := (ho.isClosed_compl.isCompact.image hr).isClosed
  have hm : ¬ P ⊆ r '' Vᶜ := by
    intro h
    apply hmin Vᶜ (compl_ne_univ.mpr hn) ho.isClosed_compl
    refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨z, hz, h⟩ := h b.property
    exact ⟨z, hz, Subtype.ext h⟩
  obtain ⟨b, hb, hn⟩ := not_subset.mp hm
  obtain ⟨z, hz⟩ := hE b hb
  have hzV : z ∈ V := by_contra fun h ↦ hn ⟨z, h, hz⟩
  refine ⟨interior P ∩ (r '' Vᶜ)ᶜ, isOpen_interior.inter hc.isOpen_compl,
    ⟨b, hz ▸ hzV.2, hn⟩, fun a ha ↦ ?_⟩
  have ha' := interior_subset ha.1
  let w := (hE a ha').choose
  have hw : r w = a := (hE a ha').choose_spec
  have hwV : w ∈ V := by_contra fun h ↦ ha.2 ⟨w, h, hw⟩
  rw [show σ a = s w from dite_eq_left ha']
  exact ⟨hw ▸ (show (r w, s w) ∈ K from w.val.property), interior_subset hwV.1⟩

theorem finite_box {I B : Type} [TopologicalSpace B] {W : Set (I → B)}
    (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ (z : I → B) (T : Finset I), ∀ b, (∀ i ∈ T, b i = z i) → b ∈ W := by
  obtain ⟨z, hz⟩ := hn
  have h := ho.mem_nhds hz
  rw [nhds_pi, Filter.mem_pi, exists_finite_iff_finset] at h
  obtain ⟨T, V, hv, hV⟩ := h
  exact ⟨z, T, fun b hb ↦ hV fun i hi ↦ (hb i hi).symm ▸ mem_of_mem_nhds (hv i)⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
