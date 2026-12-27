/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.ProperPreservation.Stages
import TopologyByExample.Forcing.ProperPreservation.Covering.Iterate

/-!
# Slaloms in iterations

If every iterand of a countable support iteration of proper posets has the slalom property over
the preceding model, the iteration has it at every stage. In particular this holds if the iterands
are finitely decisive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit ProperPreservation

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Slaloms in iterations.** Countable support iterations of proper posets have the slalom
property if each iterand has it over the preceding model. -/
theorem Slalom.iteration (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Slalom (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      Slalom M.carrier (M.extend _ hG).carrier := fun _ hβ _ hG c γ hc hg h1 X hX f hf hfun ↦
  Covering.catches_ofWidths.mp (Covering.catches_iteration (𝒲 := Covering.allWidths M.carrier)
    (Covering.noBound _) (fun _ ↦ rfl) hprop (fun γ hγ K hK H hH ↦ Covering.catches_ofWidths.mpr
      fun c γ' hc hg h1 _ X hX _ _ _ _ f hf hfun _ ↦
        have hV := subset_genericExtension _ hK.one_mem
        hS γ hγ K hK H hH c γ' (hc.mono hV) hg h1 X (hV hX) f hf hfun) hβ hG) c γ hc hg h1 trivial
    X hX _ (prod_mem omega_mem hX) (fun _ h ↦ h) trivial f hf hfun hfun.1

/-- Extensions by countable support iterations of finitely decisive posets have the slalom
property. -/
theorem slalom_iteration
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      Slalom M.carrier (M.extend _ hG).carrier :=
  .iteration (fun γ hγ K hK ↦ (hS γ hγ K hK).isProper) fun γ hγ K hK _ hH ↦ (hS γ hγ K hK).slalom hH

end TopologyByExample.Forcing.PartitionForcing
