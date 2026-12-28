/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoSimplex

/-!
# Simplices and skeleta in a coordinate space

The ambient vertex set is finite but carries no order.
The skeleton index counts vertices, so triangles belong
to its third stage.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

/-- Barycentric coordinate vectors on the vertex set P. -/
abbrev Weights (P : Type*) := P → ℝ

namespace Weights

variable {P : Type*} [Fintype P] {s t : Finset P} {x : Weights P} {i : P} {k l : ℕ}

/-- Membership in the simplex on s. -/
structure On (s : Finset P) (x : Weights P) : Prop where
  nonneg : ∀ i, 0 ≤ x i
  mass : ∑ i, x i = 1
  vertices : ∀ i, x i ≠ 0 → i ∈ s

/-- Union of the simplices on at most k vertices in s. -/
def Skel (k : ℕ) (s : Finset P) : Set (Weights P) :=
  {x | ∃ t ⊆ s, t.card ≤ k ∧ On t x}

theorem On.mono (hx : On s x) (h : s ⊆ t) : On t x :=
  ⟨hx.nonneg, hx.mass, fun i hi ↦ h (hx.vertices i hi)⟩

theorem On.zero (hx : On s x) (h : i ∉ s) : x i = 0 :=
  by_contra fun hi ↦ h (hx.vertices _ hi)

theorem On.skel (hx : On s x) (h : s.card ≤ k) : x ∈ Skel k s :=
  ⟨s, Finset.Subset.refl _, h, hx⟩

theorem Skel.on (hx : x ∈ Skel k s) : On s x := by
  obtain ⟨u, h, _, hu⟩ := hx
  exact hu.mono h

theorem Skel.mono (h : s ⊆ t) : Skel k s ⊆ Skel k t := by
  rintro _ ⟨u, hu, hcard, hx⟩
  exact ⟨u, hu.trans h, hcard, hx⟩

theorem Skel.enlarge (h : k ≤ l) : Skel k s ⊆ Skel l s := by
  rintro _ ⟨u, hu, hcard, hx⟩
  exact ⟨u, hu, hcard.trans h, hx⟩

theorem isClosed_on (s : Finset P) : IsClosed {x : Weights P | On s x} := by
  have e : {x : Weights P | On s x} = (⋂ i, {x | 0 ≤ x i}) ∩
      {x | ∑ i, x i = 1} ∩ (⋂ i ∉ s, {x | x i = 0}) := by
    ext x
    simp only [Set.mem_ofPred, Set.mem_inter_iff, Set.mem_iInter]
    exact ⟨fun hx ↦ ⟨⟨hx.nonneg, hx.mass⟩, fun _ hi ↦ hx.zero hi⟩,
      fun hx ↦ ⟨hx.1.1, hx.1.2, fun i hi ↦ by_contra fun h ↦ hi (hx.2 i h)⟩⟩
  rw [e]
  exact ((isClosed_iInter fun _ ↦ isClosed_le continuous_const
    (continuous_apply _)).inter (isClosed_eq (by fun_prop) continuous_const)).inter
      (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply _) continuous_const)

theorem isClosed_skel (k : ℕ) (s : Finset P) : IsClosed (Skel k s) := by
  classical
  have e : Skel k s = ⋃ u : {u : Finset P // u ⊆ s ∧ u.card ≤ k},
      {x : Weights P | On u.val x} := by
    ext x
    rw [Set.mem_iUnion]
    exact ⟨fun ⟨u, h, e, a⟩ ↦ ⟨⟨u, h, e⟩, a⟩,
      fun ⟨u, a⟩ ↦ ⟨u.val, u.property.1, u.property.2, a⟩⟩
  rw [e]
  exact isClosed_iUnion_of_finite fun _ ↦ isClosed_on _

end Weights

end TopologyByExample.CellLike
