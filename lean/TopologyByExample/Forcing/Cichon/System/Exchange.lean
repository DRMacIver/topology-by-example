/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Over
public import TopologyByExample.Forcing.Boolean.Extension
public import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Interchanging consecutive ground forcings

Retain the actual filters when changing their order. The two resulting
models are equal, so a continuation at either endpoint can be reused.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace IsGeneric

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  (hg : IsGeneric P G) (hh : IsGeneric (Q.over hg.base_subset) H)

include hh in
theorem exchange :
    ∃ hk : IsGeneric (P.over hh.ground.base_subset) G,
      (M.extend P hg).extend _ hh = (M.extend Q hh.ground).extend _ hk := by
  obtain ⟨h, he⟩ := prod_generic_comm M P Q hg (Q.over hg.base_subset) rfl rfl rfl hh
  obtain ⟨hk, heq⟩ := he (P.over h.base_subset) rfl rfl rfl
  exact ⟨hk, CTM.eq_of_carrier_eq heq⟩

include hh in
theorem swap : IsGeneric (P.over hh.ground.base_subset) G := (hg.exchange hh).choose

include hh in
theorem extend_swap :
    (M.extend P hg).extend _ hh = (M.extend Q hh.ground).extend _ (hg.swap hh) :=
  (hg.exchange hh).choose_spec

end IsGeneric

end TopologyByExample.Forcing
