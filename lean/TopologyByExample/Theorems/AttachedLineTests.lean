/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Tactic.TypeStar

/-!
# Compact tests and closed retracts for attached lines

The height of a retraction is constant on a strongly connected zero section.
Thus a single fixed point there suffices for the restriction to be a retraction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- Attached lines preserve compact coherence. -/
theorem preserves_kOne [CompactlyCoherentSpace X] : CompactlyCoherentSpace (AttachedLines X) := by
  apply CompactlyCoherentSpace.of_isOpen
  intro U hu
  refine open_iff.mpr ⟨CompactlyCoherentSpace.isOpen_iff.mpr ?_,
    fun x ↦ CompactlyCoherentSpace.isOpen_iff.mpr ?_⟩
  · exact fun K hk ↦ (hu _ (hk.image continuous_zeroSection)).preimage
      (continuous_zeroSection.restrict (mapsTo_image _ _))
  · exact fun K hk ↦ (hu _ (hk.image (continuous_line x))).preimage
      ((continuous_line x).restrict (mapsTo_image _ _))

/-- The zero section is a retract, so compact generation passes back to the base. -/
theorem reflects_kTwo [CompactlyGeneratedSpace (AttachedLines X)] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  have ho : IsOpen (base ⁻¹' U) := CompactlyGeneratedSpace.isOpen'
    (fun K _ _ _ f hf ↦ hu K _ (continuous_base.comp hf))
  exact ho.preimage continuous_zeroSection

/-- Compact Hausdorff subspace tests pass back to the closed zero section. -/
theorem reflects_kThree [h : CompactTests.KThree (AttachedLines X)] :
    CompactTests.KThree X := by
  constructor
  intro A ha
  apply closedEmbedding.isClosed_iff_image_isClosed.mpr
  apply h.out
  intro K hk _
  let B := zeroSection ⁻¹' K
  let g : B → K := fun x ↦ ⟨zeroSection x, x.property⟩
  have hg : Continuous g :=
    (continuous_zeroSection.comp continuous_subtypeVal).subtype_mk _
  have hi : Function.Injective g :=
    fun _ _ he ↦ Subtype.ext (closedEmbedding.injective (congrArg Subtype.val he))
  have hc : IsCompact B := closedEmbedding.isCompact_preimage hk
  let := isCompact_iff_compactSpace.mp hc
  have hs := ha B hc (T2Space.of_injective_continuous hi hg)
  have he : (Subtype.val : K → AttachedLines X) ⁻¹' (zeroSection '' A) =
      g '' ((Subtype.val : B → X) ⁻¹' A) := by
    ext x
    constructor
    · rintro ⟨y,hy,he⟩
      exact ⟨⟨y, show zeroSection y ∈ K by rw [he]; exact x.property⟩,hy,Subtype.ext he⟩
    rintro ⟨y,hy,rfl⟩
    exact mem_image_of_mem _ hy
  rw [he]
  exact (hs.isCompact.image hg).isClosed

/-- For a strongly connected base, closedness of retracts passes to attached lines. -/
theorem closedRetracts [StronglyConnectedSpace X] [h : ClosedRetracts X] :
    ClosedRetracts (AttachedLines X) := by
  let := t1_of_closedRetracts (X := X)
  constructor
  intro A r hr ha he
  have fixed (p) : p ∈ A ↔ r p = p := ⟨fun hp ↦ he hp, fun hp ↦ hp ▸ ha p⟩
  have hl (x : X) : IsClosed (line x ⁻¹' A) := by
    have hb := continuous_base.comp (hr.comp (continuous_line x))
    have ht := continuous_height.comp (hr.comp (continuous_line x))
    have hcl := (isClosed_singleton (x := x)).preimage hb
    have hs := hcl.inter (isClosed_eq ht continuous_id)
    convert hs using 1
    ext t
    rw [mem_preimage, fixed]
    change r (line x t) = line x t ↔ (r (line x t)).base = x ∧ (r (line x t)).height = t
    cases r (line x t)
    simp [line]
  have hz : IsClosed (zeroSection ⁻¹' A) := by
    rcases (zeroSection ⁻¹' A).eq_empty_or_nonempty with hem|⟨p, hp⟩
    · rw [hem]; exact isClosed_empty
    let g := base ∘ r ∘ zeroSection
    have hg : Continuous g := continuous_base.comp (hr.comp continuous_zeroSection)
    have ht (x : X) : (r (zeroSection x)).height = 0 := by
      let f : C(X, ℝ) := ⟨_, continuous_height.comp (hr.comp continuous_zeroSection)⟩
      exact (StronglyConnectedSpace.apply_eq_apply f x p).trans (congrArg height ((fixed _).mp hp))
    refine h.out _ g hg (fun x ↦ ?_) (fun x hx ↦ congrArg base ((fixed _).mp hx))
    change zeroSection ((r (zeroSection x)).base) ∈ A
    rw [show zeroSection ((r (zeroSection x)).base) = r (zeroSection x) from by
      exact congrArg (line (r (zeroSection x)).base) (ht x).symm]
    exact ha _
  rw [← isOpen_compl_iff, open_iff]
  exact ⟨hz.isOpen_compl, fun x ↦ (hl x).isOpen_compl⟩

end TopologyByExample.AttachedLines
