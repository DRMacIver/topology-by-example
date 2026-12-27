/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PolyMetric
public import TopologyByExample.Theorems.CellLike.SubdivisionSupport

/-!
# Subordinate labels of a subdivision

For any open cover of a compact subset of the geometric
realization, label each vertex of a suitable subdivision by
a member covering its closed star within that subset.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

variable [Nonempty P]

theorem select_stars {ι : Type*} [Nonempty ι] {K : Set (Poly P)} (hK : IsCompact K)
    {U : ι → Set (Poly P)} (ho : ∀ i, IsOpen (U i)) (hc : K ⊆ ⋃ i, U i) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (D : Refinement Q P) (l : Q → ι),
      D.Thin ∧ ∀ x, D.homeo x ∈ K → ∀ p, 0 < x.weight p → D.homeo x ∈ U (l p) := by
  obtain ⟨δ, hδ, h⟩ := lebesgue hK ho hc
  obtain ⟨Q, _, _, D, ht, hd⟩ := Refinement.fine_thin P hδ
  have he (p : Q) : ∃ i, ∀ x, D.homeo x ∈ K → 0 < x.weight p → D.homeo x ∈ U i := by
    by_cases hp : ∃ x, D.homeo x ∈ K ∧ 0 < x.weight p
    · obtain ⟨x, hx, hx'⟩ := hp
      obtain ⟨i, hi⟩ := h _ hx
      exact ⟨i, fun y _ hy ↦ hi _ (hd p x (star_of_pos hx') y (star_of_pos hy))⟩
    · obtain ⟨i⟩ := ‹Nonempty ι›
      exact ⟨i, fun x hx hx' ↦ (hp ⟨x, hx, hx'⟩).elim⟩
  choose l hl using he
  exact ⟨Q, inferInstance, inferInstance, D, l, ht, fun x hx p ↦ hl p x hx⟩

end Poly

end TopologyByExample.CellLike
