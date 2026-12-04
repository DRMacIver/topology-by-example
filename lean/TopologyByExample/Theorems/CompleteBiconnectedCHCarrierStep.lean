/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierGeometry
public import TopologyByExample.Theorems.CompleteBiconnectedCompactGraphCurves

/-!
# Cantor witnesses at a carrier construction stage

Every nonconstant coloring of the dense core after finite deletion has a
compact Cantor witness. The witness avoids a prescribed meager saturated
history and countably many earlier graph curves outside the core.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Base points of the countably many exceptional vertical composants. -/
def exceptionalSeed : Set carrier :=
  (fun x : cantorSet ↦ verticalPoint x ⟨0, by norm_num⟩) '' exceptionalCoordinates

/-- The exceptional seed is countable. -/
theorem countable_exceptionalSeed : exceptionalSeed.Countable :=
  countable_exceptionalCoordinates.image _

/-- The countable dense transversal used throughout the recursion. -/
structure Core where
  /-- The literal set of core points. -/
  points : Set carrier
  /-- The core is countable. -/
  countable : points.Countable
  /-- The core is dense in the continuum. -/
  dense : Dense points
  /-- Distinct core points belong to distinct composants. -/
  independent : ComposantIndependent points
  /-- Core points avoid all exceptional composants. -/
  avoids : ∀ x ∈ points, ∀ y ∈ exceptionalSeed, x ∉ composant y

/-- Such a core is actually obtained by countable choice in the open basis. -/
theorem nonempty_core : Nonempty Core := by
  obtain ⟨D, hDc, hDd, hDi, hDE⟩ :=
    exists_countable_dense_independent indecomposable_carrier countable_exceptionalSeed
  exact ⟨⟨D, hDc, hDd, hDi, hDE⟩⟩

/-- A nonconstant coloring after deleting finitely many core points. -/
structure Coloring (D : Set carrier) where
  /-- The deleted finite set. -/
  deleted : Set carrier
  /-- Deletion is finite. -/
  finite : deleted.Finite
  /-- Only core points are deleted. -/
  deleted_subset : deleted ⊆ D
  /-- The first color. -/
  red : Set carrier
  /-- The first color consists of surviving core points. -/
  red_subset : red ⊆ D \ deleted
  /-- Both colors occur. -/
  red_nonempty : red.Nonempty
  /-- The second color occurs. -/
  blue_nonempty : (D \ (deleted ∪ red)).Nonempty

/-- The second color of a finite-puncture coloring. -/
def Coloring.blue {D : Set carrier} (c : Coloring D) : Set carrier :=
  D \ (c.deleted ∪ c.red)

/-- The two colors together are exactly the surviving core. -/
theorem Coloring.colors_union {D : Set carrier} (c : Coloring D) :
    c.red ∪ c.blue = D \ c.deleted := by
  ext x
  constructor
  · rintro (hx | hx)
    · exact c.red_subset hx
    · exact ⟨hx.1, fun h ↦ hx.2 (Or.inl h)⟩
  · intro hx
    by_cases hr : x ∈ c.red
    · exact Or.inl hr
    · exact Or.inr ⟨hx.1, fun h ↦ h.elim hx.2 hr⟩

/-- A compact perfect transversal retained by the recursion. -/
structure CantorPiece (D : Set carrier) where
  /-- The underlying compact set. -/
  points : Set carrier
  /-- The set is nonempty. -/
  nonempty : points.Nonempty
  /-- The set is compact. -/
  compact : IsCompact points
  /-- The set has no isolated points. -/
  perfect : Perfect points
  /-- The set is totally disconnected. -/
  disconnected : IsTotallyDisconnected points
  /-- Its core trace is dense in it. -/
  dense_trace : points ⊆ closure (D ∩ points)
  /-- Its union with the core remains a composant transversal. -/
  independent : ComposantIndependent (D ∪ points)
  /-- Its composant saturation is meager. -/
  meagre : IsMeagre (saturation points)

/-- Two sequences of opposite colors converge to a point in the witness set. -/
def ColorWitness {D : Set carrier} (c : Coloring D) (C : Set carrier) : Prop :=
  ∃ (r : carrier) (a b : ℕ → carrier), r ∈ C ∧
    (∀ n, a n ∈ c.red ∩ C) ∧ (∀ n, b n ∈ c.blue ∩ C) ∧
    Tendsto a atTop (𝓝 r) ∧ Tendsto b atTop (𝓝 r)

