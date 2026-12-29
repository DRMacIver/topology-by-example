/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.HitSystems.Weighted.Limit
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.OstaszewskiFull.Ground

/-!
# Preserving a countably compact dense system through weighted hits

Diamond supplies the full system in the ground. At later stages, weighted hits
give point hits, which suffice both for the density hypotheses at the next step
and for countable compactness at the end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel ProperIteration

variable {M : CTM.{u}}

/-- Only extensions with the original first uncountable ordinal occur in a proper iteration. -/
@[expose] def Keeps (M N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  aleph1In M.carrier = aleph1In N.carrier →
    ∀ T ∈ N.carrier, IsDenseSystemIn N.carrier T → IsWeightedIn N.carrier T →
      ∀ H (hH : IsGeneric Q H), IsWeightedIn (N.extend Q hH).carrier T

/-- Diamond and preservation of weighted hits give a countably compact dense system in
the final extension of a proper iteration. -/
theorem existsCompactDenseSystemIn_of_supplies {κ : ZFSet.{u}} {S : CSIterSpec M κ}
    (hD : DiamondIn M.carrier) (hprop : CSIterAllProper M S) (hS : Supplies S (Keeps M))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsCompactDenseSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, h, hf⟩ := exists_fullSystem_of_diamondIn hD
  have hsub {γ : ZFSet.{u}} {hγ : γ ∈ insert κ κ} {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S hγ) K) :=
    subset_genericExtension (csIterPoset M S hγ) hK.one_mem
  have hW := isWeightedIn_iteration hprop hT h (of_full h hT hf) (by
    intro γ hγ K hK hfK
    have h1 := NoNewReals.aleph1_stage hprop _ hK
    exact hS.stage γ hγ K hK h1.symm T (hsub hK hT)
      (h.mono_hit le_rfl (hsub hK) h1 hfK.hits) hfK) _ (ZFSet.mem_insert _ _) G hG
  have h1 := NoNewReals.aleph1_stage hprop (ZFSet.mem_insert _ _) hG
  exact ExistsHitSystemIn.existsCompactDenseSystemIn (w := 1) le_rfl
    ⟨T, hsub hG hT, h.mono_hit le_rfl (hsub hG) h1 hW.hits, hW.hits⟩


end TopologyByExample.Forcing.SubOstaszewski.Weighted
