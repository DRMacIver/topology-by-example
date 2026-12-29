/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Lift
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Eventual bounds and the countable chain condition

Every function on ω₁ in a ccc extension is bounded pointwise by a ground
function. A common eventual bound for the ground functions, in any outer
model, therefore works for all functions in this extension too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {F f : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

theorem faster_ccc (hp : HasCCC M.carrier P) (hg : IsGeneric P G)
    (hF : ZFSet.IsFunc W W F) (hb : ∀ g ∈ funsIn M.carrier W W, Faster W F g)
    (hf : f ∈ (M.extend P hg).carrier) (h : ZFSet.IsFunc W W f) : Faster W F f := by
  have hw := aleph1In_mem (M := M.carrier)
  obtain ⟨A, hA, hfn, hdom, hsmall, hcover⟩ :=
    hasKappaCC_approx M P hw hp.hasKappaCC hg hw hw hf h
  obtain ⟨g, hm, hgf, hbound⟩ := exists_selector_of_definable hw hw
    (P := fun β γ ↦ apply A β ⊆ γ) (by zfdef) fun β hβ ↦ by
      have hr := trans (ran_mem hA) ((mem_ran_iff hfn).mpr ⟨β, hdom.symm ▸ hβ, rfl⟩)
      obtain ⟨γ, hγ, he⟩ := exists_bound_of_regular hw isRegularUncountableIn_aleph1In hr
        (hsmall β hβ).2 (R := fun x y ↦ y = x) (by zfdef)
        fun x hx ↦ ⟨x, (hsmall β hβ).1 hx, rfl⟩
      exact ⟨γ, hγ, fun x hx ↦ by obtain ⟨_, h, rfl⟩ := he x hx; exact h⟩
  obtain ⟨δ, hδ, hδ'⟩ := hb g ((mem_funsIn hw hw).mpr ⟨hm, hgf⟩)
  exact ⟨δ, hδ, fun β hβ h' ↦ (isOrdinal_aleph1In.mem (apply_mem_codomain hF hβ)).mem_trans
    (hbound β hβ (hcover β hβ)) (hδ' β hβ h')⟩

end TopologyByExample.Forcing.TraceForest
