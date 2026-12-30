/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.Orbits

/-!
# Fixed-point-free homeomorphisms on the model and its layer

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Extension

/-- Negation as a homeomorphism of the two-point discrete space. -/
def flipBit : Bool ≃ₜ Bool :=
  ⟨⟨Bool.not, Bool.not, Bool.not_not, Bool.not_not⟩,
    continuous_of_discreteTopology, continuous_of_discreteTopology⟩

/-- Complement every bit, including the labels at both ends of any
added pair. -/
def move : Model ≃ₜ Model := homeo (Homeomorph.piCongrRight fun _ ↦ flipBit)

theorem moved (z : Model) : move z ≠ z := by
  have hn (x : Cantor) : (Homeomorph.piCongrRight fun _ ↦ flipBit) x ≠ x := by
    intro he
    exact Bool.not_ne_self (x 0) (congrFun he 0)
  rcases z with x | e
  · exact fun he ↦ hn x (base_injective he)
  · exact fun he ↦ hn e.left (congrArg Edge.left (tip_injective he))

theorem model_motion : ¬HomeomorphismFixedPointProperty Model := by
  intro h
  obtain ⟨x, hx⟩ := h.out move
  exact moved _ hx

/-- Moving one coordinate suffices to move every tuple in any
subspace closed under finite changes. -/
theorem Changes.motion {I K : Type*} [TopologicalSpace K] {S : Set (I → K)} (h : Changes S)
    (i : I) (e : K ≃ₜ K) (he : ∀ z, e z ≠ z) : ¬HomeomorphismFixedPointProperty S := by
  classical
  let F := Homeomorph.piCongrRight (fun j : I ↦ if j = i then e else Homeomorph.refl K)
  have hf (z : I → K) : F z = update z i (e (z i)) := by
    funext j
    change (if j = i then e else Homeomorph.refl K) (z j) = _
    by_cases hji : j = i <;> simp [hji]
  have hs (z : I → K) : z ∈ S ↔ F z ∈ S := by
    rw [hf]
    refine ⟨fun hz ↦ h _ hz _ _, fun hz ↦ ?_⟩
    simpa using h _ hz i (z i)
  intro hc
  obtain ⟨z, hz⟩ := hc.out (F.subtype hs)
  have hm : F z.val = z.val := congrArg Subtype.val hz
  rw [hf] at hm
  exact he _ ((update_self i (e (z.val i)) z.val).symm.trans (congrFun hm i))

end TopologyByExample.OrderedCantorPairs
