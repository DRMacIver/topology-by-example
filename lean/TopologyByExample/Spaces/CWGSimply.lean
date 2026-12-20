/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleBase
public import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# Simple connectivity from the two sections of a sphere bundle

The two punctured-sphere charts retract to the fibre and meet along a
path connected product. For the overlap use stereographic projection and
remove one point in the resulting vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGBundle.Data

open Set Metric Topology CWManifolds CWComplexes
open scoped RealInnerProductSpace

variable {E G : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

private theorem simply_punctured (p : S E) :
    SimplyConnectedSpace ({p}ᶜ : Set (S E)) := by
  let e : ({p}ᶜ : Set (S E)) ≃ₜ (ℝ ∙ p.val)ᗮ :=
    (stereographic (mem_sphere_zero_iff_norm.mp p.property)).toHomeomorphSourceTarget.trans
      (Homeomorph.Set.univ _)
  have : SimplyConnectedSpace (ℝ ∙ p.val)ᗮ := SimplyConnectedSpace.ofContractible _
  exact e.toHomotopyEquiv.simplyConnectedSpace

variable [Group G] [TopologicalSpace G] [MulAction G (S E)] (d : Data G E)

private theorem different : d.pole ≠ -d.pole := by
  intro h
  have he : d.pole.val = -d.pole.val := congrArg Subtype.val h
  have eq : ⟪d.pole.val, d.pole.val⟫ = -⟪d.pole.val, d.pole.val⟫ :=
    (congrArg (fun z ↦ ⟪d.pole.val, z⟫) he).trans (inner_neg_right ..)
  rw [real_inner_self_eq_norm_sq, mem_sphere_zero_iff_norm.mp d.pole.property] at eq
  norm_num at eq

private theorem overlap [FiniteDimensional ℝ E] {n : ℕ}
    (he : Module.finrank ℝ E = n + 1) (hn : 1 < n) :
    PathConnectedSpace (d.U ∩ d.V : Set (S E)) := by
  have hp := mem_sphere_zero_iff_norm.mp d.pole.property
  let j := (stereographic hp).symm
  have hc : Continuous j := (isOpenEmbedding_stereographic_symm hp).continuous
  have hi : Function.Injective j := (isOpenEmbedding_stereographic_symm hp).injective
  have hj : range j = d.V := range_stereographic_symm hp d.pole.property
  have hneg : -d.pole ∈ range j := hj.symm ▸ (show -d.pole ∈ d.V from d.different.symm)
  obtain ⟨a, ha⟩ := hneg
  have hr : 1 < Module.rank ℝ d.Perp := by
    rw [← Module.finrank_eq_rank, d.perp_finrank he]
    exact_mod_cast hn
  have hset : d.U ∩ d.V = j '' {a}ᶜ := by
    rw [image_compl_eq_range_sdiff_image hi, image_singleton, hj, ha]
    exact inter_comm ..
  rw [hset]
  exact isPathConnected_iff_pathConnectedSpace.mp
    ((isPathConnected_compl_singleton_of_one_lt_rank hr a).image hc)

variable [IsTopologicalGroup G] [ContinuousSMul G (S E)] [FiniteDimensional ℝ E]

/-- A simply connected stabilizer gives simple connectivity of the group over
a sphere of dimension at least two. -/
theorem simply {n : ℕ} (he : Module.finrank ℝ E = n + 1) (hn : 1 < n)
    [SimplyConnectedSpace d.H] : SimplyConnectedSpace G := by
  let north := d.triv d.U d.north d.continuous_north d.north_spec
  let south := d.triv d.V d.south d.continuous_south d.south_spec
  have : SimplyConnectedSpace (d.U × d.H) :=
    prod_simplyConnected_iff.mpr ⟨simply_punctured _, inferInstance⟩
  have : SimplyConnectedSpace (d.V × d.H) :=
    prod_simplyConnected_iff.mpr ⟨simply_punctured _, inferInstance⟩
  have := north.toHomotopyEquiv.simplyConnectedSpace
  have := south.toHomotopyEquiv.simplyConnectedSpace
  have hcov : d.proj ⁻¹' d.U ∪ d.proj ⁻¹' d.V = univ := by
    refine eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun h ↦ ?_
    change ¬d.proj x ≠ -d.pole at h
    change d.proj x ≠ d.pole
    rw [not_not.mp h]
    exact d.different.symm
  have : PathConnectedSpace (d.proj ⁻¹' d.U ∩ d.proj ⁻¹' d.V : Set G) := by
    rw [← preimage_inter]
    have := d.overlap he hn
    let e := d.triv (d.U ∩ d.V) d.north (d.continuous_north.mono inter_subset_left)
      (fun x h ↦ d.north_spec _ h.1)
    exact pathConnectedSpace_of_homotopyEquiv e.toHomotopyEquiv
  exact simplyConnected_of_open_simplyConnected_cover
    (isClosed_singleton.isOpen_compl.preimage d.continuous_proj)
    (isClosed_singleton.isOpen_compl.preimage d.continuous_proj) hcov

end TopologyByExample.CWGBundle.Data
