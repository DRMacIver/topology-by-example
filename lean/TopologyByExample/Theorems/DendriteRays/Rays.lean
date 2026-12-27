/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Directions

/-!
# Successive branch points of a dendrite

A ray of successive branch points has a common arc containing its
terms. Distinct branches adjacent to the same point are separated by
that point. This controls alternative continuations of a ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] {r p x y z : X} {a b : ℕ → X}

/-- Two distinct points with no branch strictly between them. -/
def Next (x y : X) : Prop :=
  x ≠ y ∧ ∀ p ∈ branches X, p ∈ arcHull x y → p = x ∨ p = y

/-- An infinite sequence of successive branches along a single arc.
Local betweenness is enough to keep the direction consistent. -/
structure BranchRay (a : ℕ → X) : Prop where
  /-- All terms are branch points. -/
  branch : ∀ n, a n ∈ branches X
  /-- Neighbouring terms are adjacent in the set of branches. -/
  step : ∀ n, Next (a n) (a (n + 1))
  /-- Each term after the first separates its two neighbours. -/
  turn : ∀ n, a (n + 1) ∈ arcHull (a n) (a (n + 2))

/-- The marked terms increase strictly in the rooted order. -/
def Rises (r : X) (a : ℕ → X) : Prop := ∀ ⦃m n : ℕ⦄, m < n → Strict r (a m) (a n)

variable [DendriteC2.Tree X]

omit [DendriteC2.Tree X] in
/-- Reversing the order of points preserves adjacency. -/
theorem Next.swap (h : Next x y) : Next y x :=
  ⟨h.1.symm, fun p hp he ↦ (h.2 p hp (by rwa [arcHull_comm])).symm⟩

/-- Distinct adjacent successors of a branch must go in distinct directions. -/
theorem Next.separated (hx : Next p x) (hy : Next p y) (hxb : x ∈ branches X)
    (hyb : y ∈ branches X) (h : x ≠ y) : p ∈ arcHull x y := by
  obtain ⟨hu, hv, hw⟩ := median_mem p x y
  by_cases he : p = median p x y
  · exact he.symm ▸ hw
  have hm : median p x y ∈ branches X := by
    by_cases h₁ : x = median p x y
    · exact h₁ ▸ hxb
    by_cases h₂ : y = median p x y
    · exact h₂ ▸ hyb
    exact branch_of_three he h₁ h₂ hu hv hw
  exact (h (((hx.2 _ hm hu).resolve_left (Ne.symm he)).symm.trans
    ((hy.2 _ hm hv).resolve_left (Ne.symm he)))).elim

/-- It suffices for each successive step to rise. -/
theorem rises_of_steps (h : ∀ n, Strict r (a n) (a (n + 1))) : Rises r a := by
  intro m n hmn
  induction n, hmn using Nat.le_induction with
  | base => exact h _
  | succ n _ ih => exact ih.trans (h _)

/-- Any root orienting the initial step orients the entire ray. -/
theorem BranchRay.rises (h : BranchRay a) (he : Strict r (a 0) (a 1)) : Rises r a := by
  apply rises_of_steps
  intro n
  induction n with
  | zero => exact he
  | succ n ih => exact along ih ⟨h.turn n, (h.step _).1⟩

/-- Every ray rises when rooted at its first point. -/
theorem BranchRay.from_start (h : BranchRay a) : Rises (a 0) a :=
  h.rises ⟨.root _ _, (h.step 0).1⟩

omit [DendriteC2.Tree X] in
/-- A rising sequence is weakly increasing. -/
theorem Rises.le (h : Rises r a) {m n : ℕ} (he : m ≤ n) : Under r (a m) (a n) := by
  rcases he.eq_or_lt with rfl | hl
  · exact .refl _ _
  exact (h hl).le

/-- A rising sequence is contained in one arc from its root. -/
theorem Rises.bound (h : Rises r a) : ∃ z, ∀ n, Under r (a n) z := by
  let B (n : ℕ) := above r (a n)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed B
    (fun i ↦ above_subset (h (Nat.lt_succ_self i)).le)
    (fun i ↦ ⟨a i, Under.refl _ _⟩) (closed_above _ _).isCompact
    (fun _ ↦ closed_above _ _)
  exact ⟨z, mem_iInter.mp hz⟩

/-- Consecutive branches along comparable continuations must agree. -/
theorem BranchRay.eq (ha : BranchRay a) (hb : BranchRay b) (h : a 0 = b 0)
    (hu : Rises r a) (hv : Rises r b)
    (hc : ∀ n, Under r (a n) (b n) ∨ Under r (b n) (a n)) : a = b := by
  funext n
  induction n with
  | zero => exact h
  | succ n ih =>
    by_contra hn
    have he := (ha.step n).separated (ih.symm ▸ hb.step n) (ha.branch _) (hb.branch _) hn
    have hs := hu (Nat.lt_succ_self n)
    rcases hc (n + 1) with hab | hba
    · exact hs.not_ge ((Under.refl _ _).convex hab he)
    apply (hv (Nat.lt_succ_self n)).not_ge
    rw [← ih]
    exact hba.convex (Under.refl _ _) he

end TopologyByExample.DendriteRays
