/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Code

/-!
# A closed first-order sentence for Simon’s question

The five outer variables are X, e, P, U and R, in this order. In each
component their de Bruijn indices are thus 4, 3, 2, 1 and 0 before any
further quantifiers. P codes multiplication and R the neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing


namespace Code

local infixr:35 " ⋏ " => Code.conj
local infixr:30 " ⟹ " => Code.implies

/-- The identity, product, inverse and associativity clauses. -/
def group : Code :=
  belongs 3 4 ⋏
  (allIn 4 <| allIn 5 <| someIn 6 <| trip 5 2 1 0 ⋏
    allIn 7 (trip 6 3 2 0 ⟹ same 0 1)) ⋏
  (allIn 4 (trip 3 4 0 0 ⋏ trip 3 0 4 0)) ⋏
  (allIn 4 <| someIn 5 <| trip 4 0 1 5) ⋏
  (allIn 4 <| allIn 5 <| allIn 6 <| allIn 7 <| allIn 8 <| allIn 9 <|
    trip 8 5 4 2 ⟹ trip 8 4 3 1 ⟹ trip 8 2 3 0 ⟹ trip 8 5 1 0)

/-- Nonempty, centered and directed indices and openness of basic neighborhoods. -/
def basis : Code :=
  (someIn 1 <| same 0 0) ⋏
  (allIn 1 <| allIn 5 <| trip 2 1 0 0) ⋏
  (allIn 1 <| allIn 2 <| allIn 6 <| someIn 4 <| allIn 8 <|
    trip 5 1 2 0 ⟹ trip 5 4 2 0 ⋏ trip 5 3 2 0) ⋏
  (allIn 1 <| allIn 5 <| allIn 6 <| trip 3 2 1 0 ⟹
    (someIn 4 <| allIn 8 <| trip 5 1 2 0 ⟹ trip 5 4 3 0))

/-- Continuity at each pair, and continuity of inversion at each point. -/
def continuous : Code :=
  (allIn 4 <| allIn 5 <| allIn 6 <| trip 5 2 1 0 ⟹
    (allIn 4 <| someIn 5 <| someIn 6 <| allIn 10 <| allIn 11 <| allIn 12 <|
      trip 9 4 8 2 ⟹ trip 9 3 7 1 ⟹ trip 11 2 1 0 ⟹ trip 9 5 6 0)) ⋏
  (allIn 4 <| allIn 5 <| trip 4 0 1 5 ⟹
    (allIn 3 <| someIn 4 <| allIn 8 <| allIn 9 <|
      trip 6 2 5 1 ⟹ trip 8 0 1 9 ⟹ trip 6 3 4 0))

/-- The set at index 0 is relatively open. -/
def opened : Code :=
  allIn 5 (belongs 0 1 ⟹ (someIn 3 <| allIn 7 <| trip 4 1 2 0 ⟹ belongs 0 3))

/-- With d new variables, the newest point is in the closure of the first set. -/
def closeAt (d : ℕ) : Code :=
  allIn (1+d) (someIn (5+d) (trip (2+d) 1 2 0 ⋏ belongs 0 (1+d)))

/-- Separation, nondiscreteness, and openness of closures of open sets. -/
def space : Code :=
  (allIn 4 <| allIn 5 <| (same 1 0).neg ⟹
    (someIn 3 <| someIn 4 <| allIn 8 <| trip 5 2 4 0 ⟹ (trip 5 1 3 0).neg)) ⋏
  (allIn 1 <| someIn 5 <| trip 2 1 5 0 ⋏ (same 0 5).neg) ⋏
  (every (opened ⟹ allIn 5 (closeAt 2 ⟹
    (someIn 3 <| allIn 7 <| trip 4 1 2 0 ⟹ closeAt 4))))

/-- Quantify over the five components of the encoded group. -/
def existence : Code :=
  someVar <| someVar <| someVar <| someVar <| someVar <|
    cardinality 4 ⋏ group ⋏ basis ⋏ continuous ⋏ space

end Code

/-- Existence of a nondiscrete extremally disconnected Hausdorff topological
group of size ℵ₁. -/
def sentence := Code.existence.formula

theorem sentence_closed : sentence.IsSentence := rfl

theorem satisfies_sentence {M : Set ZFSet.{0}} [TransitiveModel M] :
    Satisfies M sentence ↔ ExistsGroup M := by
  refine (Code.existence.realizes (fun _ => ∅) (fun _ => TransitiveModel.empty_mem M)).trans ?_
  change (∃ X ∈ M, ∃ e ∈ M, ∃ P ∈ M, ∃ U ∈ M, ∃ R ∈ M,
    (HasInjectionIn M X (aleph1In M) ∧ HasInjectionIn M (aleph1In M) X) ∧
    GroupData X e P ∧ BasisData X U R ∧ ContinuousData X e P U R ∧ SpaceData M X e U R) ↔ _
  simp only [ExistsGroup, and_assoc]

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
