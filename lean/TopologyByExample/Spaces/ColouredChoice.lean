/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredGuess

/-!
# Finding the finite selections in a guess

Bound the codes of all selected responses to finite sets of indices up to
each countable ordinal. A guess at a stage closed under these bounds includes
the responses needed to exhaust all earlier indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Order

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem bound_codes (o : Oracle) (v : ℕ → Finset I → Options) (b : I) :
    ∃ c : I, ∀ m (F : Finset I), (↑F : Set I) ⊆ Iic b → ∀ s ∈ v m F, o.code m s < c := by
  have hb : (Iic b).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio b)).insert b
  let G := {F : Finset I | (↑F : Set I) ⊆ Iic b}
  have hg : G.Countable := by
    refine ((countable_ofPred_finite_subset hb).preimage
      (f := fun F : Finset I ↦ (↑F : Set I)) Finset.coe_injective).mono ?_
    exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
  have : Countable G := hg.to_subtype
  let C := ⋃ m, ⋃ F : G, o.code m '' (↑(v m F.val) : Set (Set I))
  have hc : C.Countable := countable_iUnion fun m ↦ countable_iUnion fun F ↦
    (v m F.val).countable_toSet.image _
  obtain ⟨c, h⟩ := exists_bound_of_countable hc
  exact ⟨c, fun m F hF _ hs ↦ h (mem_iUnion₂.mpr
    ⟨m, ⟨F, hF⟩, mem_image_of_mem _ hs⟩)⟩

/-- Some guess contains finite choices avoiding all finite families of earlier supports
with room for arbitrarily many additional points. -/
theorem realise (o : Oracle) (A : I → Set I) (U : ℕ → Set (Set I))
    (hc : ∀ m, ∀ s ∈ U m, s.Countable)
    (he : ∀ m (F : Finset I), ∃ v : Options, (↑v : Set (Set I)) ⊆ U m ∧
      ∀ B : Finset I, B.card ≤ m → Avoid v ((⋃ i ∈ F, A i) ∪ ↑B)) :
    ∃ (a : I) (V : ℕ → Set (Set I)), o.g a = Guess.covers V ∧ (∀ m, V m ⊆ U m) ∧
      ∃ S : ℕ → Options, (∀ m, (↑(S m) : Set (Set I)) ⊆ V m) ∧ Good S (A '' Iio a) := by
  classical
  choose v hv hw using he
  choose f hf using bound_codes o v
  obtain ⟨a, V, hl, ha, hg, hV, hcode⟩ := o.covers U hc f
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, hl.bot_lt⟩
  let F (m : ℕ) := (Finset.range m).image fun j ↦ (e j).val
  refine ⟨a, V, hg, hV, fun m ↦ v m (F m), ?_, ?_⟩
  · intro m s hs
    let b := (F m).sup id
    have hba : b < a := by
      refine (Finset.sup_lt_iff hl.bot_lt).mpr fun i hi ↦ ?_
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact (e j).property
    have hF : (↑(F m) : Set I) ⊆ Iic b := fun _ hi ↦ Finset.le_sup (f := id) hi
    exact hcode m s (hv m (F m) hs) ((hf b m (F m) hF s hs).trans (ha b hba))
  · intro G hG k N
    have hex (t : Set I) (ht : t ∈ G) : ∃ j, A (e j).val = t := by
      obtain ⟨i, hi, rfl⟩ := hG ht
      obtain ⟨j, hj⟩ := he ⟨i, hi⟩
      exact ⟨j, by rw [hj]⟩
    choose! j hj using hex
    let m := max (max k N) (G.sup j + 1)
    refine ⟨m, (le_max_right k N).trans (le_max_left _ _), fun B hB ↦ ?_⟩
    have hkm : k ≤ m := (le_max_left k N).trans (le_max_left _ _)
    obtain ⟨s, hs, hd⟩ := hw m (F m) B (hB.trans hkm)
    refine ⟨s, hs, hd.mono_left (union_subset_union_left _ ?_)⟩
    rintro x ⟨t, ht, hx⟩
    have hfit : j t < m := (Nat.succ_le_succ (Finset.le_sup ht)).trans (le_max_right _ _)
    refine mem_iUnion₂.mpr ⟨(e (j t)).val,
      Finset.mem_image.mpr ⟨j t, Finset.mem_range.mpr hfit, rfl⟩, ?_⟩
    rwa [hj t ht]

end TopologyByExample.Coloured
