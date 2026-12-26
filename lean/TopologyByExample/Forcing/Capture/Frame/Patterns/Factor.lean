/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Assignment
public import TopologyByExample.Forcing.Capture.Frame.Patterns.OrderMatch

/-!
# Finite factorisation of the pattern order

Restriction splits a pattern into two independent patterns on a disjoint
partition, with union as inverse. This gives inverse complete embeddings
and identifies the corresponding generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F B X s t p q r u v i j k : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Extending a graph also extends each of its restrictions. -/
theorem restrict_sub (hp : p ⊆ q) (E : ZFSet.{u}) : restrict p E ⊆ restrict q E :=
  fun _ h ↦ mem_restrict.mpr ⟨hp (mem_restrict.mp h).1, (mem_restrict.mp h).2⟩

/-- Restriction to the two sets of a partition. -/
def splitGraph (E F s : ZFSet.{u}) := ZFSet.pair (restrict s E) (restrict s F)

namespace System

variable {wide : Bool}

variable {H : System V D B wide} {hE : E ∈ V} {hF : F ∈ V} {hX : X ∈ V}

/-- The restriction is a condition on the smaller domain. -/
theorem restriction (hF : F ∈ V) (hp : p ∈ (H.poset hE).P) :
    restrict p F ∈ (H.poset hF).P := by
  refine mem_poset.mpr ⟨H.cut hF (mem_poset.mp hp).1, ?_⟩
  rw [dom_restrict]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).2

/-- The union of patterns on disjoint domains is a condition on their union. -/
theorem join (hX : X ∈ V) (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F)
    (hs : s ∈ (H.poset hE).P) (ht : t ∈ (H.poset hF).P) :
    s ∪ t ∈ (H.poset hX).P := by
  obtain ⟨hs, he'⟩ := mem_poset.mp hs
  obtain ⟨ht, hf'⟩ := mem_poset.mp ht
  refine mem_poset.mpr ⟨H.union hs ht ?_, ?_⟩
  · intro i j k hj hk
    exact (hd i (he' (mem_dom.mpr ⟨j, hj⟩)) (hf' (mem_dom.mpr ⟨k, hk⟩))).elim
  · rw [he]
    intro i hi
    obtain ⟨j, hj⟩ := mem_dom.mp hi
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hj).imp
      (fun h ↦ he' (mem_dom.mpr ⟨_, h⟩)) fun h ↦ hf' (mem_dom.mpr ⟨_, h⟩))

/-- Joining the two restrictions recovers the original pattern. -/
theorem join_restrict (he : X = E ∪ F) (hp : p ∈ (H.poset hX).P) :
    restrict p E ∪ restrict p F = p := by
  ext z
  rw [ZFSet.mem_union]
  constructor
  · exact fun h ↦ h.elim (fun h ↦ (mem_restrict.mp h).1) fun h ↦ (mem_restrict.mp h).1
  intro hz
  obtain ⟨hp, hd⟩ := mem_poset.mp hp
  obtain ⟨i, j, rfl⟩ := (H.function hp).1 _ hz
  rw [he] at hd
  exact (ZFSet.mem_union.mp (hd (mem_dom.mpr ⟨j, hz⟩))).imp
    (fun h ↦ pair_mem_restrict.mpr ⟨hz, h⟩) fun h ↦ pair_mem_restrict.mpr ⟨hz, h⟩

/-- Taking the restrictions of a union on disjoint domains recovers the factors. -/
theorem split_join (hd : ∀ i ∈ E, i ∉ F)
    (hs : s ∈ (H.poset hE).P) (ht : t ∈ (H.poset hF).P) :
    splitGraph E F (s ∪ t) = ZFSet.pair s t := by
  obtain ⟨hs, hs'⟩ := mem_poset.mp hs
  obtain ⟨ht, ht'⟩ := mem_poset.mp ht
  refine ZFSet.pair_inj.mpr ⟨?_, ?_⟩
  · ext z
    constructor
    · intro h
      obtain ⟨h, i, hi, j, rfl⟩ := mem_restrict.mp h
      exact (ZFSet.mem_union.mp h).resolve_right fun h ↦ hd i hi (ht' (mem_dom.mpr ⟨_, h⟩))
    · intro h
      obtain ⟨i, j, rfl⟩ := (H.function hs).1 z h
      exact pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inl h), hs' (mem_dom.mpr ⟨j, h⟩)⟩
  · ext z
    constructor
    · intro h
      obtain ⟨h, i, hi, j, rfl⟩ := mem_restrict.mp h
      exact (ZFSet.mem_union.mp h).resolve_left fun h ↦ hd i (hs' (mem_dom.mpr ⟨_, h⟩)) hi
    · intro h
      obtain ⟨i, j, rfl⟩ := (H.function ht).1 z h
      exact pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inr h), ht' (mem_dom.mpr ⟨j, h⟩)⟩

/-- Comparing the restrictions is equivalent to comparing the original patterns. -/
theorem split_le (hE : E ∈ V) (hF : F ∈ V) (he : X = E ∪ F)
    (hp : p ∈ (H.poset hX).P) (hq : q ∈ (H.poset hX).P) :
    (H.poset hX).Le p q ↔ (prodPoset (H.poset hE) (H.poset hF)).Le
      (splitGraph E F p) (splitGraph E F q) := by
  rw [splitGraph, splitGraph, prodPoset_le_iff, le_iff, le_iff, le_iff]
  constructor
  · rintro ⟨-, -, h⟩
    exact ⟨⟨restriction hE hp, restriction hE hq, restrict_sub h E⟩,
      restriction hF hp, restriction hF hq, restrict_sub h F⟩
  rintro ⟨⟨-, -, h₁⟩, -, -, h₂⟩
  refine ⟨hp, hq, fun z hz ↦ ?_⟩
  rw [← join_restrict he hq] at hz
  exact (ZFSet.mem_union.mp hz).elim (fun h ↦ (mem_restrict.mp (h₁ h)).1)
    fun h ↦ (mem_restrict.mp (h₂ h)).1

/-- The internal isomorphism from the whole domain to the product of the factors. -/
theorem factor (H : System V D B wide) (hX : X ∈ V) (hE : E ∈ V) (hF : F ∈ V)
    (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F) :
    OrderMatch (H.poset hX) (prodPoset (H.poset hE) (H.poset hF))
      (fun p q ↦ q = splitGraph E F p) where
  graph := by unfold splitGraph; zfdef
  forward := fun _ hp ↦ ⟨_, ⟨ZFSet.pair_mem_prod.mpr ⟨restriction hE hp, restriction hF hp⟩,
    rfl⟩, fun _ h ↦ h.2⟩
  backward := by
    intro q hq
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hq
    refine ⟨s ∪ t, ⟨join hX he hd hs ht, (split_join hd hs ht).symm⟩, ?_⟩
    rintro p ⟨hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact (join_restrict he hp).symm
  one := by
    change ZFSet.pair (∅ : ZFSet.{u}) ∅ = splitGraph E F ∅
    have h (Y : ZFSet.{u}) : restrict (∅ : ZFSet.{u}) Y = ∅ :=
      ZFSet.ext fun _ ↦ ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    rw [splitGraph, h, h]
  order := by
    rintro p hp p' hp' _ _ _ _ rfl rfl
    exact split_le hE hF he hp hp'

end System

end TopologyByExample.Forcing.CapturePatterns
