/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint

/-!
# Generic filters on disjoint coordinates

A generic filter for the whole order splits into two mutually generic
filters for disjoint coordinate sets. Conversely two mutually generic
filters determine a generic for the whole order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {G K : Set ZFSet.{u}}
variable {D E F B X s t p q : ZFSet.{u}}

namespace System

variable {wide : Bool}

variable {H : System V D B wide} {hE : E ∈ V} {hF : F ∈ V} {hX : X ∈ V}

/-- Both projections together detect membership in the filter. -/
theorem mem_joint_project (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (hF : F ∈ V)
    (he : X = E ∪ F) (hp : p ∈ (H.poset hX).P) :
    p ∈ G ↔ splitGraph E F p ∈ joint (H.project hE G) (H.project hF G) := by
  rw [splitGraph, mem_joint]
  constructor
  · intro h
    exact ⟨restrict_mem_project hG hE (by rw [he]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h,
      restrict_mem_project hG hF (by rw [he]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h⟩
  · rintro ⟨⟨-, h₁⟩, -, h₂⟩
    obtain ⟨r, hr, hr₁, hr₂⟩ := hG.directed h₁ h₂
    refine hG.upward hr hp (le_iff.mpr ⟨hG.subset hr, hp, ?_⟩)
    rw [← join_restrict he hp]
    exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ (le_iff.mp hr₁).2.2 h)
      fun h ↦ (le_iff.mp hr₂).2.2 h

/-- Projections to disjoint factors are jointly generic. -/
theorem joint_project (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (hF : F ∈ V)
    (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F) :
    IsGeneric (prodPoset (H.poset hE) (H.poset hF)) (joint (H.project hE G) (H.project hF G)) := by
  have I := H.factor hX hE hF he hd
  have he' : joint (H.project hE G) (H.project hF G) = I.symm.embedding.preimage G := by
    ext q
    by_cases hq : q ∈ (prodPoset (H.poset hE) (H.poset hF)).P
    · obtain ⟨p, ⟨hp, rfl⟩, -⟩ := I.backward q hq
      exact (mem_joint_project hG hE hF he hp).symm.trans (I.symm.preimage_iff hq hp rfl).symm
    · refine ⟨?_, fun h ↦ (hq h.1).elim⟩
      rintro ⟨s, hs, t, ht, rfl⟩
      exact (hq (ZFSet.pair_mem_prod.mpr ⟨hs.1, ht.1⟩)).elim
  rw [he']
  exact I.symm.embedding.preimage_isGeneric hG

/-- Recombine filters on two disjoint factors by taking the patterns whose
two restrictions belong to the given filters. -/
def merge (H : System V D B wide) (hX : X ∈ V) (E F : ZFSet.{u}) (G K : Set ZFSet.{u}) :=
  {p | p ∈ (H.poset hX).P ∧ restrict p E ∈ G ∧ restrict p F ∈ K}

/-- The merge of jointly generic filters is generic. -/
theorem merge_generic (hX : X ∈ V) (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F)
    (h : IsGeneric (prodPoset (H.poset hE) (H.poset hF)) (joint G K)) :
    IsGeneric (H.poset hX) (H.merge hX E F G K) := by
  have I := H.factor hX hE hF he hd
  have he' : H.merge hX E F G K = I.embedding.preimage (joint G K) := by
    ext p
    by_cases hp : p ∈ (H.poset hX).P
    · have hq : splitGraph E F p ∈ (prodPoset (H.poset hE) (H.poset hF)).P :=
        ZFSet.pair_mem_prod.mpr ⟨restriction hE hp, restriction hF hp⟩
      rw [I.preimage_iff hp hq rfl, splitGraph, mem_joint]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨hp, h⟩⟩
    · exact ⟨fun h ↦ (hp h.1).elim, fun h ↦ (hp h.1).elim⟩
  rw [he']
  exact I.embedding.preimage_isGeneric h

/-- The whole generic and the product generic generate the same model. -/
theorem project_extension (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (hF : F ∈ V)
    (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F) :
    genericExtension V (H.poset hX).P G =
      genericExtension V (prodPoset (H.poset hE) (H.poset hF)).P
        (joint (H.project hE G) (H.project hF G)) := by
  refine (H.factor hX hE hF he hd).extension_eq hG (joint_project hG hE hF he hd) ?_
  rintro p hp _ _ rfl
  exact mem_joint_project hG hE hF he hp

/-- The merged filter and its factors together generate the same model. -/
theorem merge_extension (hX : X ∈ V) (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F)
    (h : IsGeneric (prodPoset (H.poset hE) (H.poset hF)) (joint G K)) :
    genericExtension V (H.poset hX).P (H.merge hX E F G K) =
      genericExtension V (prodPoset (H.poset hE) (H.poset hF)).P (joint G K) := by
  refine (H.factor hX hE hF he hd).extension_eq (merge_generic hX he hd h) h ?_
  rintro p hp _ _ rfl
  rw [splitGraph, mem_joint]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨hp, h⟩⟩

section Iterated

variable {H : System M.carrier D B wide} {hX : X ∈ M.carrier}

/-- The second factor is generic over the extension by the first. -/
theorem project_over (hG : IsGeneric (H.poset hX) G) (hE : E ∈ M.carrier)
    (hF : F ∈ M.carrier) (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F)
    (h₁ : IsGeneric (H.poset hE) (H.project hE G)) :
    IsGeneric ((H.poset hF).lift (subset_genericExtension _ h₁.one_mem) :
      ForcingPoset (M.extend _ h₁).carrier) (H.project hF G) :=
  second_generic h₁ (project_generic hG hF (by
    rw [he]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))) (joint_project hG hE hF he hd)

/-- The iterated extension by the two projections is the original extension. -/
theorem iterated_extension (hG : IsGeneric (H.poset hX) G) (hE : E ∈ M.carrier)
    (hF : F ∈ M.carrier) (he : X = E ∪ F) (hd : ∀ i ∈ E, i ∉ F)
    (h₁ : IsGeneric (H.poset hE) (H.project hE G)) :
    (M.extend _ hG).carrier =
      ((M.extend _ h₁).extend _ (project_over hG hE hF he hd h₁)).carrier :=
  (project_extension hG hE hF he hd).trans (joint_extension h₁ (project_over hG hE hF he hd h₁))

end Iterated

end System

end TopologyByExample.Forcing.CapturePatterns
