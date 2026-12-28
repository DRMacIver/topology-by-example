/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Miller.Tree

/-!
# The countable support iteration of Miller forcing

The order of Miller forcing is given by a bounded formula, so there is a countable support
iteration of length `ω₂` whose iterand at each stage is Miller forcing of the extension by that
stage (`millerIterSpec`, `millerIterStageQ_eval`).

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The order of Miller forcing, as a bounded formula with the parameters `∅`, `ω^{<ω}` and `ω`. -/
def MillerOrderOn (S T e F w : ZFSet.{u}) : Prop :=
  (S ⊆ F ∧ MillerShapeOn S e F w) ∧ (T ⊆ F ∧ MillerShapeOn T e F w) ∧ S ⊆ T

/-- The order of Miller forcing is given by a bounded formula. -/
theorem PureDelta0.millerOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  ((subset 0 3).and (millerShape.reindex (fun | 0 => 0 | i + 1 => i + 2))).and
    (((subset 1 3).and (millerShape.reindex (· + 1))).and (subset 0 1))

/-- Miller forcing in all transitive models, with the formula for its order. -/
def millerDescribed (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form _ ρ := MillerOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  par := fun | 2 => ∅ | 3 => finSeqs ZFSet.omega | _ => ZFSet.omega
  X := finSeqs ZFSet.omega
  one := finSeqs ZFSet.omega
  pure := PureDelta0.millerOrder.toPureFormula
  par_mem i := by
    split
    exacts [empty_mem M, finSeqs_mem_of_mem omega_mem, omega_mem]
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := finSeqs_mem_of_mem omega_mem
  one_subset _ := id
  poset N _ _ _ _ _ _ := millerPoset N
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := (mem_millerP.mp hp).2.1
  form_iff _ _ _ _ _ _ _ _ hσ _ hτ := Iff.trans
    ⟨fun ⟨hs, ht, h⟩ ↦ ⟨⟨hσ, hs⟩, ⟨hτ, ht⟩, h⟩, fun ⟨hs, ht, h⟩ ↦ ⟨hs.2, ht.2, h⟩⟩
    millerPoset_le_iff.symm

variable (M : CTM.{u})

/-- The countable support iteration of Miller forcing of length `ω₂`. -/
def millerIterSpec : CSIterSpec M (aleph2In M.carrier) :=
  (millerDescribed M.carrier).spec (empty_mem _)

/-- The poset of the countable support iteration of Miller forcing of length `ω₂`. -/
def millerIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (millerIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand is Miller forcing of the preceding extension. -/
theorem millerIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (millerIterSpec M) hγ).eval hK = millerPoset (M.extend _ hK).carrier :=
  (millerDescribed M.carrier).stage_eval_eq _ hγ hK

end TopologyByExample.Forcing
