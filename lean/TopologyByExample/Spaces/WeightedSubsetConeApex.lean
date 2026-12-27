/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeStability
public import TopologyByExample.Spaces.WeightedSubsetConeLocus
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.TinyBundle047

/-!
# Stability of the apex and failure of local connectedness

Every path below the apex stays on a single ray. Distinct rays come
arbitrarily close at the basepoint. Any map sufficiently close to the
identity must meet two distinct rays below the apex, so it hits the
apex as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric
open scoped unitInterval

namespace TopologyByExample.WeightedSubsetCone

open UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X} {m : ℝ}

/-- There is just one point of height one. -/
theorem eq_apex (x : Space p m) (h : height x = 1) {hm : m ≤ 1} :
    x = spine p 1 (right_mem_Icc.mpr hm) := by
  apply Subtype.ext
  refine Prod.ext h ?_
  rw [(data x).2.2.2, h]
  change (1 - (1 : ℝ)) • _ = (1 - (1 : ℝ)) • coordinates X {p}
  simp

/-- Support is continuous at each point below the apex. -/
theorem continuousAt_support {x : Space p m} (h : height x < 1) : ContinuousAt support x := by
  let U := {z : Space p m | height z < 1}
  have hc : ContinuousOn support U := continuousOn_iff_continuous_domRestrict.mpr
    (continuous_support continuous_subtypeVal fun z : U ↦ z.property)
  exact hc.continuousAt ((isOpen_lt continuous_height continuous_const).mem_nhds h)

variable [ConnectedSpace X] [Nontrivial X]

/-- Every neighbourhood of the spine at level zero contains a subcontinuum
through that point meeting a different ray below the apex. -/
theorem exists_subcontinuum_other_support (p : X) (hm : m ≤ 0) {U : Set (Space p m)}
    (hu : U ∈ 𝓝 (spine p 0 ⟨hm, zero_le_one⟩)) :
    ∃ A ⊆ U ∩ {z | height z < 1}, IsCompact A ∧ IsConnected A ∧
      spine p 0 ⟨hm, zero_le_one⟩ ∈ A ∧ ∃ y ∈ A, support y ≠ {p} := by
  let i : Space p 0 → Space p m := fun x ↦ ⟨x.val, by
    obtain ⟨a, ha, he⟩ := x.property
    exact ⟨a, ⟨⟨hm.trans ha.1.1, ha.1.2⟩, ha.2⟩, he⟩⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  let x : Space p 0 := spine p 0 ⟨le_rfl, zero_le_one⟩
  let F (c : X) := i (adjoin (x, c))
  have hc : Continuous F := hi.comp (continuous_adjoin.comp (continuous_const.prodMk continuous_id))
  have hp : F p = spine p 0 ⟨hm, zero_le_one⟩ := congrArg i (adjoin_base x)
  have hv : U ∩ {z | height z < 1} ∈ 𝓝 (F p) := by
    rw [hp]
    exact Filter.inter_mem hu ((isOpen_lt continuous_height continuous_const).mem_nhds zero_lt_one)
  obtain ⟨D, hd, hsub, hk, hconn, hn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h ↦ not_subsingleton X (Set.subsingleton_of_univ_subsingleton h)) (mem_univ p)
      (hc.continuousAt.preimage_mem_nhds hv)
  obtain ⟨c, hcD, hcp⟩ := (WeightedSets.fits_singleton p 0).exists_outside hconn hd hn
  have hc1 : height (F c) < 1 := (hsub hcD).2.2
  refine ⟨F '' D, image_subset_iff.mpr (hsub.trans inter_subset_right), hk.image hc,
    (show IsConnected D from ⟨⟨p, hd⟩, hconn⟩).image _ hc.continuousOn, ⟨p, hd, hp⟩,
    F c, mem_image_of_mem _ hcD, fun he ↦ hcp ?_⟩
  have hs : support (adjoin (x, c)) = support (F c) :=
    support_eq hc1 (data (F c)).2.2.2
  have h := mem_support_adjoin x c hc1
  rwa [hs, he] at h

/-- Every neighbourhood of the spine at level zero meets a different ray below the apex. -/
theorem exists_other_support (p : X) (hm : m ≤ 0) {U : Set (Space p m)}
    (hu : U ∈ 𝓝 (spine p 0 ⟨hm, zero_le_one⟩)) :
    ∃ y ∈ U, height y < 1 ∧ support y ≠ {p} := by
  obtain ⟨A, hs, -, -, -, y, hy, hn⟩ := exists_subcontinuum_other_support p hm hu
  exact ⟨y, (hs hy).1, (hs hy).2, hn⟩

