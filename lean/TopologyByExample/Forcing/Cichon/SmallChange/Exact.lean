/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Minimum
public import TopologyByExample.Forcing.Cichon.Reflection.AllTies

/-!
# The entire diagram after small forcing without new reals

If every value is the preserved first uncountable cardinal or lies
strictly above the size bound on the forcing, the old vector of exact
values still works. The transfer includes the two dependent values and
both ideal laws on the extension's internal families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon

open Reflection ZFSet

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {v : Fin 10 → ZFSet.{u}} {θ : ZFSet.{u}}

theorem ExactIn.small_extension (hv : ExactIn M.carrier v)
    (hs : ∀ i, v i = aleph1In M.carrier ∨ θ ∈ v i)
    (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (ho : omega ∈ θ)
    (hq : HasInjectionIn M.carrier Q.P θ) (hg : IsGeneric Q G)
    (hr : SameReals M.carrier (M.extend Q hg).carrier)
    (he : aleph1In (M.extend Q hg).carrier = aleph1In M.carrier) :
    ExactIn (M.extend Q hg).carrier v := by
  have hb : SmallChange.Bound M Q θ := ⟨hθ, hc, hc.1.isTransitive _ ho, hq⟩
  refine hr.map_values hv (hv.one.trans he.symm) ?_
    (fun i {_ _} => hb.minimum hg hr he (hs i))
  intro i
  rcases hs i with h | h
  · rw [h]
    exact omega_mem_aleph1In
  · exact (entry_cardinal hv i).2.1.isTransitive.mem_trans ho h

end TopologyByExample.Forcing.Cichon
