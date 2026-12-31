/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Avoid

/-!
# Realizing every supported prescription in any colour

After arranging avoidance, a realization in the raw coordinates
also satisfies the actual prescription. This argument closes the
induction on stages, including the limit case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

variable {Y : Type} {L : Set J} {P : Pattern I J}

/-- The initial and reserved tests can be set independently on countable
sets of coordinates and in any prescribed colour. -/
def Independent (u : X → Y) : Prop :=
  ∀ F : Set I, ∀ G : Set J, F.Countable → G.Countable →
    ∀ (a : I → Bool) (b : J → Bool) (t : Y), ∃ x : X, u x = t ∧
      (∀ i ∈ F, D.initial i x = a i) ∧ ∀ j ∈ G, D.raw j x = b j

variable {D} {u : X → Y}

/-- Any consistent countable prescription has a raw realization. -/
theorem Independent.raw_realization (h : D.Independent u)
    (hp : P.Countable) (hc : Consistent P) (t : Y) :
    ∃ x ∈ box D.initial D.raw P, u x = t := by
  obtain ⟨b,hb⟩ := hc.total
  let F := (Sum.inl : I → I ⊕ J) ⁻¹' (Prod.fst '' P)
  have hf : F.Countable := (hp.image Prod.fst).preimage Sum.inl_injective
  obtain ⟨x,hx,ha,hr⟩ := h F (sites P) hf (sites_countable hp)
    (b ∘ Sum.inl) (b ∘ Sum.inr) t
  refine ⟨x,?_,hx⟩
  rintro ⟨i | j,c⟩ hq
  · exact (ha i ⟨_,hq,rfl⟩).trans (hb _ hq)
  exact (hr j ⟨_,hq,rfl⟩).trans (hb _ hq)

variable [WellFoundedLT J]

/-- Once all exceptional sets are avoided, the reserved answers
give the actual answers. -/
theorem transfer (hs : D.Supported P) (he : ∀ j ∈ sites P, D.Avoids j P)
    {x : X} (hx : x ∈ box D.initial D.raw P) : x ∈ D.realize P := by
  have valid (j : J) : ∀ b, (Sum.inr j,b) ∈ P → D.bit j x = b := by
    refine wellFounded_lt.induction (C := fun j : J ↦
      ∀ b, (Sum.inr j, b) ∈ P → D.bit j x = b) j ?_
    · intro j ih b hb
      have hp : x ∈ D.realize (restrictTo P (Iio j)) := by
        rintro ⟨i | k,c⟩ hq
        · exact hx _ hq.1
        exact ih k (show k < j from hq.2) c hq.1
      have hn : x ∉ D.exceptional j := disjoint_left.mp (he j ⟨_,hb,rfl⟩) hp
      have hr : D.raw j x = b := hx _ hb
      exact (D.bit_eq hn fun h ↦ hs j ((hr.symm.trans h) ▸ hb) hp).trans hr
  rintro ⟨i | j,b⟩ hq
  · exact hx _ hq
  exact valid j b hq

private theorem fill_step (h : D.Independent u) (t : Y) (hL : IsLowerSet L)
    (ih : ∀ j ∈ L, ∀ P, D.Good (Iio j) P → ∃ x ∈ D.realize P, u x = t)
    (P : Pattern I J) (hp : D.Good L P) : ∃ x ∈ D.realize P, u x = t := by
  obtain ⟨Q,hq,hsub,he⟩ := D.avoid_all hL
    (fun j hj R hr ↦ (ih j hj R hr).imp fun _ hx ↦ hx.1) hp
  obtain ⟨x,hx,ht⟩ := h.raw_realization hq.countable hq.consistent t
  exact ⟨x,box_anti hsub (transfer hq.supported he hx),ht⟩

/-- Every supported countable prescription has a realization in the
prescribed colour, at any initial stage and in the final topology. -/
theorem Independent.fill (h : D.Independent u) (t : Y) (hL : IsLowerSet L)
    (hp : D.Good L P) : ∃ x ∈ D.realize P, u x = t := by
  have ih (j : J) : ∀ Q, D.Good (Iio j) Q → ∃ x ∈ D.realize Q, u x = t :=
    wellFounded_lt.induction (C := fun j ↦
      ∀ Q, D.Good (Iio j) Q → ∃ x ∈ D.realize Q, u x = t)
      j fun k hk ↦ fill_step h t (IsLowerSet.Iio k) hk
  exact fill_step h t hL (fun j _ ↦ ih j) P hp

end Plan

end TopologyByExample.ColourGraph
