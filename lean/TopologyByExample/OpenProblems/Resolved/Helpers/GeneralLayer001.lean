/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.SparseTwin031

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep29AOrbits.lean
section _Consolidated_001

/-!
# Two obstructions to open homeomorphism orbits

Two elementary criteria showing that a space does not have open homeomorphism orbits (and hence,
by the library's implications, is neither strongly locally homogeneous nor homogeneous):

* `not_openOrbitsSpace_of_isolated_near`: a non-isolated point every neighbourhood of which
  contains an isolated point. Homeomorphisms preserve isolated points, so the orbit of the point
  contains no isolated point and cannot be a neighbourhood of it.
* `not_openOrbitsSpace_of_fixed`: a point fixed by every homeomorphism whose singleton is not
  open, for its orbit is that singleton.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

open Set TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A point that is not isolated, but every open neighbourhood of which contains an isolated
point, has a homeomorphism orbit that is not open. -/
theorem not_openOrbitsSpace_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬OpenOrbitsSpace X := by
  intro h
  obtain ⟨y, ⟨k, rfl⟩, hy⟩ := hd _ (h.out x) ⟨Homeomorph.refl X, rfl⟩
  apply hx
  have : k ⁻¹' {k x} = {x} := by
    ext z
    simp
  rw [← this]
  exact hy.preimage k.continuous

/-- A point fixed by every homeomorphism, whose singleton is not open, has a homeomorphism orbit
that is not open. -/
theorem not_openOrbitsSpace_of_fixed (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hfix : ∀ k : X ≃ₜ X, k x = x) : ¬OpenOrbitsSpace X := by
  intro h
  apply hx
  have : {y : X | ∃ k : X ≃ₜ X, k x = y} = {x} := by
    ext y
    simp only [mem_ofPred_eq, mem_singleton_iff]
    exact ⟨fun ⟨k, hk⟩ ↦ hk ▸ hfix k, fun hy ↦ ⟨Homeomorph.refl X, hy.symm⟩⟩
  rw [← this]
  exact h.out x

/-- Under the hypotheses of `not_openOrbitsSpace_of_isolated_near`, the space is not strongly
locally homogeneous. -/
theorem not_slh_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬StronglyLocallyHomogeneousSpace X := fun _ ↦
  not_openOrbitsSpace_of_isolated_near x hx hd HomeoGroups.slh_openOrbits

/-! ### Arens space -/

/-- Arens space does not have open homeomorphism orbits: the point `lim 0` is not isolated, and
each of its neighbourhoods contains isolated points `pt 0 n`. -/
theorem arensSpace_not_openOrbitsSpace : ¬OpenOrbitsSpace ArensSpace := by
  refine not_openOrbitsSpace_of_isolated_near (ArensSpace.lim 0) (fun h ↦ ?_) fun U hU hx ↦ ?_
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 h).1 0 rfl).exists
    simp at hn
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 hU).1 0 hx).exists
    exact ⟨_, hn, ArensSpace.isOpen_singleton_pt 0 n⟩

/-! ### The first uncountable ordinal -/

/-- In `ω₁` the successor points are isolated. -/
theorem omegaOne_isOpen_singleton_succ (a : OmegaOne) : IsOpen ({Order.succ a} : Set OmegaOne) := by
  have : ({Order.succ a} : Set OmegaOne) = Ioi a ∩ Iic (Order.succ a) := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
    exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- `ω₁` does not have open homeomorphism orbits: a limit ordinal is not isolated, and each of its
