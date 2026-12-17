/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin041
public import TopologyByExample.Theorems.TinyBundle027

/-!
# `TopologyByExample.Theorems.TinyBundle039`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SeparatedActions
section _Consolidated_001

/-!
# Two-point transitivity and the countable power of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Set Topology OpenProblems.Solutions.ClopenTranslationSwap

/-- On a homogeneous totally separated space the stabilizer of a point acts
transitively on the remaining points. -/
theorem separated_stabilizer {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]
    [HomogeneousSpace X] (p x y : X) (hx : x ≠ p) (hy : y ≠ p) :
    ∃ f : X ≃ₜ X, f p = p ∧ f x = y := by
  by_cases he : x = y
  · exact ⟨Homeomorph.refl X, rfl, he⟩
  obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
  obtain ⟨A, ha, hxa, hya⟩ := exists_isClopen_of_totally_separated he
  obtain ⟨B, hb, hxb, hpb⟩ := exists_isClopen_of_totally_separated hx
  obtain ⟨C, hc, hyc, hpc⟩ := exists_isClopen_of_totally_separated hy
  let D := (A ∩ B) ∩ e ⁻¹' (Aᶜ ∩ C)
  have hd : IsClopen D := (ha.inter hb).inter ((ha.compl.inter hc).preimage e.continuous)
  have hxd : x ∈ D := ⟨⟨hxa, hxb⟩, show e x ∈ Aᶜ ∩ C by rw [hxy]; exact ⟨hya, hyc⟩⟩
  have dis : ∀ z ∈ D, e z ∉ D := fun _ hz hz' ↦ hz.2.1 hz'.1.1
  refine ⟨clopenSwap e D hd dis, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxd).trans hxy⟩
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hpb h.1.2
  · exact fun h ↦ hpc (e.apply_symm_apply p ▸ (show e (e.symm p) ∈ C from h.2.2))

/-- Homogeneity implies two-point transitivity in a totally separated space. -/
theorem stronglyTwoHomogeneous_of_totallySeparated {X : Type*} [TopologicalSpace X]
    [TotallySeparatedSpace X] [HomogeneousSpace X] : StronglyTwoHomogeneousSpace X where
  out a b x y hab hxy := by
    obtain ⟨e, h⟩ := HomogeneousSpace.out a x
    obtain ⟨f, hx, hy⟩ := separated_stabilizer x (e b) y
      (by rw [← h]; exact e.injective.ne hab.symm) hxy.symm
    exact ⟨e.trans f, by simp [h, hx], hy⟩

