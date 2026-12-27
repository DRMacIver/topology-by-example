/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBounds

/-!
# Families of saturated sets that can be avoided simultaneously

Fix a closed set `A`. Consider a family of saturated sets closed under finite
unions whose members have dense complements in `A`. A countable union of its
members still has dense complement in `A`, by the argument of He and Zhang
(arXiv:2610.17759, Lemma 4.2). For a maximal such family, every saturated
set outside the family contains a relatively open part of `A` after removing
one member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentScott

variable {X : Type*} [TopologicalSpace X] {A : Set X} {I : Set (Set X)}

/-- A family of saturated sets closed under finite unions, each with dense
complement in `A`. -/
structure Avoidable (A : Set X) (I : Set (Set X)) : Prop where
  /-- The empty union is allowed. -/
  empty_mem : ∅ ∈ I
  /-- Pairs of members can be avoided simultaneously. -/
  union_mem : ∀ {B C}, B ∈ I → C ∈ I → B ∪ C ∈ I
  /-- Every member is upper in the specialization order. -/
  saturated : ∀ {B}, B ∈ I → IsSaturated B
  /-- No member covers any nonempty relatively open part of `A`. -/
  avoid : ∀ {B}, B ∈ I → ∀ U, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ B

/-- There is a maximal family of saturated sets that can be avoided in every
nonempty relatively open set, finitely many at a time. -/
theorem exists_maximal_avoidable (A : Set X) : ∃ I, Maximal (Avoidable A) I := by
  let P := {I : Set (Set X) | Avoidable A I}
  have chain (c : Set (Set (Set X))) (hc : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ J ∈ P, ∀ I ∈ c, I ⊆ J := by
    obtain ⟨J, hj⟩ := hne
    refine ⟨⋃₀ c, ⟨mem_sUnion.mpr ⟨J, hj, (hc hj).empty_mem⟩, ?_, ?_, ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    · intro B C hb hC
      obtain ⟨I, hi, hbi⟩ := mem_sUnion.mp hb
      obtain ⟨K, hk, hck⟩ := mem_sUnion.mp hC
      rcases hd.total hi hk with h | h
      · exact mem_sUnion.mpr ⟨K, hk, (hc hk).union_mem (h hbi) hck⟩
      · exact mem_sUnion.mpr ⟨I, hi, (hc hi).union_mem hbi (h hck)⟩
    · intro B hb
      obtain ⟨I, hi, hbi⟩ := mem_sUnion.mp hb
      exact (hc hi).saturated hbi
    · intro B hb
      obtain ⟨I, hi, hbi⟩ := mem_sUnion.mp hb
      exact (hc hi).avoid hbi
  have h₀ : ({∅} : Set (Set X)) ∈ P := by
    refine ⟨rfl, ?_, ?_, ?_⟩
    · rintro _ _ rfl rfl
      simp
    · rintro _ rfl
      exact isSaturated_iff_forall_specLE.mpr (by simp)
    · rintro _ rfl _ _ ⟨x, hx⟩ h
      exact h hx
  obtain ⟨I, _, hm⟩ := zorn_subset_nonempty P chain _ h₀
  exact ⟨I, hm⟩

/-- A saturated set outside a maximal family contains all points of a nonempty
relatively open set except possibly those in a member of the family. -/
theorem cover_of_notMem (hm : Maximal (Avoidable A) I) {C : Set X}
    (hs : IsSaturated C) (hn : C ∉ I) :
    ∃ B ∈ I, ∃ U, IsOpen U ∧ (A ∩ U).Nonempty ∧ A ∩ U ⊆ B ∪ C := by
  by_contra! h
  let J := {D : Set X | IsSaturated D ∧ ∃ B ∈ I, D ⊆ B ∪ C}
  have hj : Avoidable A J := by
    refine ⟨⟨isSaturated_iff_forall_specLE.mpr (by simp), ∅, hm.prop.empty_mem,
      empty_subset _⟩, ?_, fun h ↦ h.1, ?_⟩
    · rintro D E ⟨hd, B, hb, hdb⟩ ⟨he, F, hf, hef⟩
      refine ⟨hd.union he, B ∪ F, hm.prop.union_mem hb hf, union_subset ?_ ?_⟩
      · exact hdb.trans (union_subset_union_left _ subset_union_left)
      · exact hef.trans (union_subset_union_left _ subset_union_right)
    · rintro _ ⟨_, B, hb, hsub⟩ U ho hne hcov
      exact h B hb U ho hne (hcov.trans hsub)
  have hsub : I ⊆ J := fun B hb ↦ ⟨hm.prop.saturated hb, B, hb, subset_union_left⟩
  exact hn ((hm.eq_of_le hj hsub).symm ▸
    (show C ∈ J from ⟨hs, ∅, hm.prop.empty_mem, subset_union_right⟩))

/-- The family contains unions indexed by finite sets. -/
theorem Avoidable.biUnion_mem (hi : Avoidable A I) {ι : Type*} {F : Set ι} (hf : F.Finite)
    {B : ι → Set X} (hb : ∀ i ∈ F, B i ∈ I) : (⋃ i ∈ F, B i) ∈ I := by
  induction F, hf using Set.Finite.induction_on with
  | empty => simpa using hi.empty_mem
  | @insert i F _ _ ih =>
    rw [biUnion_insert]
    exact hi.union_mem (hb i (mem_insert _ _)) (ih fun j hj ↦ hb j (mem_insert_of_mem _ hj))

/-- A countable union of members still has dense complement in `A`. -/
theorem Avoidable.avoid_seq [CoreCompactSpace X] [ScottTopologySpace X]
    (hi : Avoidable A I) (ha : IsClosed A) (B : ℕ → Set X) (hb : ∀ i, B i ∈ I)
    {U : Set X} (ho : IsOpen U) (hne : (A ∩ U).Nonempty) :
    ∃ d ∈ A ∩ U, ∀ i, d ∉ B i := by
  obtain ⟨x, hxa, hx⟩ := hne
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  have step (n : ℕ) : ∃ z ∈ A ∩ V, z ∉ ⋃ i ∈ Iic n, B i :=
    Set.not_subset.mp (hi.avoid (hi.biUnion_mem (finite_Iic n) (fun i _ ↦ hb i))
      V hv ⟨x, hxa, hxv⟩)
  choose a ham hbad using step
  obtain ⟨d, hd, hl⟩ := exists_lower_bound ho hw a (fun n ↦ (ham n).2)
  obtain ⟨j, _, hj⟩ := hl 0
  refine ⟨d, ⟨closure_minimal (singleton_subset_iff.mpr (ham j).1) ha hj, hd⟩, ?_⟩
  intro i hdi
  obtain ⟨k, hk, hdk⟩ := hl i
  exact hbad k (mem_iUnion₂.mpr ⟨i, hk,
    isSaturated_iff_forall_specLE.mp (hi.saturated (hb i)) d hdi _ hdk⟩)

/-- After removing one member of the family, every remaining point in `V` shares
lower bounds in `U` with a set of points outside the family. -/
theorem Avoidable.remove_bad [ScottTopologySpace X] (hi : Avoidable A I) (ha : IsClosed A)
    {V U : Set X} (hu : IsOpen U) (hw : WayBelowOpen V U) :
    ∃ B ∈ I, ∀ x ∈ A ∩ V, x ∉ B → saturation (U ∩ closure {x}) ∉ I := by
  let bad := {x ∈ A ∩ V | saturation (U ∩ closure {x}) ∈ I}
  obtain ⟨F, hf, hs, hr⟩ := finiteLowerCovers
    (fun _ hx _ hy ↦ closure_minimal (singleton_subset_iff.mpr hx) ha hy) hu hw bad
    (fun _ h ↦ h.1)
  refine ⟨⋃ r ∈ F, saturation (U ∩ closure {r}), hi.biUnion_mem hf (fun _ h ↦ (hs h).2),
    fun x hx hn hb ↦ ?_⟩
  obtain ⟨r, hrf, w, hw', hwx, hwr⟩ := hr x ⟨hx, hb⟩
  exact hn (mem_iUnion₂.mpr ⟨r, hrf, mem_saturation_iff.mpr ⟨w, ⟨hw'.2, hwr⟩, hwx⟩⟩)

end TopologyByExample.CoherentScott