neighbourhoods contains isolated successor ordinals. -/
theorem omegaOne_not_openOrbitsSpace : ¬OpenOrbitsSpace OmegaOne := by
  obtain ⟨μ, hμ, -⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove (A := univ) (B := univ)
    not_bddAbove_univ not_bddAbove_univ
  obtain ⟨l, hl⟩ := not_isMin_iff.1 hμ.not_isMin
  have hnb : ∀ U : Set OmegaOne, IsOpen U → μ ∈ U → ∃ b < μ, Ioc b μ ⊆ U := fun U hU hμU ↦
    (mem_nhdsLE_iff_exists_Ioc_subset' hl).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hμU))
  refine not_openOrbitsSpace_of_isolated_near μ (fun h ↦ ?_) fun U hU hμU ↦ ?_
  · obtain ⟨b, hb, hsub⟩ := hnb _ h rfl
    have : Order.succ b ∈ Ioc b μ := ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩
    exact (hμ.succ_lt hb).ne (hsub this)
  · obtain ⟨b, hb, hsub⟩ := hnb U hU hμU
    exact ⟨_, hsub ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩,
      omegaOne_isOpen_singleton_succ b⟩

/-! ### The cofinite-plus-generic spectrum of the reals -/

/-- In `SpecRealSpace`, the generic point is the only point lying in every nonempty open set, so
every homeomorphism fixes it. -/
theorem specReal_homeomorph_none (k : SpecRealSpace ≃ₜ SpecRealSpace) :
    k ⟨none⟩ = ⟨none⟩ := by
  have hmem : ∀ U : Set SpecRealSpace, IsOpen U → U.Nonempty → k ⟨none⟩ ∈ U := by
    intro U hU hne
    have hpre : IsOpen (k ⁻¹' U) := hU.preimage k.continuous
    rcases SpecRealSpace.isOpen_iff.1 hpre with h | ⟨h, -⟩
    · obtain ⟨y, hy⟩ := hne
      have : k.symm y ∈ k ⁻¹' U := by simpa using hy
      rw [h] at this
      exact this.elim
    · exact h
  rcases hk : k ⟨none⟩ with ⟨_ | r⟩
  · rfl
  · have hopen : IsOpen ({⟨some r⟩}ᶜ : Set SpecRealSpace) :=
      Or.inr ⟨by simp [SpecRealSpace.ext_iff], by simp⟩
    have := hmem _ hopen ⟨⟨none⟩, by simp [SpecRealSpace.ext_iff]⟩
    rw [hk] at this
    exact (this rfl).elim

/-- `SpecRealSpace` does not have open homeomorphism orbits: the orbit of the generic point is the
generic point alone, which is not open since its complement is infinite. -/
theorem specReal_not_openOrbitsSpace : ¬OpenOrbitsSpace SpecRealSpace := by
  refine not_openOrbitsSpace_of_fixed ⟨none⟩ (fun h ↦ ?_) specReal_homeomorph_none
  rcases SpecRealSpace.isOpen_iff.1 h with h | ⟨-, hfin⟩
  · exact (singleton_nonempty _).ne_empty h
  · have : Set.Infinite (range fun r : ℝ ↦ (⟨some r⟩ : SpecRealSpace)) :=
      infinite_range_of_injective fun a b hab ↦ by simpa using hab
    exact this (hfin.subset (by rintro _ ⟨r, rfl⟩; simp [SpecRealSpace.ext_iff]))

end TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

end

end _Consolidated_001

-- Source: Sweep29CComb.lean
section _Consolidated_002

/-!
# Dimension and dispersion facts for the rigid compact comb attachment

The rigid compact comb attachment is the rigid dendrite attachment over `K = C × [0, 1]`, where
`C` is the comb space. We show:

* `C × [0, 1]` is finite-dimensional: `C` is a closed subset of the plane, which has finite
  covering dimension, and the product of two compact finite-dimensional spaces is
  finite-dimensional. Hence the attachment is finite-dimensional, and therefore
  countable-dimensional and weakly infinite-dimensional.
* `C × [0, 1]` has no countable dispersion set: the base segment of the comb times `[0, 1]` is a
  square, which contains a continuous injective image of the plane, and the plane has no
  countable dispersion set. Hence the attachment has none either.

A continuous injection carries countable dispersion sets backwards
(`hasCountableDispersionSet_of_injective`). Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CComb

open TopologyByExample Set Topology TopologicalSpace
open scoped unitInterval

/-- If `Y` admits a continuous injection into a space with a countable dispersion set, then `Y`
has a countable dispersion set (pull the set back). -/
theorem hasCountableDispersionSet_of_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : Y → X} (hf : Continuous f) (hinj : Function.Injective f)
    [h : HasCountableDispersionSet X] : HasCountableDispersionSet Y := by
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hDc.preimage hinj, fun s hs hsc a ha b hb ↦ ?_⟩
  have himg : f '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hinj (hDtd _ himg (hsc.image _ hf.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A continuous injection of the real line into the unit interval, `x ↦ (arctan x + π/2) / π`. -/
noncomputable def squash (x : ℝ) : I :=
  ⟨(Real.arctan x + Real.pi / 2) / Real.pi, by
    have h1 := Real.neg_pi_div_two_lt_arctan x
    have h2 := Real.arctan_lt_pi_div_two x
    have hp := Real.pi_pos
    constructor
    · apply div_nonneg <;> linarith
    · rw [div_le_one hp]; linarith⟩

/-- `squash` is continuous. -/
theorem continuous_squash : Continuous squash :=
  Continuous.subtype_mk (by fun_prop) _

/-- `squash` is injective. -/
theorem squash_injective : Function.Injective squash := by
  intro x y h
  have h' := congrArg Subtype.val h
  simp only [squash] at h'
  have hp := Real.pi_pos
  rw [div_left_inj₀ hp.ne'] at h'
  exact Real.arctan_injective (by linarith)

/-- The comb space is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace : FiniteDimensionalSpace CombSpace := by
  have := PolishSpaces.plane_finiteDimensional
  exact PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
    (f := (Subtype.val : CombSpace → ℝ × ℝ)) CombSpace.isClosed_comb.isClosedEmbedding_subtypeVal

/-- The product of the comb space with the unit interval is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace_prod : FiniteDimensionalSpace (CombSpace × I) := by
  obtain ⟨n, hn⟩ := finiteDimensionalSpace_combSpace.out
  exact ⟨_, CWComplexes.coveringDimLe_prod_compact hn PolishSpaces.unitInterval_dimAtMostOne.out⟩

/-- The rigid compact comb attachment is finite-dimensional. -/
theorem finiteDimensionalSpace :
    FiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace_combSpace_prod
  exact RigidAttachment.finiteDimensionalSpace

/-- The rigid compact comb attachment is countable-dimensional. -/
theorem countableDimensionalSpace :
    CountableDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- The rigid compact comb attachment is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensionalSpace :
    WeaklyInfiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := countableDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  let _ := metrizableSpaceMetric Spaces.RigidCompactCombAttachment.Space
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The product of the comb space with the unit interval has no countable dispersion set: it
contains a continuous injective image of the plane (inside the base segment times `[0, 1]`). -/
theorem not_hasCountableDispersionSet_combSpace_prod :
    ¬HasCountableDispersionSet (CombSpace × I) := by
  intro h
  let g : ℝ × ℝ → CombSpace × I := fun p ↦
    (⟨((squash p.1 : ℝ), 0), Or.inl ⟨(squash p.1).property, rfl⟩⟩, squash p.2)
  have hg : Continuous g := by
    refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_squash.comp continuous_snd)
    exact (continuous_subtypeVal.comp (continuous_squash.comp continuous_fst)).prodMk
      continuous_const
  have hinj : Function.Injective g := by
    intro p q hpq
    have h1 := congrArg (fun z ↦ (z.1 : ℝ × ℝ).1) hpq
    have h2 := congrArg Prod.snd hpq
    exact Prod.ext (squash_injective (Subtype.ext h1)) (squash_injective h2)
  exact PolishSpaces.plane_not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_injective hg hinj)

