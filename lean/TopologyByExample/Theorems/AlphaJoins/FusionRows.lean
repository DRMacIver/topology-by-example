/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Fusion
public import TopologyByExample.Theorems.AlphaProductsBound
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Meeting the α₂ or α₃ test for fewer than 𝔱 sets of requirements

The zeroth slot records the active rows for α₃. Each subsequent
slot records the terms to retain in one row. A thinning requirement
can be met by selecting in the corresponding coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Fusion

variable {X : Type*} {s : ℕ → Set X} {k : Kind}

/-- Each countably infinite row supplied to a selection is a subset
of some initial row. This includes rearrangements and repetitions. -/
@[expose] def Refines (t s : ℕ → Set X) : Prop :=
  ∀ n, (t n).Infinite ∧ ∃ j, t n ⊆ s j

private def Passes (k : Kind) (e : ℕ → ℕ → X) (F : Set (Set X))
    (A : ℕ → Set ℕ) : Prop :=
  ∃ C : Set X, (∀ n, k = .two ∨ n ∈ A 0 → e n '' A (n + 1) ⊆ C) ∧
    ∀ U ∈ F, (C \ U).Finite

private theorem refine_active (hk : k = .two ∨ k = .three) {J : Set ℕ} (hj : J.Infinite)
    {t : ℕ → Set X} (ht : Refines t s) {F : Set (Set X)}
    (hh : ∀ r, Refines r s → ∃ C, Captures r C k ∧ ∀ U ∈ F, (C \ U).Finite) :
    ∃ C : Set X, (∀ U ∈ F, (C \ U).Finite) ∧
      (k = .two → ∀ n, (t n ∩ C).Infinite) ∧ {n ∈ J | (t n ∩ C).Infinite}.Infinite := by
  rcases hk with rfl | rfl
  · obtain ⟨C, hc, hu⟩ := hh t ht
    exact ⟨C, hu, fun _ ↦ hc, hj.mono fun n hn ↦ ⟨hn, hc n⟩⟩
  let a := hj.natEmbedding _
  let f (n) := (a n).val
  obtain ⟨C, hc, hu⟩ := hh (t ∘ f) fun n ↦ ht _
  change {n | (t (f n) ∩ C).Infinite}.Infinite at hc
  have hf : Injective f := Subtype.val_injective.comp a.injective
  refine ⟨C, hu, by simp, (hc.image hf.injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(a n).property, hn⟩

private theorem dense (hk : k = .two ∨ k = .three) {e : ℕ → ℕ → X}
    (he : ∀ n, Injective (e n)) (hs : ∀ n m, e n m ∈ s n) {F : Set (Set X)}
    (hh : ∀ r, Refines r s → ∃ C, Captures r C k ∧ ∀ U ∈ F, (C \ U).Finite)
    (A : ℕ → Set ℕ) (ha : ∀ n, (A n).Infinite) :
    ∃ B : ℕ → Set ℕ, (∀ n, (B n).Infinite) ∧ (∀ n, B n ⊆ A n) ∧ Passes k e F B := by
  classical
  let t (n) := e n '' A (n + 1)
  have ht : Refines t s := fun n ↦
    ⟨(ha _).image (he _).injOn, n, image_subset_iff.mpr fun m _ ↦ hs n m⟩
  obtain ⟨C, hc, h2, hJ⟩ := refine_active hk (ha 0) ht hh
  let J := {n ∈ A 0 | (t n ∩ C).Infinite}
  let B : ℕ → Set ℕ
    | 0 => J
    | n + 1 => if (t n ∩ C).Infinite then A (n + 1) ∩ e n ⁻¹' C else A (n + 1)
  refine ⟨B, ?_, ?_, C, ?_, hc⟩
  · rintro (_ | n)
    · exact hJ
    simp only [B]
    split
    · rename_i h
      refine Set.Infinite.of_image (e n) (h.mono ?_)
      rintro _ ⟨⟨m, hm, rfl⟩, hmc⟩
      exact ⟨m, ⟨hm, hmc⟩, rfl⟩
    exact ha _
  · rintro (_ | n)
    · exact sep_subset _ _
    simp only [B]
    split
    · exact inter_subset_left
    exact Subset.rfl
  intro n hn
  have h : (t n ∩ C).Infinite := hn.elim (fun h ↦ h2 h n) (fun h ↦ h.2)
  simp only [B, ite_eq_left h]
  exact image_subset_iff.mpr inter_subset_right

/-- If every system of tests accepts a selection from every thinning
of the given rows, fewer than 𝔱 such systems accept a common
selection. A row passes a test when it is almost contained in it. -/
theorem combine {I : Type} (hi : #I < towerNumber) (hk : k = .two ∨ k = .three)
    (hs : ∀ n, (s n).Infinite) (F : I → Set (Set X))
    (hf : ∀ i, ∀ U ∈ F i, ∀ n, (s n \ U).Finite)
    (hh : ∀ i r, Refines r s → ∃ C, Captures r C k ∧ ∀ U ∈ F i, (C \ U).Finite) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Captures s A k ∧
      ∀ i, ∀ U ∈ F i, (A \ U).Finite := by
  classical
  let e (n m : ℕ) := ((hs n).natEmbedding _ m).val
  have he (n) : Injective (e n) := Subtype.val_injective.comp ((hs n).natEmbedding _).injective
  have hes (n m) : e n m ∈ s n := ((hs n).natEmbedding _ m).property
  obtain ⟨S, hS, hB⟩ := simultaneous hi (fun i ↦ Passes k e (F i))
    fun i ↦ dense hk he hes (hh i)
  choose B hb hsub using hB
  choose C hc hC using hb
  let R (n) := if k = .two ∨ n ∈ S 0 then e n '' S (n + 1) else ∅
  have hr (n) : (R n).Countable := by
    unfold R
    split
    · exact (to_countable _).image _
    exact countable_empty
  have hrs (n) : R n ⊆ s n := by
    unfold R
    split
    · exact image_subset_iff.mpr fun m _ ↦ hes n m
    exact empty_subset _
  let D (i) := C i ∪ ⋃ n ∈ S 0 \ B i 0, s n
  have hd (i n) : (R n \ D i).Finite := by
    unfold R
    split
    · rename_i h
      by_cases h' : k = .two ∨ n ∈ B i 0
      · refine ((almostSubset_iff.mp (hsub i (n + 1))).image (e n)).subset ?_
        rintro _ ⟨⟨m, hm, rfl⟩, hn⟩
        exact ⟨m, ⟨hm, fun h'B ↦ hn (.inl (hc i n h' (mem_image_of_mem _ h'B)))⟩, rfl⟩
      push Not at h'
      refine finite_empty.subset ?_
      rintro _ ⟨⟨m, -, rfl⟩, hn⟩
      exact (hn (.inr (mem_iUnion₂.mpr ⟨n, ⟨h.resolve_left h'.1, h'.2⟩, hes n m⟩))).elim
    exact finite_empty.subset sdiff_subset
  obtain ⟨A, ha, hR, hD⟩ := WideDiscrete.thin hr D hd (hi.trans_le towerNumber_le_boundingNumber)
  have hit (n) (hn : k = .two ∨ n ∈ S 0) : (s n ∩ A).Infinite := by
    have h : (R n).Infinite := by
      rw [show R n = e n '' S (n + 1) from ite_eq_left hn]
      exact (hS _).image (he n).injOn
    refine (h.sdiff (hR n)).mono ?_
    exact fun _ h ↦ ⟨hrs n h.1, by_contra fun h' ↦ h.2 ⟨h.1, h'⟩⟩
  obtain ⟨n, hn⟩ := (hS 0).nonempty
  refine ⟨A, ha.trans (iUnion_mono hrs), (countable_iUnion hr).mono ha,
    (hit n (.inr hn)).mono inter_subset_right, ?_, ?_⟩
  · rcases hk with rfl | rfl
    · exact fun n ↦ hit n (.inl rfl)
    exact (hS 0).mono fun n hn ↦ hit n (.inr hn)
  intro i U hu
  refine ((hD i).union ((hC i U hu).union
    ((almostSubset_iff.mp (hsub i 0)).biUnion (fun n _ ↦ hf i U hu n)))).subset ?_
  rintro x ⟨hx, hn⟩
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  have h' : x ∈ D i := by_contra fun hn ↦ h ⟨hx, hn⟩
  rcases h' with h' | h'
  · exact .inl ⟨h', hn⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h'
  exact .inr (mem_iUnion₂.mpr ⟨j, hj, hxj, hn⟩)

end Fusion

end TopologyByExample.Alpha
