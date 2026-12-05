/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierStep

/-!
# The simultaneous Cantor and graph stage

An arbitrary countable history of Cantor pieces and graph curves admits the
next stage. The new Cantor detects a prescribed coloring, and the new curve
has prescribed core trace and avoids every earlier Cantor outside that trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- A core subset locally dense in a retained strip rectangle. -/
def GoodTrace (D : Set carrier) : Type :=
  {δ : Set carrier // δ ⊆ D ∧ MillerCH.IsLocallyDenseInStrip δ}

/-- The constructed data retained at one ordinal stage. -/
structure StagePair (D : Set carrier) where
  /-- The compact coloring witness. -/
  cantor : CantorPiece D
  /-- The separating graph curve. -/
  curve : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D)

/-- One countable stage simultaneously constructs the coloring witness and the graph curve. -/
theorem exists_stage {ι : Type*} [Countable ι] (D : Core) (c : Coloring D.points)
    (δ : GoodTrace D.points) (old : ι → StagePair D.points) :
    ∃ out : StagePair D.points,
      Disjoint out.cantor.points c.deleted ∧ ColorWitness c out.cantor.points ∧
      (∀ i, out.cantor.points ∩ saturation (old i).cantor.points ⊆ D.points) ∧
      (∀ i, out.cantor.points ∩
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (old i).curve.curve) ⊆ D.points) ∧
      (out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' out.cantor.points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val) ∧
      (∀ i, out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (old i).cantor.points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val) ∧
      Disjoint out.curve.curve ((Subtype.val : carrier → ℝ × ℝ) '' (D.points \ δ.val)) := by
  classical
  let base := saturation (D.points ∪ exceptionalSeed)
  let A := base ∪ ⋃ i, saturation (old i).cantor.points
  have hbasec : IsSigmaCompact base :=
    isSigmaCompact_saturation_countable (D.countable.union countable_exceptionalSeed)
  have hAs : ComposantSaturated A := by
    intro x y hx hy
    rcases hx with hx | hx
    · exact Or.inl (saturation_saturated _ hx hy)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact Or.inr (mem_iUnion.mpr ⟨i, saturation_saturated _ hi hy⟩)
  have hAm : IsMeagre A :=
    (isMeagre_saturation_countable (D.countable.union countable_exceptionalSeed)).union
      (isMeagre_iUnion fun i ↦ (old i).cantor.meagre)
  have hAc : IsSigmaCompact A := by
    apply isSigmaCompact_of_isGδ_compl
    rw [compl_union, compl_iUnion]
    exact (isGδ_compl_of_isSigmaCompact hbasec).inter
      (IsGδ.iInter fun i ↦ isGδ_compl_of_isSigmaCompact
        (isSigmaCompact_saturation_compact (old i).cantor.compact))
  have hDA : saturation D.points ⊆ A := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact Or.inl (mem_iUnion₂.mpr ⟨y, Or.inl hy, hxy⟩)
  have hEA : exceptionalSeed ⊆ A := fun x hx ↦
    Or.inl (subset_saturation _ (Or.inr hx))
  obtain ⟨C, hCP, hCw, hCA, hCJ⟩ :=
    exists_cantor_witness D c hAs hAm hAc hDA hEA (fun i ↦ (old i).curve)
  let allC : Option ι → CantorPiece D.points := fun i ↦ i.elim C (fun i ↦ (old i).cantor)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  let K : ℕ → Set (ℝ × ℝ) := fun n ↦
    ((Subtype.val : carrier → ℝ × ℝ) '' (allC (e n)).points) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)
  have hKc (n : ℕ) : IsClosed (K n) :=
    ((allC (e n)).compact.image continuous_subtypeVal).isClosed.inter
      (isClosed_univ.prod isClosed_Icc)
  have hKK (n : ℕ) : K n ⊆ carrier := by
    rintro x ⟨⟨y, _, rfl⟩, _⟩
    exact y.property
  have hthin (n : ℕ) (x : cantorSet) :
      IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈ K n} :=
    isNowhereDense_verticalSection (allC (e n)).compact
      ((allC (e n)).independent.mono subset_union_right) x
  let H := (Subtype.val : carrier → ℝ × ℝ) '' (D.points \ δ.val)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    apply disjoint_left.mpr
    rintro x ⟨p, hp, rfl⟩ ⟨q, hq, heq⟩
    exact hq.2 (Subtype.val_injective heq ▸ hp)
  obtain ⟨x, l, r, lo, hi, hl, hr, hlo, hlt, hhi, hdense⟩ := δ.property.2
  obtain ⟨J, hJH, _, hJK⟩ := exists_localCurve_compact
    (D.countable.mono δ.property.1) ((D.countable.mono sdiff_subset).image _)
    hδH K hKc hKK hthin x hl hr hlo hlt hhi hdense
  have hJC (i : Option ι) :
      J.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (allC i).points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val := by
    obtain ⟨n, hn⟩ := he i
    intro p hp
    apply (hJK n).2
    refine ⟨hp.1, ?_⟩
    change p ∈ ((Subtype.val : carrier → ℝ × ℝ) '' (allC (e n)).points) ∩ _
    rw [hn]
    exact ⟨hp.2, trivial, (J.height _ hp.1).1.le, (J.height _ hp.1).2.le⟩
  refine ⟨⟨C, J.mono (image_mono δ.property.1)⟩, hCP, hCw, ?_, hCJ,
    hJC none, (fun i ↦ hJC (some i)), hJH⟩
  intro i p hp
  exact hCA ⟨hp.1, Or.inr (mem_iUnion.mpr ⟨i, hp.2⟩)⟩

end TopologyByExample.Conj5Carrier
