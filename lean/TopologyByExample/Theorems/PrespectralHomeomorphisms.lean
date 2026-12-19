/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Tactic.TypeStar

/-!
# Periodic homeomorphisms of prespectral spaces

A periodic homeomorphism mapping a set into itself preserves that set. On a space
with a basis of compact open sets, this gives open stabilizers of the basic sets
and hence continuous inversion in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [TorsionHomeomorphismGroup X]

private theorem mapsTo_inverse_of_torsion (e : X ≃ₜ X) {V : Set X} (he : MapsTo e V V) :
    MapsTo e.symm V V := by
  obtain ⟨n, hn, heq⟩ := TorsionHomeomorphismGroup.out e
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  intro x hx
  have hinv : e.symm x = (e : X → X)^[n] x := by
    apply e.injective
    rw [e.apply_symm_apply, ← Function.iterate_succ_apply' (e : X → X), heq]
    rfl
  rw [hinv]
  exact he.iterate n hx

/-- A basis of compact open sets and periodicity of all homeomorphisms suffice for
the compact-open topology to make the homeomorphisms a topological group. -/
theorem compactOpen_of_prespectral_torsion [PrespectralSpace X] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  obtain ⟨V, ⟨ho, hk⟩, hxV, hsub⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ f.symm ⁻¹' U from hx) (hu.preimage f.symm.continuous)
  let W := {g : X ≃ₜ X | MapsTo g (f.symm '' V) V}
  have hw : IsOpen W := by
    have hc : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
      continuous_induced_dom
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hk.image f.symm.continuous) ho).preimage hc
  refine ⟨W ×ˢ V, ?_, hw.prod ho, ?_, hxV⟩
  · rintro ⟨g, y⟩ ⟨hg, hy⟩
    have he : MapsTo (f.symm.trans g) V V := fun _ hz ↦ hg (mem_image_of_mem f.symm hz)
    have ht : f (g.symm y) ∈ V := mapsTo_inverse_of_torsion (f.symm.trans g) he hy
    change g.symm y ∈ U
    simpa only [mem_preimage, Homeomorph.symm_apply_apply] using hsub ht
  · rintro _ ⟨y, hy, rfl⟩
    simpa using hy

end TopologyByExample