variable [TotallyPathDisconnectedSpace X]

/-- A weighted subset cone over a nondegenerate totally path disconnected
continuum fails local connectedness. -/
theorem not_locallyConnected (p : X) (hm : m ≤ 0) : ¬ LocallyConnectedSpace (Space p m) := by
  intro h
  have := compactSpace p m
  have : LocallyPathConnectedSpace (Space p m) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  let x : Space p m := spine p 0 ⟨hm, zero_le_one⟩
  have hu : {z : Space p m | height z < 1} ∈ 𝓝 x :=
    (isOpen_lt continuous_height continuous_const).mem_nhds zero_lt_one
  obtain ⟨y, ⟨γ, hγ⟩, -, hne⟩ := exists_other_support p hm (pathComponentIn_mem_nhds hu)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have he := support_constant γ.continuous hγ 1 0
  rw [γ.source, γ.target] at he
  exact hne (he.trans (support_spine _ _ _ zero_lt_one))

/-- The apex lies in the image of every sufficiently small perturbation of the identity. -/
theorem stable_apex (p : X) (hm : m ≤ 0) :
    ∃ ε > (0 : ℝ), ∀ f : Space p m → Space p m, Continuous f →
      (∀ x, dist x (f x) < ε) → spine p 1 (right_mem_Icc.mpr (hm.trans zero_le_one)) ∈ range f := by
  let x : Space p m := spine p 0 ⟨hm, zero_le_one⟩
  have hx : height x < 1 := zero_lt_one
  obtain ⟨y, -, hy, hn⟩ := exists_other_support p hm Filter.univ_mem
  have hne : support y ≠ support x := fun he ↦ hn (he.trans (support_spine _ _ _ hx))
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := t2_separation hne
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.mp
    ((continuousAt_support hy).preimage_mem_nhds (hu.mem_nhds hyu))
  obtain ⟨s, hs, hsV⟩ := Metric.mem_nhds_iff.mp
    ((continuousAt_support hx).preimage_mem_nhds (hv.mem_nhds hxv))
  refine ⟨min r s, lt_min hr hs, fun f hf hsmall ↦ ?_⟩
  by_contra hmiss
  have hlow (z) : height (f z) < 1 :=
    (data (f z)).1.2.lt_of_ne fun he ↦
      hmiss ⟨z, eq_apex _ he (hm := hm.trans zero_le_one)⟩
  have := contractible p (hm.trans zero_le_one)
  obtain ⟨γ⟩ := PathConnectedSpace.joined y x
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have he := support_constant (hf.comp γ.continuous) (fun t ↦ hlow (γ t)) 0 1
  simp only [Function.comp_apply, γ.source, γ.target] at he
  have hfy : support (f y) ∈ U := hrU (mem_ball.mpr
    ((dist_comm _ _).trans_lt (lt_min_iff.mp (hsmall y)).1))
  have hfx : support (f x) ∈ V := hsV (mem_ball.mpr
    ((dist_comm _ _).trans_lt (lt_min_iff.mp (hsmall x)).2))
  exact disjoint_left.mp hd hfy (he.symm ▸ hfx)

/-- The apex cannot be avoided by a pseudo-deformation. -/
theorem not_pseudoAvoids_apex (p : X) (hm : m ≤ 0) :
    ¬ PseudoAvoids {spine p 1 (right_mem_Icc.mpr (hm.trans zero_le_one))} := by
  have := compactSpace p m
  intro h
  obtain ⟨ε, he, hε⟩ := stable_apex p hm
  obtain ⟨K, hk, -, -, -, f, hf, hn⟩ := h.small ε he
  have hd := mem_ball.mp (hk hf)
  exact hn (hε f f.continuous fun x ↦ (ContinuousMap.dist_apply_le_dist
    (f := ContinuousMap.id _) (g := f) x).trans_lt ((dist_comm _ _).trans_lt hd)) rfl

/-- The pseudo-unstable locus of the zero-based cone is the complement of the apex. -/
theorem pseudoAvoids_iff {y : Space p 0} : PseudoAvoids {y} ↔ height y < 1 := by
  refine ⟨fun h ↦ (data y).1.2.lt_of_ne fun he ↦ ?_, pseudoAvoids_below⟩
  rw [eq_apex y he (hm := zero_le_one)] at h
  exact not_pseudoAvoids_apex p le_rfl h

end TopologyByExample.WeightedSubsetCone
