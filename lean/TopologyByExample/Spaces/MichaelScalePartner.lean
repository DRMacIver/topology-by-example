/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleExceptions
public import TopologyByExample.Spaces.MichaelScaleArrays
public import TopologyByExample.Spaces.MichaelScaleEventual

/-!
# Menger products of a Hurewicz space with a Lindelöf Michael family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification SelectionPrinciples CoverGames

namespace Family

variable (A : Family) {Y : Type*} [TopologicalSpace Y]

/-- Indexed members of an open cover still cover every slice. -/
theorem members_cover {U : Set (Set (A.space × Y))} (hu : IsOpenCover U)
    (p : A.space) (_ : out p ∈ finiteSupport) (y : Y) : ∃ i : U, (p, y) ∈ i.val := by
  obtain ⟨V, hv, hy⟩ := hu.covers (p, y)
  exact ⟨⟨V, hv⟩, hy⟩

/-- Every Lindelöf family of isolated enumerations gives a Menger product
with every Hurewicz space. -/
theorem partner [LindelofSpace A.space] (h : Hurewicz Y) :
    Wins .point .fin .sequence (A.space × Y) := by
  refine menger_except h.mengerSelection fun U hu ↦ ?_
  obtain ⟨F, k, hf⟩ := table (A := A) h (ι := fun n ↦ U n)
    (fun _ i ↦ i.val) (fun n i ↦ (hu n).isOpen _ i.property) (fun n ↦ A.members_cover (hu n))
  let g (n : ℕ) := k n n
  let B := {f ∈ A.members | f ≤ᶠ[atTop] g}
  have hc : B.Countable := countable_of_eventual inferInstance g
  let E := (out : A.space → _) ⁻¹' (finiteSupport ∪ rangeCode '' B)
  refine ⟨E, fun n ↦ F n n, (countable_finiteSupport.union
    (hc.image rangeCode)).preimage injective_out, fun p hp y ↦ ?_⟩
  rcases MichaelModification.mem p with h | ⟨f, ha, he⟩
  · exact (hp (.inl h)).elim
  have hnf : ¬f ≤ᶠ[atTop] g :=
    fun hb ↦ hp (.inr ⟨f, ⟨ha, hb⟩, he⟩)
  by_contra hn
  apply hnf
  filter_upwards [hf y] with n h
  exact le_of_not_gt fun hgn ↦ hn ⟨n, h n p f (A.increasing f ha) he.symm hgn⟩

end Family

end TopologyByExample.MichaelScale
