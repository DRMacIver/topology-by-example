/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Discrete.Characterization
public import TopologyByExample.Theorems.Condensed.LightRecovery
public import TopologyByExample.Theorems.CompactTests.ProbeWeight

/-!
# Discreteness of the light condensed set of a space

A space gives a discrete light condensed set precisely when each convergent
sequence is eventually equal to its specified limit. For T₁ spaces this means
there is no injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open CategoryTheory Filter Topology Set

namespace TopologyByExample.CondensedTopology.Light

universe u v

/-- Locally constant sections are the light condensation of the discrete space. -/
noncomputable def locallyConstantIso (A : Type u) :
    LightCondSet.LocallyConstant.functor.obj A ≅ (TopCat.discrete.obj A).toLightCondSet :=
  (sheafToPresheaf _ _).preimageIso (CompHausLike.LocallyConstant.functorToPresheavesIso _
    (fun _ _ _ ↦ (LightProfinite.effectiveEpi_iff_surjective _).mp) A)

variable {X : Type u} [TopologicalSpace X]

/-- Light discreteness amounts to discreteness of the sequentialisation. -/
theorem isDiscrete_iff_sequentialisation :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔ DiscreteTopology (Sequentialisation X) := by
  rw [((LightCondSet.isDiscrete_tfae _).out 1 4 :)]
  constructor
  · rintro ⟨A, ⟨e⟩⟩
    obtain ⟨f⟩ := (nonempty_iso_iff (TopCat.discrete.obj A) X).mp
      ⟨(locallyConstantIso A).symm ≪≫ e⟩
    exact ((Sequentialisation.homeo _).symm.trans f).discreteTopology
  · intro h
    let e : TopCat.discrete.obj (Sequentialisation X) ≃ₜ Sequentialisation X :=
      { toEquiv := Equiv.refl _
        continuous_toFun := continuous_of_discreteTopology
        continuous_invFun := continuous_of_discreteTopology }
    exact ⟨_, ⟨locallyConstantIso _ ≪≫ topCatToLightCondSet.mapIso (TopCat.isoOfHomeo e) ≪≫
      sequentialIso X⟩⟩

/-- A convergent sequence must eventually equal its specified limit. -/
theorem isDiscrete_iff_eventually_eq :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔
      ∀ (u : ℕ → X) (x : X), Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n = x := by
  rw [isDiscrete_iff_sequentialisation, discreteTopology_iff_forall_isOpen]
  constructor
  · intro h u x hu
    exact Sequentialisation.isOpen_iff.mp (h {(Sequentialisation.equiv X).symm x}) hu rfl
  · intro h U
    exact Sequentialisation.isOpen_iff.mpr fun u x hu hx ↦
      (h u x hu).mono fun _ hn ↦ hn.symm ▸ hx

/-- The light condition is precisely sequential discreteness of the original space. -/
theorem isDiscrete_iff_sequentiallyDiscreteSpace :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔ SequentiallyDiscreteSpace X :=
  isDiscrete_iff_eventually_eq.trans (sequentiallyDiscreteSpace_iff X).symm

/-- Light discreteness pulls back along any continuous injection. -/
theorem isDiscrete_of_injective {Y : Type v} [TopologicalSpace Y] {f : Y → X}
    (hf : Continuous f) (hi : Function.Injective f) (hd : (TopCat.of X).toLightCondSet.IsDiscrete) :
    (TopCat.of Y).toLightCondSet.IsDiscrete :=
  isDiscrete_iff_eventually_eq.mpr fun _ _ hu ↦
    (isDiscrete_iff_eventually_eq.mp hd _ _ (hf.seqContinuous hu)).mono fun _ h ↦ hi h

/-- Equivalently, all probes on the light profinite site are locally constant. -/
theorem isDiscrete_iff_locallyConstant :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔
      ∀ (K : LightProfinite.{u}) (f : C(K, X)), IsLocallyConstant f := by
  rw [isDiscrete_iff_sequentialisation]
  constructor
  · intro h K f A
    exact (isOpen_discrete ((Sequentialisation.equiv X) ⁻¹' A)).preimage
      (Sequentialisation.continuous_iff.mpr f.continuous)
  · intro h
    let g : X → TopCat.discrete.obj X := fun x ↦ x
    have hg : SeqContinuous g :=
      (seqContinuous_iff.{u, u} _).mpr fun K f ↦
        continuous_def.mpr fun A _ ↦ h K f A
    exact discreteTopology_iff_forall_isOpen.mpr fun A ↦
      (isOpen_discrete (α := TopCat.discrete.obj X) A).preimage
        (Sequentialisation.continuous_from_iff.mpr hg)

/-- The exact separation hypothesis for the injective sequence criterion is T₁. -/
theorem isDiscrete_iff_t1_and_no_sequence :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔ T1Space X ∧ ¬ HasNontrivialConvergentSequence X := by
  constructor
  · intro h
    have := isDiscrete_iff_sequentialisation.mp h
    refine ⟨Sequentialisation.t1Space_iff.mp inferInstance, fun hs ↦ ?_⟩
    obtain ⟨u, x, hi, hu⟩ := hs.out
    obtain ⟨n, hn⟩ := eventually_atTop.1 (isDiscrete_iff_eventually_eq.mp h u x hu)
    exact Nat.ne_of_lt (Nat.lt_succ_self n) (hi ((hn n le_rfl).trans
      (hn _ (Nat.le_succ n)).symm))
  · rintro ⟨ht, hs⟩
    refine isDiscrete_iff_locallyConstant.mpr fun K f A ↦ ?_
    have hf : (range f).Finite := by
      by_contra hi
      exact hs (Weight.hasProbeAtMost_aleph0_iff.mp ⟨K, inferInstance, inferInstance,
        inferInstance, (Cardinals.weight_eq_aleph0_iff.mpr inferInstance).le, f, hi⟩)
    rw [← isClosed_compl_iff, ← preimage_compl, ← preimage_inter_range]
    exact ((hf.inter_of_right _).isClosed.preimage f.continuous)

/-- In a T₁ space discrete light condensation excludes exactly the injective
convergent sequences. -/
theorem isDiscrete_iff_no_sequence [T1Space X] :
    (TopCat.of X).toLightCondSet.IsDiscrete ↔ ¬ HasNontrivialConvergentSequence X :=
  isDiscrete_iff_t1_and_no_sequence.trans (and_iff_right inferInstance)

end TopologyByExample.CondensedTopology.Light