/-- Construct a Cantor coloring witness avoiding the previous obstacles off the core. -/
theorem exists_cantor_witness {ι : Type*} [Countable ι]
    (D : Core) (c : Coloring D.points) {A : Set carrier}
    (hAs : ComposantSaturated A) (hAm : IsMeagre A) (hAc : IsSigmaCompact A)
    (hDA : saturation D.points ⊆ A) (hEA : exceptionalSeed ⊆ A)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D.points)) :
    ∃ C : CantorPiece D.points,
      Disjoint C.points c.deleted ∧ ColorWitness c C.points ∧
      C.points ∩ A ⊆ D.points ∧
      ∀ i, C.points ∩ ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (J i).curve) ⊆ D.points := by
  let H := (D.points \ c.deleted) ∪
    {p : carrier | p ∉ A ∧ ∀ i, p.val ∉ (J i).curve}
  have hH : IsPreconnected H := isPreconnected_residual_of_saturated hAs hAm hAc
    (fun x hx ↦ hEA ⟨x, hx, rfl⟩) J c.finite
  have hDsub : D.points ⊆ A := (subset_saturation D.points).trans hDA
  have hHP : Disjoint H c.deleted := by
    apply disjoint_left.mpr
    intro x hx hxP
    rcases hx with hx | hx
    · exact hx.2 hxP
    · exact hx.1 (hDsub (c.deleted_subset hxP))
  have hred : c.red ⊆ H := c.red_subset.trans subset_union_left
  have hblue : c.blue ⊆ H := by
    intro x hx
    exact Or.inl ⟨hx.1, fun h ↦ hx.2 (Or.inl h)⟩
  have hHd : H ⊆ closure (c.red ∪ c.blue) := by
    rw [c.colors_union, (D.dense.sdiff_finite c.finite).closure_eq]
    exact subset_univ H
  obtain ⟨r, a, b, hr, ha, hb, har, hbr, hTc, hTcnt, hTH⟩ :=
    exists_compact_color_witness hH hred hblue c.red_nonempty c.blue_nonempty hHd
  let T := insert r (range a ∪ range b)
  let B := A ∪ ⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (J i).curve
  have hBσ : IsGδ Bᶜ := by
    rw [compl_union, compl_iUnion]
    exact (isGδ_compl_of_isSigmaCompact hAc).inter
      (IsGδ.iInter fun i ↦ (isClosed_curveTrace (J i)).isOpen_compl.isGδ)
  have hBm : IsMeagre B := hAm.union
    (isMeagre_iUnion fun i ↦ (isNowhereDense_curveTrace (J i)).isMeagre)
  have hTB : T ∩ B ⊆ D.points := by
    rintro x ⟨hx, hxB⟩
    rcases hTH hx with hx | hx
    · exact hx.1
    · rcases hxB with hxA | hxJ
      · exact False.elim (hx.1 hxA)
      · obtain ⟨i, hi⟩ := mem_iUnion.mp hxJ
        exact False.elim (hx.2 i hi)
  have hDT : D.points ∪ T ⊆ insert r D.points := by
    rintro x (hx | rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact Or.inr hx
    · exact mem_insert _ _
    · exact Or.inr (c.red_subset (ha n)).1
    · exact Or.inr (hb n).1
  have hInd : ComposantIndependent (D.points ∪ T) := by
    rcases hr with hr | hr
    · apply D.independent.mono
      intro x hx
      rcases hDT hx with rfl | hx
      · exact hr.1
      · exact hx
    · apply (D.independent.insert ?_).mono hDT
      intro x hx hrx
      exact hr.1 (hDA (mem_iUnion₂.mpr ⟨x, hx, hrx⟩))
  obtain ⟨C, hCn, hCc, hCp, hCt, hTC, hCU, hCD, hCi, hCB, hCm, _⟩ :=
    Conj5Cantor.exists_relative_composant_cantor indecomposable_carrier
      D.dense hTc hTcnt ⟨r, mem_insert r _⟩ c.finite.isClosed.isOpen_compl
      (fun x hx hxP ↦ hHP.notMem_of_mem_left (hTH hx) hxP) hBσ hBm hTB hInd
  have hCind : ComposantIndependent (D.points ∪ C) :=
    D.independent.union_of_saturation hCi
      (fun x hx ↦ hCB ⟨hx.1, Or.inl (hDA hx.2)⟩)
  refine ⟨⟨C, hCn, hCc, hCp, hCt, hCD, hCind, hCm⟩,
    disjoint_left.mpr (fun x hx ↦ hCU hx), ?_, ?_, ?_⟩
  · exact ⟨r, a, b, hTC (mem_insert r _),
      fun n ↦ ⟨ha n, hTC (Or.inr (Or.inl ⟨n, rfl⟩))⟩,
      fun n ↦ ⟨hb n, hTC (Or.inr (Or.inr ⟨n, rfl⟩))⟩, har, hbr⟩
  · exact fun x hx ↦ hCB ⟨hx.1, Or.inl hx.2⟩
  · exact fun i x hx ↦ hCB ⟨hx.1, Or.inr (mem_iUnion.mpr ⟨i, hx.2⟩)⟩

end TopologyByExample.Conj5Carrier
