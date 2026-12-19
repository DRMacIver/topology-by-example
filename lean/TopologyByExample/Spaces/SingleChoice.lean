/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SingleSupports
public import TopologyByExample.Spaces.ColouredGuess

/-!
# Realizing a single choice at a diamond guess

For each request to avoid finitely many supports and points, put the
chosen omission, its code and indices for a finite bound below one common
ordinal. At a guess closed under these bounds we can exhaust the earlier
ordinals while choosing omissions supported by earlier stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Order Filter

namespace TopologyByExample.Coloured.Single

open OrdinalCombinatorics

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem common_bound (D : ℕ → Finset I → Set I) (hd : ∀ m F, (D m F).Countable)
    (b : I) : ∃ c : I, ∀ m (F : Finset I), (↑F : Set I) ⊆ Iic b → D m F ⊆ Iio c := by
  have hb : (Iic b).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio b)).insert b
  let G := {F : Finset I | (↑F : Set I) ⊆ Iic b}
  have hg : G.Countable := by
    refine ((countable_ofPred_finite_subset hb).preimage
      (f := fun F : Finset I ↦ (↑F : Set I)) Finset.coe_injective).mono ?_
    exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
  have : Countable G := hg.to_subtype
  have hc : (⋃ m, ⋃ F : G, D m F.val).Countable :=
    countable_iUnion fun m ↦ countable_iUnion fun F ↦ hd _ _
  obtain ⟨c, h⟩ := exists_bound_of_countable hc
  exact ⟨c, fun m F hF _ hx ↦ h (mem_iUnion₂.mpr ⟨m, ⟨F, hF⟩, hx⟩)⟩

/-- The omission families have a guess admitting a single admissible choice
per inning, good over all the supports preceding that guess. -/
theorem realise (o : Oracle) (A : I → Set I) (hA : ∀ i, (A i).Countable)
    (U : ℕ → Set (Set I))
    (hu : ∀ m, ∀ s ∈ U m, ∃ F : Finset I, (s \ ⋃ i ∈ F, A i).Finite)
    (he : ∀ m (F B : Finset I), ∃ s ∈ U m, Disjoint ((⋃ i ∈ F, A i) ∪ ↑B) s) :
    ∃ (a : I) (V : ℕ → Set (Set I)), o.g a = Guess.covers V ∧ (∀ m, V m ⊆ U m) ∧
      ∃ S : ℕ → Set I, (∀ m, S m ∈ V m) ∧ Admissible S (A '' Iio a) ∧
        Good S (A '' Iio a) := by
  classical
  have hc (m : ℕ) (s : Set I) (hs : s ∈ U m) : s.Countable := by
    obtain ⟨F, hf⟩ := hu m s hs
    refine (hf.countable.union (F.countable_toSet.biUnion fun i _ ↦ hA i)).mono ?_
    intro x hx
    by_cases h : x ∈ ⋃ i ∈ F, A i
    · exact Or.inr h
    exact Or.inl ⟨hx, h⟩
  choose v hv hw using fun m F ↦ he m F F
  choose G hG using fun m F ↦ hu m _ (hv m F)
  let D (m : ℕ) (F : Finset I) := insert (o.code m (v m F)) (v m F ∪ ↑(G m F))
  have hd (m : ℕ) (F : Finset I) : (D m F).Countable :=
    ((hc m _ (hv m F)).union (G m F).countable_toSet).insert _
  choose f hf using common_bound D hd
  obtain ⟨a, V, hl, ha, hg, hV, hcode⟩ := o.covers U hc f
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, hl.bot_lt⟩
  let F (m : ℕ) := (Finset.range m).image fun j ↦ (e j).val
  have hsub (m : ℕ) : D m (F m) ⊆ Iio a := by
    let b := (F m).sup id
    have hba : b < a := by
      refine (Finset.sup_lt_iff hl.bot_lt).mpr fun i hi ↦ ?_
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact (e j).property
    have hF : (↑(F m) : Set I) ⊆ Iic b := fun _ hi ↦ Finset.le_sup (f := id) hi
    exact (hf b m (F m) hF).trans (Iio_subset_Iio (ha b hba).le)
  have exhaust (i : I) (hi : i < a) : ∀ᶠ m in atTop, i ∈ F m := by
    obtain ⟨j, hj⟩ := he ⟨i, hi⟩
    filter_upwards [eventually_gt_atTop j] with m hm
    exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hm, by rw [hj]⟩
  refine ⟨a, V, hg, hV, fun m ↦ v m (F m), ?_, ⟨?_, ?_⟩, ?_⟩
  · exact fun m ↦ hcode m _ (hv m _) (hsub m (mem_insert _ _))
  · intro m
    refine ⟨(G m (F m)).image A, ?_, (hG m (F m)).subset ?_⟩
    · intro t ht
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ht
      exact ⟨i, hsub m (mem_insert_of_mem _ (Or.inr hi)), rfl⟩
    rintro x ⟨hx, hn⟩
    refine ⟨hx, fun h ↦ hn ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact ⟨A i, Finset.mem_image.mpr ⟨i, hi, rfl⟩, hxi⟩
  · intro x
    by_cases hx : x < a
    · filter_upwards [exhaust x hx] with m hm
      exact fun hn ↦ disjoint_left.mp (hw m (F m)) (Or.inr hm) hn
    exact Eventually.of_forall fun m hn ↦ hx (hsub m (mem_insert_of_mem _ (Or.inl hn)))
  intro E hE N
  have hfit (t : Set I) (ht : t ∈ E) : ∀ᶠ m in atTop, t ⊆ ⋃ i ∈ F m, A i := by
    obtain ⟨i, hi, rfl⟩ := hE ht
    filter_upwards [exhaust i hi] with m hm
    exact subset_biUnion_of_mem hm
  obtain ⟨m, hm, h⟩ := ((eventually_ge_atTop N).and
    ((eventually_all_finite E.finite_toSet).mpr hfit)).exists
  refine ⟨m, hm, (hw m (F m)).mono_left ?_⟩
  rintro x ⟨t, ht, hx⟩
  exact Or.inl (h t ht hx)

end TopologyByExample.Coloured.Single