/-- The plane sits as a closed subspace by repeating its second coordinate. -/
theorem SorgenfreyLine.closedDiscrete_countablePower :
    ∃ s : Set (ℕ → SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧
      Cardinal.continuum ≤ Cardinal.mk s := by
  let f : SorgenfreyLine × SorgenfreyLine → ℕ → SorgenfreyLine :=
    fun p n ↦ if n = 0 then p.1 else p.2
  let g : (ℕ → SorgenfreyLine) → SorgenfreyLine × SorgenfreyLine := fun u ↦ (u 0, u 1)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using (continuous_fst (X := SorgenfreyLine)
        (Y := SorgenfreyLine))
    · simp only [f, ite_eq_right hn]
      exact continuous_snd
  have hg : Continuous g := (continuous_apply _).prodMk (continuous_apply _)
  have hl : Function.LeftInverse g f := by intro p; simp [g, f]
  have he : IsClosedEmbedding f := by
    refine ⟨IsEmbedding.of_leftInverse hl hg hf, ?_⟩
    have eq : range f = {u | f (g u) = u} := by
      ext u
      exact ⟨by rintro ⟨p, rfl⟩; exact congrArg f (hl p), fun h ↦ ⟨g u, h⟩⟩
    rw [eq]
    exact isClosed_eq (hf.comp hg) continuous_id
  obtain ⟨s, hs, hd, hc⟩ := exists_closed_discrete_continuum_le_prod
  exact ⟨f '' s, he.isClosedMap s hs, hd.image he.isEmbedding.isInducing,
    by rwa [Cardinal.mk_image_eq he.injective]⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.UniformConeMetacompact
section _Consolidated_002

/-!
# Countable metacompactness of the uniform cone

Positive-height closed slabs are products with compact intervals. Together
with the apex, countably many such slabs cover the cone, so the countable
closed-cover theorem transfers countable metacompactness from the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Embed a closed positive-height cylinder in the cone. -/
def slabMap (δ : ℝ) (hδ : 0 < δ) (p : X × Icc δ 1) : UniformCone X :=
  of (p.1, ⟨p.2.val, hδ.trans_le p.2.property.1, p.2.property.2⟩)

/-- A slab has the product topology. -/
theorem isEmbedding_slabMap (δ : ℝ) (hδ : 0 < δ) :
    IsEmbedding (slabMap (X := X) δ hδ) := by
  have hsub : Icc δ 1 ⊆ Ioc (0 : ℝ) 1 := fun _ ht ↦ ⟨hδ.trans_le ht.1, ht.2⟩
  exact isOpenEmbedding_of.isEmbedding.comp
    ((IsEmbedding.id).prodMap (IsEmbedding.inclusion hsub))

omit [TopologicalSpace X] in
/-- The slab's image is the closed superlevel set of height. -/
theorem range_slabMap (δ : ℝ) (hδ : 0 < δ) :
    range (slabMap (X := X) δ hδ) = {z | δ ≤ height z} := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩
    exact p.2.property.1
  · intro hz
    cases z with
    | none => exact False.elim (hδ.not_ge hz)
    | some p =>
      refine ⟨(p.1, ⟨p.2.val, hz, p.2.property.2⟩), ?_⟩
      rfl

/-- Every positive-height closed slab is closed. -/
theorem isClosed_range_slabMap (δ : ℝ) (hδ : 0 < δ) :
    IsClosed (range (slabMap (X := X) δ hδ)) := by
  rw [range_slabMap]
  exact isClosed_le continuous_const continuous_height

/-- The apex is closed regardless of the base's separation axioms. -/
theorem isClosed_singleton_apex : IsClosed ({apex} : Set (UniformCone X)) := by
  have he : ({apex} : Set (UniformCone X)) = height ⁻¹' {0} := by
    ext z
    cases z with
    | none =>
      change (none : UniformCone X) = apex ↔ (0 : ℝ) = 0
      simp [apex]
    | some p =>
      change (some p : UniformCone X) = apex ↔ p.2.val = 0
      simp [apex, ne_of_gt p.2.property.1]
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- A countably metacompact base gives a countably metacompact uniform cone. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (UniformCone X) := by
  let δ (n : ℕ) : ℝ := 1 / (n + 1)
  have hδ (n) : 0 < δ n := by dsimp [δ]; positivity
  let C : ℕ → Set (UniformCone X)
    | 0 => {apex}
    | n + 1 => range (slabMap (X := X) (δ n) (hδ n))
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · intro n
    cases n with
    | zero => exact isClosed_singleton_apex
    | succ n => exact isClosed_range_slabMap (δ n) (hδ n)
  · apply eq_univ_of_forall
    intro z
    cases z with
    | none => exact mem_iUnion.mpr ⟨0, rfl⟩
    | some p =>
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt p.2.property.1
      apply mem_iUnion.mpr
      refine ⟨n + 1, ?_⟩
      change of p ∈ range (slabMap (X := X) (δ n) (hδ n))
      rw [range_slabMap]
      exact hn.le
  · intro n
    cases n with
    | zero =>
      change CountablyMetacompactSpace ({apex} : Set (UniformCone X))
      infer_instance
    | succ n =>
      let : CountablyMetacompactSpace (X × Icc (δ n) 1) :=
        countablyMetacompactSpace_prod_compact
      exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
        (isEmbedding_slabMap (X := X) (δ n) (hδ n)).toHomeomorph).mp
        inferInstance

end TopologyByExample.UniformCone
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.UniformConePaths
section _Consolidated_003

/-!
# Radial paths in the uniform-height cone

Each spine is parametrized by the closed unit interval. The uniform strip
condition gives continuity at the apex, without a compactness assumption on
the base. Joining through the apex gives path connectedness, and the Hausdorff
path-to-arc theorem supplies arc connectedness when the base is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*}

/-- The closed interval parametrizes a spine, with zero sent to the apex. -/
def radial (x : X) (t : unitInterval) : UniformCone X :=
  if h : 0 < t.val then of (x, ⟨t.val, h, t.property.2⟩) else apex

@[simp]
theorem radial_zero (x : X) : radial x 0 = apex := by simp [radial]

@[simp]
theorem radial_one (x : X) : radial x 1 = base x := by simp [radial, base]

