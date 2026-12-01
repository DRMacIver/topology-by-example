/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenBackAndForth
public import TopologyByExample.Theorems.RemainderParovicenko
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Parovičenko's characterization under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, a compact space of weight at most continuum has an omega-one enumeration
of all its clopen sets. -/
theorem exists_clopen_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) :
    ∃ A : OmegaOne → Clopens X, Function.Surjective A := by
  have hc : #(Clopens X) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_clopens_le aleph0_le_continuum hw
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH turns the countable extension properties into uniqueness for compact spaces
of weight at most continuum. -/
theorem nonempty_homeomorph_of_ch [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact nonempty_homeomorph_of_enumerations hSX hGX hSY hGY A B hA hB

/-- Countable clopen separation is invariant under homeomorphism. -/
theorem CountableSeparation.of_homeomorph (e : X ≃ₜ Y) (h : CountableSeparation Y) :
    CountableSeparation X := by
  intro A B hd
  let A' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (A n : Set X),
    (A n).isClopen.preimage e.symm.continuous⟩
  let B' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (B n : Set X),
    (B n).isClopen.preimage e.symm.continuous⟩
  have hd' : Disjoint (⋃ n, (A' n : Set Y)) (⋃ n, (B' n : Set Y)) := by
    simpa only [A', B', Clopens.coe_mk, ← preimage_iUnion] using hd.preimage e.symm
  obtain ⟨C, hAC, hBC⟩ := h A' B' hd'
  refine ⟨⟨e ⁻¹' (C : Set Y), C.isClopen.preimage e.continuous⟩, ?_, ?_⟩
  · intro x hx
    apply hAC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩
  · intro x hx
    apply hBC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩

/-- Nonempty G-delta interior is invariant under homeomorphism. -/
theorem NonemptyGdeltaInterior.of_homeomorph (e : X ≃ₜ Y)
    (h : NonemptyGdeltaInterior Y) : NonemptyGdeltaInterior X := by
  intro s hs hn
  have hn' : (e.symm ⁻¹' s).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    exact ⟨e x, by simpa using hx⟩
  obtain ⟨y, hy⟩ := h _ (IsGδ.preimage e.symm.continuous hs) hn'
  rw [← e.symm.preimage_interior] at hy
  exact ⟨e.symm y, hy⟩

/-- Weight bounds are invariant under homeomorphism. -/
theorem WeightAtMost.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : WeightAtMost Y κ) :
    WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := h
  exact ⟨(preimage e) '' B, e.isInducing.isTopologicalBasis hB, mk_image_le.trans hc⟩

/-- Exact weight is invariant under homeomorphism. -/
theorem HasWeight.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : HasWeight Y κ) :
    HasWeight X κ := by
  refine ⟨h.1.of_homeomorph e, ?_⟩
  intro B hB
  exact (h.2 _ (e.symm.isInducing.isTopologicalBasis hB)).trans mk_image_le

/-- A space of nonzero weight is nonempty. -/
theorem HasWeight.nonempty {κ : Cardinal} (hκ : 0 < κ) (h : HasWeight X κ) : Nonempty X := by
  classical
  by_contra hn
  have : IsEmpty X := not_nonempty_iff.mp hn
  have hc := h.2 ∅ (isTopologicalBasis_empty.mpr this)
  exact hκ.not_ge (by simpa using hc)

/-- Parovičenko's full CH characterization. In the class of compact Hausdorff
zero-dimensional spaces without isolated points, the Stone–Čech remainder is
characterized by weight continuum, the F-space condition, and nonempty interior
of every nonempty G-delta. -/
theorem parovicenko_iff [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] [PerfectSpace X]
    (hCH : continuum.{0} = aleph 1) :
    Nonempty (X ≃ₜ StoneCechRemainder) ↔
      HasWeight X continuum ∧ DisjointOpenFsigmaClosures X ∧ NonemptyGdeltaInterior X := by
  constructor
  · rintro ⟨e⟩
    exact ⟨StoneCechRemainder.hasWeight_continuum.of_homeomorph e,
      (StoneCechRemainder.countableSeparation.of_homeomorph e).disjointOpenFsigmaClosures,
      StoneCechRemainder.nonemptyGdeltaInterior.of_homeomorph e⟩
  · rintro ⟨hw, hF, hG⟩
    let := hw.nonempty continuum_pos
    exact nonempty_homeomorph_of_ch hCH hF.countableSeparation hG.infinite
      StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
      hw.1 StoneCechRemainder.weightAtMost_continuum

end TopologyByExample.ClopenPatterns
