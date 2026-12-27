/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Sheet
public import TopologyByExample.Spaces.CompleteMetricBiconnected

/-!
# Connected complements in the complete biconnected example

In an amalgam with repeated sheets the complement of one open bulk
is a retract. Fold the selected sheet onto another copy while keeping all
the others fixed. This verifies the connected exterior condition for the
complete metric example under the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

open MetricAmalgam Cardinal

/-- The exterior of one open bulk is connected if its piece admits
a nonexpanding map to another piece preserving all core labels.
In particular, the target may be an exact copy of that piece. -/
theorem exterior_of_duplicate {ι K : Type*} {E : ι → Type*}
    [Nonempty ι] [Nonempty K] [MetricSpace K] [CompleteSpace K] [∀ i, MetricSpace (E i)]
    (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i)) [ConnectedSpace (Space e he)]
    {i j : ι} (hne : i ≠ j) (r : E i → E j) (hr : LipschitzWith 1 r)
    (hp : ∀ k, r (e i k) = e j k) :
    IsConnected (range (ofPiece e he i) \ range (core e he))ᶜ := by
  classical
  let g (l : ι) (y : E l) : Space e he :=
    if h : l = i then ofPiece e he j (r (h ▸ y)) else ofPiece e he l y
  have hg (l : ι) : LipschitzWith 1 (g l) := by
    by_cases h : l = i
    · subst l
      simpa only [g, dite_eq_left, one_mul, comp_def] using
        (isometry_ofPiece e he j).lipschitzWith.comp hr
    · simpa only [g, dite_eq_right h] using (isometry_ofPiece e he l).lipschitzWith
  have hc (l : ι) (k : K) : g l (e l k) = core e he k := by
    by_cases h : l = i
    · subst l
      simp only [g, dite_eq_left, hp, ← core_eq_ofPiece]
    · simp only [g, dite_eq_right h, ← core_eq_ofPiece]
  let f := MetricAmalgam.map e he g (core e he) hg hc
  have hf : Continuous f := (lipschitz_map e he g _ hg hc).continuous
  have ho {l : ι} (hl : l ≠ i) (y : E l) :
      ofPiece e he l y ∈ (range (ofPiece e he i) \ range (core e he))ᶜ := by
    rintro ⟨⟨x, hx⟩, hn⟩
    exact hn (ofPiece_eq_of_ne_mem_core e he hl hx.symm)
  have hn : range f = (range (ofPiece e he i) \ range (core e he))ᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      obtain ⟨l, z, rfl⟩ := exists_piece e he y
      change g l z ∈ _
      unfold g
      split
      · exact ho hne.symm _
      · next h => exact ho h _
    · intro hx
      by_cases h : x ∈ range (core e he)
      · obtain ⟨k, rfl⟩ := h
        exact ⟨_, map_core e he g _ hg hc k⟩
      obtain ⟨l, y, rfl⟩ := exists_piece e he x
      have hl : l ≠ i := by
        rintro rfl
        exact hx ⟨mem_range_self _, h⟩
      exact ⟨ofPiece e he l y,
        show g l y = ofPiece e he l y by simp only [g, dite_eq_right hl]⟩
  rw [← hn]
  exact isConnected_range hf

namespace Complete

open Conj5ThinSeed Conj5Complete

variable (hCH : continuum.{0} = aleph 1)

/-- The common core in the complete metric example. -/
def base : Set (Conj5Complete.Space hCH) :=
  range (core (port hCH) (isometry_port hCH))

/-- Place an unpadded thin seed inside a particular sheet. -/
def seed (i : Copies hCH) : actualStripData.Space → Conj5Complete.Space hCH :=
  ofPiece (port hCH) (isometry_port hCH) i ∘ Conj5CompletePieces.inclusion i.1

private theorem closed_seed (i : Copies hCH) : IsClosedEmbedding (seed hCH i) := by
  have hi : IsClosedEmbedding (Conj5CompletePieces.inclusion i.1) :=
    (UnitSum.isometry_inl (fun _ _ ↦ BoundedMetric.dist_le_one _ _)).isClosedEmbedding.comp
      (Conj5CompletePieces.normalizedHomeomorph i.1).symm.isClosedEmbedding
  exact (isometry_ofPiece _ _ i).isClosedEmbedding.comp hi

