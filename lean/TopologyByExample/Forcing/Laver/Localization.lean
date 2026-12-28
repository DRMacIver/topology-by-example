/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Iteration
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.BoundedReals
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# Localisation in the iteration of Laver forcing

In the countable support iteration of Laver forcing, a real of the final extension is captured,
wherever it is bounded by a real of an earlier stage, by a sequence of finite sets of that stage.
The sizes of the sets are bounded by one real of the ground model.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ProperIteration ProperPreservation

/-- Every real added by the iteration can be localized wherever it is bounded by an earlier real.
The list of candidates belongs to the earlier extension, while the sequence of list sizes is
bounded by a real of the ground model, which depends neither on the stage nor on the two reals. -/
theorem laverIter_localization (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) :
    ∃ w ∈ omegaFunsIn M.carrier, ∀ δ (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      let N := (M.extend (csIterPoset M (laverIterSpec M) hδ)
        (csIter_generic_restrict (laverIterSpec M) hδ (ZFSet.mem_insert _ _)
          (csIter_subset_kappa (laverIterSpec M) hδ) hG)).carrier
      ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn (M.extend (laverIterPoset M) hG).carrier,
        ∃ A ∈ N, IsFunction A ∧ dom A = ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
          apply A n ⊆ insert (apply f n) (apply f n) ∧ HasInjectionIn N (apply A n) (apply w n) ∧
            (apply g n ⊆ apply f n → apply g n ∈ apply A n) :=
  let ⟨w, hw, h⟩ := laver_iteration_slaloms (S := laverIterSpec M) allPic_laver.proper
    supplies_laver_hasLaverProperty.stage
  ⟨w, hw, fun δ hδ ↦ h _ (ZFSet.mem_insert _ _) δ hδ (csIter_subset_kappa (laverIterSpec M) hδ)
    G hG⟩

end TopologyByExample.Forcing
