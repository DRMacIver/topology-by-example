/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSets
public import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# Extending Luzin sets so that countable covers extend

Assume CH. Every Luzin subset of a second-countable Hausdorff space can be
enlarged to a Luzin subset such that each countable Borel family covering its
finite subsets also covers the finite subsets of a comeager Borel superset.
Whenever such an extension would fail at a stage of the construction, we add
a finite witness to the failure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GroupableLuzin

open Cardinal TopologicalSpace LuzinGeneric

variable {X : Type}

section Borel
variable [TopologicalSpace X] [MeasurableSpace X]

/-- A sequence of Borel sets covering the finite subsets of `Y` covers the finite subsets
of some comeager Borel superset. Unlike an ω-cover, this family can contain all of `Y`. -/
@[expose] def ExtendsCovers (Y : Set X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, MeasurableSet (U n)) → OmegaCovers U Y →
    ∃ T : Set X, Y ⊆ T ∧ MeasurableSet T ∧ IsMeagre Tᶜ ∧ OmegaCovers U T

private abbrev Family (X : Type) [MeasurableSpace X] := ℕ → {U : Set X // MeasurableSet U}

private theorem enumerate [SecondCountableTopology X] [BorelSpace X]
    (hCH : continuum.{0} = aleph 1) :
    ∃ V : OmegaOne → Family X, Surjective V := by
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis X
  have h : #{U : Set X // MeasurableSet U} ≤ 𝔠 := by
    have hm : (inferInstance : MeasurableSpace X) = MeasurableSpace.generateFrom B := by
      rw [← hb.borel_eq_generateFrom]
      exact BorelSpace.measurable_eq
    have hh := MeasurableSpace.cardinal_measurableSet_le_continuum
      ((mk_le_aleph0_iff.mpr hB.to_subtype).trans aleph0_le_continuum)
    rw [← hm] at hh
    exact hh
  have hc : #(Family X) ≤ #OmegaOne := by
    rw [Family, mk_arrow, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne, ← hCH]
    exact (power_le_power_right h).trans_eq continuum_power_aleph0
  have : Nonempty (Family X) := ⟨fun _ ↦ ⟨∅, MeasurableSet.empty⟩⟩
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

end Borel

private theorem enlarge (S M : Set X) (U : ℕ → Set X) :
    ∃ A : Finset X, (A : Set X) ⊆ Mᶜ ∧
      (OmegaCovers U (S ∪ A) → OmegaCovers U (S ∪ Mᶜ)) := by
  classical
  by_cases h : OmegaCovers U (S ∪ Mᶜ)
  · exact ⟨∅, by simp, fun _ ↦ h⟩
  unfold OmegaCovers at h
  push Not at h
  obtain ⟨F, hf, hmiss⟩ := h
  refine ⟨F.filter (· ∉ M), fun _ hx ↦ (Finset.mem_filter.mp hx).2, fun hc ↦ ?_⟩
  have hsub : (F : Set X) ⊆ S ∪ ↑(F.filter (· ∉ M)) := by
    intro x hx
    exact (hf hx).imp_right fun hm ↦ Finset.mem_filter.mpr ⟨hx, hm⟩
  obtain ⟨n, hn⟩ := hc F hsub
  exact (hmiss n hn).elim

section Construction

variable [TopologicalSpace X] (L : Set X) (F : OmegaOne → ClosedNowhereDense X)
  (V : OmegaOne → ℕ → Set X)

private def forbidden (a : OmegaOne) : Set X := ⋃ b ∈ Iic a, (F b).val

private def past (a : OmegaOne) (p : ∀ b, b < a → Finset X) : Set X :=
  ⋃ b : Iio a, (p b b.property : Set X)

private def additions : OmegaOne → Finset X :=
  wellFounded_lt.fix fun a p ↦ (enlarge (L ∪ past a p) (forbidden F a) (V a)).choose

private def before (a : OmegaOne) : Set X :=
  past a fun b _ ↦ additions L F V b

private theorem step (a : OmegaOne) :
    (additions L F V a : Set X) ⊆ (forbidden F a)ᶜ ∧
      (OmegaCovers (V a) ((L ∪ before L F V a) ∪ additions L F V a) →
        OmegaCovers (V a) ((L ∪ before L F V a) ∪ (forbidden F a)ᶜ)) := by
  have he : additions L F V a =
      (enlarge (L ∪ before L F V a) (forbidden F a) (V a)).choose := by
    rw [additions, WellFounded.fix_eq]
    rfl
  rw [he]
  exact (enlarge _ _ _).choose_spec

private theorem countable_before (a : OmegaOne) : (before L F V a).Countable := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact countable_iUnion fun b ↦ (additions L F V b).finite_toSet.countable

private theorem meagre_forbidden (a : OmegaOne) : IsMeagre (forbidden F a) :=
  isMeagre_biUnion (OmegaOne.countable_Iic a) fun b _ ↦ (F b).property.2.isMeagre

private def total : Set X := L ∪ ⋃ a, (additions L F V a : Set X)

private theorem total_subset (a : OmegaOne) :
    total L F V ⊆ (L ∪ before L F V a) ∪ (forbidden F a)ᶜ := by
  rintro x (h | h)
  · exact Or.inl (Or.inl h)
  obtain ⟨b, hb⟩ := mem_iUnion.mp h
  rcases lt_or_ge b a with hba | hab
  · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨b, hba⟩, hb⟩))
  · refine Or.inr fun hx ↦ (step L F V b).1 hb ?_
    obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨c, (show c ≤ a from hc).trans hab, hx⟩

