/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Sequence.Append
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
import TopologyByExample.Forcing.Iteration.PowerBounds

/-!
# The countable support iteration of Laver forcing

The order of Laver forcing is given by a bounded formula, so there is a countable support iteration
of length `ω₂` whose iterand at each stage is Laver forcing of the extension by that stage
(`laverIterSpec`, `laverIterStageQ_eval`). It is proper in `M`, and it has the `ℵ₂`-chain condition
if CH holds in `M`. If GCH holds in `M`, then `2^ℵ₀` and `2^ℵ₁` are at most `ℵ₂` and `2^ℵ₂` is at
most `ℵ₃` in the extension.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Laver forcing in all transitive models, with the formula for its order. -/
def laverDescribed (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form _ ρ := LaverTreeOn (ρ 0) (ρ 2) (ρ 3) ∧ LaverTreeOn (ρ 1) (ρ 2) (ρ 3) ∧ ρ 0 ⊆ ρ 1
  par := fun | 2 => finSeqs ZFSet.omega | _ => ZFSet.omega
  X := finSeqs ZFSet.omega
  one := finSeqs ZFSet.omega
  pure := ((pureDelta0_laverTreeOn 0 2 3).and
    ((pureDelta0_laverTreeOn 1 2 3).and (.subset 0 1))).toPureFormula
  par_mem i := by
    split
    exacts [finSeqs_mem_of_mem omega_mem, omega_mem]
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := finSeqs_mem_of_mem omega_mem
  one_subset _ := id
  poset N _ _ _ _ _ _ := laverPoset N
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := (mem_laverP.mp hp).2.1
  form_iff _ _ _ _ _ _ _ _ hσ _ hτ :=
    ((laverTreeOn_iff hσ).and ((laverTreeOn_iff hτ).and Iff.rfl)).trans laverPoset_le_iff.symm

variable (M : CTM.{u})

/-- The countable support iteration of Laver forcing of length `ω₂`. -/
def laverIterSpec : CSIterSpec M (aleph2In M.carrier) :=
  (laverDescribed M.carrier).spec (empty_mem _)

/-- The poset of the countable support iteration of Laver forcing of length `ω₂`. -/
def laverIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (laverIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand is Laver forcing of the preceding extension. -/
theorem laverIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (laverIterSpec M) hγ).eval hK = laverPoset (M.extend _ hK).carrier :=
  (laverDescribed M.carrier).stage_eval_eq _ hγ hK

/-- All iterands of the Laver iteration are proper. -/
theorem laverIterSpec_allProper : CSIterAllProper M (laverIterSpec M) :=
  (laverDescribed M.carrier).allProper _ fun _ _ _ _ _ _ ↦ laverPoset_isProper

/-- The iterands of the Laver iteration satisfy the isomorphism condition. -/
theorem laverIterSpec_isoFixed : CSIterStageIsoFixed M (laverIterSpec M) :=
  (laverDescribed M.carrier).isoFixed _ fun _ ↦ id

/-- The countable support iteration of Laver forcing is proper. -/
theorem laverIterPoset_isProper : IsProperIn M.carrier (laverIterPoset M) :=
  csIter_isProper _ (laverIterSpec_allProper M)

/-- Over a model of CH, the iteration of Laver forcing has the `ℵ₂`-chain condition. -/
theorem laverIterPoset_hasAleph2CC (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (laverIterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M))

/-- Under GCH in the ground model, `2^ℵ₁ ≤ ℵ₂`, `2^ℵ₀ ≤ ℵ₂` and `2^ℵ₂ ≤ ℵ₃` in the extension by the
iteration of Laver forcing. -/
theorem laverIter_cardinal_upper_bounds (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) :=
  csIter_cardinal_upper_bounds (laverIterSpec M)
    (laverIterPoset_hasAleph2CC M (gchIn_implies_chIn hGCH)) (fun _ _ _ ↦ rfl)
    (laverIterPoset_isProper M) hGCH hG

end TopologyByExample.Forcing
