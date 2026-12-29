/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Poset

/-!
# Directed unions and closure

A directed union preserves all previously assigned meets.
For a sequence of length at most the support bound the union
is itself a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {K p q a x y : ZFSet.{u}}

theorem edge_union : Rel (sUnion a) x y ↔ ∃ r ∈ a, Rel r x y := mem_sUnion

/-- A directed union is an order which preserves all earlier common lower bounds
in the sense of the forcing. -/
theorem directed_union (hs : ∀ p ∈ a, Shape K p)
    (hd : ∀ p ∈ a, ∀ q ∈ a, ∃ r ∈ a, End K r p ∧ End K r q) :
    Shape K (sUnion a) ∧ ∀ p ∈ a, End K (sUnion a) p := by
  have sub (p) (hp : p ∈ a) : p ⊆ sUnion a := fun _ h ↦ mem_sUnion.mpr ⟨p, hp, h⟩
  have both {x y z t} (e : Rel (sUnion a) x y) (f : Rel (sUnion a) z t) :
      ∃ p ∈ a, Rel p x y ∧ Rel p z t := by
    obtain ⟨p, hp, h₁⟩ := edge_union.mp e
    obtain ⟨q, hq, h₂⟩ := edge_union.mp f
    obtain ⟨r, hr, hrp, hrq⟩ := hd p hp q hq
    exact ⟨r, hr, hrp.up h₁, hrq.up h₂⟩
  have he : ∀ p ∈ a, End K (sUnion a) p := by
    intro p hp
    refine ⟨sub p hp, fun x hx y hy z hz h₁ h₂ ↦ ?_⟩
    obtain ⟨q, hq, h₁, h₂⟩ := both h₁ h₂
    obtain ⟨r, hr, hrp, hrq⟩ := hd p hp q hq
    obtain ⟨b, hb, he, hf, hg⟩ := hrp.2 x hx y hy z hz (hrq.up h₁) (hrq.up h₂)
    exact ⟨b, hb, he, hf, sub r hr hg⟩
  have ht {x y z} (e : Rel (sUnion a) x y) (f : Rel (sUnion a) y z) :
      Rel (sUnion a) x z := by
    obtain ⟨p, hp, h₁, h₂⟩ := both e f
    exact (he p hp).up ((hs p hp).trans h₁ h₂)
  refine ⟨⟨?_, ?_, fun _ _ _ _ _ _ ↦ ht, ?_⟩, he⟩
  · intro z hz
    obtain ⟨p, hp, hz⟩ := mem_sUnion.mp hz
    exact (hs p hp).1 hz
  · intro x hx y hy h
    obtain ⟨p, hp, h₁⟩ := edge_union.mp h
    obtain ⟨ho, hr, hu⟩ := (hs p hp).2.1 x hx y hy h₁
    exact ⟨ho, (he p hp).up hr, (he p hp).up hu⟩
  intro x _ y _ z _ h₁ h₂
  obtain ⟨p, hp, h₁, h₂⟩ := both h₁ h₂
  obtain ⟨b, hb, hb', hu⟩ := (hs p hp).glb h₁ h₂
  refine ⟨b, ((hs p hp).ends hb).1, (he p hp).up hb, (he p hp).up hb',
    fun w hw hx hy ↦ ?_⟩
  obtain ⟨t, _, e, f, g⟩ := (he p hp).2 x ((hs p hp).mem h₁) y ((hs p hp).mem h₂)
    w hw hx hy
  exact ht g ((he p hp).up (hu t e f))

namespace Params

theorem closed (c : Params M) : ClosedBelow c.poset c.W := by
  intro δ hd f hf hu he
  have hr : ∀ p ∈ ran f, ∃ i ∈ δ, p = apply f i := by
    intro p hp
    rw [mem_ran_iff (isFunction_of_isFunc hu), dom_eq_of_isFunc hu] at hp
    exact hp
  have hc (p) (hp : p ∈ ran f) : p ∈ c.pool := by
    obtain ⟨i, hi, rfl⟩ := hr p hp
    exact apply_mem_codomain hu hi
  have hs (p) (hp : p ∈ ran f) := c.shape (hc p hp)
  obtain ⟨h, hl⟩ := directed_union hs (by
    intro p hp q hq
    have hre := End.refl (hs p hp)
    have hrq := End.refl (hs q hq)
    obtain ⟨i, hi, rfl⟩ := hr p hp
    obtain ⟨j, hj, rfl⟩ := hr q hq
    have ho := c.wr.1.1.mem hd
    rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with hij | rfl | hji
    · exact ⟨_, hq, (c.le_iff.mp (he j hj i hij)).2.2, hrq⟩
    · exact ⟨_, hp, hre, hre⟩
    exact ⟨_, hp, hre, (c.le_iff.mp (he i hi j hji)).2.2⟩)
  have hi := hasInjectionIn_trans (ran_mem hf) (trans c.wm hd) c.mem
    (hasInjectionIn_ran_of_func (trans c.wm hd) hf hu)
    (hasInjectionIn_of_mem_cardSuccIn c.mem hd)
  have hp := c.mem_pool.mpr ⟨sUnion_mem (ran_mem hf), h,
    hasInjectionIn_dom_sUnion c.mem c.card c.inf (ran_mem hf) hi
      fun p h' ↦ c.size (hc p h')⟩
  exact ⟨_, hp, fun i h' ↦ c.le_iff.mpr ⟨hp, apply_mem_codomain hu h',
    hl _ (mem_ran.mpr ⟨i, pair_apply_mem_of_isFunc hu h'⟩)⟩⟩

end Params

end TopologyByExample.Forcing.TallOrder
