/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Refine

/-!
# Local countability of the selected wings

Include the opposite-side length as a test and increase the length by one.
The opposite wings that can meet this neighbourhood then have fixed length,
and their coordinates through that length have countable ordinal bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

open Space

variable {A B : Set (Set Space)} {s t : Bool} {x y : F}

/-- Local countability for a family of sets without repetitions. -/
def Local (A : Set (Set Space)) : Prop :=
  ∀ p, ∃ U, IsOpen U ∧ p ∈ U ∧ {V ∈ A | (U ∩ V).Nonempty}.Countable

theorem Local.union (ha : Local A) (hb : Local B) : Local (A ∪ B) := by
  intro p
  obtain ⟨U, hu, hp, hc⟩ := ha p
  obtain ⟨W, hw, hp', hc'⟩ := hb p
  refine ⟨U ∩ W, hu.inter hw, ⟨hp, hp'⟩, (hc.union hc').mono ?_⟩
  rintro V ⟨ha | hb, z, ⟨hz, hz'⟩, hv⟩
  · exact Or.inl ⟨ha, z, hz, hv⟩
  exact Or.inr ⟨hb, z, hz', hv⟩

theorem local_link (hd : A.PairwiseDisjoint id) (e : Edge) :
    ∃ U, IsOpen U ∧ link e ∈ U ∧ {V ∈ A | (U ∩ V).Nonempty}.Countable := by
  refine ⟨{link e}, open_link _, rfl, Set.Subsingleton.countable ?_⟩
  rintro U ⟨hu, _, rfl, he⟩ V ⟨hv, _, rfl, he'⟩
  exact Classical.byContradiction fun h ↦ disjoint_left.mp (hd hu hv h) he he'

private theorem Edge.bound (e : Edge) {i : ℕ} (hi : i + 1 < e.len) (hne : s ≠ t) :
    e.ends s i < max (e.ends t i) (e.ends t (i + 1)) := by
  cases s <;> cases t
  · exact (hne rfl).elim
  · exact (e.twist i ((Nat.lt_succ_self _).trans hi)).1.trans_le (le_max_left _ _)
  · exact ((e.twist i ((Nat.lt_succ_self _).trans hi)).2 hi).trans_le (le_max_right _ _)
  exact (hne rfl).elim

namespace Chosen

variable (C : Chosen)

private theorem bound (hne : s ≠ t)
    (h : (wing t x (C.g s x + 1) {C.g s} ∩ C.W s y).Nonempty) :
    C.g s y = C.g s x ∧ ∀ j < C.g s x, y j < max (x j) (x (j + 1)) := by
  obtain ⟨(⟨u, z⟩ | e), hp, hq⟩ := h
  · exact (hne (hq.1.trans hp.1.symm)).elim
  have hg : C.g s y = C.g s x :=
    (hq.2.2 _ (C.demands s y)).symm.trans (hp.2.2 _ (Finset.mem_singleton_self _))
  refine ⟨hg, fun j hj ↦ ?_⟩
  have hj' := Nat.succ_lt_succ hj
  rw [hq.2.1 j (hj.trans_eq hg.symm), hp.2.1 j (Nat.lt_succ_of_lt hj), hp.2.1 _ hj']
  exact e.bound (hj'.trans_le hp.1) hne

private theorem opposite (hne : s ≠ t) (x : F) :
    ∃ U, IsOpen U ∧ vertex t x ∈ U ∧
      {V ∈ range (C.W s) | (U ∩ V).Nonempty}.Countable := by
  classical
  let n := C.g s x
  let B (j : Fin n) := max (x j) (x (j.val + 1))
  have : ∀ j : Fin n, Countable (Iio (B j)) :=
    fun j ↦ (OmegaOne.countable_Iio _).to_subtype
  let f (r : ∀ j : Fin n, Iio (B j)) : F :=
    fun i ↦ if hi : i < n then (r ⟨i, hi⟩).val else ⊥
  have hfit : Fits x (n + 1) {C.g s} :=
    (fits_empty x (Nat.zero_lt_succ n)).add _ fun y h ↦
      C.constant (h.shorten (Nat.le_succ n))
  refine ⟨_, hfit.opened t, centre _ _ _ _, (countable_range (fun r ↦ C.W s (f r))).mono ?_⟩
  rintro V ⟨⟨y, rfl⟩, h⟩
  obtain ⟨he, hb⟩ := C.bound hne h
  let r (j : Fin n) : Iio (B j) := ⟨y j, hb j j.isLt⟩
  refine ⟨r, (C.equal ?_).symm⟩
  intro i hi
  rw [he] at hi
  simp only [f, r, dite_eq_left (show i < n from hi)]

theorem locally_countable (s : Bool) : Local (range (C.W s)) := by
  rintro (⟨t, x⟩ | e)
  · by_cases he : s = t
    · subst t
      refine ⟨_, C.opened s x, C.mem s x, (countable_singleton (C.W s x)).mono ?_⟩
      rintro V ⟨hv, p, hp, hp'⟩
      by_contra h
      exact disjoint_left.mp (C.pairwise _ hv (mem_range_self _) h) hp' hp
    exact C.opposite he x
  exact local_link (C.pairwise s) e

end Chosen

end TopologyByExample.ScreenableWings
