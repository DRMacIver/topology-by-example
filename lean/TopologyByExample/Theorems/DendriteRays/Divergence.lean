/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.CountRays

/-!
# A ray with arbitrarily late side rays

If uncountably many rays are available, one has a different
continuation after any finite initial segment. The first disagreement
exhibits a side direction containing an entire rising sequence of
branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] {r p x y z : X} {a b : ℕ → X}

/-- A sequence of branches starting in an extra direction at p
and proceeding farther up the rooted order. -/
structure SideRay (r p z : X) (b : ℕ → X) : Prop where
  /-- The sequence starts off the main arc. -/
  wing : Wing r p z (b 0)
  /-- Each term branches. -/
  branch : ∀ n, b n ∈ branches X
  /-- The positions rise strictly. -/
  rises : Rises r b

/-- Different continuations exist beyond every initial segment. -/
def Alternatives (a : ℕ → X) : Prop := ∀ n, ¬ Determined a n

/-- Among uncountably many rays, at least one has alternatives. -/
theorem alternatives [DendriteC2.Tree X] [SecondCountableTopology X]
    (h : ¬ (rays X).Countable) : ∃ a : ℕ → X, BranchRay a ∧ Alternatives a := by
  by_contra hn
  apply h
  apply (determined_countable X).mono
  intro a ha
  refine ⟨ha, ?_⟩
  by_contra he
  exact hn ⟨a, ha, not_exists.mp he⟩

private theorem divergence (h : Alternatives a) (M : ℕ) :
    ∃ (n : ℕ) (b : ℕ → X), M ≤ n ∧ BranchRay b ∧ b 0 = a 0 ∧ b 1 = a 1 ∧
      b n = a n ∧ a (n + 1) ≠ b (n + 1) := by
  classical
  have hn := h (M + 2)
  unfold Determined at hn
  push Not at hn
  obtain ⟨b, hb, he, hd⟩ := hn
  have hs : ∃ k, a k ≠ b k := not_forall.mp (mt funext hd)
  let k := Nat.find hs
  have hk : a k ≠ b k := Nat.find_spec hs
  have hmin (n : ℕ) (hn : n < k) : a n = b n := not_not.mp (Nat.find_min hs hn)
  have hlt : M + 2 ≤ k := le_of_not_gt fun h ↦ hk (he _ h).symm
  obtain ⟨n, hnk⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
  rw [hnk] at hk hlt hmin
  exact ⟨n, b, by omega, hb, he _ (by omega), he _ (by omega),
    (hmin n (Nat.lt_succ_self n)).symm, hk⟩

variable [DendriteC2.Tree X]

/-- A different continuation of a ray on the spine gives an unbounded
choice of sites with a side ray. -/
theorem Alternatives.side (h : Alternatives a) (ha : BranchRay a) (hu : Rises r a)
    (hz : ∀ n, Under r (a n) z) (M : ℕ) :
    ∃ n ≥ M, ∃ b : ℕ → X, SideRay r (a n) z b := by
  obtain ⟨n, b, hn, hb, hb₀, hb₁, he, hd⟩ := divergence h M
  have hv := hb.rises (r := r) (by rw [hb₀, hb₁]; exact hu (by decide))
  have ht := hu (Nat.lt_succ_self n)
  have hw := hv (Nat.lt_succ_self n)
  rw [he] at hw
  have hs := (ha.step n).separated (he ▸ hb.step n) (ha.branch _) (hb.branch _) hd
  have hnz := forward (via ht (hz _)) ht.ne.symm
  have hq : a n ∈ arcHull z (b (n + 1)) := by
    rw [arcHull_comm]
    exact separates (by rw [arcHull_comm]; exact hs) hnz
  exact ⟨n, hn, fun k ↦ b (n + 1 + k), ⟨hw.ne.symm, hw.le, hq⟩, fun _ ↦ hb.branch _,
    fun _ _ h ↦ hv (Nat.add_lt_add_left h _)⟩

end TopologyByExample.DendriteRays
