/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusExtension

/-!
# Connected pseudocompact extensions of subgroups of circle powers

For an additive subgroup of the circle product the translated
copies form a subgroup. The original embedding is additive, and
the new group has precisely the same α and Ramsey properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal

namespace TopologyByExample.Alpha.Torus

/-- The extension is a subgroup when the given set is a subgroup. -/
def Matrix.group (a : Matrix) (G : AddSubgroup K) : AddSubgroup Pair where
  carrier := a.extension G
  zero_mem' := ⟨0, G.zero_mem, 0, by rw [map_zero, add_zero]; rfl⟩
  add_mem' := by
    rintro _ _ ⟨x, hx, w, rfl⟩ ⟨y, hy, v, rfl⟩
    refine ⟨_, G.add_mem hx hy, w + v, ?_⟩
    rw [map_add, add_add_add_comm (x, (0 : K))]
    simp
  neg_mem' := by
    rintro _ ⟨x, hx, w, rfl⟩
    refine ⟨_, G.neg_mem hx, -w, ?_⟩
    rw [map_neg, neg_add]
    simp

variable {X : Type} [AddCommGroup X] [TopologicalSpace X]

/-- Realize every subgroup of the fixed power as a closed subgroup of a
connected pseudocompact group with the same selection properties. -/
theorem group_of_embedding {f : X →+ K} (hf : IsEmbedding f) :
    ∃ (H : AddSubgroup Pair) (g : X →+ H), IsClosedEmbedding g ∧ ConnectedSpace H ∧
      PseudocompactSpace H ∧ (∀ k, Space k H ↔ Space k X) ∧ (Ramsey H ↔ Ramsey X) := by
  obtain ⟨a⟩ := matrix
  let e : X ≃ₜ f.range := hf.toHomeomorph
  let H := a.group f.range
  let g : X →+ H := {
    toFun := a.copy f.range 0 ∘ e
    map_zero' := Subtype.ext (show (f 0, (0 : K)) + a.combine 0 = 0 by
      rw [map_zero, map_zero, add_zero]; rfl)
    map_add' := fun x y ↦ Subtype.ext (by
      change (f (x + y), (0 : K)) + a.combine 0 =
        ((f x, (0 : K)) + a.combine 0) + ((f y, (0 : K)) + a.combine 0)
      simp) }
  have hc : SequentialCopies H f.range := a.copies _
  refine ⟨H, g, (a.closed_copy _ 0).comp e.isClosedEmbedding,
    a.connected_extension _ ⟨0, f.range.zero_mem⟩,
    (a.full_extension _ ⟨0, f.range.zero_mem⟩).pseudocompact,
    fun _ ↦ hc.space_iff.trans (space_iff e).symm, ?_⟩
  exact hc.ramsey_iff.trans ⟨fun h ↦ h.inducing e.isInducing,
    fun h ↦ h.inducing e.symm.isInducing⟩

/-- Padding a power of at most continuum many circles with zero coordinates. -/
theorem pad {J : Type} (hj : #J ≤ 𝔠) :
    ∃ p : (J → T) →+ K, IsEmbedding p := by
  classical
  obtain ⟨e⟩ := hj.trans_eq card.symm
  let p : (J → T) →+ K := {
    toFun := fun x i ↦ if h : i ∈ range e then x h.choose else 0
    map_zero' := funext fun i ↦ by split <;> rfl
    map_add' := fun x y ↦ funext fun i ↦ by simp only [Pi.add_apply]; split <;> simp }
  let r (x : K) (j) := x (e j)
  have hi : LeftInverse r p := by
    intro x
    funext j
    have h : e j ∈ range e := mem_range_self j
    change (if h' : e j ∈ range e then x h'.choose else 0) = x j
    rw [dite_eq_left h, e.injective h.choose_spec]
  refine ⟨p, hi.isEmbedding (continuous_pi fun j ↦ continuous_apply (e j))
    (continuous_pi fun i ↦ ?_)⟩
  change Continuous (fun x : J → T ↦ if h : i ∈ range e then x h.choose else 0)
  by_cases h : i ∈ range e
  · simp only [dite_eq_left h]
    exact continuous_apply _
  simp only [dite_eq_right h]
  exact continuous_const

/-- Extend a group embedded in a power of at most continuum many circles. -/
theorem connected_group {J : Type} (hj : #J ≤ 𝔠) {f : X →+ (J → T)} (hf : IsEmbedding f) :
    ∃ (H : AddSubgroup Pair) (g : X →+ H), IsClosedEmbedding g ∧ ConnectedSpace H ∧
      PseudocompactSpace H ∧ (∀ k, Space k H ↔ Space k X) ∧ (Ramsey H ↔ Ramsey X) := by
  obtain ⟨p, hp⟩ := pad hj
  exact group_of_embedding (f := p.comp f) (hp.comp hf)

end TopologyByExample.Alpha.Torus
