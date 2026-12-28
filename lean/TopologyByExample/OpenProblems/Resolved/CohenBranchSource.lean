/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchTree

/-!
# Local descriptions of direction numbers

The relation contains an observation and a number if every realisation
is off the node and gives that number as a possible direction. Similarly,
sufficiency for a test means that every realisation passes it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

variable {X J T : Type}

/-- Descriptions of the readings and possible directions. -/
structure Source (X J T : Type) where
  /-- Actual branch coordinates. -/
  val : X ≃ (OmegaOne → J)
  /-- The interval or singleton used in a test. -/
  inside : J → T → Prop
  /-- A coordinate in the compact embedding. -/
  read : (Stem J → Ink) → X → Stem J → J
  /-- The number is a possible direction at the given node. -/
  close : (Stem J → Ink) → X → Stem J → ℕ → Prop
  /-- Directions use only earlier labels. -/
  input : ∀ f g t, (∀ j : Iio t.1, f (initial t j) = g (initial t j)) →
    ∀ x n, close f x t n ↔ close g x t n
  /-- The reading can additionally use the current label. -/
  output : ∀ f g t, (∀ u ∈ locations t, f u = g u) → ∀ x, read f x t = read g x t
  /-- A disjoint pair of tests at two possible continuations. -/
  apart : ∀ a, ∃ b u w, inside b u ∧ inside a w ∧ ∀ c, inside c u → ¬ inside c w

namespace Source

variable (D : Source X J T)

/-- The test corresponding to an observation. -/
def test (f : Stem J → Ink) (x : X) (q : Stem J × T) : Prop :=
  D.inside (D.read f x q.1) q.2

/-- Direction and observation relations for the joint construction. -/
def plan [Countable T] : Plan (Stem J) T where
  dir f t := {p | p.1.1 ∈ locations t ∧
    ∀ x, raw D.val D.inside x p.1 → D.close f x t p.2}
  safe f q := {u | u.1 ∈ locations q.1 ∧ ∀ x, raw D.val D.inside x u → D.test f x q}
  small _ t := by
    apply (((locations_small t).prod countable_univ).prod countable_univ).mono
    exact fun _ h ↦ ⟨⟨h.1, trivial⟩, trivial⟩
  narrow _ q := by
    apply ((locations_small q.1).prod countable_univ).mono
    exact fun _ h ↦ ⟨h.1, trivial⟩

/-- The relations can be used in the fresh-row recursion. -/
theorem causal [Nonempty J] [Countable T] (s : Schedule (stem D.val)) :
    Causal s D.plan where
  dir b t f g h := by
    have hh := D.input f g t fun j ↦ h _ (earlier_initial s b t j)
    ext p
    simp only [plan, mem_ofPred_eq, hh]
  safe b q f g h := by
    have hh := D.output f g q.1 (by
      rintro _ (he | ⟨j, rfl⟩)
      · exact h _ (le_of_eq (congrArg (fun u ↦ s.time (b, u)) he))
      exact h _ (earlier_initial s b _ j).le)
    ext p
    simp only [plan, test, mem_ofPred_eq, hh]

/-- Two continuations that coincide below an omitted node. -/
theorem alternative (s : Schedule (stem D.val)) (b : Bool) (f : Stem J → Ink)
    (x : X) (K : Set (Stem J)) (hk : K.Countable) :
    ∃ y q r, raw D.val D.inside y q ∧ raw D.val D.inside x r ∧
      q.1 ∉ K ∧ (∀ z, D.test f z q → ¬ D.test f z r) ∧
      ∀ u, raw D.val D.inside y u → s.time (b, u.1) < s.time (b, q.1) →
        raw D.val D.inside x u := by
  obtain ⟨i, hi⟩ := omitted D.val x hk
  obtain ⟨c, u, w, hc, hw, hd⟩ := D.apart (D.val x i)
  let y := D.val.symm (update (D.val x) i c)
  have he : D.val y = update (D.val x) i c := D.val.apply_symm_apply _
  have ht (j : OmegaOne) (hj : j ≤ i) : stem D.val y j = stem D.val x j :=
    congrArg (Sigma.mk j) (funext fun k ↦ by
      rw [he, update_of_ne (lt_of_lt_of_le (mem_Iio.mp k.property) hj).ne])
  refine ⟨y, (stem D.val x i, u), (stem D.val x i, w), ⟨ht i le_rfl, ?_⟩, ⟨rfl, hw⟩,
    hi, fun z ↦ hd _, fun q hq hl ↦ ?_⟩
  · change D.inside (D.val y i) u
    rwa [he, update_self]
  have hj : q.1.1 < i := by
    have hm : StrictMono (fun j ↦ s.time (b, stem D.val y j)) := fun _ _ h ↦ s.earlier b y _ _ h
    apply hm.lt_iff_lt.mp
    simpa only [hq.1, ht i le_rfl] using hl
  refine ⟨(ht _ hj.le).symm.trans hq.1, ?_⟩
  have hin := hq.2
  rwa [he, update_of_ne hj.ne] at hin

/-- A local observation lemma gives the finite-exception property. -/
theorem adequate [Countable T] (f : Stem J → Ink)
    (along : ∀ x i, D.read f x (stem D.val x i) = D.val x i)
    (localise : ∀ (x : X) (q : Stem J × T), D.test f x q →
      ∀ j : Iio q.1.1, stem D.val x j.val = initial q.1 j → D.val x j.val ≠ q.1.2 j →
        ∃ w, raw D.val D.inside x (initial q.1 j, w) ∧
          ∀ y, raw D.val D.inside y (initial q.1 j, w) → D.test f y q) :
    Adequate D.plan f (raw D.val D.inside) (D.test f) (common D.val) where
  sound _ _ h := h.2
  ample Y K hm q := by
    apply (exceptional hm q.1).subset
    rintro x ⟨hx, ht, hn⟩
    refine ⟨hx, ?_⟩
    rintro (⟨j, hj, hv, hk⟩ | ⟨he, hk⟩)
    · obtain ⟨w, hw, hw'⟩ := localise x q ht j hj hv
      exact hn ⟨(initial q.1 j, w), ⟨Or.inr (mem_range_self j), hw'⟩, hk, hw⟩
    apply hn
    refine ⟨q, ⟨Or.inl rfl, fun y hy ↦ ?_⟩, hk, he, ?_⟩
    · have hh := along y q.1.1
      rw [hy.1] at hh
      exact (congrArg (fun c ↦ D.inside c q.2) hh).mpr hy.2
    have hh := along x q.1.1
    rw [he] at hh
    exact (congrArg (fun c ↦ D.inside c q.2) hh).mp ht

end Source

end TopologyByExample.OpenProblems.Resolved.CohenProducts
