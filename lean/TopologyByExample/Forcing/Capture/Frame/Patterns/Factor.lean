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

end System

end TopologyByExample.Forcing.CapturePatterns
