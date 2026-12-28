/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteCompactGenerators
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A countable family of tests for open k-covers

Use maximal points to replace a compact subset by an antichain in a fixed
countable set. The antichain is compact since every T₁ subspace is Noetherian.
Finite unions of basic neighbourhoods of the countable set now suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X] {P A : Set X}

private def TestFamily (P A : Set X) :=
  {F : Set X | F ⊆ P ∧ F.Finite ∧ (∀ y ∈ F, ∃ a ∈ A, a ⤳ y) ∧
    ∀ y ∈ F, ∀ z ∈ F, y ⤳ z → y = z}

/-- Add one test point for a new maximal element if no previous one suffices. -/
private theorem extend_tests
    (hp : ∀ F ⊆ P, F.Finite → ∀ x, (∀ y ∈ F, ¬ y ⤳ x) →
      ∃ z ∈ P, x ⤳ z ∧ ∀ y ∈ F, ¬ y ⤳ z)
    (hm : ∀ a ∈ A, ∀ b ∈ A, a ⤳ b → b ⤳ a)
    (F : TestFamily P A) (a : X) (ha : a ∈ A) :
    ∃ G : TestFamily P A, F.val ⊆ G.val ∧ ∃ z ∈ G.val, a ⤳ z := by
  by_cases he : ∃ y ∈ F.val, a ⤳ y
  · exact ⟨F, Subset.rfl, he⟩
  obtain ⟨hf, hfin, hu, hsep⟩ := F.property
  have hne : ∀ y ∈ F.val, ¬ y ⤳ a := by
    intro y hy h
    obtain ⟨b, hb, hb'⟩ := hu y hy
    exact he ⟨y, hy, (hm b hb a ha (hb'.trans h)).trans hb'⟩
  obtain ⟨z, hz, haz, havoid⟩ := hp F.val hf hfin a hne
  refine ⟨⟨insert z F.val, insert_subset hz hf, hfin.insert z, ?_, ?_⟩,
    subset_insert _ _, z, mem_insert _ _, haz⟩
  · rintro _ (rfl | hy)
    · exact ⟨a, ha, haz⟩
    · exact hu _ hy
  rintro y (rfl | hy) w (rfl | hw) h
  · rfl
  · exact (he ⟨w, hw, haz.trans h⟩).elim
  · exact (havoid y hy h).elim
  · exact hsep y hy w hw h

private theorem replace_tests (hp : ∀ F ⊆ P, F.Finite → ∀ x, (∀ y ∈ F, ¬ y ⤳ x) →
      ∃ z ∈ P, x ⤳ z ∧ ∀ y ∈ F, ¬ y ⤳ z)
    (ha : A.Countable) (hm : ∀ a ∈ A, ∀ b ∈ A, a ⤳ b → b ⤳ a) :
    ∃ T ⊆ P, T1Space T ∧ ∀ a ∈ A, ∃ z ∈ T, a ⤳ z := by
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, empty_subset _, inferInstance, fun _ h ↦ h.elim⟩
  obtain ⟨f, hf⟩ := ha.exists_eq_range hn
  choose G hg hw using fun n F ↦ extend_tests hp hm F (f n) (hf.symm ▸ mem_range_self n)
  let start : TestFamily P A :=
    ⟨∅, empty_subset _, finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  let F : ℕ → TestFamily P A := Nat.rec start G
  have hmono : Monotone fun n ↦ (F n).val := monotone_nat_of_le_succ fun n ↦ hg n (F n)
  refine ⟨⋃ n, (F n).val, iUnion_subset fun n ↦ (F n).property.1,
    t1Space_iff_specializes_imp_eq.mpr ?_, fun a h ↦ ?_⟩
  · intro x y hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
    obtain ⟨j, hj⟩ := mem_iUnion.mp y.property
    exact Subtype.ext ((F (max i j)).property.2.2.2 _
      (hmono (le_max_left _ _) hi) _ (hmono (le_max_right _ _) hj)
      (hs.map continuous_subtypeVal))
  obtain ⟨n, rfl⟩ := (show a ∈ range f from hf ▸ h)
  obtain ⟨y, hy, hs⟩ := hw n (F n)
  exact ⟨y, mem_iUnion.mpr ⟨n+1, hy⟩, hs⟩

variable [NoInfiniteDiscreteSubspace X]

/-- Every compact set lies in the saturation of a compact subset of a fixed
countable set. -/
theorem compact_tests (hb : HasPointCountableBase X) :
    ∃ P : Set X, P.Countable ∧ ∀ K : Set X, IsCompact K →
      ∃ T ⊆ P, IsCompact T ∧ ∀ x ∈ K, ∃ y ∈ T, x ⤳ y := by
  obtain ⟨P, hp, hf⟩ := cofinal_tests hb
  refine ⟨P, hp, fun K hk ↦ ?_⟩
  obtain ⟨A, ha, hm, he⟩ := compact_cofinal hb hk
  obtain ⟨T, ht, ht₁, hu⟩ := replace_tests hf ha hm
  have : NoInfiniteDiscreteSubspace T := of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace T := noetherian
  refine ⟨T, ht, isCompact_iff_compactSpace.mpr inferInstance, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hxa⟩ := he x hx
  obtain ⟨y, hy, hay⟩ := hu a ha
  exact ⟨y, hy, hxa.trans hay⟩

/-- If all discrete subspaces are finite, a point-countable base suffices for
every open k-cover to admit a countable k-subcover. -/
theorem kLindelof (hb : HasPointCountableBase X) :
    CoverGames.CountableSubcover .compact X := by
  obtain ⟨P, hp, he⟩ := compact_tests hb
  obtain ⟨B, hb, hc⟩ := hb
  let L := ⋃ x ∈ P, {U ∈ B | x ∈ U}
  have hl : L.Countable := hp.biUnion fun x _ ↦ hc x
  constructor
  intro U hu
  let D := {F : Set (Set X) | (F.Finite ∧ F ⊆ L) ∧ ∃ V ∈ U, ⋃₀ F ⊆ V}
  have hd : D.Countable := (countable_ofPred_finite_subset hl).mono fun _ h ↦ h.1
  have := hd.to_subtype
  choose V hv hs using fun F : D ↦ F.property.2
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, fun K hk ↦ ?_⟩
  obtain ⟨T, ht, htk, hdom⟩ := he K hk
  obtain ⟨W, hw, htw⟩ := hu.2.2.2 T htk
  let C := {S ∈ L | S ⊆ W}
  have ho : ∀ S ∈ C, IsOpen S := by
    intro S h
    obtain ⟨x, _, hb', -⟩ := mem_iUnion₂.mp h.1
    exact hb.isOpen hb'
  have hcov : T ⊆ ⋃ S ∈ C, S := by
    intro x hx
    obtain ⟨S, hsb, hxs, hsw⟩ := hb.exists_subset_of_mem_open (htw hx) (hu.2.1 W hw)
    exact mem_iUnion₂.mpr ⟨S, ⟨mem_iUnion₂.mpr ⟨x, ht hx, hsb, hxs⟩, hsw⟩, hxs⟩
  obtain ⟨F, hf, hfin, htf⟩ := htk.elim_finite_subcover_image (b := C) (c := id) ho hcov
  have hfd : F ∈ D := ⟨⟨hfin, fun _ h ↦ (hf h).1⟩, W, hw,
    sUnion_subset fun _ h ↦ (hf h).2⟩
  let d : D := ⟨F, hfd⟩
  refine ⟨V d, mem_range_self d, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hdom x hx
  obtain ⟨S, hS, hsy⟩ := mem_iUnion₂.mp (htf hy)
  exact hxy.mem_open (hu.2.1 _ (hv d)) (hs d (mem_sUnion.mpr ⟨S, hS, hsy⟩))

end TopologyByExample.NoInfiniteDiscreteSubspace
