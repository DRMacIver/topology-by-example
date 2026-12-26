/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Ground
public import TopologyByExample.Forcing.Cichon.SmallChange.Product

/-!
# Small covers below preserved cardinals

Any newly small set of old objects has an old cover strictly smaller
than the specified ground cardinal. Applied to that cardinal itself,
this also proves cardinal preservation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.SmallChange

open ZFSet

/-- An infinite cardinal in the ground bounding the size of the forcing. -/
structure Bound (M : CTM.{u}) (Q : ForcingPoset M.carrier) (θ : ZFSet.{u}) : Prop where
  /-- The bound is a ground set. -/
  mem : θ ∈ M.carrier
  /-- Cardinality in the ground model. -/
  cardinal : IsCardinalIn M.carrier θ
  /-- The bound is infinite. -/
  infinite : omega ⊆ θ
  /-- An internal injection bounds the set of conditions. -/
  size : HasInjectionIn M.carrier Q.P θ

namespace Bound

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {K θ D Z A : ZFSet.{u}} (h : Bound M Q θ)

include h

theorem cover (hg : IsGeneric Q G) (hk : K ∈ M.carrier) (ho : IsOrdinal K)
    (ht : θ ∈ K) (ha : A ∈ K) (hz : Z ∈ M.carrier)
    (hs : D ⊆ Z) (hi : HasInjectionIn (M.extend Q hg).carrier D A) :
    ∃ δ ∈ K, ∃ C ∈ M.carrier, D ⊆ C ∧ C ⊆ Z ∧ HasInjectionIn M.carrier C δ := by
  have hm := TransitiveModel.trans hk ha
  obtain ⟨C, hc, hs', hc', hj⟩ := ground_cover M hg hz hm hs hi
  obtain ⟨δ, hδ, hl⟩ := product_lt Q.P_mem h.mem h.cardinal h.infinite h.size hk ho ht ha
  exact ⟨δ, hδ, C, hc, hs', hc', hasInjectionIn_trans hc
    (TransitiveModel.prod_mem Q.P_mem hm) (TransitiveModel.trans hk hδ) hj hl⟩

theorem preserves (hg : IsGeneric Q G) (hk : K ∈ M.carrier) (ho : IsCardinalIn M.carrier K)
    (ht : θ ∈ K) : IsCardinalIn (M.extend Q hg).carrier K := by
  refine ⟨ho.1, fun a ha hi => ?_⟩
  obtain ⟨δ, hδ, C, hc, hs, _, hj⟩ := h.cover hg hk ho.1 ht ha hk (fun _ h => h) hi
  exact ho.2 δ hδ (hasInjectionIn_trans hk hc (TransitiveModel.trans hk hδ)
    (hasInjectionIn_of_subset hk hs) hj)

end Bound

end TopologyByExample.Forcing.Reflection.SmallChange
