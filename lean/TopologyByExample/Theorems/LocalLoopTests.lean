/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Bases
import Mathlib.Order.Filter.CountablyGenerated

/-!
# Families of tests on small loops

Suppose each homomorphism from a given family kills all sufficiently
small loops at a point. If no single neighbourhood works for the whole
family, choose a sequence of shrinking loops and tests so that the
test at each stage detects that loop and kills the entire tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- The class of a based loop in the fundamental group. -/
abbrev loopClass (p : Path x x) : FundamentalGroup X x :=
  FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p)

/-- In the endomorphism group the later path acts on the left. -/
theorem loopClass_trans (p q : Path x x) :
    loopClass (p.trans q) = loopClass q * loopClass p := rfl

/-- The constant loop represents the identity. -/
theorem loopClass_refl (x : X) : loopClass (Path.refl x) = 1 := rfl

variable {G : Type*} [Group G]

/-- A test vanishes on all loops based at `x` whose image lies in `U`. -/
def TrivialOnLoops (χ : FundamentalGroup X x →* G) (U : Set X) : Prop :=
  ∀ p : Path x x, (∀ t, p t ∈ U) → χ (loopClass p) = 1

/-- Vanishing on loops persists on restriction. -/
theorem TrivialOnLoops.mono {χ : FundamentalGroup X x →* G} {U V : Set X}
    (h : TrivialOnLoops χ U) (hv : V ⊆ U) : TrivialOnLoops χ V :=
  fun p hp ↦ h p fun t ↦ hv (hp t)

variable {ι : Type*} {H : ι → Type*} [∀ i, Group (H i)]

/-- Failure of simultaneous local vanishing can be witnessed by shrinking
loops in a prescribed neighbourhood, each detected by a test which vanishes on a neighbourhood
containing every subsequent loop. -/
theorem exists_shrinking_detected_loops_in [FirstCountableTopology X]
    (χ : ∀ i, FundamentalGroup X x →* H i)
    (hl : ∀ i, ∃ U ∈ 𝓝 x, TrivialOnLoops (χ i) U)
    (hn : ¬∃ U ∈ 𝓝 x, ∀ i, TrivialOnLoops (χ i) U)
    {W : Set X} (hw : W ∈ 𝓝 x) :
    ∃ (p : ℕ → Path x x) (d : ℕ → ι) (V : ℕ → Set X),
      (∀ n t, p n t ∈ W) ∧
      (∀ U ∈ 𝓝 x, ∀ᶠ k in atTop, ∀ t, p k t ∈ U) ∧
      (∀ n, χ (d n) (loopClass (p n)) ≠ 1) ∧ (∀ n, TrivialOnLoops (χ (d n)) (V n)) ∧
      (∀ n k, n < k → ∀ t, p k t ∈ V n) := by
  obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
  have step (m : ℕ) : ∃ (p : Path x x) (i : ι) (j : ℕ),
      (∀ t, p t ∈ B m ∩ W) ∧ χ i (loopClass p) ≠ 1 ∧ TrivialOnLoops (χ i) (B j) := by
    have h : ¬∀ i, TrivialOnLoops (χ i) (B m ∩ W) :=
      fun h ↦ hn ⟨_, inter_mem (hb.mem m) hw, h⟩
    obtain ⟨i, hi⟩ := not_forall.mp h
    obtain ⟨p, hp⟩ := not_forall.mp hi
    obtain ⟨hpm, he⟩ := not_imp.mp hp
    obtain ⟨U, hu, hi⟩ := hl i
    obtain ⟨j, hj⟩ := hb.mem_iff.mp hu
    exact ⟨p, i, j, hpm, he, hi.mono hj⟩
  choose p d j hm hd hv using step
  let a : ℕ → ℕ := Nat.rec 0 fun _ m ↦ max (m + 1) (j m)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦
    lt_of_lt_of_le (Nat.lt_succ_self (a n)) (le_max_left _ (j (a n)))
  refine ⟨p ∘ a, d ∘ a, B ∘ j ∘ a, fun n t ↦ (hm (a n) t).2,
    ?_, fun n ↦ hd (a n), fun n ↦ hv (a n), ?_⟩
  · intro U hu
    obtain ⟨m, hmU⟩ := hb.mem_iff.mp hu
    filter_upwards [eventually_ge_atTop m] with k hk t
    exact hmU (hb.antitone (hk.trans (ha.id_le k)) (hm (a k) t).1)
  · intro n k hnk t
    have h : j (a n) ≤ a (n + 1) := le_max_right _ _
    exact hb.antitone (h.trans (ha.monotone hnk)) (hm (a k) t).1

/-- Failure of simultaneous local vanishing yields a sequence of
shrinking loops separated from all subsequent loops by tests. -/
theorem exists_shrinking_detected_loops [FirstCountableTopology X]
    (χ : ∀ i, FundamentalGroup X x →* H i)
    (hl : ∀ i, ∃ U ∈ 𝓝 x, TrivialOnLoops (χ i) U)
    (hn : ¬∃ U ∈ 𝓝 x, ∀ i, TrivialOnLoops (χ i) U) :
    ∃ (p : ℕ → Path x x) (d : ℕ → ι) (V : ℕ → Set X),
      (∀ U ∈ 𝓝 x, ∀ᶠ k in atTop, ∀ t, p k t ∈ U) ∧
      (∀ n, χ (d n) (loopClass (p n)) ≠ 1) ∧ (∀ n, TrivialOnLoops (χ (d n)) (V n)) ∧
      (∀ n k, n < k → ∀ t, p k t ∈ V n) := by
  obtain ⟨p, d, V, -, h⟩ := exists_shrinking_detected_loops_in χ hl hn univ_mem
  exact ⟨p, d, V, h⟩

end TopologyByExample
