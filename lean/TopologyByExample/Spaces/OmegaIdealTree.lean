/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealIntersections
public import TopologyByExample.Spaces.MarkerNat
import TopologyByExample.Theorems.DenseSplitting
import Mathlib.Topology.Connected.Clopen

/-!
# A rigid nodec space with countably many pairwise disjoint dense sets

Refine the rigid marked dispersion tree by an intersection of maximal
codense ideals. The refinement preserves the dispersion point and
all refined continuous self-maps are continuous in the old topology.
Thus the fixed-point property and rigidity both persist.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaIdealTree

open LocalRefinement MarkerNat

/-- A disjoint dense sequence on the original marked tree. -/
theorem splitting : OmegaResolvableSpace MarkerRigidNat := by
  have := MarkerRigidNat.nontrivial
  have := MarkerRigidNat.hasDispersionPoint
  have : TDSpace MarkerRigidNat := tdSpace_of_t1Space
  have : CountablePiCharacter MarkerRigidNat := CountablePiCharacter.of_first
  refine exists_disjoint_dense_sequence ?_
  rintro ⟨p, hp⟩
  obtain ⟨q, hq⟩ := exists_ne p
  have he := IsClopen.eq_univ ⟨isClosed_singleton, hp⟩ (singleton_nonempty p)
  exact hq (he.ge (mem_univ q))

/-- The refinement that keeps the chosen sequence dense. -/
abbrev Space := OmegaRefinement.Space splitting

instance : Nontrivial Space := by
  have := MarkerRigidNat.nontrivial
  exact toBase.nontrivial

/-- The metric of the tree gives a coarser topology. -/
theorem submetrizable : SubmetrizableSpace Space := LocalRefinement.submetrizable

/-- The refinement is nodec. -/
theorem nodec : NodecSpace Space := OmegaRefinement.nodec splitting

/-- The refinement is ω-resolvable. -/
theorem omegaResolvable : OmegaResolvableSpace Space := OmegaRefinement.omegaResolvable splitting

private def e : Space ≃ MarkerRigidNat := toBase

/-- The dispersion point is unaffected by the refinement. -/
theorem dispersion : HasDispersionPoint Space := by
  have := MarkerRigidNat.hasDispersionPoint
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := MarkerRigidNat)
  have : PreconnectedSpace Space := preconnected_of_codense (OmegaRefinement.codense splitting)
  refine ⟨e.symm p, ?_⟩
  intro S hs hc
  have he : e '' S ⊆ {p}ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact hs hx (e.injective h)
  have ht := hp (e '' S) he (hc.image e continuous_toBase.continuousOn)
  exact fun x hx y hy ↦ e.injective (ht (mem_image_of_mem e hx) (mem_image_of_mem e hy))

private theorem cont {f : Space → Space} (hf : Continuous f) :
    Continuous (e ∘ f ∘ e.symm) :=
  continuous_of_codense (OmegaRefinement.codense splitting) (continuous_toBase.comp hf)

/-- Every refined continuous self-map has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  constructor
  intro f hf
  obtain ⟨x, hx⟩ := MarkerRigidNat.fixedPointProperty.out _ (cont hf)
  exact ⟨e.symm x, e.injective hx⟩

/-- Every refined homeomorphism induces an ordinary homeomorphism of the tree. -/
theorem rigid : RigidSpace Space := by
  constructor
  intro f
  let g : MarkerRigidNat ≃ₜ MarkerRigidNat :=
    ⟨(e.symm.trans f.toEquiv).trans e, cont f.continuous, cont f.symm.continuous⟩
  exact Homeomorph.ext fun x ↦ e.injective
    (congrArg (fun k : MarkerRigidNat ≃ₜ MarkerRigidNat ↦ k (e x))
      (MarkerRigidNat.rigidSpace.out g))

end TopologyByExample.OmegaIdealTree
