/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxNonnormal
public import TopologyByExample.Spaces.BranchBoxCover
public import TopologyByExample.Spaces.BranchBoxFan
public import TopologyByExample.Spaces.BranchBoxOrbits
public import TopologyByExample.Spaces.BranchBoxSeparation
public import TopologyByExample.Spaces.BranchBoxUltra
public import TopologyByExample.Spaces.BranchBoxPi
public import TopologyByExample.Spaces.BranchBoxGame
public import TopologyByExample.Spaces.BranchBoxMotions

/-!
# Uniform powers with constant, binary or arbitrary branch tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

/-- A family containing the continuous injective image of Cantor space. -/
def Rich (A : Set Branch) := ∃ E : Copy, range E.code ⊆ A

theorem rich_not_normal {A : Set Branch} (h : Rich A) : ¬NormalSpace (Space A) := by
  obtain ⟨E, he⟩ := h
  exact not_normal he

theorem rich_not_four {A : Set Branch} (h : Rich A) : ¬Alpha.Space .four (Space A) := by
  obtain ⟨E, he⟩ := h
  exact E.not_four he

theorem Rich.uncountable {A : Set Branch} (h : Rich A) : ¬A.Countable := by
  intro hc
  have := complete hc
  exact rich_not_normal h inferInstance

theorem Rich.infinite {A : Set Branch} (h : Rich A) : A.Infinite :=
  fun hf ↦ h.uncountable hf.countable

theorem Rich.nonempty {A : Set Branch} (h : Rich A) : A.Nonempty :=
  h.elim fun _ he ↦ (range_nonempty _).mono he

/-- One branch per constant datum. -/
def constants : Set Branch := range fun n : ℕ ↦ fun _ ↦ n

theorem constants_nonempty : constants.Nonempty := range_nonempty _

theorem constants_infinite : constants.Infinite :=
  infinite_range_of_injective (fun _ _ h ↦ congrFun h 0)

theorem constants_countable : constants.Countable := countable_range _

theorem constants_closed : IsClosed constants := by
  have he : constants = ⋂ n : ℕ, {x : Branch | x n = x 0} := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact mem_iInter.mpr fun _ ↦ rfl
    exact fun h ↦ ⟨x 0, funext fun n ↦ (show x n = x 0 from mem_iInter.mp h n).symm⟩
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_eq (continuous_apply n) (continuous_apply 0)

/-- Embed Cantor space as the binary-valued branches. -/
def binaryCode : Copy where
  code b i := (b i).toNat
  cont := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.toNat)).comp (continuous_apply i)
  inj := by
    intro x y h
    funext i
    have hi : (x i).toNat = (y i).toNat := congrFun h i
    cases h₁ : x i <;> cases h₂ : y i <;> simp_all

/-- The compact family of binary-valued tests. -/
def binary := range binaryCode.code

theorem binary_compact : IsCompact binary := isCompact_range binaryCode.cont

theorem binary_rich : Rich binary := ⟨binaryCode, subset_rfl⟩

theorem all_rich : Rich univ := ⟨binaryCode, subset_univ _⟩

/-- Countable tightness already forces complete metrizability. -/
theorem metric_iff (A : Set Branch) : MetrizableSpace (Space A) ↔ A.Countable := by
  constructor
  · intro h
    by_contra hc
    have hl := (invariants A).2.symm.trans
      (Cardinals.character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology (Space A)))
    exact hc (Cardinal.le_aleph0_iff_set_countable.mp ((le_max_right _ _).trans_eq hl))
  intro h
  have := complete h
  infer_instance

end TopologyByExample.BranchBox
