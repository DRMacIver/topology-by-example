/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemGaps
public import TopologyByExample.Theorems.SparseTwin064

/-!
# Disjoint tails on bounded portions of a square sequence

Each nonexceptional label below a bound lies in a gap of the
corresponding square term. The earlier induction hypotheses apply
independently in these gaps. Almost disjointness takes care of
finitely many exceptional labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Square

open Set Order DowkerAlephTwo SquareSequence

variable {T : Type} {S : Set Omega2} (L : Ladders S) (tag : ℕ → T)
  {C : Omega2 → Set Omega2} (hC : IsSquareSeq C)

include hC

theorem gaps
    (hs : ∀ γ, {a ∈ S | a < γ ∧ IsAcc (C γ) a}.Subsingleton) : HasGaps S := by
  intro γ
  refine ⟨C γ, _, hC.subset γ, fun a ha ↦ hC.cofinal a γ ha, (hs γ).finite, ?_⟩
  intro i hi he
  have hn : ¬ IsAcc (C γ) i.val := fun h ↦ he ⟨i.property, hi, h⟩
  unfold IsAcc at hn
  push Not at hn
  exact hn

theorem separates_initial
    (hs : ∀ γ, {a ∈ S | a < γ ∧ IsAcc (C γ) a}.Subsingleton) :
    L.SeparatesInitial tag :=
  L.separates_of_gaps tag (gaps hC hs)

end TopologyByExample.LadderSystems.Square
