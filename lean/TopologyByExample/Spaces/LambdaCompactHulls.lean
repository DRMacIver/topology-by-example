/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GillmanJerisonLambda
public import Mathlib.Topology.UrysohnsLemma

/-!
# Compact hulls retained by Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample

/-- In a normal space, disjoint closed sets have disjoint Stone–Čech hulls. -/
theorem disjoint_stoneCech_hulls {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hzero, hone, hI⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  let g : X → I := fun x ↦ ⟨f x, hI x⟩
  have hg : Continuous g := f.continuous.subtype_mk _
  let G : StoneCech X → ℝ := fun p ↦ (stoneCechExtend hg p : I)
  have hG : Continuous G := continuous_subtypeVal.comp (continuous_stoneCechExtend hg)
  have hGzero : EqOn G 0 (stoneCechUnit '' A) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 0
    rw [stoneCechExtend_stoneCechUnit]
    exact hzero hx
  have hGone : EqOn G 1 (stoneCechUnit '' B) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 1
    rw [stoneCechExtend_stoneCechUnit]
    exact hone hx
  apply disjoint_left.2
  intro p hpA hpB
  have h0 := hGzero.closure hG continuous_const hpA
  have h1 := hGone.closure hG continuous_const hpB
  exact zero_ne_one (h0.symm.trans h1)

namespace GillmanJerisonLambda

/-- A closed real subset disjoint from the naturals has its whole compact hull inside Λ. -/
theorem hull_subset_range_inclusion {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    closure (stoneCechUnit '' A) ⊆ range inclusion := by
  have hdis := disjoint_stoneCech_hulls hA Nat.isClosedEmbedding_coe_real.isClosed_range hd
  have hnat : stoneCechUnit '' range (Nat.cast : ℕ → ℝ) = range lambdaNat := by
    rw [← range_comp]
    rfl
  rw [hnat] at hdis
  intro p hp
  have hn : p ∉ closure (range lambdaNat) := fun hc ↦ disjoint_left.1 hdis hp hc
  exact ⟨⟨p, fun h ↦ hn h.1⟩, rfl⟩

/-- The lift to Λ of such a closed real subset's Stone–Čech hull is compact. -/
theorem isCompact_lifted_hull {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    IsCompact (inclusion ⁻¹' closure (stoneCechUnit '' A)) :=
  isEmbedding_inclusion.isInducing.isCompact_preimage'
    isClosed_closure.isCompact (hull_subset_range_inclusion hA hd)

/-- Every point of a real set belongs to its lifted hull. -/
theorem real_mem_lifted_hull {A : Set ℝ} {x : ℝ} (hx : x ∈ A) :
    real x ∈ inclusion ⁻¹' closure (stoneCechUnit '' A) :=
  subset_closure ⟨x, hx, rfl⟩

end GillmanJerisonLambda
end TopologyByExample
