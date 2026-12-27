/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Rays
public import TopologyByExample.Theorems.MonotoneDendrites.Countable

/-!
# Countable families of rays and diagonal choices of directions

There are countably many rays bounded by a branch on their arc,
and countably many rays determined by finite initial segments. For any
countable family one can avoid all its sequences of extra-direction
tests, even when sampling at prescribed positions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] {r p x y z : X} {a b : ℕ → X}

/-- The set of all rays in a dendrite. -/
def rays (X : Type) [TopologicalSpace X] : Set (ℕ → X) := {a | BranchRay a}

/-- Rays rising towards a specified branch point beyond all their terms. -/
def bounded (X : Type) [TopologicalSpace X] : Set (ℕ → X) :=
  {a | BranchRay a ∧ ∃ z ∈ branches X, ∀ n, Under (a 0) (a n) z}

/-- No other ray agrees on the indicated initial segment. -/
def Determined (a : ℕ → X) (n : ℕ) : Prop :=
  ∀ b : ℕ → X, BranchRay b → (∀ i < n, b i = a i) → a = b

/-- Those rays determined by a finite initial segment. -/
def determined (X : Type) [TopologicalSpace X] : Set (ℕ → X) :=
  {a | BranchRay a ∧ ∃ n, Determined a n}

/-- The extra-direction test at position n+1. -/
def test (a : ℕ → X) (n : ℕ) : Prop := Fork (a n) (a (n + 1)) (a (n + 2))

/-- Avoid all tests in a countable family, using any prescribed sampling. -/
theorem diagonal {D : Set (ℕ → X)} (hD : D.Countable) (sample : ℕ → ℕ) :
    ∃ c : ℕ → Prop, ∀ a ∈ D, (∀ n, test a (sample n) ↔ c n) → False := by
  have : Countable D := hD
  obtain ⟨u, hu⟩ := Countable.exists_injective_nat D
  refine ⟨fun n ↦ ∀ x : D, u x = n → ¬ test x.val (sample n), fun a ha h ↦ ?_⟩
  let p : D := ⟨a, ha⟩
  have hn : ¬ test a (sample (u p)) := fun ht ↦ (h _).mp ht p rfl ht
  apply hn
  apply (h _).mpr
  intro x hx
  rw [hu hx]
  exact hn

variable [DendriteC2.Tree X]

/-- A ray containing every branch above its first term is determined
by the first two terms, since they fix its orientation. -/
theorem determined_of_terminal (ha : BranchRay a) (hu : Rises r a)
    (h : ∀ x ∈ branches X, Under r (a 0) x → ∃ n, x = a n) : Determined a 2 := by
  intro b hb he
  have h₀ := he 0 (by decide)
  have hv := hb.rises (r := r) (by rw [h₀, he 1 (by decide)]; exact hu (by decide))
  apply ha.eq hb h₀.symm hu hv
  intro n
  obtain ⟨m, hm⟩ := h _ (hb.branch n) (h₀ ▸ hv.le (Nat.zero_le n))
  rw [hm]
  exact (le_total n m).imp hu.le hu.le

/-- Starting point and a branch bound specify a ray uniquely. -/
theorem bounded_countable (X : Type) [TopologicalSpace X] [DendriteC2.Tree X]
    [SecondCountableTopology X] : (bounded X).Countable := by
  have : Countable (branches X) := branches_countable _
  choose z hz hb using fun a : bounded X ↦ a.property.2
  let code (a : bounded X) : branches X × branches X :=
    (⟨a.val 0, a.property.1.branch 0⟩, ⟨z a, hz a⟩)
  apply Injective.countable (f := code)
  intro a b h
  have h₀ : a.val 0 = b.val 0 := congrArg (fun p ↦ p.1.val) h
  have he : z a = z b := congrArg (fun p ↦ p.2.val) h
  apply Subtype.ext
  apply a.property.1.eq b.property.1 h₀ a.property.1.from_start
    (by rw [h₀]; exact b.property.1.from_start)
  intro n
  exact (hb a n).chain (by rw [h₀, he]; exact hb b n)

/-- There are only countably many rays determined by finite prefixes. -/
theorem determined_countable (X : Type) [TopologicalSpace X] [DendriteC2.Tree X]
    [SecondCountableTopology X] : (determined X).Countable := by
  have : Countable (branches X) := branches_countable _
  let D (n : ℕ) := {a : ℕ → X | BranchRay a ∧ Determined a n}
  have hc (n) : (D n).Countable := by
    let code (a : D n) (i : Fin n) : branches X := ⟨a.val i, a.property.1.branch _⟩
    apply Injective.countable (f := code)
    intro a b h
    apply Subtype.ext
    exact a.property.2 _ b.property.1 fun i hi ↦
      congrArg Subtype.val (congrFun h.symm ⟨i, hi⟩)
  have hu : (⋃ n, D n).Countable := countable_iUnion hc
  have hsub : determined X ⊆ ⋃ n, D n := by
    rintro a ⟨ha, n, he⟩
    exact mem_iUnion.mpr ⟨n, ha, he⟩
  exact hu.mono hsub

end TopologyByExample.DendriteRays
