/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.CpBoolCover
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Products of pointwise function spaces on a common domain

Finite families of coordinate tests give a development on a countable
product. Evaluation exchanges that product with the pointwise space functor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples Develop

variable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Countable products of developable spaces are developable. -/
theorem Develop.developable_pi [Countable ι] [∀ i, Developable (Y i)] :
    Developable (∀ i, Y i) := by
  classical
  choose V ho hb using fun i ↦ Developable.out (X := Y i)
  obtain ⟨D, hD⟩ := exists_surjective_nat (Finset (ι × ℕ))
  let U (n : ℕ) (x : ∀ i, Y i) : Set (∀ i, Y i) :=
    ⋂ p ∈ (D n : Set (ι × ℕ)), (fun y : ∀ i, Y i ↦ y p.1) ⁻¹' V p.1 p.2 (x p.1)
  refine ⟨U, fun n x ↦ ⟨(D n).finite_toSet.isOpen_biInter fun p _ ↦
    (ho _ _ _).1.preimage (continuous_apply p.1), mem_iInter₂.mpr fun p _ ↦ (ho _ _ _).2⟩,
    fun x W hw ↦ ?_⟩
  rw [nhds_pi, Filter.mem_pi'] at hw
  obtain ⟨F, B, hB, hs⟩ := hw
  choose k hk using fun i ↦ hb i (x i) (B i) (hB i)
  obtain ⟨n, hn⟩ := hD (F.image fun i ↦ (i, k i))
  refine ⟨n, fun y hy z hz ↦ hs fun i hi ↦ ?_⟩
  have hm : (i, k i) ∈ (D n : Set (ι × ℕ)) := by
    rw [hn]
    exact Finset.mem_image_of_mem _ hi
  exact hk i (y i) (mem_iInter₂.mp hy _ hm) (mem_iInter₂.mp hz _ hm)

namespace PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

/-- Taking continuous maps with the pointwise topology commutes with all
products of targets. -/
def piTargetHomeomorph :
    PointwiseFunctionSpace X (∀ i, Y i) ≃ₜ (∀ i, PointwiseFunctionSpace X (Y i)) where
  toFun f i := ⟨⟨fun x ↦ f.toFun x i, (continuous_apply i).comp f.toContinuousMap.continuous⟩⟩
  invFun g := ⟨⟨fun x i ↦ (g i).toFun x, continuous_pi fun i ↦ (g i).toContinuousMap.continuous⟩⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦ continuous_induced_rng.mpr
    (continuous_pi fun x ↦ (continuous_apply i).comp (continuous_eval x))
  continuous_invFun := continuous_induced_rng.mpr (continuous_pi fun x ↦
    continuous_pi fun i ↦ (continuous_eval x).comp (continuous_apply i))

/-- Countably many developable targets may vary over a common γ-domain. -/
theorem strict_pi_of_gerlitsNagy [Countable ι] [∀ i, Developable (Y i)]
    (h : GerlitsNagy X) : StrictlyFrechetUrysohn (∀ i, PointwiseFunctionSpace X (Y i)) := by
  have := developable_pi (Y := Y)
  exact (strict_of_gerlitsNagy h).inducing piTargetHomeomorph.symm.isInducing

/-- An uncountable power of any nontrivial T₁ space fails countable tightness. -/
theorem not_countablyTight_power [Uncountable ι] [T1Space X] [Nontrivial X] :
    ¬ CountablyTightSpace (ι → X) := by
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  exact fun h ↦ not_countablyTight_of_discrete
    ((Homeomorph.countablyTightSpace_iff discreteHomeomorph).mpr h)

/-- On a nonempty domain, even the constant maps force uncountable tightness
in uncountable powers for nontrivial T₁ targets. -/
theorem not_countablyTight_cp_power {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    [Nontrivial Z] [Nonempty X] [Uncountable ι] :
    ¬ CountablyTightSpace (ι → PointwiseFunctionSpace X Z) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  obtain ⟨x⟩ := ‹Nonempty X›
  have : Nontrivial (PointwiseFunctionSpace X Z) :=
    ⟨⟨⟨ContinuousMap.const X a⟩, ⟨ContinuousMap.const X b⟩,
      fun he ↦ hab (congrArg (fun f : PointwiseFunctionSpace X Z ↦ f.toFun x) he)⟩⟩
  have := t1Space (X := X) (Y := Z) inferInstance
  exact not_countablyTight_power

end PointwiseFunctionSpace

end TopologyByExample
