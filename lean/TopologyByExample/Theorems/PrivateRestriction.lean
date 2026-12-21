/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateOrbits
import all TopologyByExample.Theorems.PrivateOrbits
import all TopologyByExample.Theorems.PrivateGroup
import Mathlib.Topology.DiscreteSubset
import Mathlib.Tactic.TypeStar

/-!
# Compact-open group operations on the private extension

In each compact-open test, restriction to the base controls all but finitely
many isolated leaves. The compact set left after removing these leaves
projects to a compact set on which to test the restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PrivateExtension

/-- Use the compact-open topology for all homeomorphism groups in this proof. -/
local instance homeoTopology {X : Type*} [TopologicalSpace X] :
    TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

variable {X : Type*} [TopologicalSpace X]

local notation "Y" => PrivateExtension X

private theorem continuous_restrict :
    Continuous (restrictHomeomorph (X := X)) := by
  rw [continuous_induced_rng]
  let b : C(X, Y) := ⟨base, embedding.continuous⟩
  let p : C(Y, X) := ⟨proj, continuous_proj⟩
  have h : Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) :=
    continuous_induced_dom
  exact (ContinuousMap.continuous_postcomp p).comp
    ((ContinuousMap.continuous_precomp b).comp h)

private theorem base_restrict (e : Y ≃ₜ Y) (x : X) :
    base (restrictHomeomorph e x) = e (base x) := maps_base e x

private theorem continuous_of_restrict {T : Type*} [TopologicalSpace T]
    {f : T → (Y ≃ₜ Y)} (hr : Continuous (restrictHomeomorph ∘ f))
    (hl : ∀ t z, IsOpen ({z} : Set Y) → ∀ᶠ s in 𝓝 t, f s z = f t z) :
    Continuous f := by
  rw [continuous_induced_rng] at hr ⊢
  rw [continuous_iff_continuousAt]
  intro t
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu ht
  let B := restrictHomeomorph (f t) ⁻¹' (base ⁻¹' U)
  have hb : IsOpen B := hu.1.preimage (restrictHomeomorph (f t)).continuous
  let F := K \ expand B
  have hi : ∀ z ∈ F, IsOpen ({z} : Set Y) := by
    rintro (x | ⟨x, i⟩) hz
    · exfalso
      apply hz.2
      change base (restrictHomeomorph (f t) x) ∈ U
      rw [base_restrict]
      exact ht hz.1
    exact open_leaf x i
  have ho : IsOpen F := isOpen_iff_mem_nhds.mpr fun z hz ↦
    mem_of_superset ((hi z hz).mem_nhds rfl) (singleton_subset_iff.mpr hz)
  have hf : F.Finite := (hk.diff (open_expand hb)).finite
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦
      ⟨{z}, hi z hz, inter_eq_left.mpr (singleton_subset_iff.mpr hz)⟩)
  have hm : MapsTo (restrictHomeomorph (f t)) (proj '' (K \ F)) (base ⁻¹' U) := by
    rintro _ ⟨z, hz, rfl⟩
    exact by_contra fun h ↦ hz.2 ⟨hz.1, h⟩
  have htest := ContinuousMap.tendsto_nhds_compactOpen.mp (hr.continuousAt (x := t)).tendsto
    _ ((hk.diff ho).image continuous_proj) _ hu.1 hm
  have he := (eventually_all_finite hf).mpr fun z hz ↦ hl t z (hi z hz)
  filter_upwards [htest, he] with s hs hs'
  intro z hz
  change f s z ∈ U
  by_cases h : z ∈ F
  · rw [hs' z h]
    exact ht hz
  apply expand_subset (hu.preimage (f s).continuous)
  change f s (base (proj z)) ∈ U
  rw [← base_restrict]
  exact hs (mem_image_of_mem _ ⟨hz, h⟩)

private theorem eventually_fixed (f : Y ≃ₜ Y) (z : Y) (ho : IsOpen ({z} : Set Y)) :
    ∀ᶠ g in 𝓝 f, g z = f z := by
  have hc : Continuous fun g : Y ≃ₜ Y ↦ g z :=
    (continuous_eval_const z (F := C(Y, Y))).comp
      (show Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) from
        continuous_induced_dom)
  have hi : IsOpen ({f z} : Set Y) := by rw [← image_singleton, f.isOpen_image]; exact ho
  exact (hi.preimage hc).mem_nhds rfl

/-- The private extension preserves continuity of the group operations in the
compact-open topology. -/
theorem compactOpen [CompactOpenHomeoGroup X] : CompactOpenHomeoGroup (PrivateExtension X) := by
  have hr := continuous_restrict (X := X)
  constructor
  · refine continuous_of_restrict ?_ ?_
    · apply (CompactOpenHomeoGroup.continuous_comp.comp (hr.prodMap hr)).congr
      intro fg
      exact Homeomorph.ext fun x ↦ congrArg (proj ∘ fg.2) (base_restrict fg.1 x)
    rintro ⟨f, g⟩ z hz
    have ho : IsOpen ({f z} : Set Y) := by rw [← image_singleton, f.isOpen_image]; exact hz
    filter_upwards [(continuous_fst.continuousAt (x := (f, g))).tendsto
      (eventually_fixed f z hz), (continuous_snd.continuousAt (x := (f, g))).tendsto
      (eventually_fixed g (f z) ho)] with p hp hq
    change p.2 (p.1 z) = g (f z)
    rw [show p.1 z = f z from hp]
    exact hq
  · refine continuous_of_restrict (CompactOpenHomeoGroup.continuous_symm.comp hr) ?_
    intro f z hz
    have ho : IsOpen ({f.symm z} : Set Y) := by
      rw [← image_singleton, f.symm.isOpen_image]
      exact hz
    filter_upwards [eventually_fixed f (f.symm z) ho] with g hg
    exact g.symm_apply_eq.mpr (by simpa using hg.symm)

end TopologyByExample.PrivateExtension
