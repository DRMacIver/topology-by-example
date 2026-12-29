/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Reading

/-!
# Reading total functions from positive labels

If a function in the extension is total, a single condition in
the filter suffices to make decisions of its values dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {M : CTM.{u}} {D : Edges.{u}} {B X Y F f a p q i x : ZFSet.{u}} {G : Set ZFSet.{u}}
variable {h : Run M D B}

/-- Every argument has a dense set of possible values below p. -/
def Ready (P p X Y F : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ r ∈ P, p ⊆ r → ∃ t ∈ P, r ⊆ t ∧ ∃ i ∈ Y, Accept F (ZFSet.pair x i) t

theorem Ready.mono {P : ZFSet.{u}} (hr : Ready P p X Y F) (hs : p ⊆ q) : Ready P q X Y F :=
  fun _ hx _ ht hq ↦ hr _ hx _ ht fun _ hu ↦ hq (hs hu)

theorem Reading.ready (hr : Reading h G a (ZFSet.prod X Y) f F) (hG : IsGeneric h.order G)
    (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier) (hf : ZFSet.IsFunc X Y f) :
    ∃ p ∈ G, Ready h.order.P p X Y F := by
  have hpm := h.order.P_mem
  have hfm := hr.mem
  obtain ⟨p, hp, -, he⟩ := hG.exists_decides hG.one_mem
    (Q := fun r ↦ ∃ x ∈ X, ¬ ∃ t ∈ h.order.P, r ⊆ t ∧ ∃ i ∈ Y, Accept F (ZFSet.pair x i) t)
    (by unfold Accept; zfdef)
  rcases he with ⟨x, hx, hn⟩ | he
  · have hi := apply_mem_codomain hf hx
    obtain ⟨t, ht, htG⟩ := (hr.reads _ (ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩)).mp
      (pair_apply_mem_of_isFunc hf hx)
    obtain ⟨u, hu, hpu, htu⟩ := h.combine hG hp htG
    exact (hn ⟨u, hG.subset hu, hpu, _, hi, t, ht, htu⟩).elim
  exact ⟨p, hp, fun x hx r hr hs ↦ by
    by_contra hn
    exact he _ hr (h.le.mpr ⟨hr, hG.subset hp, hs⟩) ⟨x, hx, hn⟩⟩

theorem Reading.value (hr : Reading h G a (ZFSet.prod X Y) f F) (hG : IsGeneric h.order G)
    (hf : ZFSet.IsFunc X Y f) (hp : p ∈ G)
    (hx : x ∈ X) (hi : i ∈ Y) (ha : Accept F (ZFSet.pair x i) p) : apply f x = i :=
  apply_eq_of_mem (isFunction_of_isFunc hf)
    (hr.positive hG (ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩) hp ha)

theorem Run.values (h : Run M D B) (hG : IsGeneric h.order G)
    (hX : X ∈ M.carrier) (hx : SmallIn M.carrier X)
    (hY : Y ∈ M.carrier) (hy : SmallIn M.carrier Y)
    (hf : f ∈ (M.extend _ hG).carrier) (hff : ZFSet.IsFunc X Y f) :
    ∃ a F, Reading h G a (ZFSet.prod X Y) f F ∧ ∃ p ∈ G, Ready h.order.P p X Y F := by
  obtain ⟨a, F, hr⟩ := h.reading hG (prod_mem hX hY) (smallIn_prod hX hY hx hy) hf
  exact ⟨a, F, hr, hr.ready hG hX hY hff⟩

end TopologyByExample.Forcing.VariableLadders
