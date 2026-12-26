/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Scheduled
public import TopologyByExample.OpenProblems.Resolved.TightModel.Transfer
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Cardinal arithmetic and diamond in the extension by the alternating iteration

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}


/-- The required cardinal arithmetic and the high diamond instances,
before forcing with the tree. No further restrictions on the requests
or even-stage orders are needed. -/
theorem arithmetic (hc : GCHIn M.carrier) (hl : Satisfies M.carrier axL.{u})
    (hg : IsGeneric (csIterPoset M (d₀.run t) (ZFSet.mem_insert _ _)) G) :
    let N := M.extend _ hg
    (¬ BoundingNumberEqAleph1In N.carrier) ∧ (¬ SplittingNumberEqAleph1In N.carrier) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
        HighDiamond.AboveTwo N.carrier := by
  let N := M.extend _ hg
  have hi := d₀.pic t
  have hch := gchIn_implies_chIn hc
  have hm : ProperIteration.Supplies (mathiasIterSpec M) AddsReal :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _
  have hr := hi.continuumEqAleph2In hch hg hm.cofinally_right
  have hs := d₀.size t hc (ZFSet.mem_insert _ _)
  refine ⟨hi.not_bounding hch hg supplies_mathias_addsDominating.cofinally_right,
    hi.not_splitting hch hg supplies_mathias_addsUnsplit.cofinally_right, hr, ?_,
    HighDiamond.from_constructible M hl _ hs hg⟩
  refine hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) ?_ hr.1
  have h₁ : aleph1In N.carrier = aleph1In M.carrier := hi.alephNatIn_eq hch hg 1
  have h₂ : aleph2In N.carrier = aleph2In M.carrier := hi.alephNatIn_eq hch hg 2
  change HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier)
  rw [h₁, h₂]
  exact power_bound hc (hi.aleph2CC hch) hs hg

end Portfolio

end TopologyByExample.Forcing.TightIteration
