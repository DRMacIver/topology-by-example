/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.SparseBounds
public import TopologyByExample.Slices.NatTable
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard03
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard04
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard05
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard06
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard07
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard08
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard09
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard10
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard11
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard12
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard13
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard14
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShard15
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
abbrev studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 23) : Prop := Core.studyProperty X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable abbrev studyRow (X : Type u) [TopologicalSpace X] : Fin 23 → Bool := Core.studyRow X
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The ambient hypotheses assumed for every space in this study. -/
abbrev ambient (X : Type u) [TopologicalSpace X] : Prop := Core.ambient X
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The study assignments realised by topological spaces with carriers in `Type`. -/
def realisedRows : Set (Fin 23 → Bool) :=
  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @ambient X t ∧ @studyRow X t = r}
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The strictly increasing natural-number encodings of the selected witness assignments. -/
def witnessWord (i : Fin 62) : Nat := (if i.val < 31 then (if i.val < 15 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then 527948 else (if i.val < 2 then 528416 else 528438)) else (if i.val < 5 then (if i.val < 4 then 528446 else 528447) else (if i.val < 6 then 529408 else 529420))) else (if i.val < 11 then (if i.val < 9 then (if i.val < 8 then 529440 else 535616) else (if i.val < 10 then 617920 else 790560)) else (if i.val < 13 then (if i.val < 12 then 790582 else 790590) else (if i.val < 14 then 790591 else 791552)))) else (if i.val < 23 then (if i.val < 19 then (if i.val < 17 then (if i.val < 16 then 791564 else 791584) else (if i.val < 18 then 807936 else 807968)) else (if i.val < 21 then (if i.val < 20 then 863712 else 1245216) else (if i.val < 22 then 1245238 else 1245246))) else (if i.val < 27 then (if i.val < 25 then (if i.val < 24 then 1246208 else 1249312) else (if i.val < 26 then 1249343 else 1250304)) else (if i.val < 29 then (if i.val < 28 then 1250336 else 1272864) else (if i.val < 30 then 1276960 else 1289664))))) else (if i.val < 46 then (if i.val < 38 then (if i.val < 34 then (if i.val < 32 then 1305824 else (if i.val < 33 then 1306048 else 1507382)) else (if i.val < 36 then (if i.val < 35 then 1507390 else 1511478) else (if i.val < 37 then 1511486 else 1511487))) else (if i.val < 42 then (if i.val < 40 then (if i.val < 39 then 1512480 else 1535008) else (if i.val < 41 then 1539104 else 1567968)) else (if i.val < 44 then (if i.val < 43 then 1568224 else 1770528) else (if i.val < 45 then 1773631 else 1774624)))) else (if i.val < 54 then (if i.val < 50 then (if i.val < 48 then (if i.val < 47 then 1830368 else 2032672) else (if i.val < 49 then 2035775 else 2036768)) else (if i.val < 52 then (if i.val < 51 then 2059744 else 2067680) else (if i.val < 53 then 2092512 else 3403232))) else (if i.val < 58 then (if i.val < 56 then (if i.val < 55 then 4981822 else 4985910) else (if i.val < 57 then 4985918 else 4985919)) else (if i.val < 60 then (if i.val < 59 then 7859702 else 7860222) else (if i.val < 61 then 8351743 else 8388607))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The selected witness assignments in increasing order of their natural-number encodings. -/
def witnessRows (i : Fin 62) (j : Fin 23) : Bool := (witnessWord i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ 23 := by decide +kernel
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
  if h0 : i.val < 31 then if h1 : i.val < 15 then if h2 : i.val < 7 then if h3 : i.val < 3 then if h4 : i.val < 1 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.zero_le _)) : i = ⟨0, of_decide_eq_true rfl⟩).symm existsRow32 else if h5 : i.val < 2 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1, of_decide_eq_true rfl⟩).symm existsRow7 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨2, of_decide_eq_true rfl⟩).symm existsRow35 else if h4 : i.val < 5 then if h5 : i.val < 4 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨3, of_decide_eq_true rfl⟩).symm existsRow42 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨4, of_decide_eq_true rfl⟩).symm existsRow48 else if h5 : i.val < 6 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨5, of_decide_eq_true rfl⟩).symm existsRow0 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h5)) : i = ⟨6, of_decide_eq_true rfl⟩).symm existsRow30 else if h3 : i.val < 11 then if h4 : i.val < 9 then if h5 : i.val < 8 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨7, of_decide_eq_true rfl⟩).symm existsRow11 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨8, of_decide_eq_true rfl⟩).symm existsRow2 else if h5 : i.val < 10 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨9, of_decide_eq_true rfl⟩).symm existsRow4 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨10, of_decide_eq_true rfl⟩).symm existsRow8 else if h4 : i.val < 13 then if h5 : i.val < 12 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨11, of_decide_eq_true rfl⟩).symm existsRow36 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨12, of_decide_eq_true rfl⟩).symm existsRow43 else if h5 : i.val < 14 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨13, of_decide_eq_true rfl⟩).symm existsRow49 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h5)) : i = ⟨14, of_decide_eq_true rfl⟩).symm existsRow1 else if h2 : i.val < 23 then if h3 : i.val < 19 then if h4 : i.val < 17 then if h5 : i.val < 16 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨15, of_decide_eq_true rfl⟩).symm existsRow31 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨16, of_decide_eq_true rfl⟩).symm existsRow12 else if h5 : i.val < 18 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨17, of_decide_eq_true rfl⟩).symm existsRow60 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨18, of_decide_eq_true rfl⟩).symm existsRow61 else if h4 : i.val < 21 then if h5 : i.val < 20 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨19, of_decide_eq_true rfl⟩).symm existsRow24 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨20, of_decide_eq_true rfl⟩).symm existsRow6 else if h5 : i.val < 22 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨21, of_decide_eq_true rfl⟩).symm existsRow33 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h5)) : i = ⟨22, of_decide_eq_true rfl⟩).symm existsRow40 else if h3 : i.val < 27 then if h4 : i.val < 25 then if h5 : i.val < 24 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨23, of_decide_eq_true rfl⟩).symm existsRow58 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨24, of_decide_eq_true rfl⟩).symm existsRow9 else if h5 : i.val < 26 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨25, of_decide_eq_true rfl⟩).symm existsRow50 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm existsRow59 else if h4 : i.val < 29 then if h5 : i.val < 28 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨27, of_decide_eq_true rfl⟩).symm existsRow13 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨28, of_decide_eq_true rfl⟩).symm existsRow17 else if h5 : i.val < 30 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨29, of_decide_eq_true rfl⟩).symm existsRow19 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h5)) : i = ⟨30, of_decide_eq_true rfl⟩).symm existsRow3 else if h1 : i.val < 46 then if h2 : i.val < 38 then if h3 : i.val < 34 then if h4 : i.val < 32 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h0)) : i = ⟨31, of_decide_eq_true rfl⟩).symm existsRow22 else if h5 : i.val < 33 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨32, of_decide_eq_true rfl⟩).symm existsRow5 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨33, of_decide_eq_true rfl⟩).symm existsRow34 else if h4 : i.val < 36 then if h5 : i.val < 35 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨34, of_decide_eq_true rfl⟩).symm existsRow41 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨35, of_decide_eq_true rfl⟩).symm existsRow37 else if h5 : i.val < 37 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨36, of_decide_eq_true rfl⟩).symm existsRow44 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h5)) : i = ⟨37, of_decide_eq_true rfl⟩).symm existsRow52 else if h3 : i.val < 42 then if h4 : i.val < 40 then if h5 : i.val < 39 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨38, of_decide_eq_true rfl⟩).symm existsRow15 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨39, of_decide_eq_true rfl⟩).symm existsRow18 else if h5 : i.val < 41 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨40, of_decide_eq_true rfl⟩).symm existsRow20 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨41, of_decide_eq_true rfl⟩).symm existsRow23 else if h4 : i.val < 44 then if h5 : i.val < 43 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨42, of_decide_eq_true rfl⟩).symm existsRow28 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨43, of_decide_eq_true rfl⟩).symm existsRow10 else if h5 : i.val < 45 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨44, of_decide_eq_true rfl⟩).symm existsRow51 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h5)) : i = ⟨45, of_decide_eq_true rfl⟩).symm existsRow14 else if h2 : i.val < 54 then if h3 : i.val < 50 then if h4 : i.val < 48 then if h5 : i.val < 47 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨46, of_decide_eq_true rfl⟩).symm existsRow27 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨47, of_decide_eq_true rfl⟩).symm existsRow57 else if h5 : i.val < 49 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨48, of_decide_eq_true rfl⟩).symm existsRow53 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨49, of_decide_eq_true rfl⟩).symm existsRow16 else if h4 : i.val < 52 then if h5 : i.val < 51 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨50, of_decide_eq_true rfl⟩).symm existsRow25 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨51, of_decide_eq_true rfl⟩).symm existsRow21 else if h5 : i.val < 53 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨52, of_decide_eq_true rfl⟩).symm existsRow29 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h5)) : i = ⟨53, of_decide_eq_true rfl⟩).symm existsRow26 else if h3 : i.val < 58 then if h4 : i.val < 56 then if h5 : i.val < 55 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨54, of_decide_eq_true rfl⟩).symm existsRow45 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨55, of_decide_eq_true rfl⟩).symm existsRow38 else if h5 : i.val < 57 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨56, of_decide_eq_true rfl⟩).symm existsRow46 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h5)) : i = ⟨57, of_decide_eq_true rfl⟩).symm existsRow54 else if h4 : i.val < 60 then if h5 : i.val < 59 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨58, of_decide_eq_true rfl⟩).symm existsRow39 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨59, of_decide_eq_true rfl⟩).symm existsRow47 else if h5 : i.val < 61 then Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨60, of_decide_eq_true rfl⟩).symm existsRow55 else Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ i.isLt) (Nat.not_lt.mp h5)) : i = ⟨61, of_decide_eq_true rfl⟩).symm existsRow56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem lower_bound : 62 ≤ realisedRows.ncard :=
  TopologyByExample.Slices.Sparse.le_ncard_of_witnesses realisedRows witnessRows witnessRows_injective witnessRows_realised
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms lower_bound
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
