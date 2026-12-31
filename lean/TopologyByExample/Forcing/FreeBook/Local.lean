/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Products
import TopologyByExample.Forcing.Boolean.Over
import TopologyByExample.Forcing.Boolean.Preservation
import TopologyByExample.Forcing.QSetIteration.Lift

/-!
# Bringing a finite support order back to the preparation stage

It suffices to know that its comparison relation belongs to the earlier
model. The carrier is absolute and the chain condition descends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel

variable {N V : CTM.{u}} {Q : ForcingPoset N.carrier} {G K : Set ZFSet.{u}}
  {α : ZFSet.{u}}

/-- Apply the preparation theorem to a ccc order found in a later closed extension,
assuming its comparison relation belongs to the model before the preparation. -/
theorem Prepares.receives_early (hp : Prepares N Q) (hc : IsCountablyClosedIn N.carrier Q)
    (hg : IsGeneric Q G)
    (ht : ∃ R : ForcingPoset (N.extend _ hg).carrier,
      IsCountablyClosedIn (N.extend _ hg).carrier R ∧
      ∃ H, ∃ hh : IsGeneric R H, ((N.extend _ hg).extend _ hh).carrier = V.carrier)
    (hα : α ∈ aleph2In N.carrier) {P : ForcingPoset V.carrier}
    (hP : P.P = fsDomain V.carrier α) (hL : P.le ∈ N.carrier)
    (hcc : HasCCC V.carrier P) (hk : IsGeneric P K) :
    ReceivesEarly (N.extend _ hg) (V.extend _ hk).carrier K N.carrier := by
  obtain ⟨R, ht, H, hh, he⟩ := ht
  obtain rfl := CTM.eq_of_carrier_eq he
  have hs := hg.base_subset.trans hh.base_subset
  have hw := (countablyClosed_aleph1In_eq _ _ ht hh).trans (countablyClosed_aleph1In_eq _ _ hc hg)
  have ha := trans aleph2In_mem hα
  have hdom := hP.trans (fsDomain_eq_of_subset hs hw ha)
  have hM : P.P ∈ N.carrier := hdom.symm ▸ fsDomain_mem ha
  let T : ForcingPoset N.carrier :=
    ⟨P.P, P.le, P.one, hM, hL, trans hM P.one_mem_P, P.one_mem_P, P.le_subset, P.le_refl,
      P.le_trans, P.le_one⟩
  have hT : HasCCC N.carrier T := HasCCC.of_lift (P := T) (hs := hs) hcc hw
  exact hp.with_tail_early hc hg ht hh hα hdom hT hk

/-- Apply the preparation theorem to a ccc order found in a later closed extension,
assuming its comparison relation belongs to the model before the preparation. -/
theorem Prepares.receives (hp : Prepares N Q) (hc : IsCountablyClosedIn N.carrier Q)
    (hg : IsGeneric Q G)
    (ht : ∃ R : ForcingPoset (N.extend _ hg).carrier,
      IsCountablyClosedIn (N.extend _ hg).carrier R ∧
      ∃ H, ∃ hh : IsGeneric R H, ((N.extend _ hg).extend _ hh).carrier = V.carrier)
    (hα : α ∈ aleph2In N.carrier) {P : ForcingPoset V.carrier}
    (hP : P.P = fsDomain V.carrier α) (hL : P.le ∈ N.carrier)
    (hcc : HasCCC V.carrier P) (hk : IsGeneric P K) :
    Receives N.carrier (V.extend _ hk).carrier K := by
  have he := hp.receives_early hc hg ht hα hP hL hcc hk
  obtain ⟨R, hr, H, hh, hv⟩ := ht
  refine he.receives ((ccc_aleph1In_eq V P hcc hk).trans ?_)
  obtain rfl := CTM.eq_of_carrier_eq hv
  exact (countablyClosed_aleph1In_eq _ _ hr hh).trans (countablyClosed_aleph1In_eq _ _ hc hg)

end TopologyByExample.Forcing.FreeBook
