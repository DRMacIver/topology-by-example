/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsTests

/-!
# Choosing one row for countably many simultaneous tests

Each finite prescription on old rows leaves infinitely many disjoint
tuples. The selection lemma can be applied to all these restrictions
at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Test

/-- The restrictions of a test to given patterns on a countable set of rows
form a countable family. -/
theorem countable_restrictions (T : Test) {Y : Set Cantor} (hc : Y.Countable) :
    (T.restrictions Y).Countable := by
  let H (A : Set Cantor) (u : A → Fin T.m → Bool) :=
    {s ∈ T.family | ∀ x : A, x.val ∈ cyl (u x) s}
  refine ((countable_ofPred_finite_subset hc).biUnion
    (t := fun A _ ↦ range (H A)) fun A h ↦ ?_).mono ?_
  · have : Finite A := h.1.to_subtype
    exact countable_range _
  rintro _ ⟨A, ha, hf, u, rfl⟩
  refine mem_iUnion₂.mpr ⟨A, ⟨hf, ha⟩, fun y ↦ u y.val, ?_⟩
  ext s
  simp [H, hits, Subtype.forall]

/-- All but finitely many of the tuples miss a prescribed support. -/
def Avoids (T : Test) (I : Set Ω) : Prop :=
  {s ∈ T.family | ¬ Disjoint (range s) I}.Finite

/-- Every test avoids the empty support. -/
theorem avoids_empty (T : Test) : T.Avoids ∅ := by simp [Avoids]

/-- A restriction on finitely many old rows still leaves infinitely many
choices disjoint from the prescribed support. -/
theorem remaining {T : Test} {Y : Set Cantor} {I : Set Ω} (hf : T.Full Y)
    (ha : T.Avoids I) {F} (hF : F ∈ T.restrictions Y) :
    {s ∈ F | Disjoint (range s) I}.Infinite := by
  obtain ⟨A, hs, hA, u, rfl⟩ := hF
  refine ((hf A hs hA u).sdiff (show {s ∈ T.family | ¬Disjoint (range s) I}.Finite from ha)).mono ?_
  rintro s ⟨hm, hn⟩
  exact ⟨hm, Classical.byContradiction fun h ↦ hn ⟨hm.1, h⟩⟩

end Test

/-- Given countably many tests and countably many old rows for each test,
one more row can be adjoined meeting every extension requirement. -/
theorem exists_extra {ι : Type} [Countable ι] (T : ι → Test) (Y : ι → Set Cantor)
    (a : Ω) (I : Set Ω) (hi : I ⊆ Iio a)
    (hc : ∀ i, (Y i).Countable) (hf : ∀ i, (T i).Full (Y i))
    (hb : ∀ i, (T i).Below a) (ha : ∀ i, (T i).Avoids I) :
    ∃ x ∈ PowBelow a, I ⊆ support x ∧ ∀ i, (T i).Full (insert x (Y i)) := by
  classical
  have (i : ι) : Countable ((T i).restrictions (Y i)) :=
    ((T i).countable_restrictions (hc i)).to_subtype
  let R := Σ i : ι, ↥((T i).restrictions (Y i))
  rcases isEmpty_or_nonempty R with h | h
  · refine ⟨fun j ↦ decide (j ∈ I), fun j hj ↦ decide_eq_false (fun hm ↦ (hi hm).not_ge hj),
      fun j hj ↦ decide_eq_true hj, fun i ↦ ?_⟩
    exact (h.false ⟨i, _, ∅, empty_subset _, finite_empty, fun _ _ ↦ false, rfl⟩).elim
  obtain ⟨e, he⟩ := exists_surjective_nat R
  have sub (n : ℕ) : (e n).2.val ⊆ (T (e n).1).family := by
    obtain ⟨A, -, -, u, hF⟩ := (e n).2.property
    rw [hF]
    exact fun _ h ↦ h.1
  obtain ⟨x, hx, hxI, hs⟩ := exists_selection a I (fun _ h ↦ hi h)
    (fun n ↦ (T (e n).1).m) (fun n ↦ (e n).2.val) (fun n ↦ (T (e n).1).pos)
    (fun n s h ↦ (T _).inj s (sub n h)) (fun n s h ↦ hb _ s (sub n h))
    (fun n ↦ (T _).disj.mono (sub n))
    (fun n ↦ Test.remaining (hf _) (ha _) (e n).2.property)
  have aux (r : R) (b : Fin (T r.1).m → Bool) :
      {s ∈ r.2.val | x ∈ cyl b s}.Infinite := by
    obtain ⟨n, rfl⟩ := he r
    exact hs n b
  exact ⟨x, hx, fun _ h ↦ hxI _ h, fun i ↦ (hf i).insert fun F hF b ↦ aux ⟨i, F, hF⟩ b⟩

end TopologyByExample.DiamondRows
