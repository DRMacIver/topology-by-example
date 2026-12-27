/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTopology

/-!
# Prescribing fibres of paths into a cofinite space

Three disjoint closed subsets can carry constant values while the rest of
the interval maps injectively into the unused part of a cofinite open set.
This allows paths with prescribed endpoints to detect open subsets of the
interval which contain either both endpoints or neither of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample.CofinitePower

variable {X : Type*} {U : Set (CofiniteTopology X)} {x y : CofiniteTopology X}

/-- One can prescribe the two endpoint fibres, combined if the endpoints agree,
and a further closed fibre disjoint from both. -/
theorem exists_coordinate (hX : 𝔠 ≤ #X) (hU : Uᶜ.Finite) (hx : x ∈ U) (hy : y ∈ U)
    {F G H : Set I} (hF : IsClosed F) (hG : IsClosed G) (hH : IsClosed H)
    (hFG : Disjoint F G) (hFH : Disjoint F H) (hGH : Disjoint G H)
    (h₀ : 0 ∈ F) (h₁ : 1 ∈ G) :
    ∃ f : I → CofiniteTopology X, Continuous f ∧ f 0 = x ∧ f 1 = y ∧ (∀ t, f t ∈ U) ∧
      f ⁻¹' {x, y} = F ∪ G ∧ (x ≠ y → f ⁻¹' {x} = F ∧ f ⁻¹' {y} = G) ∧
      ∃ z, f ⁻¹' {z} = H := by
  classical
  have hcard := hX.trans (mk_congr (CofiniteTopology.of (X := X))).le
  have : Infinite (CofiniteTopology X) := infinite_iff.2 (aleph0_le_continuum.trans hcard)
  let A := Uᶜ ∪ {x, y}
  have hA : A.Finite := hU.union (toFinite _)
  obtain ⟨e⟩ : Nonempty (I ↪ (Aᶜ : Set (CofiniteTopology X))) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum,
      mk_compl_of_infinite A (hA.lt_aleph0.trans_le (aleph0_le_continuum.trans hcard)), lift_uzero]
    exact hcard
  let g (t : I) := (e t).val
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  have he (t : I) : g t ∈ U ∧ g t ≠ x ∧ g t ≠ y := by
    have ht : (e t).val ∉ A := (e t).property
    exact ⟨not_notMem.mp fun h ↦ ht (.inl h), fun h ↦ ht (.inr (.inl h)),
      fun h ↦ ht (.inr (.inr h))⟩
  let f (t : I) := if t ∈ F then x else if t ∈ G then y else if t ∈ H then g 0 else g t
  rw [Set.disjoint_left] at hFG hFH hGH
  have hcont : Continuous f := by
    apply CofiniteTopology.continuous_of_isClosed_preimage_singleton
    intro z
    let T := {t | t ∉ F ∧ t ∉ G ∧ t ∉ H ∧ g t = z}
    have hT : T.Subsingleton := fun _ ha _ hb ↦ hg (ha.2.2.2.trans hb.2.2.2.symm)
    have haux (w : CofiniteTopology X) : IsClosed { _t : I | w = z } :=
      isClosed_singleton.preimage (continuous_const (y := w))
    have heq : f ⁻¹' {z} = (F ∩ {_t | x = z}) ∪ (G ∩ {_t | y = z}) ∪
        (H ∩ {_t | g 0 = z}) ∪ T := by
      ext t
      by_cases ht : t ∈ F
      · simp [f, T, ht, hFG ht, hFH ht]
      by_cases ht' : t ∈ G
      · simp [f, T, ht, ht', hGH ht']
      by_cases ht'' : t ∈ H <;> simp [f, T, ht, ht', ht'']
    rw [heq]
    exact (((hF.inter (haux x)).union (hG.inter (haux y))).union
      (hH.inter (haux (g 0)))).union hT.isClosed
  have hmem (t : I) : f t ∈ U := by
    dsimp [f]
    split_ifs
    exacts [hx, hy, (he 0).1, (he t).1]
  refine ⟨f, hcont, by simp [f, h₀], by simp [f, h₁, show 1 ∉ F from fun h ↦ hFG h h₁],
    hmem, ?_, ?_, g 0, ?_⟩
  · ext t
    simp only [mem_preimage, mem_insert_iff, mem_singleton_iff, mem_union, f]
    split_ifs <;> simp_all only [or_true, true_or, (he 0).2.1,
      (he 0).2.2, (he t).2.1, (he t).2.2, or_false]
  · intro hne
    constructor
    · ext t
      simp only [mem_preimage, mem_singleton_iff, f]
      split_ifs <;> simp_all only [hne.symm, (he 0).2.1, (he t).2.1]
    · ext t
      by_cases ht : t ∈ F
      · simp [f, ht, hFG ht, hne]
      simp only [mem_preimage, mem_singleton_iff, f, ite_eq_right ht]
      split_ifs <;> simp_all only [(he 0).2.2, (he t).2.2]
  · ext t
    by_cases ht : t ∈ F
    · simp [f, ht, hFH ht, (he 0).2.1.symm]
    by_cases ht' : t ∈ G
    · simp [f, ht, ht', hGH ht', (he 0).2.2.symm]
    have hne : t ≠ 0 := fun h ↦ ht (h.symm ▸ h₀)
    by_cases ht'' : t ∈ H <;> simp [f, ht, ht', ht'', hg.ne hne]

/-- An open set that contains both endpoints or neither is an open trace
under a path with any prescribed endpoints in a cofinite open set. -/
theorem exists_open_trace (hX : 𝔠 ≤ #X) (hU : Uᶜ.Finite) (hx : x ∈ U) (hy : y ∈ U)
    {W : Set I} (hw : IsOpen W) (hne : W.Nonempty) (h : 0 ∈ W ↔ 1 ∈ W) :
    ∃ f : I → CofiniteTopology X, Continuous f ∧ f 0 = x ∧ f 1 = y ∧ (∀ t, f t ∈ U) ∧
      ∃ V, IsOpen V ∧ f ⁻¹' V = W := by
  by_cases h₀ : 0 ∈ W
  · obtain ⟨f, hc, hf, hg, hu, -, -, z, hz⟩ := exists_coordinate hX hU hx hy
      (F := {0}) (G := {1}) isClosed_singleton isClosed_singleton hw.isClosed_compl
      (by simp) (by simp [h₀]) (by simp [h.mp h₀]) rfl rfl
    exact ⟨f, hc, hf, hg, hu, {z}ᶜ, isClosed_singleton.isOpen_compl,
      by rw [preimage_compl, hz, compl_compl]⟩
  obtain ⟨t, ht⟩ := hne
  have hd : Disjoint (Wᶜ ∩ Iic t) (Wᶜ ∩ Ici t) := by
    rw [Set.disjoint_left]
    rintro s ⟨hs, hst⟩ ⟨-, hts⟩
    exact hs ((le_antisymm (show s ≤ t from hst) hts).symm ▸ ht)
  obtain ⟨f, hc, hf, hg, hu, he, -⟩ := exists_coordinate hX hU hx hy
    (hw.isClosed_compl.inter isClosed_Iic) (hw.isClosed_compl.inter isClosed_Ici)
    isClosed_empty hd (by simp) (by simp) ⟨h₀, t.property.1⟩ ⟨mt h.mpr h₀, t.property.2⟩
  have hcover : Wᶜ ∩ Iic t ∪ Wᶜ ∩ Ici t = Wᶜ := by
    rw [← inter_union_distrib_left, Iic_union_Ici, inter_univ]
  exact ⟨f, hc, hf, hg, hu, {x, y}ᶜ, (toFinite {x, y}).isClosed.isOpen_compl,
    by rw [preimage_compl, he, hcover, compl_compl]⟩

end TopologyByExample.CofinitePower
