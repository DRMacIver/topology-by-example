/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Selectors
public import TopologyByExample.Theorems.Approachability.Size
public import TopologyByExample.Forcing.Logic.Formula

/-!
# Tags for queries with set-theoretic interpretations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set Cardinal Order

open Forcing

private def quoteFormula : ZFFormula → Query
  | .mem i j => .subst [i, j] .less
  | .eq i j => .subst [i, j] .equal
  | .and p q => .conj (quoteFormula p) (quoteFormula q)
  | .not p => .neg (quoteFormula p)
  | .ex p => .ex (quoteFormula p)

private theorem quote_injective : Function.Injective quoteFormula := by
  intro p q h
  induction p generalizing q <;> cases q <;> simp [quoteFormula] at h <;> grind

/-- A tag determines a query on the preceding levels and a set formula with a
given number of parameters. The latter will be applied when the query selects
one tuple of that length. -/
abbrev Instruction := Query × ZFFormula × ℕ

theorem instruction_size : #Instruction ≤ 𝔠 := by
  have hf := (mk_le_of_injective quote_injective).trans Query.size
  simp only [Instruction, mk_prod, lift_id, mk_nat]
  exact mul_le_of_le aleph0_le_continuum Query.size
    (mul_le_of_le aleph0_le_continuum hf aleph0_le_continuum)

theorem assignable : ∃ f : Tag → Instruction,
    ∀ u, ∃ k ≠ firstTag, f k = u := by
  have : Infinite Tag := infinite_iff.mpr (by rw [mk_tag]; exact aleph0_le_continuum)
  let S : Set Tag := {firstTag}ᶜ
  have hc : #({firstTag} : Set Tag) < #Tag := by
    rw [mk_singleton, mk_tag]
    exact one_lt_aleph0.trans_le aleph0_le_continuum
  have hs : #Instruction ≤ #S :=
    instruction_size.trans_eq ((mk_compl_of_infinite _ hc).trans mk_tag).symm
  let g : Instruction ↪ S := Classical.choice hs
  let e := Function.Embedding.subtype (fun k ↦ k ∈ S)
  have : Nonempty Instruction := ⟨.less, .eq 0 0, 0⟩
  refine ⟨Function.invFun (g.trans e), fun u ↦ ⟨(g u).val, (g u).property, ?_⟩⟩
  exact Function.leftInverse_invFun (g.trans e).injective u

/-- A fixed choice of interpretation for the tags. -/
def instruction : Tag → Instruction := assignable.choose

theorem has_tag (q : Query) (φ : ZFFormula) (n : ℕ) :
    ∃ k ≠ firstTag, instruction k = (q, φ, n) := assignable.choose_spec _

end TopologyByExample.Approachability
