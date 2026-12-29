/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Cover
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Scale

/-!
# Extending a cover across a closed layer

A layer need only have a suitable decomposition on the part outside the
preceding layers. The preceding part already has a countable cover by
protected open sets. Removing this open cover leaves a closed piece of
the new layer to which the scale argument applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures.Frame

open Set Filter Cardinal Topology

open CardinalCharacteristics

variable {X I : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  {D : Frame I X} {A B : I → Set X}

/-- Extend a cover across one layer. No closedness of the earlier part is required. -/
theorem Layer.covered_of_diff (h : D.Layer B) (ha : D.Covered A)
    (hN : ∀ i, NormalSpace (D.Y i)) (hF : FirstCountableCwh) (hb : boundingNumber = ℵ₁)
    (hpieces : ∀ i, Pieces (D.tip i) (B i \ A i)) : D.Covered B := by
  obtain ⟨G, ho, hp, hs⟩ := ha
  let V (i : I) := ⋃ n, G n i
  have hc : D.Covered V := ⟨G, ho, hp, fun _ ↦ Subset.rfl⟩
  let R (i : I) := B i \ V i
  have hr : D.Layer R := by
    refine ⟨fun i ↦ sdiff_subset.trans (h.sub i), fun i ↦ ?_⟩
    exact (h.closed i).sdiff
      ((isOpen_iUnion fun n ↦ ho n i).preimage continuous_subtypeVal)
  have hp' (i : I) : Pieces (D.tip i) (R i) :=
    (hpieces i).mono (sdiff_subset_sdiff_right (hs i))
  have hc' := hr.covered hN hF (graded_of_pieces hb hp')
  refine (hc.union hc').mono fun i x hx ↦ or_iff_not_imp_left.mpr ?_
  exact fun hn ↦ ⟨hx, hn⟩

/-- A relatively closed part of each puncture and its complement cannot both
admit these decompositions when the contacts are unavoidable. -/
theorem Meets.no_split (hm : D.Meets) (hF : FirstCountableCwh)
    (hb : boundingNumber = ℵ₁) (hN : ∀ i, NormalSpace (D.Y i))
    (h : D.Layer A) (h₀ : ∀ i, Pieces (D.tip i) (A i))
    (h₁ : ∀ i, Pieces (D.tip i) (D.Y i \ A i)) : False := by
  have hc := h.covered hN hF (graded_of_pieces hb h₀)
  have hl : D.Layer D.Y := ⟨fun _ ↦ Subset.rfl, fun i ↦ by
    rw [show ((↑) ⁻¹' D.Y i : Set (D.Y i)) = Set.univ from
      eq_univ_of_forall fun x ↦ x.property]
    exact isClosed_univ⟩
  exact hm.not_covered hF (hl.covered_of_diff hc hN hF hb h₁)

end TopologyByExample.CoherentNormality.Punctures.Frame
