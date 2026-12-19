/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Spaces.TinyBundle006

/-!
# Two values for planar Polish spaces

* The integer-punctured plane `ℝ² ∖ (ℤ × {0})` does not have covering dimension at most one: it
  contains the closed square `[1/4, 3/4] × [1/4, 3/4]`, which has covering dimension two.
* The plane minus its rational points has no cut point: removing one more point leaves the
  complement of a countable set in the plane, which is path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

namespace IntegerPuncturedPlane

/-- The integer-punctured plane contains a closed square. -/
theorem isClosedEmbedding_square :
    IsClosedEmbedding (fun p : I × I ↦ (⟨((p.1 : ℝ) / 2 + 1 / 4, (p.2 : ℝ) / 2 + 1 / 4),
      Or.inl (by have := p.2.property.1; positivity)⟩ : Space)) := by
  refine Continuous.isClosedEmbedding ?_ fun a b h ↦ ?_
  · fun_prop
  · have h1 := congrArg (fun z : Space ↦ z.val.1) h
    have h2 := congrArg (fun z : Space ↦ z.val.2) h
    simp only [add_left_inj, div_left_inj₀ (two_ne_zero' ℝ)] at h1 h2
    exact Prod.ext (Subtype.ext h1) (Subtype.ext h2)

/-- The integer-punctured plane does not have covering dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace Space := fun _ ↦
  PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding isClosedEmbedding_square)

end IntegerPuncturedPlane

namespace IrrationalCoordinatePlane

/-- The plane minus its rational points has no cut point. -/
theorem not_hasCutPoint : ¬HasCutPoint IrrationalCoordinatePlane := by
  have hr : 1 < Module.rank ℝ (ℝ × ℝ) := by
    rw [rank_prod', CommSemiring.rank_self]
    norm_num
  have hcount : irrationalCoordinateSetᶜ.Countable := by
    refine (countable_range (fun q : ℚ × ℚ ↦ ((q.1 : ℝ), (q.2 : ℝ)))).mono ?_
    rintro ⟨x, y⟩ h
    simp only [irrationalCoordinateSet, mem_compl_iff, mem_ofPred_eq, not_or, Irrational,
      not_not] at h
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := h
    exact ⟨(a, b), Prod.ext ha hb⟩
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  apply hp
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' ({p}ᶜ : Set IrrationalCoordinatePlane) =
      (insert p.val irrationalCoordinateSetᶜ)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact fun h ↦ h.elim (fun he ↦ hy (Subtype.ext he)) fun hn ↦ hn y.property
    intro hx
    have hmem : x ∈ irrationalCoordinateSet := Classical.byContradiction fun hn ↦ hx (Or.inr hn)
    exact ⟨⟨x, hmem⟩, fun he ↦ hx (Or.inl (congrArg Subtype.val he)), rfl⟩
  rw [he]
  exact ((hcount.insert _).isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected

end IrrationalCoordinatePlane

end TopologyByExample
