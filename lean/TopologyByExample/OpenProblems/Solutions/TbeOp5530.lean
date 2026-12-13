/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.AttachedDispersionFan

/-!
# TBE-OP-5530: Attached dispersion fan does not have the Scott topology

The Knaster–Kuratowski fan with an attached open point specializing to its apex has only one
nontrivial specialization pair, so every directed subset under its specialization preorder has a
greatest element. Hence any singleton `{base x}` with `x ≠ apexPt` is Scott-open in the
specialization preorder, yet `{base (toFan baseParam)}` is not open because `baseParam` is not
isolated in the punctured fan. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5530

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5530: `AttachedDispersionFan` does not carry the Scott topology of its specialization
preorder. -/
theorem disproved : ¬ FrontierMined.PartialMatchAttachedDispersionFanHasScott := by
  intro hscott
  let x₀ : KnasterKuratowskiFan := KnasterKuratowski.toFan KnasterKuratowski.baseParam
  have hx₀_ne : x₀ ≠ KnasterKuratowski.apexPt := by
    have hmem : x₀ ∈ range KnasterKuratowski.toFan := ⟨KnasterKuratowski.baseParam, rfl⟩
    rwa [KnasterKuratowski.range_toFan] at hmem
  let p₀ : AttachedDispersionFan := PointAttachment.base KnasterKuratowski.apexPt x₀
  have hspec_eq : ∀ z : AttachedDispersionFan, SpecLE p₀ z → z = p₀ := by
    intro z hz
    have hret : SpecLE x₀ (PointAttachment.retract KnasterKuratowski.apexPt z) :=
      hz.map (PointAttachment.continuous_retract KnasterKuratowski.apexPt)
    have hxret : PointAttachment.retract KnasterKuratowski.apexPt z = x₀ :=
      (specLE_iff_specializes.1 hret).eq
    rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt z with ⟨y, rfl⟩ | rfl
    · exact congrArg (PointAttachment.base KnasterKuratowski.apexPt) hxret
    · exact (hx₀_ne hxret.symm).elim
  have hspec_max : ∀ D : Set AttachedDispersionFan, D.Nonempty → DirectedOn SpecLE D →
      ∀ s : AttachedDispersionFan, IsSpecLUB D s → s ∈ D := by
    intro D hDne hDdir s hs
    by_contra hsnot
    obtain ⟨d, hdD⟩ := hDne
    have hds : SpecLE d s := hs.1 d hdD
    have hdne : d ≠ s := fun heq ↦ hsnot (heq ▸ hdD)
    have hsp : d = PointAttachment.base KnasterKuratowski.apexPt KnasterKuratowski.apexPt ∧
        s = PointAttachment.point KnasterKuratowski.apexPt := by
      have hret : SpecLE (PointAttachment.retract KnasterKuratowski.apexPt d)
          (PointAttachment.retract KnasterKuratowski.apexPt s) :=
        hds.map (PointAttachment.continuous_retract KnasterKuratowski.apexPt)
      have heqret : PointAttachment.retract KnasterKuratowski.apexPt d =
          PointAttachment.retract KnasterKuratowski.apexPt s :=
        ((specLE_iff_specializes.1 hret).eq).symm
      rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt d with ⟨xd, rfl⟩ | rfl
      · rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt s with ⟨xs, rfl⟩ | rfl
        · exact (hdne (congrArg (PointAttachment.base _) heqret)).elim
        · exact ⟨congrArg (PointAttachment.base _) heqret, rfl⟩
      · rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt s with ⟨xs, rfl⟩ | rfl
        · have hopen := PointAttachment.isOpen_point KnasterKuratowski.apexPt
          have := specLE_iff_forall_isOpen.1 hds _ hopen rfl
          exact (hdne this.symm).elim
        · exact (hdne rfl).elim
    have hDsub : ∀ y ∈ D, SpecLE y d := by
      intro y hyD
      have hys : SpecLE y s := hs.1 y hyD
      by_cases hyne : y = s
      · exact (hsnot (hyne ▸ hyD)).elim
      · have hret := (specLE_iff_specializes.1 (hys.map
          (PointAttachment.continuous_retract KnasterKuratowski.apexPt))).eq
        rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt y with ⟨xy, rfl⟩ | rfl
        · rw [hsp.2] at hret
          have : xy = KnasterKuratowski.apexPt := hret.symm
          rw [hsp.1, this]
          exact specLE_refl _
        · exact (hyne hsp.2.symm).elim
    have hsd : SpecLE s d := hs.2 d hDsub
    exact hdne (hds.antisymm hsd)
  have hscott_open : IsScottOpenSpec ({p₀} : Set AttachedDispersionFan) := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, fun D hDne hDdir s hs hsU ↦ ?_⟩
    · rw [mem_singleton_iff] at hx
      exact hx ▸ hspec_eq y (hx ▸ hxy)
    · exact ⟨s, hspec_max D hDne hDdir s hs, hsU⟩
  have hopen : IsOpen ({p₀} : Set AttachedDispersionFan) :=
    (hscott.isOpen_iff_isScottOpenSpec {p₀}).2 hscott_open
  have hpre : KnasterKuratowski.toFan ⁻¹'
      (PointAttachment.base KnasterKuratowski.apexPt ⁻¹' {p₀}) = {KnasterKuratowski.baseParam} := by
    ext q
    simp only [mem_preimage, mem_singleton_iff, p₀, x₀]
    constructor
    · intro h
      have h1 : KnasterKuratowski.toFan q = KnasterKuratowski.toFan KnasterKuratowski.baseParam :=
        congrArg (PointAttachment.retract KnasterKuratowski.apexPt) h
      exact KnasterKuratowski.isEmbedding_toFan.injective h1
    · rintro rfl
      rfl
  have hopen_param : IsOpen ({KnasterKuratowski.baseParam} : Set KnasterKuratowski.params) := by
    rw [← hpre]
    exact (hopen.preimage (PointAttachment.continuous_base KnasterKuratowski.apexPt)).preimage
      KnasterKuratowski.continuous_toFan
  exact KnasterKuratowski.not_isOpen_singleton_params KnasterKuratowski.baseParam hopen_param

end TopologyByExample.OpenProblems.Solutions.TbeOp5530