private theorem countable_trace (hL : IsLuzinSet L) (a : OmegaOne) :
    (total L F V ∩ forbidden F a).Countable := by
  refine ((hL.countable_inter _ (meagre_forbidden F a)).union
    (countable_before L F V a)).mono fun x hx ↦ ?_
  rcases total_subset L F V a hx.1 with (h | h) | h
  · exact Or.inl ⟨h, hx.2⟩
  · exact Or.inr h
  · exact (h hx.2).elim

private theorem total_luzin (hL : IsLuzinSet L) (hF : Surjective F) :
    IsLuzinSet (total L F V) := by
  refine ⟨fun h ↦ hL.not_countable (h.mono subset_union_left), fun M hM ↦ ?_⟩
  obtain ⟨S, hS, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  have h (N : Set X) (hn : N ∈ S) : (total L F V ∩ N).Countable := by
    obtain ⟨a, ha⟩ := hF ⟨closure N, isClosed_closure, (hS N hn).closure⟩
    refine (countable_trace L F V hL a).mono (inter_subset_inter_right _ ?_)
    exact fun x hx ↦ mem_iUnion₂.mpr ⟨a, mem_Iic.mpr le_rfl, by rw [ha]; exact subset_closure hx⟩
  refine (hc.biUnion h).mono ?_
  rintro x ⟨hx, hm⟩
  obtain ⟨N, hn, hN⟩ := hs hm
  exact mem_iUnion₂.mpr ⟨N, hn, hx, hN⟩

private theorem total_extends [MeasurableSpace X] [BorelSpace X] [T1Space X] (hL : IsLuzinSet L)
    (hV : ∀ U : ℕ → Set X, (∀ n, MeasurableSet (U n)) → ∃ a, V a = U) :
    ExtendsCovers (total L F V) := by
  intro U hm h
  obtain ⟨a, rfl⟩ := hV U hm
  let M := forbidden F a
  let S := L ∪ before L F V a
  have hf : MeasurableSet M :=
    MeasurableSet.biUnion (OmegaOne.countable_Iic a) fun b _ ↦ (F b).property.1.measurableSet
  have hs : (S ∩ M).Countable := by
    rw [show S = L ∪ before L F V a from rfl, union_inter_distrib_right]
    exact (hL.countable_inter _ (meagre_forbidden F a)).union
      ((countable_before L F V a).mono inter_subset_left)
  refine ⟨S ∪ Mᶜ, total_subset L F V a, ?_, (meagre_forbidden F a).mono ?_,
    (step L F V a).2 ?_⟩
  · rw [show S ∪ Mᶜ = (S ∩ M) ∪ Mᶜ from by tauto_set]
    exact hs.measurableSet.union hf.compl
  · exact fun x hx ↦ by_contra fun hxm ↦ hx (Or.inr hxm)
  · intro A hA
    refine h A (hA.trans (union_subset (union_subset subset_union_left ?_) ?_))
    · intro x hx
      obtain ⟨b, hb⟩ := mem_iUnion.mp hx
      exact Or.inr (mem_iUnion.mpr ⟨b, hb⟩)
    exact (subset_iUnion (fun b ↦ (additions L F V b : Set X)) a).trans subset_union_right

end Construction

/-- Under CH, every Luzin subset of a second-countable T₁ space has a Luzin enlargement
on which every countable Borel family covering the finite sets extends to a comeager
Borel superset. -/
theorem exists_extension [TopologicalSpace X] [MeasurableSpace X]
    [SecondCountableTopology X] [T1Space X] [BorelSpace X]
    (hCH : continuum.{0} = aleph 1) {L : Set X} (hL : IsLuzinSet L) :
    ∃ Y : Set X, L ⊆ Y ∧ IsLuzinSet Y ∧ ExtendsCovers Y := by
  obtain ⟨F, hF⟩ := LuzinCH.exists_enumeration (X := X) hCH
  obtain ⟨W, hW⟩ := enumerate (X := X) hCH
  let V (a : OmegaOne) (n : ℕ) := (W a n).val
  refine ⟨total L F V, subset_union_left, total_luzin L F V hL hF,
    total_extends L F V hL ?_⟩
  intro U hU
  obtain ⟨a, ha⟩ := hW fun n ↦ ⟨U n, hU n⟩
  exact ⟨a, funext fun n ↦ congrArg Subtype.val (congrFun ha n)⟩

end TopologyByExample.GroupableLuzin
