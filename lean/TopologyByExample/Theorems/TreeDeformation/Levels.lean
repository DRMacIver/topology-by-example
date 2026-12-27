/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Split

/-!
# Level changes across an open cut

At a boundary point the jump of a potential is chosen according to the side
containing its image. If the jump is constant along a connected set, the levels
on the two pieces become one constant after shifting the inside levels by that jump.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

variable {X : Type*} [TopologicalSpace X]

/-- Locally constant levels on the two closed sides of a cut. -/
structure Levels (U : Set X) (f : X → X) where
  /-- The levels on the complement of the open side. -/
  a : X → ℤ
  /-- The levels on the closure of the open side. -/
  b : X → ℤ
  /-- Continuity on the outer side. -/
  out_cont : ContinuousOn a Uᶜ
  /-- Continuity on the inner side. -/
  in_cont : ContinuousOn b (closure U)
  /-- Unit jump when the image of a boundary point is inside. -/
  up : ∀ x ∈ Uᶜ ∩ closure U, f x ∈ U → a x - b x = 1
  /-- Otherwise the levels match. -/
  same : ∀ x ∈ Uᶜ ∩ closure U, f x ∉ U → a x - b x = 0

variable {U : Set X} {f : X → X}

/-- Produce the levels with an arbitrary reference point at level zero. -/
lemma exists_levels (hs : Split X) (hu : IsOpen U) (hf : Continuous f) (z : X)
    (he : ∀ x ∈ Uᶜ ∩ closure U, f x ∉ Uᶜ ∩ closure U) :
    ∃ L : Levels U f, L.a z = 0 := by
  let E := Uᶜ ∩ closure U
  have hE : IsClosed E := hu.isClosed_compl.inter isClosed_closure
  let G := E ∩ f ⁻¹' closure U
  let D := E ∩ f ⁻¹' Uᶜ
  have hG : IsClosed G := hE.inter (isClosed_closure.preimage hf)
  have hD : IsClosed D := hE.inter (hu.isClosed_compl.preimage hf)
  have h : E = G ∪ D := by
    refine subset_antisymm (fun x hx => ?_) (union_subset inter_subset_left inter_subset_left)
    by_cases h : f x ∈ U
    · exact Or.inl ⟨hx, subset_closure h⟩
    exact Or.inr ⟨hx, h⟩
  have hd : Disjoint G D := Set.disjoint_left.mpr fun x hg hd =>
    he x hg.1 ⟨hd.2, hg.2⟩
  obtain ⟨a, b, ha, hb, h₁, h₂⟩ := hs _ _ _ _ hu.isClosed_compl isClosed_closure hG hD h hd
  refine ⟨⟨fun x => a x - a z, fun x => b x - a z, ha.sub continuousOn_const,
    hb.sub continuousOn_const, ?_, ?_⟩, sub_self _⟩
  · intro x hx hfx
    have h' := h₁ x ⟨hx, subset_closure hfx⟩
    omega
  · intro x hx hfx
    have h' := h₂ x ⟨hx, hfx⟩
    omega

/-- The common level after correcting for a constant jump. -/
lemma Levels.constant (L : Levels U f) (hu : IsOpen U)
    {J : Set X} (hj : IsClosed J) (hc : IsPreconnected J) (hne : J.Nonempty)
    (k : ℤ) (he : ∀ x ∈ J, x ∈ Uᶜ ∩ closure U → L.a x - L.b x = k) :
    ∃ v : ℤ, (∀ x ∈ J, x ∉ U → L.a x = v) ∧ (∀ x ∈ J, x ∈ closure U → L.b x + k = v) := by
  classical
  let g := fun x => if x ∈ U then L.b x + k else L.a x
  have hout (x : X) (hx : x ∉ U) : g x = L.a x := by simp only [g, hx, ite_false]
  have hin (x : X) (hx : x ∈ J) (hu' : x ∈ closure U) : g x = L.b x + k := by
    by_cases h : x ∈ U
    · simp only [g, h, ite_true]
    rw [hout x h]
    have := he x hx ⟨h, hu'⟩
    omega
  have h₁ : ContinuousOn g (J ∩ Uᶜ) :=
    (L.out_cont.mono inter_subset_right).congr (fun x hx => hout x hx.2)
  have h₂ : ContinuousOn g (J ∩ closure U) :=
    ((L.in_cont.mono inter_subset_right).add continuousOn_const).congr
      (fun x hx => hin x hx.1 hx.2)
  have hg : ContinuousOn g J := by
    apply (h₁.union_of_isClosed h₂ (hj.inter hu.isClosed_compl) (hj.inter isClosed_closure)).mono
    intro x hx
    by_cases h : x ∈ U
    · exact Or.inr ⟨hx, subset_closure h⟩
    · exact Or.inl ⟨hx, h⟩
  obtain ⟨z, hz⟩ := hne
  exact ⟨g z, fun x hx h => (hout x h).symm.trans (integer_constant hc hg hx hz),
    fun x hx h => (hin x hx h).symm.trans (integer_constant hc hg hx hz)⟩

end TopologyByExample.TreeDeformation
