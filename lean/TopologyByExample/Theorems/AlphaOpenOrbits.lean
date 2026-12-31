/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KolmogorovWeak
public import TopologyByExample.Theorems.WeakFiniteLimits
public import TopologyByExample.Theorems.AlphaPerturbations
public import TopologyByExample.Theorems.CountableWeakBases
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.CountableWeakBases
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Open orbits and the first α gap

On each orbit the indistinguishability classes are all finite or all
infinite. In the latter case they supply the parameter for the perturbation
argument. In the former case a weak base descends to the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology SeparationQuotient

namespace TopologyByExample.KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- Infinitely many indistinguishable copies turn α₁.₅ into α₁. -/
theorem alpha_of_infinite (h : Alpha.Space .half X)
    (hi : ∀ x : X, {y | Inseparable y x}.Infinite) : Alpha.Space .one X := by
  let F (z : SeparationQuotient X) := mk ⁻¹' ({z} : Set (SeparationQuotient X))
  have inf (z) : (F z).Infinite := by
    obtain ⟨x, rfl⟩ := surjective_mk z
    exact (hi x).mono fun _ he ↦ mk_eq_mk.mpr he
  let e (z) := (inf z).natEmbedding _
  let _ : TopologicalSpace ℕ := ⊤
  let f (p : SeparationQuotient X × ℕ) := (e p.1 p.2).val
  have he (p) : mk (f p) = p.1 := (e p.1 p.2).property
  have hf : Continuous f := by
    refine isInducing_mk.continuous_iff.mpr ?_
    exact (show mk ∘ f = Prod.fst from funext he).symm ▸ continuous_fst
  have ht : Tendsto (id : ℕ → ℕ) atTop (𝓝 0) := by
    rw [nhds_top]
    exact tendsto_top
  refine alphaOne_iff.mp (Alpha.one_of_perturbation h f (fun p ↦ mk p.1)
    hf (continuous_mk.comp continuous_fst) (fun a b ↦ he (a, b)) ht fun a ↦ ?_)
  exact Subtype.val_injective.comp (e a).injective

private theorem finite_limits_subset (U : Set X)
    (hb : WeakLimits.FiniteLimits (SeparationQuotient X)) :
    WeakLimits.FiniteLimits (SeparationQuotient U) := by
  apply hb.of_injection (f := mk ∘ Subtype.val ∘ mkSection)
    (continuous_mk.comp (continuous_subtypeVal.comp continuous_mkSection))
  intro y z he
  have hi : Inseparable (mkSection y) (mkSection z) :=
    (subtype_inseparable_iff _ _).mpr (mk_eq_mk.mp he)
  simpa only [mk_mkSection] using mk_eq_mk.mpr hi

/-- In a weakly first countable R₀ space with open orbits, α₁.₅ suffices
for α₁ if each infinite set in the quotient has only finitely many limits. -/
theorem alpha_of_open_orbits_finite [RadialMore.Weak X] [R0Space X] [OpenOrbitsSpace X]
    [Alpha.Space .half X] (hb : WeakLimits.FiniteLimits (SeparationQuotient X)) :
    Alpha.Space .one X := by
  apply RadialMore.Weak.local_alphaOne
  intro x
  let U := {y : X | ∃ h : X ≃ₜ X, h x = y}
  have hu : IsOpen U := OpenOrbitsSpace.out x
  have hx : x ∈ U := ⟨Homeomorph.refl X, rfl⟩
  refine ⟨U, hu.mem_nhds hx, ?_⟩
  by_cases h : {y | Inseparable y x}.Finite
  · have : RadialMore.Weak U := weak_of_openEmbedding hu.isOpenEmbedding_subtypeVal inferInstance
    have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space U)
    apply alphaOne_iff.mp
    refine @WeakLimits.FiniteLimits.alpha _ _ inferInstance ?_ (finite_limits_subset U hb)
    apply weak_of_finite
    rintro ⟨_, g, rfl⟩
    refine ((h.image g).preimage Subtype.val_injective.injOn).subset fun y hy ↦ ?_
    have hi : Inseparable y.val (g x) := (subtype_inseparable_iff _ _).mp hy
    refine ⟨g.symm y.val, ?_, g.apply_symm_apply _⟩
    simpa only [mem_ofPred_eq, g.symm_apply_apply] using hi.map g.symm.continuous
  apply alpha_of_infinite (Alpha.of_embedding IsEmbedding.subtypeVal)
  rintro ⟨_, g, rfl⟩
  apply Set.Infinite.of_image (Subtype.val : U → X)
  have hinf : {y | Inseparable y x}.Infinite := h
  refine (hinf.image g.injective.injOn).mono ?_
  rintro _ ⟨y, hy, rfl⟩
  have hi : Inseparable (g y) (g x) := Inseparable.map hy g.continuous
  have hgy : g y ∈ U := (hi.mem_open_iff hu).mpr ⟨g, rfl⟩
  exact ⟨⟨_, hgy⟩, (subtype_inseparable_iff _ _).mpr hi, rfl⟩

/-- In a weakly first countable R₀ space with open orbits, α₁.₅ suffices
for α₁ if the quotient has boundedly many simultaneous limits. -/
theorem alpha_of_open_orbits [RadialMore.Weak X] [R0Space X] [OpenOrbitsSpace X]
    [Alpha.Space .half X] (hb : WeakLimits.Bounded (SeparationQuotient X)) :
    Alpha.Space .one X := by
  exact alpha_of_open_orbits_finite hb.finiteLimits

end TopologyByExample.KolmogorovQuotient