/-- The rigid compact comb attachment has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Spaces.RigidCompactCombAttachment.Space :=
  RigidAttachment.not_hasCountableDispersionSet not_hasCountableDispersionSet_combSpace_prod

end TopologyByExample.OpenProblems.Solutions.Sweep29CComb

end

end _Consolidated_002

-- Source: Sweep29CDispersion.lean
section _Consolidated_003

/-!
# Countable dispersion sets from real functions with countable fibres

If `X` is completely regular Hausdorff and `f : X → ℝ` is continuous with countable fibres, the
preimage `D` of the rationals is countable, and its complement is totally disconnected: `f` maps a
connected subset of the complement onto a connected set of irrationals, which is a point, so the
subset lies in one countable fibre, and countable connected subsets of a completely regular
Hausdorff space are points.

We apply this to the figure-eight and the tadpole (with the tent function `min t (1 - t)` along
each loop) and to the countable metric hedgehog (with the norm). Short arguments; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

open TopologyByExample Set Topology
open scoped unitInterval

/-- A continuous real function that takes no rational value on a preconnected set is constant on
it. -/
theorem eq_of_isPreconnected_image {X : Type*} [TopologicalSpace X] {f : X → ℝ}
    (hf : Continuous f) {s : Set X} (hs : IsPreconnected s)
    (hQ : ∀ z ∈ s, f z ∉ range ((↑) : ℚ → ℝ)) {a b : X} (ha : a ∈ s) (hb : b ∈ s) :
    f a = f b := by
  have hc : IsPreconnected (f '' s) := hs.image _ hf.continuousOn
  have key : ∀ u ∈ s, ∀ v ∈ s, ¬ f u < f v := by
    intro u hu v hv huv
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn huv
    obtain ⟨z, hz, hzq⟩ := hc.ordConnected.out ⟨u, hu, rfl⟩ ⟨v, hv, rfl⟩ ⟨hq1.le, hq2.le⟩
    exact hQ z hz ⟨q, hzq.symm⟩
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- A completely regular Hausdorff space with a continuous real function all of whose fibres are
countable has a countable dispersion set: the preimage of the rationals. -/
theorem hasCountableDispersionSet_of_countable_fibers {X : Type*} [TopologicalSpace X]
    [T35Space X] {f : X → ℝ} (hf : Continuous f) (hfib : ∀ r, (f ⁻¹' {r}).Countable) :
    HasCountableDispersionSet X := by
  refine ⟨f ⁻¹' range ((↑) : ℚ → ℝ), ?_, ?_⟩
  · refine (countable_iUnion fun q : ℚ ↦ hfib q).mono ?_
    rintro x ⟨q, hq⟩
    exact mem_iUnion.2 ⟨q, hq.symm⟩
  · intro s hs hsc a ha b hb
    have hsub : s ⊆ f ⁻¹' {f a} := fun z hz ↦
      eq_of_isPreconnected_image hf hsc (fun w hw ↦ hs hw) hz ha
    exact ((hfib (f a)).mono hsub).isTotallyDisconnected s subset_rfl hsc ha hb

/-- The tent function `t ↦ min t (1 - t)`. -/
noncomputable def tent (t : ℝ) : ℝ := min t (1 - t)

/-- The tent function takes each value at most twice. -/
theorem tent_fiber (s : ℝ) : tent ⁻¹' {s} ⊆ {s, 1 - s} := by
  intro t ht
  simp only [mem_preimage, mem_singleton_iff, tent] at ht
  rcases min_choice t (1 - t) with h | h
  · left; rw [← ht, h]
  · right; rw [← ht, h]; simp

/-- The height function on a bouquet of circles: the tent function along each petal. -/
noncomputable def bouquetHeight {ι : Type*} : Bouquet ι → ℝ
  | .center => 0
  | .pt _ r => tent r

/-- The bouquet height function is continuous. -/
theorem continuous_bouquetHeight {ι : Type*} : Continuous (bouquetHeight (ι := ι)) := by
  rw [Bouquet.continuous_iff]
  intro i
  have : bouquetHeight ∘ Bouquet.petal i = fun t : I ↦ tent t := by
    funext t
    by_cases h : 0 < t.val ∧ t.val < 1
    · simp [Function.comp, Bouquet.petal_of_mem_Ioo i h.1 h.2, bouquetHeight]
    · rw [Function.comp_apply, Bouquet.petal_of_not_mem_Ioo i h]
      simp only [bouquetHeight, tent]
      rcases not_and_or.1 h with h0 | h1
      · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
        simp [this]
      · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
        simp [this]
  rw [this]
  unfold tent; fun_prop

/-- Over countably many petals, the bouquet height function has countable fibres. -/
theorem bouquetHeight_fiber {ι : Type*} [Countable ι] (s : ℝ) :
    (bouquetHeight (ι := ι) ⁻¹' {s}).Countable := by
  refine (((countable_iUnion fun i : ι ↦
    (((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      (Bouquet.pt i)))).insert Bouquet.center).mono ?_
  intro x hx
  cases x with
  | center => exact mem_insert _ _
  | pt i r =>
    exact Or.inr (mem_iUnion.2 ⟨i, r, tent_fiber s hx, rfl⟩)

/-- The height function on the tadpole: the tent function along the loop and the parameter
along the stem. -/
noncomputable def tadpoleHeight : Tadpole → ℝ
  | .branch => 0
  | .loopPt r => tent r
  | .stemPt r => r

/-- The tadpole height function is continuous. -/
theorem continuous_tadpoleHeight : Continuous tadpoleHeight := by
  rw [Tadpole.continuous_iff]
  constructor
  · have : tadpoleHeight ∘ Tadpole.loop = fun t : I ↦ tent t := by
      funext t
      by_cases h : 0 < t.val ∧ t.val < 1
      · simp [Function.comp, Tadpole.loop_of_mem_Ioo h.1 h.2, tadpoleHeight]
      · rw [Function.comp_apply, Tadpole.loop_of_not_mem_Ioo h]
        simp only [tadpoleHeight, tent]
        rcases not_and_or.1 h with h0 | h1
        · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
          simp [this]
        · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
          simp [this]
    rw [this]
    unfold tent; fun_prop
  · have : tadpoleHeight ∘ Tadpole.stem = fun t : I ↦ (t : ℝ) := by
      funext t
      by_cases h : 0 < t.val
      · simp [Function.comp, Tadpole.stem_of_pos h, tadpoleHeight]
      · have : t.val = 0 := le_antisymm (not_lt.1 h) t.property.1
        have ht : t = 0 := Subtype.ext this
        subst ht
        simp [Tadpole.stem_zero, tadpoleHeight]
    rw [this]
    fun_prop

/-- The tadpole height function has countable (indeed finite) fibres. -/
theorem tadpoleHeight_fiber (s : ℝ) : (tadpoleHeight ⁻¹' {s}).Countable := by
  refine (((((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.loopPt).union
    (((toFinite ({s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.stemPt)).insert Tadpole.branch).mono ?_
  intro x hx
  cases x with
  | branch => exact mem_insert _ _
  | loopPt r => exact Or.inr (Or.inl ⟨r, tent_fiber s hx, rfl⟩)
  | stemPt r => exact Or.inr (Or.inr ⟨r, hx, rfl⟩)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- On the countable metric hedgehog the norm takes each value at most once on each spine, so
its fibres are countable. -/
theorem hedgehog_fiber (s : ℝ) :
    ((fun x : Hedgehog ↦ ‖(x : E)‖) ⁻¹' {s}).Countable := by
  refine (countable_iUnion fun i : ℕ ↦ Set.Subsingleton.countable
    (s := {x : Hedgehog | (x : E) = lp.single 1 i s})
    (fun x hx y hy ↦ Subtype.ext (hx.trans hy.symm))).mono ?_
  intro x hx
  simp only [mem_preimage, mem_singleton_iff] at hx
  have key : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
    by_cases h : ∀ i, (x : E) i = 0
    · refine ⟨0, ?_⟩
      ext j
      rw [h 0, lp.single_zero]
      exact h j
    · push Not at h
      obtain ⟨i, hi⟩ := h
      refine ⟨i, ?_⟩
      ext j
      by_cases hji : j = i
      · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
      · exact ((x.property.2 j i hji).resolve_right hi).trans
          (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm
  obtain ⟨i, hi⟩ := key
  have hn : ‖(x : E)‖ = (x : E) i := by
    conv_lhs => rw [hi]
    rw [lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs,
      abs_of_nonneg (x.property.1 i).1]
  refine mem_iUnion.2 ⟨i, ?_⟩
  change (x : E) = lp.single 1 i s
  rw [← hx, hn]; exact hi

end TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

end

end _Consolidated_003

-- Source: Sweep29CZeroDim.lean
section _Consolidated_004

/-!
# Covering dimension at most one by splitting into two zero-dimensional pieces

A separable metric space that is the union of two zero-dimensional subspaces has covering
dimension at most `1` (the library's `PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional`). We
give a slab criterion for zero-dimensionality of a subspace and apply it to:

* the oscillatory graph, split into the countable set of points over the rationals and the points
  over the irrationals, at which the oscillating function is continuous;
* the countable metric hedgehog, split into the countable set of points with rational coordinates
  and the points with an irrational coordinate.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

open TopologyByExample Set Topology TopologicalSpace Metric

/-- A subspace `S` is zero-dimensional if every neighbourhood of each of its points contains a
slab `{z ∈ S | p ≤ g z ≤ q}` of a continuous real function `g` with `p < g x < q`, where `g`
takes neither value `p` nor `q` on `S` (so the slab is clopen in `S`). -/
theorem zeroDimensionalSpace_of_separating {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ g : X → ℝ, Continuous g ∧ ∃ p q : ℝ, p < g x ∧ g x < q ∧
      (∀ z ∈ S, g z ≠ p ∧ g z ≠ q) ∧ ∀ z ∈ S, p ≤ g z → g z ≤ q → z ∈ U) :
    ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x V hxV hV ↦ ?_
  obtain ⟨U, hU, hUV⟩ := isOpen_induced_iff.1 hV
  have hxU : (x : X) ∈ U := by rw [← hUV] at hxV; exact hxV
  obtain ⟨g, hg, p, q, hp, hq, hne, hsub⟩ := h x x.property U (hU.mem_nhds hxU)
  have hgc : Continuous fun z : S ↦ g z := hg.comp continuous_subtypeVal
  refine ⟨{z : S | g z ∈ Ioo p q}, ⟨?_, isOpen_Ioo.preimage hgc⟩, ⟨hp, hq⟩, ?_⟩
  · have : {z : S | g z ∈ Ioo p q} = {z : S | g z ∈ Icc p q} := by
      ext z
      have := hne z z.property
      simp only [mem_ofPred_eq, mem_Ioo, mem_Icc]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h1.le, h2.le⟩
      · rintro ⟨h1, h2⟩; exact ⟨lt_of_le_of_ne h1 (Ne.symm this.1), lt_of_le_of_ne h2 this.2⟩
    rw [this]
    exact isClosed_Icc.preimage hgc
  · rintro z ⟨h1, h2⟩
    rw [← hUV]
    exact hsub z z.property h1.le h2.le

/-- A countable subspace of a completely regular space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] {S : Set X} (hS : S.Countable) : ZeroDimensionalSpace S := by
  have := hS.to_subtype
  refine CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum ?_
  exact (Cardinal.mk_le_aleph0).trans_lt Cardinal.aleph0_lt_continuum

open OscillatoryGraph in
/-- The oscillatory graph has covering dimension at most `1`: it is the union of the countable
set of points over the rationals and the points over the irrationals, where the oscillating
function is continuous, so that the latter set is zero-dimensional. -/
theorem oscillatoryGraph_dimAtMostOne : DimAtMostOneSpace OscillatoryGraph.Space := by
  let T : Set ℝ := range rational ∪ range ((↑) : ℚ → ℝ)
  have hT : T.Countable := (countable_range _).union (countable_range _)
  let S₁ : Set Space := projection ⁻¹' T
  have hS₁ : S₁.Countable := hT.preimage projection_injective
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Space) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    have hxT : projection x ∉ T := hx
    have hxr : ∀ n, projection x ≠ rational n := fun n h ↦ hxT (Or.inl ⟨n, h.symm⟩)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    obtain ⟨δ, hδ, hδε⟩ := Metric.continuousAt_iff.1 (continuousAt_oscillation hxr) ε hε
    set η := min δ ε
    have hη : 0 < η := lt_min hδ hε
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show projection x - η / 2 < projection x by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show projection x < projection x + η / 2 by linarith)
    refine ⟨projection, continuous_projection, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · have hzT : projection z ∉ T := hz
      exact ⟨fun h ↦ hzT (Or.inr ⟨p, h.symm⟩), fun h ↦ hzT (Or.inr ⟨q, h.symm⟩)⟩
    · apply hball
      have hd : |projection z - projection x| < η := by
        rw [abs_lt]; constructor <;> linarith
      have hzx : (z : ℝ × ℝ) = (projection z, oscillation (projection z)) :=
        congrArg Subtype.val (point_projection z).symm
      have hxx : (x : ℝ × ℝ) = (projection x, oscillation (projection x)) :=
        congrArg Subtype.val (point_projection x).symm
      rw [mem_ball, Subtype.dist_eq, hzx, hxx, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq]
      refine ⟨hd.trans_le (min_le_right _ _), ?_⟩
      have := hδε (show dist (projection z) (projection x) < δ by
        rw [Real.dist_eq]; exact hd.trans_le (min_le_left _ _))
      rwa [Real.dist_eq] at this
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- Every point of the hedgehog is a multiple of a single basis vector. -/
theorem hedgehog_eq_single (x : Hedgehog) : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
  by_cases h : ∀ i, (x : E) i = 0
  · refine ⟨0, ?_⟩
    ext j
    rw [h 0, lp.single_zero]
    exact h j
  · push Not at h
    obtain ⟨i, hi⟩ := h
    refine ⟨i, ?_⟩
    ext j
    by_cases hji : j = i
    · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
    · exact ((x.property.2 j i hji).resolve_right hi).trans
        (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- A point of the hedgehog with nonzero `i`-th coordinate lies on the `i`-th spine. -/
theorem hedgehog_eq_single_of_ne {x : Hedgehog} {i : ℕ} (hi : (x : E) i ≠ 0) :
    (x : E) = lp.single 1 i ((x : E) i) := by
  ext j
  by_cases hji : j = i
  · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
  · exact ((x.property.2 j i hji).resolve_right hi).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- The countable metric hedgehog has covering dimension at most `1`: it is the union of the
countable set of points with rational coordinates and the set of points with an irrational
coordinate, which is zero-dimensional (slabs of the nonzero coordinate with rational ends are
clopen in it). -/
theorem hedgehog_dimAtMostOne : DimAtMostOneSpace Hedgehog := by
  have : SecondCountableTopology Hedgehog := by
    have := separable; exact UniformSpace.secondCountable_of_separable Hedgehog
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let S₁ : Set Hedgehog := {x | ∀ i, (x : E) i ∈ Q}
  have hS₁ : S₁.Countable := by
    refine ((countable_range fun p : ℕ × ℚ ↦ (lp.single 1 p.1 (p.2 : ℝ) : E)).preimage
      Subtype.val_injective).mono ?_
    intro x hx
    obtain ⟨i, hi⟩ := hedgehog_eq_single x
    obtain ⟨q, hq⟩ := hx i
    exact ⟨(i, q), by rw [hi, ← hq]⟩
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Hedgehog) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
    obtain ⟨i, hi⟩ := hx
    have hxi0 : (x : E) i ≠ 0 := fun h ↦ hi ⟨0, by simp [h]⟩
    have hxpos : 0 < (x : E) i := lt_of_le_of_ne (x.property.1 i).1 (Ne.symm hxi0)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    set η := min ε ((x : E) i)
    have hη : 0 < η := lt_min hε hxpos
    obtain ⟨p, hp1, hp2⟩ :=
      exists_rat_btwn (show (x : E) i - η / 2 < (x : E) i by linarith)
    obtain ⟨q, hq1, hq2⟩ :=
      exists_rat_btwn (show (x : E) i < (x : E) i + η / 2 by linarith)
    have hp0 : (0 : ℝ) < p := by
      have : η ≤ (x : E) i := min_le_right _ _
      linarith
    have hgc : Continuous fun z : Hedgehog ↦ (z : E) i :=
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
    refine ⟨fun z ↦ (z : E) i, hgc, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hz
      obtain ⟨j, hj⟩ := hz
      by_cases hji : j = i
      · subst hji
        exact ⟨fun h ↦ hj ⟨p, h.symm⟩, fun h ↦ hj ⟨q, h.symm⟩⟩
      · have hzj : (z : E) j ≠ 0 := fun h ↦ hj ⟨0, by simp [h]⟩
        have hzi : (z : E) i = 0 := (z.property.2 i j (Ne.symm hji)).resolve_right hzj
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · have : (z : E) i = p := h
          linarith
        · have : (z : E) i = q := h
          linarith
    · apply hball
      have h1' : (p : ℝ) ≤ (z : E) i := h1
      have h2' : (z : E) i ≤ q := h2
      have hzi : (z : E) i ≠ 0 := by intro h; linarith
      rw [mem_ball, Subtype.dist_eq, dist_eq_norm, hedgehog_eq_single_of_ne hzi,
        hedgehog_eq_single_of_ne hxi0, ← lp.single_sub,
        lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs, abs_lt]
      have : η ≤ ε := min_le_left _ _
      constructor <;> linarith
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

end TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

end

end _Consolidated_004

-- Source: Sweep29GFigureEightRP3.lean
section _Consolidated_005

/-!
# The product of the figure eight and real projective three-space

The product `FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex. Its
fundamental group is the product of a free group of rank two with a group of order two, so it is
neither abelian, finite nor torsion-free; it has a nontrivial third homotopy group, so it is not
aspherical; it has dimension three; a fixed-point-free homeomorphism of the second factor gives
one of the product; and since the figure eight is not an H-space, neither is the product, so the
product admits no topological group structure. Every fact is assembled from the library's
product lemmas.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample TopologyByExample.CWManifolds

/-- The witness space `FigureEight × RealProjectiveThreeSpace`. -/
abbrev W : Type := FigureEight × RealProjectiveThreeSpace

private instance : Nonempty RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_nontrivial.to_nonempty

/-- The product is compact. -/
theorem compactSpace : CompactSpace W := by
  have := FigureEight.compactSpace
  infer_instance

/-- The product is connected. -/
theorem preconnectedSpace : PreconnectedSpace W := by
  have := realProjectiveThreeSpace_preconnectedSpace
  infer_instance

/-- The product is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace W := by
  have := FigureEight.cwComplexSpace
  have := realProjectiveThreeSpace_cwComplexSpace
  have := FigureEight.locallyCompactSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- The product does not have dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace W :=
  PolishSpaces.prod_not_dimAtMostOne_of_right realProjectiveThreeSpace_not_dimAtMostOne

/-- The product does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure W := fun h ↦
  FigureEight.not_admitsHSpaceStructure (CWComplexes.prod_admitsHSpaceStructure_iff.1 h).1

/-- The product does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure W := fun _ ↦
  not_admitsHSpaceStructure (CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure)

/-- The product does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace W := fun h ↦
  FigureEight.not_abelianFundamentalGroupSpace (CWComplexes.prod_abelianFundamentalGroup_iff.1 h).1

/-- The product does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace W := fun h ↦
  FigureEight.not_finiteFundamentalGroupSpace (CWComplexes.prod_finiteFundamentalGroup_iff.1 h).1

/-- The product does not have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace : ¬TorsionFreeFundamentalGroupSpace W := fun h ↦
  realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (CWComplexes.prod_torsionFreeFundamentalGroup_iff.1 h).2

/-- The product is not aspherical. -/
theorem not_asphericalSpace : ¬AsphericalSpace W := fun h ↦
  realProjectiveThreeSpace_not_aspherical (CWComplexes.prod_aspherical_iff.1 h).2

/-- The product does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty W := fun _ ↦
  realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
    (HomeoGroups.prod_hfpp_reflects (X := FigureEight) (Y := RealProjectiveThreeSpace)).2

end TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

end

end _Consolidated_005
