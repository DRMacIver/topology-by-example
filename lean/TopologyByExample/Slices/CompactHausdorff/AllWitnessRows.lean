/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.SparseBounds
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard00
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard01
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard02
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard03
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard04
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard05
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard06
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard08
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard09
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard10
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard11
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard12
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard13
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard14
public import TopologyByExample.Slices.CompactHausdorff.WitnessShard15
/-!
Generated proofs of the signed study properties for explicit witness spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The facade has no tactic scripts to lint; these linters would still walk each declaration.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
@[expose] public section
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
abbrev studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 28) : Prop := Core.studyProperty X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable abbrev studyRow (X : Type u) [TopologicalSpace X] : Fin 28 → Bool := Core.studyRow X
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The ambient hypotheses assumed for every space in this study. -/
abbrev ambient (X : Type u) [TopologicalSpace X] : Prop := Core.ambient X
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The study assignments realised by topological spaces with carriers in `Type`. -/
def realisedRows : Set (Fin 28 → Bool) :=
  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @ambient X t ∧ @studyRow X t = r}
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The strictly increasing natural-number encodings of the selected witness assignments. -/
def witnessWord (i : Fin 37) : Nat := (if i.val < 18 then (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 14348 else 16140) else (if i.val < 3 then 16268 else 24584)) else (if i.val < 6 then (if i.val < 5 then 24680 else 212748) else (if i.val < 7 then 1062924 else (if i.val < 8 then 1064716 else 1073160)))) else (if i.val < 13 then (if i.val < 11 then (if i.val < 10 then 1073256 else 1261324) else (if i.val < 12 then 1587212 else 5259272)) else (if i.val < 15 then (if i.val < 14 then 7356520 else 9945068) else (if i.val < 16 then 10106892 else (if i.val < 17 then 16801896 else 100679436))))) else (if i.val < 27 then (if i.val < 22 then (if i.val < 20 then (if i.val < 19 then 100679564 else 100876044) else (if i.val < 21 then 100876172 else 101728012)) else (if i.val < 24 then (if i.val < 23 then 101924620 else 102252300) else (if i.val < 25 then 102448908 else (if i.val < 26 then 127909886 else 134193151)))) else (if i.val < 32 then (if i.val < 29 then (if i.val < 28 then 134233996 else 134242312) else (if i.val < 30 then 134242408 else (if i.val < 31 then 142751756 else 151019624))) else (if i.val < 34 then (if i.val < 33 then 234897164 else 235093772) else (if i.val < 35 then 252166140 else (if i.val < 36 then 260554748 else 268410879))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The selected witness assignments in increasing order of their natural-number encodings. -/
def witnessRows (i : Fin 37) (j : Fin 28) : Bool := (witnessWord i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ 28 := by decide +kernel
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witnessWord_strictMono : StrictMono witnessWord :=
  Fin.strictMono_iff_lt_succ.mpr (by decide +kernel)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witnessRows_injective : Function.Injective witnessRows :=
  TopologyByExample.Slices.Sparse.bitRows_injective witnessWord witnessWord_bounded witnessWord_strictMono.injective
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witnessRows_realised : ∀ i, witnessRows i ∈ realisedRows := fun i ↦
  if h0 : i.val < 18 then if h1 : i.val < 9 then if h2 : i.val < 4 then if h3 : i.val < 2 then if h4 : i.val < 1 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.zero_le _)) : i = ⟨0, of_decide_eq_true rfl⟩).symm existsRow10 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨1, of_decide_eq_true rfl⟩).symm existsRow15 else if h4 : i.val < 3 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨2, of_decide_eq_true rfl⟩).symm existsRow27 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h4)) : i = ⟨3, of_decide_eq_true rfl⟩).symm existsRow1 else if h3 : i.val < 6 then if h4 : i.val < 5 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h2)) : i = ⟨4, of_decide_eq_true rfl⟩).symm existsRow5 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨5, of_decide_eq_true rfl⟩).symm existsRow21 else if h4 : i.val < 7 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨6, of_decide_eq_true rfl⟩).symm existsRow11 else if h5 : i.val < 8 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨7, of_decide_eq_true rfl⟩).symm existsRow18 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h5)) : i = ⟨8, of_decide_eq_true rfl⟩).symm existsRow3 else if h2 : i.val < 13 then if h3 : i.val < 11 then if h4 : i.val < 10 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h1)) : i = ⟨9, of_decide_eq_true rfl⟩).symm existsRow9 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨10, of_decide_eq_true rfl⟩).symm existsRow24 else if h4 : i.val < 12 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨11, of_decide_eq_true rfl⟩).symm existsRow12 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h4)) : i = ⟨12, of_decide_eq_true rfl⟩).symm existsRow0 else if h3 : i.val < 15 then if h4 : i.val < 14 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h2)) : i = ⟨13, of_decide_eq_true rfl⟩).symm existsRow4 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨14, of_decide_eq_true rfl⟩).symm existsRow31 else if h4 : i.val < 16 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨15, of_decide_eq_true rfl⟩).symm existsRow14 else if h5 : i.val < 17 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨16, of_decide_eq_true rfl⟩).symm existsRow7 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h5)) : i = ⟨17, of_decide_eq_true rfl⟩).symm existsRow16 else if h1 : i.val < 27 then if h2 : i.val < 22 then if h3 : i.val < 20 then if h4 : i.val < 19 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h0)) : i = ⟨18, of_decide_eq_true rfl⟩).symm existsRow29 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨19, of_decide_eq_true rfl⟩).symm existsRow22 else if h4 : i.val < 21 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨20, of_decide_eq_true rfl⟩).symm existsRow30 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h4)) : i = ⟨21, of_decide_eq_true rfl⟩).symm existsRow19 else if h3 : i.val < 24 then if h4 : i.val < 23 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h2)) : i = ⟨22, of_decide_eq_true rfl⟩).symm existsRow25 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨23, of_decide_eq_true rfl⟩).symm existsRow20 else if h4 : i.val < 25 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨24, of_decide_eq_true rfl⟩).symm existsRow26 else if h5 : i.val < 26 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨25, of_decide_eq_true rfl⟩).symm existsRow34 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm existsRow35 else if h2 : i.val < 32 then if h3 : i.val < 29 then if h4 : i.val < 28 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h1)) : i = ⟨27, of_decide_eq_true rfl⟩).symm existsRow28 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨28, of_decide_eq_true rfl⟩).symm existsRow2 else if h4 : i.val < 30 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨29, of_decide_eq_true rfl⟩).symm existsRow6 else if h5 : i.val < 31 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨30, of_decide_eq_true rfl⟩).symm existsRow13 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h5)) : i = ⟨31, of_decide_eq_true rfl⟩).symm existsRow8 else if h3 : i.val < 34 then if h4 : i.val < 33 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h2)) : i = ⟨32, of_decide_eq_true rfl⟩).symm existsRow17 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h4)) : i = ⟨33, of_decide_eq_true rfl⟩).symm existsRow23 else if h4 : i.val < 35 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h3)) : i = ⟨34, of_decide_eq_true rfl⟩).symm existsRow32 else if h5 : i.val < 36 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨35, of_decide_eq_true rfl⟩).symm existsRow33 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ i.isLt) (Nat.not_lt.mp h5)) : i = ⟨36, of_decide_eq_true rfl⟩).symm existsRow36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem lower_bound : 37 ≤ realisedRows.ncard :=
  TopologyByExample.Slices.Sparse.le_ncard_of_witnesses realisedRows witnessRows witnessRows_injective witnessRows_realised
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms lower_bound
end TopologyByExample.Slices.CompactHausdorff.Witnesses
