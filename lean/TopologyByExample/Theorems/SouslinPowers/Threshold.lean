/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Negative
public import TopologyByExample.Theorems.SouslinPowers.Properties

/-!
# An arbitrary finite threshold for Lindelöf powers

For each finite length at least two the first non-Lindelöf
power can occur at that length. Every shorter power of every
subspace is even Rothberger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

open CoverGames

/-- Powers indexed by larger sets also fail to be Lindelöf. -/
theorem Family.larger (P : Family I) [Finite I] [Nonempty I] {J : Type} (e : I ↪ J) :
    ¬ LindelofSpace (J → P.X) := by
  intro h
  let g (x : J → P.X) := x ∘ e
  have hg : Continuous g := continuous_pi fun i ↦ continuous_apply (e i)
  have hs : Surjective g := fun y ↦
    ⟨y ∘ invFun e,funext fun i ↦ congrArg y (leftInverse_invFun e.injective i)⟩
  apply P.negative
  apply isLindelof_univ_iff.mp
  rw [← hs.range_eq]
  exact isLindelof_range hg

/-- The family for which the first failure will occur at exponent `n + 2`. -/
def exampleFamily (h : OrdinalCombinatorics.Diamond) (n : ℕ) : Family (Fin (n + 2)) :=
  Classical.choice (exists_family h (Fin (n + 2)))

/-- The sum at a chosen finite threshold. -/
abbrev Space (h : OrdinalCombinatorics.Diamond) (n : ℕ) := (exampleFamily h n).X

/-- The finite powers that are Lindelöf form exactly the prescribed
initial segment. -/
theorem threshold (h : OrdinalCombinatorics.Diamond) (n m : ℕ) :
    LindelofSpace (Fin m → Space h n) ↔ m < n + 2 := by
  refine ⟨fun hl ↦ lt_of_not_ge fun hm ↦ ?_,fun hm ↦ ?_⟩
  · exact (exampleFamily h n).larger (Fin.castLEEmb hm) hl
  exact (exampleFamily h n).lower_power (by rwa [Nat.card_fin])

/-- Under diamond, every prescribed exponent at least two can be the first
non-Lindelöf finite power of a hereditarily Lindelöf functionally countable
Tychonoff weak P-space. All shorter powers of all subspaces are Rothberger. -/
theorem examples (h : OrdinalCombinatorics.Diamond) (n : ℕ) :
    CompletelyRegularSpace (Space h n) ∧ T2Space (Space h n) ∧
    CountableSetsClosed (Space h n) ∧ HereditarilyLindelofSpace (Space h n) ∧
    FunctionallyCountable (Space h n) ∧
    (∀ m, LindelofSpace (Fin m → Space h n) ↔ m < n + 2) ∧
    ∀ (S : Set (Space h n)) (m : ℕ), m < n + 2 →
      LindelofSpace (Fin m → S) ∧ FunctionallyCountable (Fin m → S) ∧
      Wins .point .one .sequence (Fin m → S) := by
  let P := exampleFamily h n
  exact ⟨P.tychonoff.1,P.tychonoff.2,P.countable_closed,P.hereditarily_lindelof,
    P.functionally_countable,threshold h n,fun S m hm ↦ P.lower S (by rwa [Nat.card_fin])⟩

end TopologyByExample.ProjectivePowers
