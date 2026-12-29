/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# Eventual GCH after set forcing

A forcing of size at most `κ` adds at most `2 ^ κ` subsets of `κ`,
counting with the power set in the ground model. This gives GCH at
each sufficiently large cardinal after any set forcing over a model
of eventual GCH. We also record the bound when `κ` is collapsed to
the size of a smaller cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The generalized continuum hypothesis at all sufficiently large cardinals. -/
@[expose] def EventualGCHIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ θ ∈ V, θ.IsOrdinal ∧ ∀ κ ∈ V, IsCardinalIn V κ → ZFSet.omega ⊆ κ → θ ⊆ κ →
    HasInjectionIn V (powersetIn V κ) (cardSuccIn V κ)

theorem GCHIn.eventual {V : Set ZFSet.{u}} [TransitiveModel V] (h : GCHIn V) :
    EventualGCHIn V :=
  ⟨ZFSet.omega, omega_mem, isOrdinal_omega, fun κ hκ hc hw _ ↦ h κ hκ hc hw⟩

namespace EventualGCHIn

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {κ μ : ZFSet.{u}}

/-- If `2 ^ κ = κ⁺` and the forcing has size at most `κ`, we have GCH
at the cardinality of `κ` in the extension, even if it has dropped. -/
theorem power_bound (hG : IsGeneric P G) (hk : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hw : ZFSet.omega ⊆ κ) (hg : HasInjectionIn M.carrier (powersetIn M.carrier κ)
      (cardSuccIn M.carrier κ))
    (hp : HasInjectionIn M.carrier P.P κ) (hm : μ ∈ (M.extend _ hG).carrier)
    (hle : μ ⊆ κ) (hi : HasInjectionIn (M.extend _ hG).carrier κ μ) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier μ)
      (cardSuccIn (M.extend _ hG).carrier μ) := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans (powersetIn_mem hm) (powersetIn_mem (hs hk)) (cardSuccIn_mem hm)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hm (hs hk) (hasInjectionIn_of_subset hm hle)) ?_
  refine hasInjectionIn_trans (powersetIn_mem (hs hk)) (hs (powersetIn_mem hk)) (cardSuccIn_mem hm)
    (forcing_powersetIn_bound_of_small M P hG hk hc hw hp) ?_
  exact hasInjectionIn_trans (hs (powersetIn_mem hk)) (hs (cardSuccIn_mem hk)) (cardSuccIn_mem hm)
    (hg.mono hs) (hasInjectionIn_of_subset (hs (cardSuccIn_mem hk))
      ((cardSuccIn_subset_of_subset hs hk).trans
        (cardSuccIn_subset_of_hasInjectionIn (hs hk) hm hi)))

/-- Arbitrary set forcing preserves eventual GCH. -/
theorem extend (h : EventualGCHIn M.carrier) (hG : IsGeneric P G) :
    EventualGCHIn (M.extend _ hG).carrier := by
  obtain ⟨θ, ht, ho, hg⟩ := h
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  have hb := cardSuccIn_mem P.P_mem
  refine ⟨θ ∪ cardSuccIn M.carrier P.P, hs (union_mem ht hb),
    isOrdinal_union ho (isOrdinal_cardSuccIn P.P_mem), ?_⟩
  intro κ hk hc hw hle
  have hkm := (isOrdinal_mem_genericExtension_iff hG hc.1).mp hk
  have hcm : IsCardinalIn M.carrier κ := ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.mono hs)⟩
  exact power_bound hG hkm hcm hw (hg κ hkm hcm hw fun _ ha ↦ hle (ZFSet.mem_union.mpr (.inl ha)))
    (hasInjectionIn_trans P.P_mem hb hkm (hasInjectionIn_self_cardSuccIn P.P_mem)
      (hasInjectionIn_of_subset hb fun _ ha ↦ hle (ZFSet.mem_union.mpr (.inr ha))))
    hk subset_rfl (hasInjectionIn_refl hk)

end EventualGCHIn

end TopologyByExample.Forcing
