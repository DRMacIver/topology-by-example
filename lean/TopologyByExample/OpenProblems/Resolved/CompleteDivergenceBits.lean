/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceBounded
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recursion on the levels of a branch

To evaluate the tests of A. Dow's *Compact C-closed spaces need not be sequential*,
record the levels where the selected exit disagrees with the branch. The decision
at a level may use only earlier bits. Such a recursion has a solution in any
transitive model containing the ordinal and the parameters of the definition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Bits

open TopologyByExample.Forcing TransitiveModel

/-- A rule for setting the bit at one level. -/
abbrev Rule := ZFSet.{u} → ZFSet.{u} → Prop

/-- A rule cannot consult its own bit or higher bits. -/
def Earlier (D : Rule.{u}) :=
  ∀ j Y Z, (∀ i ∈ j, i ∈ Y ↔ i ∈ Z) → (D j Y ↔ D j Z)

/-- A solution on an initial segment. Bits outside the segment are irrelevant. -/
def Solves (D : Rule.{u}) (X Y : ZFSet.{u}) := ∀ j ∈ X, j ∈ Y ↔ D j Y

variable {D E : Rule.{u}} {X Y Z : ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Solutions of rules that agree up to X agree there too. -/
theorem agrees (ho : ZFSet.IsOrdinal X) (h : Earlier D) (hy : Solves D X Y)
    (hz : Solves E X Z) (he : ∀ j ∈ X, D j Z ↔ E j Z) :
    ∀ j ∈ X, j ∈ Y ↔ j ∈ Z := by
  intro j
  induction j using ZFSet.inductionOn with
  | h j ih =>
    intro hj
    exact (hy j hj).trans ((h j Y Z (fun i hi ↦ ih i hi (ho.isTransitive _ hj hi))).trans
      ((he j hj).trans (hz j hj).symm))

/-- Separation suffices to assemble the bits by asking for a witness on
each strictly smaller segment. -/
theorem solve (ho : ZFSet.IsOrdinal X) (hx : X ∈ V) (h : Earlier D) (hd : Definable2 V D) :
    ∃ Y ∈ V, Y ⊆ X ∧ Solves D X Y := by
  let P (j : ZFSet.{u}) := ∃ Z ∈ V, Solves D j Z ∧ D j Z
  have hp : Definable1 V P := by unfold P Solves; zfdef [hd]
  induction X using ZFSet.inductionOn with
  | h X ih =>
    let Y := ZFSet.sep P X
    refine ⟨Y, sep_mem_of_definable hp hx, fun _ hi ↦ (ZFSet.mem_sep.mp hi).1, ?_⟩
    intro j hj
    have aux (k) (hk : k ∈ X) (Z) (hm : Z ∈ V) (hz : Solves D k Z) :
        k ∈ Y ↔ D k Z := by
      rw [show Y = ZFSet.sep P X from rfl, ZFSet.mem_sep, and_iff_right hk]
      constructor
      · rintro ⟨W, -, hw, hkw⟩
        exact (h k W Z (agrees (ho.mem hk) h hw hz (fun _ _ ↦ Iff.rfl))).mp hkw
      · exact fun hkz ↦ ⟨Z, hm, hz, hkz⟩
    obtain ⟨Z, hm, -, hz⟩ := ih j hj (ho.mem hj) (trans hx hj)
    refine (aux j hj Z hm hz).trans (h j Z Y fun i hi ↦ ?_)
    exact (hz i hi).trans (aux i (ho.isTransitive _ hj hi) Z hm
      (fun k hk ↦ hz k ((ho.mem hj).isTransitive _ hi hk))).symm

end TopologyByExample.OpenProblems.Resolved.Dow.Bits
