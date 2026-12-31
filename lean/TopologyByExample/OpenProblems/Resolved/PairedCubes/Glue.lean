/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Segments
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Gluing the new column

A countable chain of compatible segments gives the next column. If finite
tests can be met with unbounded support below the stage, the construction
also supplies a sequence for the chosen side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

/-- Countably many coordinates can be exhausted by finite lists. -/
theorem lists {X : Type} {S : Set X} (h : S.Countable) :
    ∃ F : ℕ → Finset X, (∀ n, ↑(F n) ⊆ S) ∧ ∀ p ∈ S, ∀ᶠ n in atTop, p ∈ F n := by
  let E := h.finiteExhaustion
  refine ⟨fun n ↦ (E.finite n).toFinset, ?_, ?_⟩
  · intro n
    rw [Finite.coe_toFinset]
    exact (subset_iUnion E n).trans E.iUnion_eq.subset
  · intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm.subset hp)
    filter_upwards [eventually_ge_atTop n] with m hm
    exact (E.finite m).mem_toFinset.mpr (E.mono hm hn)

/-- Earlier coordinate pairs form a countable set. -/
theorem countable_earlier (a : I) : {p : Coord | p.1 < a}.Countable := by
  apply ((Set.to_countable (Iio a)).prod (countable_univ (α := Bool))).mono
  intro p hp
  exact ⟨hp, mem_univ _⟩

variable {R : Seeds} {A : I → Col} {a : I} {W : Request} {s : Bool}

/-- A nested sequence of segments has a common extension. -/
theorem glue (X : ℕ → Segment R A a)
    (hm : ∀ n, (X n).bound ≤ (X (n + 1)).bound)
    (he : ∀ n, ∀ i < (X n).bound, (X (n + 1)).col i = (X n).col i) :
    ∃ x : Col, ∀ n, ∀ i < (X n).bound, x i = (X n).col i := by
  have hm' : Monotone fun n ↦ (X n).bound := monotone_nat_of_le_succ hm
  have h (i : I) (n m : ℕ) (hn : i < (X n).bound) (h : n ≤ m) :
      (X m).col i = (X n).col i := by
    induction m, h using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (he m i (hn.trans_le (hm' h))).trans ih
  choose! k hk using fun i : I ↦ fun hi : ∃ n, i < (X n).bound ↦ hi
  refine ⟨fun i ↦ (X (k i)).col i, fun n i hi ↦ ?_⟩
  rcases le_total n (k i) with hn | hn
  · exact h i _ _ hi hn
  · exact (h i _ _ (hk i ⟨n, hi⟩) hn).symm

/-- Agreement propagates downwards from an endpoint. -/
theorem Segment.lower (x : Segment R A a) (hc : Coherent R A a)
    (y : Col) (he : ∀ i < x.bound, y i = x.col i) (b : I) (hb : b ≤ x.bound) :
    Agrees R b y (A b) := by
  obtain ⟨z, hz, hez⟩ := x.fit
  have h : Agrees R b (A x.bound) (A b) := by
    rcases hb.eq_or_lt with h | h
    · rw [h]
      exact agrees_self _ _ _
    · exact hc _ x.lt _ h
  obtain ⟨w, hw, hew⟩ := h
  refine ⟨w + z, hw.add hz, fun i hi ↦ ?_⟩
  rw [he _ (hi.trans_le hb), hez _ (hi.trans_le hb), hew _ hi, Pi.add_apply, add_assoc]

/-- The selected sequence converges on all earlier coordinates and
annihilates the new column on the chosen side. -/
def Handles (R : Seeds) (A : I → Col) (a : I) (W : Request) (s : Bool) (x : Col) : Prop :=
  ∃ u : ℕ → Word, (∀ n, (s, u n) ∈ W) ∧ (∀ n, Below a (u n)) ∧
    (∀ p : Coord, p.1 < a → ∀ᶠ n in atTop, read R A s (u n) p = 0) ∧
    ∀ n, test (signed s x) (u n) = 0

/-- The next column for a specified side. -/
theorem next_column (hc : Coherent R A a) (ha : (Iio a).Nonempty) (W : Request) (s : Bool) :
    ∃ x : Col, (∀ b < a, Agrees R b x (A b)) ∧
      (Ready R A a W s → Handles R A a W s x) := by
  have : Nonempty (Iio a) := ha.to_subtype
  obtain ⟨k, hk⟩ := exists_surjective_nat (Iio a)
  obtain ⟨F, hf, he⟩ := lists (countable_earlier a)
  choose next hn using fun n : ℕ ↦ fun x : Segment R A a ↦
    x.step hc (k n).val (k n).property (F n) (fun _ hp ↦ hf n hp) W s
  let X : ℕ → Segment R A a := Nat.rec
    ⟨(k 0).val, (k 0).property, A (k 0).val, agrees_self _ _ _⟩ next
  obtain ⟨x, hx⟩ := glue X (fun n ↦ (hn n (X n)).1) (fun n ↦ (hn n (X n)).2.2.1)
  refine ⟨x, ?_, ?_⟩
  · intro b hb
    obtain ⟨n, heq⟩ := hk ⟨b, hb⟩
    apply (X (n + 1)).lower hc x (hx (n + 1))
    have hk' : (k n).val ≤ (X (n + 1)).bound := (hn n (X n)).2.1
    rwa [heq] at hk'
  · intro h
    have hstep (n : ℕ) : ∃ v, Below (X (n + 1)).bound v ∧ Meets R A W s (F n) v ∧
        test (signed s (X (n + 1)).col) v = 0 := (hn n (X n)).2.2.2 h
    choose u hu hm ht using hstep
    refine ⟨u, fun n ↦ (hm n).1, fun n i hi ↦ (hu n i hi).trans (X (n + 1)).lt, ?_, ?_⟩
    · intro p hp
      exact (he p hp).mono fun n hn ↦ (hm n).2 p hn
    · intro n
      rw [← ht n]
      exact test_eq fun i hi ↦ by simp only [signed, Pi.add_apply, hx (n + 1) i (hu n i hi)]

end TopologyByExample.OpenProblems.Resolved.PairedCubes
