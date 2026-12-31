/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.Nat.Pairing

/-!
# A strongly maximal eventually different family under CH

Cycle infinitely often through a countable list of functions. On a sequence of
increasing arguments agree with the indicated function while avoiding progressively
larger finite sets of old functions. Off this sequence we just avoid the old functions.

This gives the negative consistency direction of TBE-OP-2591. It leaves open
the consistency of nonexistence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.StronglyMaximalFunctions

open RecentProgress3Part2

private abbrev Fn := ℕ → ℕ

private def Eligible (f : ℕ → Fn) (A : Set Fn) : Prop :=
  ∀ i : ℕ, ∀ F : Finset Fn, (↑F : Set Fn) ⊆ A →
    {n : ℕ | ∀ g ∈ F, f i n ≠ g n}.Infinite

private def Realizes (f : ℕ → Fn) (g : Fn) : Prop :=
  ∀ i, {n : ℕ | g n = f i n}.Infinite

private def Diff (g h : Fn) : Prop :=
  g = h ∨ {n : ℕ | g n = h n}.Finite

private theorem step (f : ℕ → Fn) (A : Set Fn) (ha : A.Countable) (hf : Eligible f A) :
    ∃ g, Realizes f g ∧ Diff g g ∧ ∀ h ∈ A, Diff g h := by
  classical
  let E := ha.finiteExhaustion
  have avoid (k b : ℕ) : ∃ n > b, ∀ h ∈ E k, f (Nat.unpair k).1 n ≠ h n := by
    have sub : E k ⊆ A := (subset_iUnion (fun i ↦ E i) k).trans E.iUnion_eq.subset
    have hi := hf (Nat.unpair k).1 (E.finite k).toFinset (by simpa)
    obtain ⟨n, hn, ht⟩ := hi.exists_gt b
    exact ⟨n, ht, fun h hh ↦ hn h ((E.finite k).mem_toFinset.mpr hh)⟩
  choose u hu hu' using avoid
  let p : ℕ → ℕ := Nat.rec (motive := fun _ ↦ ℕ) (u 0 0) (fun k b ↦ u (k + 1) b)
  have inc : StrictMono p := strictMono_nat_of_lt_succ fun k ↦ hu (k + 1) (p k)
  have ok (k) : ∀ h ∈ E k, f (Nat.unpair k).1 (p k) ≠ h (p k) := by
    cases k with
    | zero => exact hu' 0 0
    | succ k => exact hu' (k + 1) (p k)
  choose w hw using fun n ↦ ((E.finite n).image fun h ↦ h n).exists_notMem
  let g (n : ℕ) : ℕ :=
    @ite ℕ (n ∈ range p) (Classical.propDecidable _)
      (f (Nat.unpair (Function.invFun p n)).1 n) (w n)
  have hit (k) : g (p k) = f (Nat.unpair k).1 (p k) := by
    simp [g, Function.leftInverse_invFun inc.injective k]
  refine ⟨g, fun i ↦ ?_, Or.inl rfl, fun h hh ↦ Or.inr ?_⟩
  · have inj : Function.Injective (fun j ↦ p (Nat.pair i j)) := by
      intro j l e
      simpa using congrArg (fun n ↦ (Nat.unpair n).2) (inc.injective e)
    refine (infinite_range_of_injective inj).mono ?_
    rintro _ ⟨j, rfl⟩
    simpa only [mem_ofPred_eq, Nat.unpair_pair] using hit (Nat.pair i j)
  · obtain ⟨l, hl⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ hh : h ∈ ⋃ i, E i)
    refine ((finite_lt_nat l).union ((finite_lt_nat l).image p)).subset ?_
    intro n hn
    change g n = h n at hn
    rcases Classical.em (n ∈ range p) with hpos | hpos
    · obtain ⟨k, rfl⟩ := hpos
      exact Or.inr ⟨k, lt_of_not_ge fun hk ↦ ok k h (E.mono hk hl)
        ((hit k).symm.trans hn), rfl⟩
    · have hg : g n = w n := by simp [g, hpos]
      exact Or.inl (lt_of_not_ge fun hle ↦ hw n ⟨h, E.mono hle hl, hn.symm.trans hg⟩)

/-- TBE-OP-2591 fails under CH. -/
public theorem not_op2591 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ RaghavanNoStronglyMaximalEdFamilyConsistent := by
  have ht : #(ℕ → Fn) ≤ 𝔠 := by
    simp [Fn, aleph0_power_aleph0, continuum_power_aleph0]
  obtain ⟨A, _, hr, hs⟩ := CountableDiagonal.build ch ht countable_empty Diff
    (fun _ _ h ↦ h.imp Eq.symm fun he ↦ he.subset fun _ hn ↦ Eq.symm hn)
    (by simp) Eligible Realizes
    (fun _ _ _ sub h i F hF ↦ h i F (hF.trans sub)) (fun f A _ ↦ step f A)
  exact fun h ↦ h ⟨A, fun g hg f hf hne ↦ (hr _ hg _ hf).resolve_left hne, hs⟩

end TopologyByExample.OpenProblems.Resolved.StronglyMaximalFunctions
