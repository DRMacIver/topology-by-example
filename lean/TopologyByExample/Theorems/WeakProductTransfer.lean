/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductFaces
public import TopologyByExample.Theorems.WeakProductPatches

/-!
# A sufficient test for normality of a weak product

For each point, intersect the neighbourhood conditions from every
subset of its finite support. At a hypothetical common point of
the resulting neighbourhoods, use the intersection of the two
original supports to obtain incompatible tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {L : Type} (M : ∀ i, Markers (b i) L)

/-- Require compatible test results for every possible opposite record. -/
def neighbourhood (c : Bool) (U : ∀ Q : Set I, Q.Finite → Set (Test X L Q))
    (x : Space b) : Set (Space b) :=
  {z | hits M x ⊆ hits M z ∧ ∀ (Q : Set I) (hq : Q.Finite) (y : Space b),
    hits M y ⊆ hits M z → Q = supp x ∩ supp y →
      (project Q z, overlay (record M Q c x) (record M Q (!c) y)) ∈ U Q hq}

theorem neighbourhood_mem (c : Bool) (U : ∀ Q : Set I, Q.Finite → Set (Test X L Q))
    (x : Space b) (h : ∀ Q hq, U Q hq ∈ 𝓝 (test M Q c x)) :
    neighbourhood M c U x ∈ 𝓝 x := by
  have ht : ∀ᶠ z in 𝓝 x, ∀ Q ∈ 𝒫 (supp x), ∀ (hq : Q.Finite) (y : Space b),
      hits M y ⊆ hits M z → Q = supp x ∩ supp y →
      (project Q z, overlay (record M Q c x) (record M Q (!c) y)) ∈ U Q hq := by
    refine (eventually_all_finite (supp_finite x).powerset).mpr ?_
    intro Q hq
    filter_upwards [patch M c x (h Q ((supp_finite x).subset hq))] with z hz _
    exact hz
  filter_upwards [retain M x, ht] with z hz ht'
  refine ⟨hz, fun Q hq y hy he ↦ ht' Q ?_ hq y hy he⟩
  rw [he]
  exact inter_subset_left

theorem normal (h : GoodTests X L) (M : ∀ i, Markers (b i) L) :
    NormalSpace (Space b) := by
  constructor
  intro A B ha hb hd
  choose U V hu hv he using fun Q hq ↦ separate_tests M (Q := Q) h hq ha hb hd
  refine ⟨⋃ x ∈ A, interior (neighbourhood M false U x),
    ⋃ y ∈ B, interior (neighbourhood M true V y),
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior,
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior, ?_, ?_, ?_⟩
  · exact fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_interior_iff_mem_nhds.mpr
      (neighbourhood_mem M false U x fun Q hq ↦ hu Q hq x hx)⟩
  · exact fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, mem_interior_iff_mem_nhds.mpr
      (neighbourhood_mem M true V y fun Q hq ↦ hv Q hq y hy)⟩
  refine disjoint_left.mpr ?_
  intro z hz hz'
  obtain ⟨x, -, hx⟩ := mem_iUnion₂.mp hz
  obtain ⟨y, -, hy⟩ := mem_iUnion₂.mp hz'
  obtain ⟨h₁, h₂⟩ := interior_subset hx
  obtain ⟨h₃, h₄⟩ := interior_subset hy
  have hq := (supp_finite x).inter_of_left (supp y)
  have ht := h₄ _ hq x h₁ (inter_comm _ _)
  rw [overlay_comm] at ht
  exact disjoint_left.mp (he _ hq) (h₂ _ hq y h₃ rfl) ht

end TopologyByExample.WeakProduct