/-- The height recovers the parameter of a radial point. -/
@[simp]
theorem height_radial (x : X) (t : unitInterval) : height (radial x t) = t.val := by
  dsimp only [radial]
  split_ifs with h
  · rfl
  · exact (le_antisymm (not_lt.mp h) t.property.1).symm

variable [TopologicalSpace X]

/-- A radial map is continuous on the closed interval. -/
theorem continuous_radial (x : X) : Continuous (radial x) := by
  have hpositive : ContinuousOn (radial x) {t : unitInterval | 0 < t.val} := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hc : Continuous (fun t : {t : unitInterval | 0 < t.val} ↦
        (⟨t.val.val, t.property, t.val.property.2⟩ : ConeHeight)) :=
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
    convert continuous_of.comp (continuous_const.prodMk hc) using 1
    · funext t
      exact dite_eq_left t.property
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < t.val
  · exact (hpositive t ht).continuousAt
      ((isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht)
  · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
    subst t
    rw [continuousAt_def, radial_zero]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_lt continuous_subtypeVal continuous_const).mem_nhds hε)
    intro s hs
    apply hstrip
    simpa only [mem_ofPred_eq, height_radial] using hs

/-- Every positive point can be joined to the apex. -/
theorem joined_apex_of (p : X × ConeHeight) : Joined apex (of p) := by
  let t : unitInterval := ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have h := (PathConnectedSpace.joined (0 : unitInterval) t).map (continuous_radial p.1)
  have ht : radial p.1 t = of p := by
    simp only [radial, t, dite_eq_left p.2.property.1]
  simpa only [radial_zero, ht] using h

/-- Every cone point can be joined to its apex. -/
theorem joined_apex (z : UniformCone X) : Joined apex z := by
  cases z with
  | none => exact Joined.refl apex
  | some p => exact joined_apex_of p

instance : PathConnectedSpace (UniformCone X) where
  nonempty := ⟨apex⟩
  joined x y := (joined_apex x).symm.trans (joined_apex y)

/-- A uniform-height cone over a Hausdorff space is arc connected. -/
theorem injectivelyPathConnectedSpace [T2Space X] : InjectivelyPathConnectedSpace (UniformCone X) :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

end TopologyByExample.UniformCone
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PowerDimensions
section _Consolidated_004

/-!
# Closed arcs and dimension of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open PolishSpaces

/-- A closed arc yields a closed Hilbert cube in the countable power. -/
theorem countablePower_dimensions_of_closedArc {f : unitInterval → X} (hf : IsClosedEmbedding f) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  have h := IsClosedEmbedding.piMap fun _ : ℕ ↦ hf
  refine ⟨fun _ ↦ not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding h), fun _ ↦ ?_,
    fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
      (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding h)⟩
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding h.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A nonconstant path in a Hausdorff space forces all three obstructions. -/
theorem countablePower_dimensions_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  by_contra he
  apply h
  constructor
  rintro x y ⟨p⟩
  by_contra hxy
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective p hxy
  exact he (countablePower_dimensions_of_closedArc (r.continuous.isClosedEmbedding hr))

open WithOrigins

/-- Every line with at least one origin contains a closed arc avoiding all origins. -/
theorem LineWithOrigins.countablePower_dimensions {I : Type*} [Nonempty I] :
    ¬FiniteDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬CountableDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → LineWithOrigins I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let g : unitInterval → ℝ := fun x ↦ x.val + 1
  have hg : IsClosedEmbedding g := (show Continuous g by unfold g; fun_prop).isClosedEmbedding
    (fun x y he ↦ Subtype.ext (add_right_cancel he))
  let f : unitInterval → LineWithOrigins I := chart i ∘ g
  have hr : range f = proj ⁻¹' range g := by
    ext y
    obtain ⟨x, j, rfl⟩ := exists_mk y
    rw [mem_preimage, proj_mk]
    constructor
    · rintro ⟨z, hz⟩
      exact ⟨z, (mk_eq_mk_iff.mp hz).1⟩
    · rintro ⟨z, rfl⟩
      exact ⟨z, mk_eq_mk_of_ne (ne_of_gt (add_pos_of_nonneg_of_pos z.property.1 one_pos)) i j⟩
  exact countablePower_dimensions_of_closedArc (f := f)
    ⟨(isOpenEmbedding_chart i).isEmbedding.comp hg.isEmbedding,
      hr.symm ▸ hg.isClosed_range.preimage continuous_proj⟩

end TopologyByExample
end

end _Consolidated_004
