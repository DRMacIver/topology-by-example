/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Extension
public import TopologyByExample.Theorems.Banach.Shrinking.Universal

/-!
# Closed universality of Fréchet spaces of prescribed density

An infinite-dimensional Fréchet space contains a closed copy of
every completely metrizable space of no greater density. The
embedding can be chosen close to any given map, with pointwise
control by an arbitrary open neighborhood of the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {M : Type v} [TopologicalSpace M]

/-- Freely prescribe the allowed displacement of a map into an
infinite-dimensional Fréchet space when replacing it by a closed embedding. -/
theorem frechet_closed_approximation (hi : ¬ FiniteDimensional ℝ X)
    [IsCompletelyMetrizableSpace M] (h : lift.{u} (density M) ≤ lift.{v} (density X))
    {f : M → X} (hf : Continuous f) {U : Set (X × X)} (hu : IsOpen U)
    (hd : ∀ x, (x, x) ∈ U) :
    ∃ g : M → X, IsClosedEmbedding g ∧ ∀ m, (f m, g m) ∈ U := by
  obtain ⟨E, _, _, _, he, ⟨e⟩⟩ := infinite_banach_model hi
  let := upgradeIsCompletelyMetrizable M
  let a := Homeomorph.ulift.{u} (X := M)
  let b := Homeomorph.ulift.{v} (X := E)
  let t := b.trans e.symm
  have ha : density (ULift.{u} M) = lift.{u} (density M) := by
    have h' := lift_density_homeomorph a
    rwa [lift_id'.{v, u}, lift_umax.{v, u}] at h'
  have hw : weight (ULift.{u} M) ≤ density (ULift.{v} E) := by
    rw [weight_eq_density, ha, density_ulift, ← density_homeomorph e]
    exact h
  obtain ⟨g, hg, hv⟩ := exists_isClosedEmbedding_approximation
    (infiniteDimensional_ulift he) hw (t.symm.continuous.comp (hf.comp a.continuous))
    (hu.preimage (t.prodCongr t).continuous) (fun y ↦ hd (t y))
  refine ⟨t ∘ g ∘ a.symm, t.isClosedEmbedding.comp (hg.comp a.symm.isClosedEmbedding),
    fun m ↦ ?_⟩
  have hm := hv (a.symm m)
  change (t (t.symm (f (a (a.symm m)))), t (g (a.symm m))) ∈ U at hm
  rwa [t.apply_symm_apply, a.apply_symm_apply] at hm

/-- Intrinsic characterization of the closed subspaces up to homeomorphism. -/
theorem frechet_closed_embedding_iff (hi : ¬ FiniteDimensional ℝ X) :
    (∃ g : M → X, IsClosedEmbedding g) ↔
      IsCompletelyMetrizableSpace M ∧ lift.{u} (density M) ≤ lift.{v} (density X) := by
  constructor
  · rintro ⟨g, hg⟩
    let := upgradeIsCompletelyMetrizable X
    exact ⟨hg.IsCompletelyMetrizableSpace, lift_density_le_of_isEmbedding hg.isEmbedding⟩
  rintro ⟨hc, h⟩
  obtain ⟨g, hg, -⟩ := frechet_closed_approximation hi h (continuous_const (y := (0 : X)))
    isOpen_univ (fun _ ↦ trivial)
  exact ⟨g, hg⟩

end TopologyByExample.Banach
