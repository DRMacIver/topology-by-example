/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orthogonal.Diagonal
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.CompletelyNormalTightness
import all TopologyByExample.Forcing.TightnessModels.UniformisingTowerNormal
import all TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
import Mathlib.Topology.Order.T5

/-!
# Complete normality of the NSV space by weak separation

The `σ`-centred condition on the club posets of the tower gives a countable list of sets
separating the traces of pairs of disjoint ordinal intervals, modulo finite sets. Weak
separation and `ℵ₁ < 𝔟` turn this list into one separator for the traces of any two separated
sets. The bounded cases and the reduction to a club are as in the proof for uniformising
towers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics CardinalCharacteristics

variable {A : OmegaOne → Set ℕ} {C : Set OmegaOne}

/-- Each centred piece gives one candidate separator, the union of its left traces.
Compatibility makes this union disjoint from every right trace on the piece. -/
private theorem nsv_separators (hA : IsIncreasingOmega1Tower A)
    (hSC : SetTheory.IsSigmaCentred (nsvPoset A C)) :
    ∃ W : ℕ → Set ℕ, ∀ ξ α η β : OmegaOne, ξ < α → η < β →
      Ioc ξ α ⊆ Cᶜ → Ioc η β ⊆ Cᶜ → Disjoint (Ioc ξ α) (Ioc η β) →
      ∃ k, (∀ᶠ n in atTop, n ∈ A α \ A ξ → n ∈ W k) ∧
        (∀ᶠ n in atTop, n ∈ A β \ A η → n ∉ W k) := by
  classical
  obtain ⟨D, hc, hd, hu⟩ := hSC
  have hne : D.Nonempty := by
    obtain ⟨p⟩ : Nonempty (nsvPoset A C) := inferInstance
    obtain ⟨d, hd, -⟩ := mem_sUnion.mp (show p ∈ ⋃₀ D from hu.symm ▸ mem_univ p)
    exact ⟨d, hd⟩
  obtain ⟨S, rfl⟩ := hc.exists_eq_range hne
  let W (k : ℕ) := {n | ∃ p ∈ S k, ∃ t ∈ p.val.1,
    n ∈ nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2}
  refine ⟨W, fun ξ α η β hξ hη hc hc' hi ↦ ?_⟩
  have hfin : ((A α \ A ξ) ∩ (A β \ A η)).Finite := by
    by_cases h : α ≤ η
    · exact (tower_almostSubset_le hA h).subset fun _ hn ↦ ⟨hn.1.1, hn.2.2⟩
    have h' : β ≤ ξ := by
      by_contra! hb
      exact disjoint_left.mp hi (show min α β ∈ Ioc ξ α from
        ⟨lt_min hξ hb, min_le_left _ _⟩) ⟨lt_min (not_le.mp h) hη, min_le_right _ _⟩
    exact (tower_almostSubset_le hA h').subset fun _ hn ↦ ⟨hn.2.1, hn.1.2⟩
  obtain ⟨m, hm⟩ := hfin.bddAbove
  let u : nsvTriples C := ⟨(ξ, α, m + 1), hξ, fun _ hx h ↦ hc h hx⟩
  let v : nsvTriples C := ⟨(η, β, m + 1), hη, fun _ hx h ↦ hc' h hx⟩
  have hd' : Disjoint (nsvBasicSet A ξ α (m + 1)) (nsvBasicSet A η β (m + 1)) := by
    refine disjoint_left.mpr fun n hn hn' ↦ hn.2 (Finset.mem_range.mpr ?_)
    exact Nat.lt_succ_of_le (hm (show n ∈ (A α \ A ξ) ∩ (A β \ A η) from ⟨hn.1, hn'.1⟩))
  let p : nsvPoset A C := ⟨({u}, {v}), fun t ht s hs ↦ by
    rw [Finset.mem_singleton.mp ht, Finset.mem_singleton.mp hs]
    exact hd'⟩
  obtain ⟨_, ⟨k, rfl⟩, hp⟩ := mem_sUnion.mp (show p ∈ ⋃₀ range S from hu.symm ▸ mem_univ p)
  refine ⟨k, ?_, ?_⟩
  · filter_upwards [eventually_ge_atTop (m + 1)] with n hn
    exact fun hx ↦ ⟨p, hp, u, Finset.mem_singleton_self _, hx,
      fun h ↦ hn.not_gt (Finset.mem_range.mp h)⟩
  · filter_upwards [eventually_ge_atTop (m + 1)] with n hn
    rintro hx ⟨q, hq, t, ht, hnt⟩
    obtain ⟨r, hr⟩ := hd _ (mem_range_self k) {p, q} (by
      intro x hx
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl <;> assumption)
    have ht' : t ∈ r.val.1 := (hr q (by simp)).1 ht
    have hv : v ∈ r.val.2 := (hr p (by simp)).2 (Finset.mem_singleton_self _)
    exact disjoint_left.mp (r.property t ht' v hv) hnt
      ⟨hx, fun h ↦ hn.not_gt (Finset.mem_range.mp h)⟩

/-- The prescribed natural and ordinal parts of one side of our separation. -/
private def side (O : Set OmegaOne) (H : Set ℕ) : Set (GammaN A) :=
  {x | GammaNSpace.rec (C := fun _ : GammaN A ↦ Prop) (· ∈ H) (· ∈ O) x}

/-- The nonzero ordinal points of `E`. -/
private def ords (E : Set (GammaN A)) : Set OmegaOne := {i | idx i ∈ E ∧ ⊥ < i}

private theorem ords_closure (hA : IsIncreasingOmega1Tower A) (E : Set (GammaN A)) :
    closure (ords E) ⊆ idx ⁻¹' closure E :=
  (isClosed_closure.preimage (continuous_idx hA)).closure_subset_iff.mpr fun _ h ↦
    subset_closure h.1

/-- Isolated points can be added directly. Each ordinal point has a basic neighbourhood
on its prescribed side after trimming a finite initial segment from its trace. -/
private theorem side_covers (hA : IsIncreasingOmega1Tower A) {E : Set (GammaN A)}
    {O : Set OmegaOne} {H : Set ℕ} {ξ : OmegaOne → OmegaOne}
    (ho : ∀ i ∈ ords E, ξ i < i ∧ Ioc (ξ i) i ⊆ O)
    (hh : ∀ i ∈ ords E, ∀ᶠ n in atTop, n ∈ A i \ A (ξ i) → n ∈ H) :
    E ∩ (downSet A ⊥)ᶜ ⊆ interior (side O H ∪ E) := by
  rintro x ⟨hx, hx'⟩
  cases x with
  | nat n =>
    exact mem_interior.mpr ⟨{nat n}, singleton_subset_iff.mpr (.inr hx),
      isOpen_singleton_nat hA n, rfl⟩
  | idx i =>
    have hi : i ∈ ords E :=
      ⟨hx, not_le.mp fun h ↦ hx' (idx_mem_basic.mpr ⟨WithBot.bot_lt_coe _, h⟩)⟩
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hh i hi)
    obtain ⟨hξ, hsub⟩ := ho i hi
    refine mem_interior.mpr ⟨basic A (ξ i) i (Finset.range m), ?_, isOpen_basic hA _ _ _,
      idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr hξ, le_rfl⟩⟩
    intro y hy
    left
    cases y with
    | nat n =>
      obtain ⟨h₁, h₂, h₃⟩ := nat_mem_basic.mp hy
      exact hm n (not_lt.mp fun h ↦ h₃ (Finset.mem_range.mpr h)) ⟨h₁, h₂⟩
    | idx j =>
      obtain ⟨h₁, h₂⟩ := idx_mem_basic.mp hy
      exact hsub ⟨WithBot.coe_lt_coe.mp h₁, h₂⟩

/-- Choose a single left endpoint function for the two disjoint sets of ordinal points. -/
private theorem intervals {E F : Set (GammaN A)} {U V : Set OmegaOne}
    (hu : IsOpen U) (hv : IsOpen V) (heu : ords E ⊆ U) (hfv : ords F ⊆ V)
    (hd : Disjoint (ords E) (ords F)) :
    ∃ ξ : OmegaOne → OmegaOne, (∀ i ∈ ords E, ξ i < i ∧ Ioc (ξ i) i ⊆ U) ∧
      ∀ i ∈ ords F, ξ i < i ∧ Ioc (ξ i) i ⊆ V := by
  have aux (i : OmegaOne) : ∃ j, (i ∈ ords E → j < i ∧ Ioc j i ⊆ U) ∧
      (i ∈ ords F → j < i ∧ Ioc j i ⊆ V) := by
    by_cases he : i ∈ ords E
    · obtain ⟨j, hj⟩ := exists_Ioc_subset_of_mem_nhds (hu.mem_nhds (heu he)) ⟨⊥, he.2⟩
      exact ⟨j, fun _ ↦ hj, fun hf ↦ (disjoint_left.mp hd he hf).elim⟩
    by_cases hf : i ∈ ords F
    · obtain ⟨j, hj⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds (hfv hf)) ⟨⊥, hf.2⟩
      exact ⟨j, fun h ↦ (he h).elim, fun _ ↦ hj⟩
    exact ⟨⊥, fun h ↦ (he h).elim, fun h ↦ (hf h).elim⟩
  choose ξ hξ using aux
  exact ⟨ξ, fun i ↦ (hξ i).1, fun i ↦ (hξ i).2⟩

/-- Separate the traces of intervals on the two sides of each separation
problem using a single set of integers. The two bounded cases require no
hypothesis on these traces. -/
theorem completelyNormalSpace_gammaN_of_interval_separation (hA : IsIncreasingOmega1Tower A)
    (h : ∀ C : Set OmegaOne, IsClub C → ∀ E F : Set OmegaOne, Disjoint E F →
      ∀ ξ : OmegaOne → OmegaOne,
        (∀ i ∈ E, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ) →
        (∀ i ∈ F, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ) →
        (∀ i ∈ E, ∀ j ∈ F, Disjoint (Ioc (ξ i) i) (Ioc (ξ j) j)) →
        ∃ H : Set ℕ, (∀ i ∈ E, ∀ᶠ n in atTop, n ∈ A i \ A (ξ i) → n ∈ H) ∧
          ∀ i ∈ F, ∀ᶠ n in atTop, n ∈ A i \ A (ξ i) → n ∉ H) :
    CompletelyNormalSpace (GammaN A) := by
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.mp ?_⟩
  by_cases hE : BddAbove {α : OmegaOne | idx α ∈ E}
  · obtain ⟨β, hβ⟩ := hE
    exact sep_of_bddAbove_ord' hA hEF hFE hβ
  by_cases hF : BddAbove {α : OmegaOne | idx α ∈ F}
  · obtain ⟨β, hβ⟩ := hF
    obtain ⟨V, U, hv, hu, hfv, heu, hd⟩ := sep_of_bddAbove_ord' hA hFE.symm hEF.symm hβ
    exact ⟨U, V, hu, hv, heu, hfv, hd.symm⟩
  refine sep_of_outside hA ⊥ hEF hFE ?_
  let C := {i : OmegaOne | idx i ∈ closure E ∧ idx i ∈ closure F}
  have hc : IsClosed C := (isClosed_closure.preimage (continuous_idx hA)).inter
    (isClosed_closure.preimage (continuous_idx hA))
  have h₁ : Disjoint (closure (ords E)) (ords F) :=
    disjoint_left.mpr fun _ he hf ↦ disjoint_left.mp hEF (ords_closure hA E he) hf.1
  have h₂ : Disjoint (ords E) (closure (ords F)) :=
    disjoint_left.mpr fun _ he hf ↦ disjoint_left.mp hFE he.1 (ords_closure hA F hf)
  have hd := h₁.mono_left subset_closure
  obtain ⟨U, V, hu, hv, heu, hfv, huv⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)
  obtain ⟨ξ, hξ, hξ'⟩ := intervals (hu.inter hc.isOpen_compl) (hv.inter hc.isOpen_compl)
    (fun _ hi ↦ ⟨heu hi, fun hi' ↦ disjoint_left.mp hFE hi.1 hi'.2⟩)
    (fun _ hi ↦ ⟨hfv hi, fun hi' ↦ disjoint_left.mp hEF hi'.1 hi.1⟩) hd
  obtain ⟨H, hh, hh'⟩ := h C (isClub_common_closure' hA hE hF) _ _ hd ξ
    (fun i hi ↦ ⟨(hξ i hi).1, (hξ i hi).2.trans inter_subset_right⟩)
    (fun j hj ↦ ⟨(hξ' j hj).1, (hξ' j hj).2.trans inter_subset_right⟩)
    (fun i hi j hj ↦ huv.mono ((hξ i hi).2.trans inter_subset_left)
      ((hξ' j hj).2.trans inter_subset_left))
  have he := side_covers (O := U) (ξ := ξ) hA (fun i hi ↦
    ⟨(hξ i hi).1, (hξ i hi).2.trans inter_subset_left⟩) hh
  have hf := side_covers (O := V) (H := Hᶜ) (ξ := ξ) hA (fun j hj ↦
    ⟨(hξ' j hj).1, (hξ' j hj).2.trans inter_subset_left⟩) hh'
  -- Adding back the isolated points can create new intersections. Subtract the
  -- opposite closures to remove them while keeping the prescribed points.
  refine ⟨interior (side U H ∪ E) ∩ (closure F)ᶜ, interior (side V Hᶜ ∪ F) ∩ (closure E)ᶜ,
    isOpen_interior.inter isClosed_closure.isOpen_compl,
    isOpen_interior.inter isClosed_closure.isOpen_compl,
    fun _ hx ↦ ⟨he hx, fun h ↦ disjoint_left.mp hFE hx.1 h⟩,
    fun _ hx ↦ ⟨hf hx, fun h ↦ disjoint_left.mp hEF h hx.1⟩, disjoint_left.mpr ?_⟩
  rintro x ⟨hx, hxf⟩ ⟨hy, hye⟩
  have hx' := (interior_subset hx).resolve_right fun h ↦ hye (subset_closure h)
  have hy' := (interior_subset hy).resolve_right fun h ↦ hxf (subset_closure h)
  cases x with
  | nat n => exact hy' hx'
  | idx i => exact disjoint_left.mp huv hx' hy'

/-- **Weak separation and `ℵ₁ < 𝔟` make the NSV space completely normal** when the club
posets of its tower are `σ`-centred. -/
theorem completelyNormalSpace_gammaN_of_weakSeparation (hA : IsIncreasingOmega1Tower A)
    (hSC : ∀ C : Set OmegaOne, IsClub C → SetTheory.IsSigmaCentred (nsvPoset A C))
    (h : WeakSeparation) (hb : ℵ₁ < boundingNumber) :
    CompletelyNormalSpace (GammaN A) := by
  refine completelyNormalSpace_gammaN_of_interval_separation hA fun C hc E F hd ξ he hf hi ↦ ?_
  obtain ⟨W, hw⟩ := nsv_separators hA (hSC C hc)
  exact h.separate (X := fun i ↦ A i \ A (ξ i)) hb hd W fun i h j h' ↦
    hw _ _ _ _ (he i h).1 (hf j h').1 (he i h).2 (hf j h').2 (hi i h j h')

end TopologyByExample.GammaNSpace

namespace TopologyByExample

open CardinalCharacteristics OrdinalCombinatorics

/-- Weak separation, a `σ`-centred NSV tower and a bounding number larger than `ℵ₁` give a
separable completely normal compact Hausdorff space of uncountable tightness. -/
theorem WeakSeparation.not_separableCompletelyNormalTightness (h : WeakSeparation)
    (hNS : ExistsSigmaCentredNSVTower) (hb : ¬ boundingNumber = ℵ₁) :
    ¬ SeparableCompletelyNormalTightness := by
  obtain ⟨A, hA, hSC⟩ := hNS
  exact not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA,
    GammaNSpace.completelyNormalSpace_gammaN_of_weakSeparation hA hSC h
      (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))⟩

end TopologyByExample