private theorem ports (i : Copies hCH) (x : actualStripData.Space) :
    seed hCH i x ∈ base hCH ↔ x ∈ range actualStripData.boundaryPort := by
  constructor
  · rintro ⟨k, hk⟩
    rw [core_eq_ofPiece _ _ i] at hk
    by_contra hx
    exact Conj5CompletePieces.inclusion_notMem_range_port i.1 hx
      ⟨k, (isometry_ofPiece _ _ i).injective hk⟩
  · rw [← i.1.range_port]
    rintro ⟨k, rfl⟩
    refine ⟨⟨k.val⟩, ?_⟩
    rw [core_eq_ofPiece _ _ i]
    exact congrArg (ofPiece _ _ i) (Conj5CompletePieces.port_eq_inclusion i.1 k)

private theorem same_bulk (i : Copies hCH) :
    range (seed hCH i) \ base hCH =
    range (ofPiece (port hCH) (isometry_port hCH) i) \ base hCH := by
  refine Subset.antisymm (sdiff_subset_sdiff (range_comp_subset_range _ _) Subset.rfl) ?_
  rintro _ ⟨⟨⟨y | y⟩, rfl⟩, hy⟩
  · refine ⟨⟨Conj5CompletePieces.normalizedHomeomorph i.1 y, ?_⟩, hy⟩
    unfold seed Conj5CompletePieces.inclusion
    rw [comp_apply, Homeomorph.symm_apply_apply]
    rfl
  · have he : port hCH i ⟨y.val.val⟩ = UnitSum.inr y :=
      Padding.port_notMem _ _ _ y.val.property
    refine (hy ⟨⟨y.val.val⟩, ?_⟩).elim
    rw [core_eq_ofPiece _ _ i, he]
    rfl

/-- Every repeated sheet of the CH example satisfies the hypotheses
for the midpoint separator. -/
private def sheet (i : Copies hCH) : Sheet actualStripData (Conj5Complete.Space hCH) where
  D := base hCH
  countable := by
    have : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
    have : Countable Core := DiscreteCore.equiv.injective.countable
    exact countable_range _
  closed := isClosed_range_core _ _
  discrete := (isometry_core _ _).isEmbedding.isInducing.isDiscrete_range
  dispersion :=
    @isTotallyDisconnected_compl_core (Copies hCH) Core (Piece hCH)
      inferInstance inferInstance (fun _ ↦ inferInstance) (port hCH) (isometry_port hCH)
      inferInstance inferInstance (fun _ ↦ inferInstance)
      (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1)
  j := seed hCH i
  embedding := closed_seed hCH i
  ports := ports hCH i
  bulk := by
    rw [same_bulk hCH i]
    exact isOpen_bulk _ _ i
  exterior := by
    rw [same_bulk hCH i]
    have : BiconnectedSpace (Conj5Complete.Space hCH) :=
      (Conj5Complete.biconnected_no_dispersion hCH).1
    have : ConnectedSpace (Conj5Complete.Space hCH) :=
      connectedSpace_iff_univ.mpr ⟨univ_nonempty, isPreconnected_univ⟩
    let j : Copies hCH := (i.1, i.2 + 1)
    have hne : i ≠ j := fun h ↦ (lt_add_one i.2).ne (congrArg Prod.snd h)
    exact exterior_of_duplicate _ _ hne id isometry_id.lipschitzWith (fun _ ↦ rfl)

/-- The complete metric biconnected example under CH admits a closed discrete
countable dispersion set on which connected complements fail to be closed
under binary unions of the deleted sets. -/
theorem fails_union : FailsUnion (Conj5Complete.Space hCH) :=
  (sheet hCH (Classical.arbitrary _)).fails_union

include hCH in
/-- Under CH, completeness, biconnectedness and the absence of dispersion
points do not imply the ideal property for connected complements. -/
theorem counterexample : ∃ (X : Type) (_ : MetricSpace X), CompleteSpace X ∧ Nontrivial X ∧
    ¬SeparableSpace X ∧ BiconnectedSpace X ∧ ¬HasDispersionPoint X ∧ FailsUnion X :=
  ⟨Conj5Complete.Space hCH, inferInstance, inferInstance, inferInstance,
    Conj5Complete.not_separableSpace hCH, (Conj5Complete.biconnected_no_dispersion hCH).1,
    (Conj5Complete.biconnected_no_dispersion hCH).2, fails_union hCH⟩

end Complete

end TopologyByExample.ConnectedGluing
