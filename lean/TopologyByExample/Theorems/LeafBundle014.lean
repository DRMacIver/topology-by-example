/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Exponential
public import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.BranchingChains
import all TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CodedCylinderSpace
import all TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
public import TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.FiniteSupportScott
import all TopologyByExample.Spaces.FiniteSupportScott
public import TopologyByExample.Spaces.HewittStarDoubledCircle
import all TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin023
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin029
public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.SparseTwin056
import all TopologyByExample.Spaces.SparseTwin056
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UltrafilterCofinite
import all TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedSeparators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.LeafBundle014`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AbelianCog
section _Consolidated_001

/-!
# Specialisation in abelian groups of homeomorphisms

With open orbits and commuting homeomorphisms, a specialisation within
an orbit lifts to a specialisation in the compact-open topology. Continuity
of inversion then forces the original specialisation to be symmetric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem pointwise_specializes {f g : X ≃ₜ X} :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    f ⤳ g ↔ ∀ x, f x ⤳ g x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  change f ⤳ g ↔ ∀ x, f x ⤳ g x
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
  rfl

private theorem restrict_to_orbit [OpenOrbitsSpace X] (x : X) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, f x = g x ∧ ∀ y, f y = y ∨ ∃ h : X ≃ₜ X, h x = y ∧ f y = g y := by
  classical
  let S := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen S := OpenOrbitsSpace.out x
  have inv (e : X ≃ₜ X) {y} (hy : y ∈ S) : e y ∈ S := by
    obtain ⟨h, rfl⟩ := hy
    exact ⟨h.trans e, rfl⟩
  have hc : IsOpen Sᶜ := by
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
    rintro _ ⟨h, rfl⟩ hz
    exact hy (by simpa using inv h.symm hz)
  let p (e : X ≃ₜ X) (y : X) := if y ∈ S then e y else y
  have cont (e : X ≃ₜ X) : Continuous (p e) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ S
    · apply (e.continuous.continuousAt (x := y)).congr
      filter_upwards [ho.mem_nhds hy] with z hz using (ite_eq_left hz).symm
    apply continuousAt_id.congr
    filter_upwards [hc.mem_nhds hy] with z hz using (ite_eq_right hz).symm
  have left (e : X ≃ₜ X) : Function.LeftInverse (p e.symm) (p e) := by
    intro y
    by_cases hy : y ∈ S
    · simp [p, hy, inv e hy]
    simp [p, hy]
  refine ⟨⟨⟨p g, p g.symm, left g, left g.symm⟩, cont _, cont _⟩,
    ite_eq_left (show x ∈ S from ⟨Homeomorph.refl X, rfl⟩), fun y ↦ ?_⟩
  by_cases hy : y ∈ S
  · obtain ⟨h, hh⟩ := hy
    exact .inr ⟨h, hh, ite_eq_left ⟨h, hh⟩⟩
  exact .inl (ite_eq_right hy)

/-- Open orbits, abelianness and continuous compact-open group operations
force symmetric specialisation. -/
theorem r0Space_of_openOrbits_abelian_compactOpenHomeoGroup [OpenOrbitsSpace X]
    [AbelianHomeomorphismGroup X] [CompactOpenHomeoGroup X] : R0Space X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨g, hg⟩ := h.mem_open (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨f, hf, hs⟩ := restrict_to_orbit y g
  have hspec : f ⤳ Homeomorph.refl X := by
    apply pointwise_specializes.mpr
    intro z
    rcases hs z with hz | ⟨k, rfl, hk⟩
    · rw [hz]
      exact specializes_rfl
    have he : g (k y) = k (g y) :=
      congrArg (fun e : X ≃ₜ X ↦ e y) (AbelianHomeomorphismGroup.out k g)
    rw [hk, he, hg]
    exact h.map k.continuous
  have back : f.symm x ⤳ x :=
    pointwise_specializes.mp (hspec.map CompactOpenHomeoGroup.continuous_symm) x
  have he : f.symm x = y := f.symm_apply_eq.mpr (hf.trans hg).symm
  rwa [he] at back

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.EmbeddedDoubleLimits
section _Consolidated_002

/-!
# Embedded double limits and compact sets that are not closed

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace EmbeddedDoubleLimits

private theorem transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hi : Function.Injective f) (hc : Continuous f)
    (h : ¬ UniqueSequentialLimitsSpace X) : ¬ UniqueSequentialLimitsSpace Y := by
  intro hs
  exact h ⟨fun ha hb ↦ hi (hs.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

open CorkscrewDispersionTree in
/-- Two limits in the starting space remain limits in the corkscrew tree. -/
theorem corkscrew : ¬ UniqueSequentialLimitsSpace S1ClusterCT1NonT2NonCM := by
  apply transfer base_injective continuous_base
  apply transfer Sum.inl_injective continuous_inl
  intro h
  have he := h.eq_of_tendsto (TwoLimitSequence.tendsto_nat false)
    (TwoLimitSequence.tendsto_nat true)
  cases he

open HewittBaseCondensation

open TelophaseBase in
/-- A sequence decreasing to zero tends to both origins in the base. -/
theorem telophase : ¬ UniqueSequentialLimitsSpace HewittTelophase := by
  have he := isClosedEmbedding_base (attach := HewittTelophase.starAttach)
  apply transfer he.injective he.continuous
  let u (n : ℕ) : Ioc (0 : ℝ) 1 :=
    ⟨1 / ((n : ℝ) + 1), by positivity, div_le_self zero_le_one (by simp)⟩
  have ht (b : Bool) : Tendsto (fun n ↦ pos (u n)) atTop (𝓝 (origin b)) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.1 b hu
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)] with n hn
    exact hh _ hn (by simp)
  intro h
  cases h.eq_of_tendsto (ht false) (ht true)

open CircleDoubledSequence in
/-- The two copies of the first doubled point both receive a punctured sequence. -/
theorem circleBase : ¬ UniqueSequentialLimitsSpace CircleDoubledSequence := by
  obtain ⟨s,hs⟩ := Filter.exists_seq_tendsto (𝓝[>] (seqAngle 0))
  obtain ⟨hts,hns⟩ := tendsto_nhdsWithin_iff.mp hs
  let u := Circle.exp ∘ s
  have ht : Tendsto u atTop (𝓝 (seqPt 0)) := (Circle.exp.continuous.tendsto _).comp hts
  have hn : ∀ᶠ n in atTop, u n ≠ seqPt 0 := by
    have hl : seqAngle 0 < 1 := by linarith [seqAngle_le_quarter 0]
    filter_upwards [hns,hts.eventually (gt_mem_nhds hl)] with n hn hm h
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : s n ∈ Icc (0 : ℝ) 1 := ⟨(seqAngle_pos 0).le.trans (le_of_lt hn),hm.le⟩
    exact (ne_of_gt hn) (Circle.exp_injOn_Icc hlt hmem (seqAngle_mem_Icc 0) h)
  have htwin : Tendsto (pt ∘ u) atTop (𝓝 (twin 0)) := by
    refine tendsto_nhds.mpr fun U ho ha ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.2 0 ha
    filter_upwards [Metric.tendsto_nhds.mp ht ε hε,hn] with n hd hne
    exact hh _ hd (fun h ↦ hne (pt.inj h))
  intro h
  cases h.eq_of_tendsto ((continuous_pt.tendsto _).comp ht) htwin

/-- The two limits in the doubled circle remain distinct in the condensation. -/
theorem circle : ¬ UniqueSequentialLimitsSpace HewittStarDoubledCircle := by
  have he := isClosedEmbedding_base (attach := HewittStarDoubledCircle.starAttach)
  apply transfer he.injective he.continuous
  exact circleBase

open Spaces.WilanskyUltrafilterSpace in
/-- The sequence together with its cofinite limit omits all ultrafilter points. -/
theorem wilansky : ¬ KCSpace Space := by
  intro h
  have ht : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [← Nat.cofinite_eq_atTop]
    exact tendsto_nhds.mpr fun U ho hu ↦ ho none hu
  have hf := finite_trace (h.isClosed_of_isCompact _ ht.isCompact_insert_range)
    ht.isCompact_insert_range
  exact Set.infinite_univ (α := ℕ) (hf.subset fun n _ ↦ Or.inr (mem_range_self n))

open RealsCocountablePoint in
/-- The image of the unit interval is not closed at the extra point. -/
theorem reals : ¬ KCSpace RealsCocountablePoint := by
  intro h
  have hc := h.isClosed_of_isCompact _
    ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).image continuous_ofReal)
  have hd := dense_of_mem_nhds_infty (hc.isOpen_compl.mem_nhds (infty_notMem_image _))
  obtain ⟨_,⟨x,hx,rfl⟩,hy⟩ := hd.inter_open_nonempty _
    (isOpenEmbedding_ofReal.isOpenMap _ isOpen_Ioo)
    ((Set.nonempty_Ioo.mpr (zero_lt_one : (0 : ℝ) < 1)).image ofReal)
  exact hy ⟨x,Ioo_subset_Icc_self hx,rfl⟩

end EmbeddedDoubleLimits

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.EndomorphismCuts
section _Consolidated_003

/-!
# Real cuts on the rational right order interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open WithUpper

private abbrev Q := Icc (0 : ℚ) 1
private abbrev X := WithUpper Q

private local instance : Bot X := ⟨toUpper (⊥ : Q)⟩
private local instance : Top X := ⟨toUpper (⊤ : Q)⟩
private local instance : OrderBot X where bot_le x := (ofUpper x).property.1
private local instance : OrderTop X where le_top x := (ofUpper x).property.2

private theorem between {s t : ℝ} (hs : 0 ≤ s) (ht : t ≤ 1) (h : s < t) :
    ∃ x : X, s < ((ofUpper x).val : ℝ) ∧ ((ofUpper x).val : ℝ) < t := by
  obtain ⟨q, hl, hr⟩ := exists_rat_btwn h
  have h0 : (0 : ℝ) ≤ q := hs.trans hl.le
  have h1 : (q : ℝ) ≤ 1 := hr.le.trans ht
  exact ⟨toUpper (⟨q, by exact_mod_cast h0, by exact_mod_cast h1⟩ : Q), hl, hr⟩

private def cut (t : Ioo (0 : ℝ) 1) : C(X, X) where
  toFun x := if t.val < ((ofUpper x).val : ℝ) then ⊤ else ⊥
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    change (if t.val < ((ofUpper x).val : ℝ) then (⊤ : X) else ⊥) ∈ U at hx
    split at hx
    next h =>
      have h1 : ((ofUpper x).val : ℝ) ≤ 1 := by exact_mod_cast (ofUpper x).property.2
      obtain ⟨y, hy, hyx⟩ := between t.property.1.le h1 h
      have hyx' : y < x := by
        change (ofUpper y).val < (ofUpper x).val
        exact_mod_cast hyx
      refine mem_of_superset (isOpen_Ioi.mem_nhds hyx') ?_
      intro z hz
      change (ofUpper y).val < (ofUpper z).val at hz
      rw [mem_preimage, ite_eq_left (hy.trans (by exact_mod_cast hz))]
      exact hx
    exact Eventually.of_forall fun z ↦ IsUpper.isUpperSet_of_isOpen hu bot_le hx


theorem right_interval : ¬CountableEndomorphisms (WithUpper (Icc (0 : ℚ) 1)) := by
  intro h
  have := h.out
  have aux {s t : Ioo (0 : ℝ) 1} (hst : s < t) : cut s ≠ cut t := by
    obtain ⟨x, hl, hr⟩ := between s.property.1.le t.property.2.le hst
    intro he
    have hh := DFunLike.congr_fun he x
    have hne : (⊤ : X) ≠ ⊥ := fun e ↦ one_ne_zero (α := ℚ)
      (congrArg (fun a : X ↦ (ofUpper a).val) e)
    exact hne (by simpa only [cut, ContinuousMap.coe_mk, ite_eq_left hl,
      ite_eq_right hr.not_gt] using hh)
  have hinj : Function.Injective cut := by
    intro s t h
    exact le_antisymm (le_of_not_gt (fun h' ↦ aux h' h.symm)) (le_of_not_gt (fun h' ↦ aux h' h))
  have := hinj.countable
  have hle : Cardinal.mk (Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

end TopologyByExample.MoreEndomorphisms

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.FixedFree
section _Consolidated_004

/-!
# Explicit fixed-point-free maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Translation preserves compact complements. -/
theorem CompactComplement.not_fixedPointProperty : ¬FixedPointProperty CompactComplement := by
  intro h
  let f := fun x : CompactComplement ↦ ofReal (toReal x + 1)
  have hf : Continuous f := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with he | hc
    · simp [he]
    refine isOpen_iff.mpr (.inr ?_)
    convert hc.image (continuous_id.sub (continuous_const (y := (1 : ℝ)))) using 1
    ext r
    change r + 1 ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - 1 = r
    exact ⟨fun hr ↦ ⟨r + 1, hr, by ring⟩,
      fun ⟨s, hs, he⟩ ↦ (show r + 1 = s by linarith) ▸ hs⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (toReal x)).ne' (congrArg toReal hx)

/-- Doubling preserves divisibility. -/
theorem DivisorTopology.not_fixedPointProperty : ¬FixedPointProperty DivisorTopology := by
  intro h
  let f (x : DivisorTopology) : DivisorTopology := ⟨2 * x.val, by have := x.two_le; omega⟩
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun a b hab hb ↦
      isOpen_iff.mp hu (f a) (f b) (Nat.mul_dvd_mul_left 2 hab) hb
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.two_le
  omega

/-- Translation by two preserves the fence order. -/
theorem KhalimskyLine.not_fixedPointProperty : ¬FixedPointProperty KhalimskyLine := by
  intro h
  let f (x : KhalimskyLine) : KhalimskyLine := ⟨x.toInt + 2⟩
  have hm : Monotone f := by
    intro x y hxy
    simp only [le_def, f] at *
    omega
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy hx ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : x.toInt + 2 = x.toInt := congrArg toInt hx
  omega

/-- Interchange the points within each level. -/
theorem Pseudocircle.not_fixedPointProperty : ¬FixedPointProperty Pseudocircle := by
  intro h
  let f : Pseudocircle → Pseudocircle
    | a₀ => a₁
    | a₁ => a₀
    | b₀ => b₁
    | b₁ => b₀
  have hm : Monotone f := by
    intro x y
    cases x <;> cases y <;> decide
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun _ _ hxy hx ↦ isOpen_iff.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  cases x <;> contradiction

/-- Doubling is continuous for all the arithmetic progression topologies. -/
theorem ArithProgSpace.not_fixedPointProperty {M : ModulusSet} :
    ¬FixedPointProperty (ArithProgSpace M) := by
  intro h
  let f (x : ArithProgSpace M) : ArithProgSpace M := mk (2 * x.val) (by have := x.val_pos; omega)
  have hf : Continuous f := by
    constructor
    intro U hu
    refine isOpen_iff.mpr fun x hx ↦ ?_
    obtain ⟨a, ha, hc, hs⟩ := isOpen_iff.mp hu (f x) hx
    change Nat.Coprime a (2 * x.val) at hc
    exact ⟨a, ha, (Nat.coprime_mul_iff_right.mp hc).2,
      fun y hy ↦ hs (show f y ∈ prog a (f x) from
        (show y.val ≡ x.val [MOD a] from hy).mul_left 2)⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.val_pos
  omega

/-- A positive continuous map strictly above the identity avoids the exceptional point. -/
theorem KTopology.not_fixedPointProperty : ¬FixedPointProperty KTopology := by
  intro h
  let g := fun x : KTopology ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

/-- Any fixed-point-free map of the base lifts using just one sheet. -/
theorem WithOrigins.not_fixedPointProperty {A B : Type*} [TopologicalSpace A] [Nonempty B]
    {p : A} (f : A → A) (hf : Continuous f) (hn : ∀ x, f x ≠ x) :
    ¬FixedPointProperty (WithOrigins A p B) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty B›
  obtain ⟨x, hx⟩ := h.out _ ((continuous_chart i).comp (hf.comp continuous_proj))
  exact hn (proj x) (congrArg proj hx)

/-- Translate by one and return to a chosen sheet. -/
theorem LineWithOrigins.not_fixedPointProperty {I : Type*} [Nonempty I] :
    ¬FixedPointProperty (LineWithOrigins I) :=
  WithOrigins.not_fixedPointProperty (fun x ↦ x + 1) (continuous_id.add continuous_const)
    fun x ↦ (lt_add_one x).ne'

/-- Lift the antipodal map. -/
theorem CircleTwoOrigins.not_fixedPointProperty : ¬FixedPointProperty CircleTwoOrigins := by
  refine WithOrigins.not_fixedPointProperty (fun x : Circle ↦ -x) continuous_id.neg ?_
  intro x hx
  exact x.coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) hx))

private theorem rat_add_one (x : ℝ) :
    x + 1 ∈ range ((↑) : ℚ → ℝ) ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨q, h⟩
    exact ⟨q - 1, by push_cast; linarith⟩
  · rintro ⟨q, rfl⟩
    exact ⟨q + 1, by push_cast; rfl⟩

/-- Translation preserves both kinds of generators. -/
theorem IndiscreteRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty IndiscreteRationalExtension := by
  intro h
  let f : IndiscreteRationalExtension → IndiscreteRationalExtension := fun x ↦
    IndiscreteExtension.toReal.symm (IndiscreteExtension.toReal x + 1)
  have hf : Continuous f := by
    let r : IndiscreteRationalExtension ≃ ℝ := IndiscreteExtension.toReal
    refine (continuous_inf_rng (f := f) (t₂ := induced r inferInstance)
      (t₃ := generateFrom {r ⁻¹' range ((↑) : ℚ → ℝ)})).mpr ⟨?_, ?_⟩
    · exact continuous_induced_rng.mpr (show Continuous (r ∘ f) from
        IndiscreteExtension.continuous_toReal.add continuous_const)
    refine continuous_generateFrom_iff.mpr ?_
    rintro s (rfl : s = _)
    convert IndiscreteExtension.isOpen_preimage (D := range ((↑) : ℚ → ℝ)) using 1
    exact Set.ext fun x ↦ rat_add_one (IndiscreteExtension.toReal x)
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (IndiscreteExtension.toReal x)).ne' (congrArg IndiscreteExtension.toReal hx)

private theorem pointed_free (D : Set ℝ) (hD : ∀ x, x + 1 ∈ D ↔ x ∈ D) :
    ¬FixedPointProperty (PointedExtension D) := by
  intro h
  let f : PointedExtension D → PointedExtension D :=
    fun x ↦ PointedExtension.toReal.symm (PointedExtension.toReal x + 1)
  have hf : Continuous f := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro s ⟨x, U, hu, hx, rfl⟩
    convert PointedExtension.isOpen_preimage_insert (D := D)
      (hu.preimage (continuous_id.add (continuous_const (y := (1 : ℝ)))))
      (x := x - 1) (by simpa using hx) using 1
    ext y
    change (PointedExtension.toReal y + 1 ∈ insert x (D ∩ U)) ↔
      PointedExtension.toReal y ∈ insert (x - 1) (D ∩ ((fun r : ℝ ↦ r + 1) ⁻¹' U))
    simp only [mem_insert_iff, mem_inter_iff, mem_preimage, hD, eq_sub_iff_add_eq]
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (PointedExtension.toReal x)).ne' (congrArg PointedExtension.toReal hx)

/-- Rational traces are preserved by translation by one. -/
theorem PointedRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedRationalExtension := pointed_free _ rat_add_one

/-- Irrational traces are preserved by translation by one. -/
theorem PointedIrrationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedIrrationalExtension :=
  pointed_free _ fun x ↦ not_congr (rat_add_one x)

open WithOrigins in
/-- Move towards the doubled endpoint and exchange its two copies. -/
theorem Telophase.not_fixedPointProperty : ¬FixedPointProperty Telophase := by
  intro h
  let g (x : unitInterval) : unitInterval :=
    ⟨(x.val + 1) / 2, by have := x.property.1; linarith, by have := x.property.2; linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hg1 (x : unitInterval) (hx : g x = 1) : x = 1 := by
    ext
    have he : (x.val + 1) / 2 = 1 := congrArg Subtype.val hx
    change x.val = 1
    linarith
  let f : Telophase → Telophase := Quotient.lift (fun p ↦ mk (g p.2) (!p.1)) (by
    intro a b hab
    obtain ⟨he, hj⟩ := hab
    exact mk_eq_mk_iff.mpr ⟨congrArg g he, fun h' ↦ congrArg Bool.not (hj (hg1 _ h'))⟩)
  have hf : Continuous f := by
    constructor
    intro U hu
    exact WithOrigins.isOpen_iff.mpr fun i ↦
      hu.preimage (((continuous_chart (!i) (p := (1 : unitInterval))).comp hg))
  obtain ⟨x, hx⟩ := h.out _ hf
  obtain ⟨t, i, rfl⟩ := exists_mk x
  obtain ⟨he, hj⟩ := mk_eq_mk_iff.mp
    (show (mk (g t) (!i) : Telophase) = mk t i from hx)
  have ht : t = 1 := by
    ext
    have hh : (t.val + 1) / 2 = t.val := congrArg Subtype.val he
    change t.val = 1
    linarith
  simpa using hj (he.trans ht)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.InfiniteRemoval
section _Consolidated_005

/-!
# Infinite removal from a prescribed set

We use disjoint open sides covering the complement of a deletion.
Thinning stabilizes the possibility of prescribing finite unions of
basic opens on the two sides. Keeping one nonempty open on each side
allows us to compare just two deletions at a time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample
namespace InfiniteRemoval

variable {X : Type*}

/-- Thin an infinite set for countably many upward closed tests. Each test that succeeds
on the result still succeeds on every infinite subset with a fixed finite set restored. -/
theorem exists_infinite_stable_subset {ι : Type*} [Countable ι] [Nonempty ι]
    (p : ι → Set X → Prop) (hp : ∀ i, Monotone (p i)) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ ∀ i, p i B →
      ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → p i (F ∪ E) := by
  classical
  obtain ⟨e, he⟩ := (Set.countable_univ (α := ι)).exists_eq_range univ_nonempty
  let S := {s : Set X × Set X // s.1.Finite ∧ s.2.Infinite ∧ Disjoint s.1 s.2}
  have step (n : ℕ) (s : S) : ∃ t : S, s.val.1 ⊂ t.val.1 ∧
      t.val.1 ∪ t.val.2 ⊆ s.val.1 ∪ s.val.2 ∧
      (p (e n) (t.val.1 ∪ t.val.2) →
        ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
    obtain ⟨N, hN, hi, hh⟩ : ∃ N ⊆ s.val.2, N.Infinite ∧
        (p (e n) (s.val.1 ∪ N) → ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
      by_cases h : ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)
      · exact ⟨_, Subset.rfl, s.property.2.1, fun _ ↦ h⟩
      push Not at h
      obtain ⟨N, hn, hi, hno⟩ := h
      exact ⟨N, hn, hi, fun h ↦ (hno h).elim⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    have hxf : x ∉ s.val.1 := fun h ↦ disjoint_left.mp s.property.2.2 h (hN hx)
    have hd := disjoint_left.mp s.property.2.2
    refine ⟨⟨(insert x s.val.1, N \ {x}), s.property.1.insert x, hi.sdiff (finite_singleton x),
      disjoint_left.mpr ?_⟩, ?_, ?_, ?_⟩
    · simp only [mem_insert_iff, Set.mem_sdiff, mem_singleton_iff]
      grind
    · exact ssubset_insert hxf
    · change insert x s.val.1 ∪ (N \ {x}) ⊆ _
      grind
    · change p _ (insert x s.val.1 ∪ (N \ {x})) → _
      rw [show insert x s.val.1 ∪ (N \ {x}) = s.val.1 ∪ N by grind]
      exact hh
  choose nextStage hn using step
  let s : ℕ → S := Nat.rec ⟨(∅, A), finite_empty, hA, by simp⟩ nextStage
  let F (n : ℕ) := (s n).val.1
  let M (n : ℕ) := (s n).val.2
  have hF : StrictMono F := strictMono_nat_of_lt_succ fun n ↦ (hn n (s n)).1
  have hM : Antitone fun n ↦ F n ∪ M n :=
    antitone_nat_of_succ_le fun n ↦ (hn n (s n)).2.1
  let B := ⋃ n, F n
  have hB (m : ℕ) : B ⊆ F m ∪ M m := by
    apply iUnion_subset
    intro n
    rcases le_total n m with h | h
    · exact (hF.monotone h).trans subset_union_left
    · exact subset_union_left.trans (hM h)
  have hfi (i : ℕ) : (F i).Finite := (s i).property.1
  have hfB (i : ℕ) : F i ⊆ B := subset_iUnion F i
  refine ⟨B, ?_, countable_iUnion fun n ↦ (hfi n).countable, ?_, ?_⟩
  · simpa [F, M, s] using hB 0
  · intro hfin
    exact (infinite_range_of_injective hF.injective)
      (hfin.powerset.subset (range_subset_iff.mpr hfB))
  · intro i hi
    obtain ⟨n, rfl⟩ := show i ∈ range e from he ▸ mem_univ i
    refine ⟨F n, hfB n, hfi n, fun E hE hEi ↦ ?_⟩
    have hsub : E \ F n ⊆ M n := by have := (hE.trans (hB n)); grind
    have hv := (hn n (s n)).2.2 (hp _ (hB (n + 1)) hi) _ hsub (hEi.sdiff (hfi n))
    exact hp _ (union_subset_union_right _ sdiff_subset) hv

private theorem splitInfinite {A : Set X} (h : A.Infinite) :
    ∃ E ⊆ A, ∃ G ⊆ A, E.Infinite ∧ G.Infinite ∧ Disjoint E G := by
  let f (n : ℕ) : X := h.natEmbedding A n
  have hi : Function.Injective f := Subtype.val_injective.comp (h.natEmbedding A).injective
  have hf (n : ℕ) : f n ∈ A := (h.natEmbedding A n).property
  refine ⟨range (fun n ↦ f (2 * n)), range_subset_iff.mpr fun _ ↦ hf _,
    range (fun n ↦ f (2 * n + 1)), range_subset_iff.mpr fun _ ↦ hf _,
    infinite_range_of_injective ?_, infinite_range_of_injective ?_, disjoint_left.mpr ?_⟩
  · intro i j hij
    have := hi hij
    omega
  · intro i j hij
    have := hi hij
    omega
  · rintro _ ⟨i, rfl⟩ ⟨j, hij⟩
    have := hi hij
    omega

variable [TopologicalSpace X]

/-- Two disjoint open sides whose union misses at most the specified deletion. -/
private structure Cut (D U V : Set X) : Prop where
  left : IsOpen U
  right : IsOpen V
  disj : Disjoint U V
  cover : Dᶜ ⊆ U ∪ V

private def Allows (U V D : Set X) : Prop :=
  ∃ P R, Cut D P R ∧ U ⊆ P ∧ V ⊆ R

private theorem allows_mono (U V : Set X) : Monotone (Allows U V) := by
  rintro D E h ⟨P, R, hc, hP, hR⟩
  exact ⟨P, R, { hc with cover := (compl_subset_compl.mpr h).trans hc.cover }, hP, hR⟩

private theorem noCut (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {D P R : Set X} (hd : D.Finite) (hc : Cut D P R) (hp : P.Nonempty) (hr : R.Nonempty) :
    False := by
  have he : (P ∪ R)ᶜ ⊆ D := compl_subset_comm.mp hc.cover
  have ht := hf _ (hd.subset he)
  rw [compl_compl] at ht
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hr
  obtain ⟨z, _, hz, hz'⟩ := ht P R hc.left hc.right Subset.rfl
    ⟨x, Or.inl hx, hx⟩ ⟨y, Or.inr hy, hy⟩
  exact disjoint_left.mp hc.disj hz hz'

private def Stable (B U V : Set X) : Prop :=
  Allows U V B → ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → Allows U V (F ∪ E)

/-- Cuts with almost disjoint deletions that obey the same two prescriptions must
disagree somewhere, or their union would give a cut after finite deletion. -/
private theorem discrepancy (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B U V : Set X} (hi : B.Infinite) (hs : Stable B U V) (ha : Allows U V B)
    (hu : U.Nonempty) (hv : V.Nonempty) :
    ∃ H K, Cut B H K ∧ H.Nonempty ∧ U ∪ V ⊆ K := by
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite hi
  obtain ⟨P, R, hpr, hup, hvr⟩ := h E hE hei
  obtain ⟨Q, S, hqs, huq, hvs⟩ := h G hG hgi
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  refine ⟨P ∩ S ∪ R ∩ Q, P ∩ Q ∪ R ∩ S,
    ⟨(hpr.left.inter hqs.right).union (hpr.right.inter hqs.left),
     (hpr.left.inter hqs.left).union (hpr.right.inter hqs.right),
     disjoint_left.mpr (by grind), by
       intro x hx
       have hP := h₁ (show x ∈ (F ∪ E)ᶜ from fun h ↦ hx (union_subset hF hE h))
       have hQ := h₂ (show x ∈ (F ∪ G)ᶜ from fun h ↦ hx (union_subset hF hG h))
       exact hP.elim (fun p ↦ hQ.elim (fun q ↦ .inr (.inl ⟨p, q⟩))
         (fun s ↦ .inl (.inl ⟨p, s⟩))) (fun r ↦ hQ.elim (fun q ↦ .inl (.inr ⟨r, q⟩))
         (fun s ↦ .inr (.inr ⟨r, s⟩)))⟩, ?_, union_subset_union (subset_inter hup huq)
           (subset_inter hvr hvs)⟩
  by_contra hn
  rw [Set.not_nonempty_iff_eq_empty] at hn
  exact noCut hf hfin (P := P ∪ Q) (R := R ∪ S)
    ⟨hpr.left.union hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by
        rintro x (p | q) (r | s)
        · exact h₃ p r
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inl ⟨p, s⟩)).elim
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inr ⟨r, q⟩)).elim
        · exact h₄ q s), by
          intro x hx
          by_cases hxe : x ∈ E
          · exact (h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ hxe⟩)).elim
              (fun q ↦ .inl (.inr q)) (fun s ↦ .inr (.inr s))
          · exact (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).elim
              (fun p ↦ .inl (.inl p)) (fun r ↦ .inr (.inl r))⟩
    (hu.mono (hup.trans subset_union_left)) (hv.mono (hvr.trans subset_union_left))

private def Covered (B W : Set X) (x : X) : Prop :=
  ∃ H K, Cut B H K ∧ x ∈ H ∧ W ⊆ K

private theorem finite_uncovered (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B O W : Set X} (hs : Stable B O W) (ha : Allows O W B)
    (ho : O.Nonempty) (hw : W.Nonempty) :
    {x ∈ B | ¬ Covered B W x}.Finite := by
  by_contra hi
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite (Set.not_finite.mp hi)
  have hEB : E ⊆ B := fun x hx ↦ (hE hx).1
  have hGB : G ⊆ B := fun x hx ↦ (hG hx).1
  obtain ⟨P, R, hpr, hop, hwr⟩ := h E hEB hei
  obtain ⟨Q, S, hqs, hoq, hws⟩ := h G hGB hgi
  have heq : Disjoint E Q := disjoint_left.mpr fun x hx hq ↦
    (hE hx).2 ⟨Q, S, { hqs with cover := (compl_subset_compl.mpr
      (union_subset hF hGB)).trans hqs.cover }, hq, hws⟩
  have hgp : Disjoint G P := disjoint_left.mpr fun x hx hp ↦
    (hG hx).2 ⟨P, R, { hpr with cover := (compl_subset_compl.mpr
      (union_subset hF hEB)).trans hpr.cover }, hp, hwr⟩
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  have h₆ := disjoint_left.mp heq
  have h₇ := disjoint_left.mp hgp
  exact noCut hf hfin (P := P ∩ Q) (R := R ∪ S)
    ⟨hpr.left.inter hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by grind), by
        intro x hx
        by_cases hr : x ∈ R
        · exact .inr (.inl hr)
        by_cases hs : x ∈ S
        · exact .inr (.inr hs)
        have hxe : x ∉ E := fun he ↦ h₆ he
          ((h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ he⟩)).resolve_right hs)
        have hp := (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).resolve_right hr
        have hxg : x ∉ G := fun hg ↦ h₇ hg hp
        exact .inl ⟨hp, (h₂ (show x ∈ (F ∪ G)ᶜ from
          not_or.mpr ⟨hx, hxg⟩)).resolve_right hs⟩⟩
    (ho.mono (subset_inter hop hoq)) (hw.mono (hwr.trans subset_union_left))

private theorem patch (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B P R : Set X} (hb : B.Countable) (hc : Cut B P R) (hr : R.Nonempty)
    {W : ℕ → Set X} (hw : ∀ n, IsOpen (W n)) (hm : Monotone W)
    (hp : P ⊆ ⋃ n, W n) (ha : (P ∩ W 0).Nonempty)
    (hbad : ∀ n, {x ∈ B | ¬ Covered B (W n) x}.Finite) : False := by
  classical
  let F := {x ∈ B | ¬ Covered B (W 0) x}
  let D := B \ F
  have hd : D.Countable := hb.mono sdiff_subset
  let := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let k (d : D) := Nat.findGreatest (fun n ↦ Covered B (W n) d.val) (e d)
  have hcov (d : D) : Covered B (W (k d)) d.val :=
    Nat.findGreatest_spec (P := fun n ↦ Covered B (W n) d.val) (Nat.zero_le (e d)) (by
      by_contra hn
      exact d.property.2 ⟨d.property.1, hn⟩)
  have hfin (m : ℕ) : {d : D | k d < m}.Finite := by
    have h₁ := (Set.finite_Iio m).preimage he.injOn
    have h₂ := (hbad m).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D)).injOn
    apply (h₁.union h₂).subset
    intro d hlt
    rcases lt_or_ge (e d) m with h | h
    · exact Or.inl h
    · exact Or.inr ⟨d.property.1, fun hv ↦ not_lt.mpr (Nat.le_findGreatest h hv) hlt⟩
  unfold Covered at hcov
  choose H K c hH hK using hcov
  have hopen : IsOpen (P ∩ ⋂ d, K d) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx, hxK⟩
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hp hx)
    have hsmall : (⋂ d ∈ {d : D | k d < m}, K d) ∈ 𝓝 x :=
      (biInter_mem (hfin m)).mpr fun d _ ↦ (c d).right.mem_nhds (mem_iInter.mp hxK d)
    refine Filter.mem_of_superset
      (inter_mem (hc.left.mem_nhds hx) (inter_mem ((hw m).mem_nhds hxm) hsmall)) ?_
    rintro y ⟨hy, hym, hyk⟩
    refine ⟨hy, mem_iInter.mpr fun d ↦ ?_⟩
    rcases lt_or_ge (k d) m with h | h
    · exact mem_iInter₂.mp hyk d h
    · exact hK d (hm h hym)
  refine noCut hf (D := F) (P := P ∩ ⋂ d, K d) (R := R ∪ ⋃ d, H d) (hbad 0)
    ⟨hopen, hc.right.union (isOpen_iUnion fun d ↦ (c d).left), ?_, ?_⟩
    (ha.mono (inter_subset_inter_right _ (subset_iInter fun d ↦
      (hm (Nat.zero_le _)).trans (hK d)))) (hr.mono subset_union_left)
  · apply disjoint_left.mpr
    rintro x ⟨hx, h⟩ (r | u)
    · exact disjoint_left.mp hc.disj hx r
    obtain ⟨d, hd⟩ := mem_iUnion.mp u
    exact disjoint_left.mp (c d).disj hd (mem_iInter.mp h d)
  · intro x hx
    by_cases h : x ∈ ⋃ d, H d
    · exact Or.inr (Or.inr h)
    have hxb : x ∈ Bᶜ := fun h' ↦ h (mem_iUnion.mpr ⟨⟨x, h', hx⟩, hH _⟩)
    rcases hc.cover hxb with p | r
    · exact Or.inl ⟨p, mem_iInter.mpr fun d ↦
        ((c d).cover hxb).resolve_left (fun h' ↦ h (mem_iUnion.mpr ⟨d, h'⟩))⟩
    · exact Or.inr (Or.inl r)

private theorem finiteUnionBasis [SecondCountableTopology X] :
    ∃ b : Set (Set X), b.Countable ∧ b.Nonempty ∧
      (∀ U ∈ b, IsOpen U) ∧ (∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U := by
  classical
  obtain ⟨b, hbc, _, hb⟩ := exists_countable_basis X
  let := hbc.to_subtype
  let f (s : Finset b) := ⋃ i ∈ s, (i : Set X)
  refine ⟨range f, countable_range _, range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biUnion fun i _ ↦ hb.isOpen i.property
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    refine ⟨s ∪ t, ?_⟩
    ext x
    simp only [f, mem_iUnion, Finset.mem_union, mem_union]
    grind
  · intro U hu x hx
    obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨{⟨V, hv⟩}, by simp only [f, Finset.mem_singleton, iUnion_iUnion_eq_left]⟩, hxv, hvu⟩

private theorem exhaustion {b : Set (Set X)} (hbc : b.Countable)
    (hu : ∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b)
    (hb : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U)
    {P : Set X} (ho : IsOpen P) (hp : P.Nonempty) :
    ∃ U : ℕ → Set X, Monotone U ∧ P ⊆ ⋃ n, U n ∧
      ∀ n, U n ∈ b ∧ (U n).Nonempty ∧ U n ⊆ P := by
  let S := {V ∈ b | V.Nonempty ∧ V ⊆ P}
  have hs : S.Countable := hbc.mono fun _ h ↦ h.1
  obtain ⟨x, hx⟩ := hp
  obtain ⟨V, hv, hxv, hvp⟩ := hb P ho x hx
  obtain ⟨v, h⟩ := hs.exists_eq_range ⟨V, hv, ⟨x, hxv⟩, hvp⟩
  have hv' (n : ℕ) : v n ∈ S := h.symm ▸ mem_range_self n
  let U (n : ℕ) := ⋃ i ≤ n, v i
  refine ⟨U, fun i j hij ↦ iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨W, hw, hyw, hwp⟩ := hb P ho y hy
    obtain ⟨n, rfl⟩ := show W ∈ range v from h ▸ (show W ∈ S from ⟨hw, ⟨y, hyw⟩, hwp⟩)
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hyw⟩⟩
  · intro n
    refine ⟨?_, (hv' n).2.1.mono (subset_iUnion₂ (s := fun i (_ : i ≤ n) ↦ v i) n le_rfl),
      iUnion₂_subset fun i _ ↦ (hv' i).2.2⟩
    induction n with
    | zero => simpa [U] using (hv' 0).1
    | succ n ih =>
      rw [show U (n + 1) = U n ∪ v (n + 1) by
        ext y
        simp only [U, mem_iUnion, mem_union]
        grind]
      exact hu _ ih _ (hv' _).1

end InfiniteRemoval

open InfiniteRemoval

variable {X : Type*}

/-- In a second-countable completely normal space connected after every finite deletion,
every infinite set has a countably infinite subset with preconnected complement. -/
theorem exists_infinite_isPreconnected_compl [TopologicalSpace X]
    [SecondCountableTopology X] [CompletelyNormalSpace X]
    (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ IsPreconnected Bᶜ := by
  obtain ⟨b, hbc, hbn, ho, hu, hb⟩ := finiteUnionBasis (X := X)
  let := hbc.to_subtype
  let := hbn.to_subtype
  obtain ⟨B, hBA, hB, hi, h⟩ := exists_infinite_stable_subset
    (fun i : b × b ↦ Allows i.1 i.2) (fun i ↦ allows_mono _ _) hA
  refine ⟨B, hBA, hB, hi, isPreconnected_of_forall_closedSeparator_inter_nonempty ?_⟩
  rintro S ⟨_, P, R, hp, hr, hd, hpn, hrn, he⟩
  by_contra hn
  have hc : Cut B P R := ⟨hp, hr, hd, by
    rw [he]
    exact fun x hx hxs ↦ hn ⟨x, hx, hxs⟩⟩
  obtain ⟨U, hm, hs, hU⟩ := exhaustion hbc hu hb hp hpn
  obtain ⟨x, hx⟩ := id hrn
  obtain ⟨V, hv, hxv, hvr⟩ := hb R hr x hx
  let W (n : ℕ) := U n ∪ V
  refine patch hf hB hc ⟨x, hx⟩ (W := W) (fun n ↦ (ho _ (hU n).1).union (ho _ hv))
    (fun i j hij ↦ union_subset_union (hm hij) Subset.rfl)
    (hs.trans (iUnion_mono fun _ ↦ subset_union_left))
    ((hU 0).2.1.mono (subset_inter (hU 0).2.2 subset_union_left)) ?_
  intro n
  obtain ⟨H, K, c, ⟨y, hy⟩, hk⟩ := discrepancy hf hi (U := U n) (V := V)
    (h (⟨_, (hU n).1⟩, ⟨V, hv⟩)) ⟨P, R, hc, (hU n).2.2, hvr⟩ (hU n).2.1 ⟨x, hxv⟩
  obtain ⟨O, ho', hyo, hoH⟩ := hb H c.left y hy
  exact finite_uncovered hf (O := O) (h (⟨O, ho'⟩, ⟨_, hu _ (hU n).1 _ hv⟩))
    ⟨H, K, c, hoH, hk⟩ ⟨y, hyo⟩ ((hU n).2.1.mono subset_union_left)

/-- Infinite removal in a Polish biconnected space without a dispersion point.
The surviving subspace retains all four hypotheses. -/
theorem exists_infinite_compl_polish_biconnected_not_dispersion [TopologicalSpace X]
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X)
    {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ Nontrivial (Bᶜ : Set X) ∧
      PolishSpace (Bᶜ : Set X) ∧ BiconnectedSpace (Bᶜ : Set X) ∧
      ¬HasDispersionPoint (Bᶜ : Set X) := by
  obtain ⟨L, hl, R, _, hli, hri, hd⟩ := splitInfinite hA
  obtain ⟨D, hdl, hdc, hdi, hconn⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd) hli
  have hi : Dᶜ.Infinite := hri.mono fun _ hr h ↦ disjoint_left.mp hd (hdl h) hr
  let := biconnectedSpace_of_isPreconnected hconn
  by_cases hdp : HasDispersionPoint (Dᶜ : Set X)
  case neg =>
    exact ⟨D, hdl.trans hl, hdc, hdi, nontrivial_coe_sort.mpr hi.nontrivial,
      hdc.isGδ_compl.polishSpace, inferInstance, hdp⟩
  obtain ⟨p, hp⟩ := hdp.exists_point
  let Y := ({p.val}ᶜ : Set X)
  let : Infinite X := infinite_univ_iff.mp (hA.mono (subset_univ _))
  let : Infinite Y := (finite_singleton p.val).infinite_compl.to_subtype
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected
    (isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p.val)
  have hy : ¬HasDispersionPoint Y :=
    not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hnd p.val
  have hdy : D ⊆ Y := fun x hx he ↦ p.property ((show x = p.val from he) ▸ hx)
  have hi' : (Subtype.val ⁻¹' D : Set Y).Infinite :=
    hdi.preimage (by rw [Subtype.range_val]; exact hdy)
  obtain ⟨E, he, hec, hei, hce⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hy) hi'
  let B := Subtype.val '' E
  have hbd : B ⊆ D := image_subset_iff.mpr he
  have hb : B.Countable := hec.image _
  have hsub := compl_subset_compl.mpr hbd
  have hlarge := hi.mono hsub
  have hpunct : IsPreconnected (Bᶜ \ {p.val}) := by
    have himg : Subtype.val '' Eᶜ = Bᶜ \ {p.val} := by
      ext x
      simp [B, Y]
      grind
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hce
  have hmany (z : X) : (Dᶜ \ {z}).Nontrivial :=
    (hi.sdiff (finite_singleton z)).nontrivial
  have hc : IsPreconnected Bᶜ := by
    obtain ⟨x, hx, _⟩ := hmany p.val
    rw [show Bᶜ = Dᶜ ∪ (Bᶜ \ {p.val}) from
      subset_antisymm (by have := p.property; grind) (union_subset hsub sdiff_subset)]
    exact hconn.union x hx.1 ⟨hsub hx.1, hx.2⟩ hpunct
  refine ⟨B, (hbd.trans hdl).trans hl, hb, hei.image Subtype.val_injective.injOn,
    nontrivial_coe_sort.mpr hlarge.nontrivial, hb.isGδ_compl.polishSpace,
    biconnectedSpace_of_isPreconnected hc, fun h ↦ ?_⟩
  obtain ⟨q, hq⟩ := h.exists_point
  have ht := IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hq
  have htd : IsTotallyDisconnected (Bᶜ \ {q.val}) := fun t hs ↦ ht t fun x hxt ↦
    let hx := hs hxt
    ⟨⟨x, hx.1⟩, fun heq ↦ hx.2 (congrArg Subtype.val heq), rfl⟩
  obtain ⟨x, hx, y, hy', hxy⟩ := hmany q.val
  by_cases heq : q.val = p.val
  · rw [← heq] at hpunct
    exact hxy (htd _ Subset.rfl hpunct ⟨hsub hx.1, hx.2⟩ ⟨hsub hy'.1, hy'.2⟩)
  have hsmall : IsPreconnected (Dᶜ \ {q.val}) := by
    by_cases hqD : q.val ∈ D
    · rw [show Dᶜ \ {q.val} = Dᶜ by grind]
      exact hconn
    let r : (Dᶜ : Set X) := ⟨q.val, hqD⟩
    have hr : r ∉ ({p} : Set (Dᶜ : Set X)) := fun e ↦ heq (congrArg Subtype.val e)
    have hcomp : connectedComponentIn {p}ᶜ r = {r} := by
      have hmem := mem_connectedComponentIn (show r ∈ ({p}ᶜ : Set (Dᶜ : Set X)) from hr)
      exact subset_antisymm (fun _ hz ↦
        hp _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn hz hmem)
        (singleton_subset_iff.mpr hmem)
    have hcr := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton hr
    rw [hcomp] at hcr
    have himg : Subtype.val '' ({r}ᶜ : Set (Dᶜ : Set X)) = Dᶜ \ {q.val} := by
      ext z
      simp [r]
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hcr
  exact hxy (htd _ (sdiff_subset_sdiff hsub Subset.rfl) hsmall hx hy')

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.IsolatedMore
section _Consolidated_006

/-!
# Isolated points and right rays

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.IsolatedMore

/-- Every irrational is isolated. -/
theorem michael : HasIsolatedPoint MichaelLine := by
  refine ⟨MichaelLine.toReal.symm (Real.sqrt 2), MichaelLine.isOpen_singleton ?_⟩
  simpa using irrational_sqrt_two

/-- The outer copy consists of isolated points. -/
theorem circles : HasIsolatedPoint ConcentricCircles :=
  ⟨_, AlexandroffDuplicate.isOpen_singleton_outer (1 : Circle)⟩

/-- The principal ultrafilter at zero is isolated. -/
theorem stone : HasIsolatedPoint (Ultrafilter ℕ) := by
  refine ⟨pure 0, ?_⟩
  have he : ({pure 0} : Set (Ultrafilter ℕ)) = {u | {0} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      KatetovSubspace.eq_pure_of_singleton_mem⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Continuous injections from nontrivial connected T₁ spaces miss isolated points. -/
private theorem nonisolated {A X : Type*} [TopologicalSpace A] [T1Space A]
    [PreconnectedSpace A] [Nontrivial A] [TopologicalSpace X] {f : A → X}
    (hc : Continuous f) (hi : Function.Injective f) (a : A) : ¬IsOpen ({f a} : Set X) := by
  intro ho
  have h := ho.preimage hc
  rw [show f ⁻¹' {f a} = {a} from Set.ext fun _ ↦ hi.eq_iff] at h
  obtain ⟨b, hb⟩ := exists_ne a
  exact hb (isPreconnected_univ.subset_isClopen ⟨isClosed_singleton, h⟩
    ⟨a, mem_univ _, rfl⟩ (mem_univ b))

/-- The usual connected interval maps continuously and bijectively onto this space. -/
theorem overlapping : ¬HasIsolatedPoint OverlappingInterval := by
  rintro ⟨x, hx⟩
  have : Nontrivial (Icc (-1 : ℝ) 1) := by
    exact ⟨⟨⟨-1, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  have : PreconnectedSpace (Icc (-1 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  exact nonisolated OverlappingInterval.continuous_ofIcc
    OverlappingInterval.toIcc.symm.injective (OverlappingInterval.toIcc x) hx

/-- The parameter space has no isolated points. -/
theorem fan : ¬HasIsolatedPoint PuncturedKnasterKuratowskiFan := by
  rintro ⟨x, hx⟩
  have h := KnasterKuratowski.paramsHomeomorph.isOpenMap _ hx
  rw [image_singleton] at h
  exact KnasterKuratowski.not_isOpen_singleton_params _ h

open OpenExtension in
/-- Neither a point of the indiscrete pair nor the new point can be isolated. -/
theorem extension : ¬HasIsolatedPoint (OpenExtension (WithTopology Bool ⊤)) := by
  rintro ⟨x, hx⟩
  obtain ⟨ha, hb⟩ := isOpen_iff.mp hx
  cases x with
  | point =>
    exact some_ne_point (WithTopology.toTopology ⊤ false)
      (show OpenExtension.some _ ∈ ({point} : Set (OpenExtension (WithTopology Bool ⊤))) from
        (hb rfl).symm ▸ mem_univ _)
  | coe x =>
    rw [show OpenExtension.some ⁻¹' {OpenExtension.some x} =
        {x} from
      Set.ext fun _ ↦ some_injective.eq_iff] at ha
    rcases (IndiscreteTopology.isOpen_iff _).mp ha with h | h
    · exact (singleton_nonempty x).ne_empty h
    · have : Nontrivial (WithTopology Bool ⊤) :=
        ⟨⟨WithTopology.toTopology ⊤ false, WithTopology.toTopology ⊤ true, by simp⟩⟩
      exact Set.singleton_ne_univ _ h

private theorem upper {X : Type*} [LinearOrder X] [Nontrivial X]
    (hg : ∀ a x : X, a < x → IsTop x → ∃ y, a < y ∧ y < x) :
    ¬HasIsolatedPoint (WithUpper X) := by
  rintro ⟨x, hx⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hx.mem_nhds (mem_singleton x)) with
    ⟨a, ha, hs⟩ | he
  · have ht : IsTop x := by
      intro y
      by_contra! hy
      exact hy.ne (show y = x from hs (ha.trans hy)).symm
    obtain ⟨y, hy, hyx⟩ := hg a x ha ht
    exact hyx.ne (hs hy)
  · have : Nontrivial (WithUpper X) := inferInstanceAs (Nontrivial X)
    exact singleton_ne_univ _ he

/-- In a dense nontrivial order no open final ray is a singleton. -/
theorem denseOrder {X : Type*} [LinearOrder X] [Nontrivial X] [DenselyOrdered X] :
    ¬HasIsolatedPoint (WithUpper X) :=
  upper fun _ _ h _ ↦ exists_between h

/-- The last point of the convergent ordinal has no predecessor. -/
theorem omega : ¬HasIsolatedPoint (WithUpper (WithTop ℕ)) := by
  apply upper
  intro a x h hx
  rw [hx.eq_top] at h ⊢
  lift a to ℕ using h.ne
  exact ⟨↑(a + 1), WithTop.coe_lt_coe.mpr a.lt_succ_self, WithTop.coe_lt_top _⟩

open RightOrderSourceRepresentatives in
/-- The final reversed natural has an immediate predecessor. -/
theorem joined : HasIsolatedPoint (WithUpper JoinedOrder) := by
  let a : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 1))
  let b : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 0))
  have he : Ioi a = {b} := by
    ext y
    constructor
    · intro h
      change Sum.Lex (· < ·) (· < ·)
        (Sum.inr (OrderDual.toDual 1) : WithTop ℕ ⊕ ℕᵒᵈ) y at h
      cases h with
      | inr h =>
        have he := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)
        exact congrArg (fun n : ℕ ↦
          (toLex (Sum.inr (OrderDual.toDual n)) : WithUpper JoinedOrder)) he
    · rintro rfl
      exact Sum.Lex.inr (show (OrderDual.toDual 1 : ℕᵒᵈ) < OrderDual.toDual 0 from
        Nat.zero_lt_one)
  exact ⟨b, he ▸ isOpen_Ioi⟩

open NestedRectangles

private theorem side {r : ℝ} (hr : 0 < r) {g : ℝ → ℝ × ℝ}
    (hc : Continuous g) (hi : Function.Injective g)
    (hg : ∀ t, |t| ≤ r → g t ∈ nestedRectangles) (t : ℝ) (ht : |t| ≤ r) :
    ¬IsOpen ({⟨g t, hg t ht⟩} : Set NestedRectangles) := by
  have h : -r < r := neg_lt_self hr
  have : Nontrivial (Icc (-r) r) :=
    ⟨⟨⟨-r, left_mem_Icc.mpr h.le⟩, ⟨r, right_mem_Icc.mpr h.le⟩,
      fun he ↦ h.ne (congrArg Subtype.val he)⟩⟩
  have : PreconnectedSpace (Icc (-r) r) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let f : Icc (-r) r → NestedRectangles := fun x ↦ ⟨g x, hg x (abs_le.mpr x.property)⟩
  exact nonisolated (f := f) ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ he ↦ Subtype.ext (hi (congrArg Subtype.val he))) ⟨t, abs_le.mp ht⟩

/-- Every point lies on a nondegenerate segment. -/
theorem nested : ¬HasIsolatedPoint NestedRectangles := by
  rintro ⟨⟨⟨x, y⟩, hp⟩, ho⟩
  rcases hp with hl | hp
  · exact side (r := |y| + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he) (fun _ _ ↦ Or.inl hl) y (by linarith) ho
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  rcases hn with ⟨hx, hy⟩ | ⟨hy, hx⟩
  · exact side (r := (n : ℝ) + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, ht⟩⟩)) y hy ho
  · exact side (halfWidth_pos n) (g := fun t ↦ (t, y)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.fst he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hy, ht⟩⟩)) x hx ho

/-- No point is isolated in the upper topology on the unit interval. -/
theorem unit : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℝ) 1)) := denseOrder

/-- The same argument works on the rational unit interval. -/
theorem rat : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℚ) 1)) := by
  have : Nontrivial (Icc (0 : ℚ) 1) :=
    ⟨⟨⟨0, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  exact denseOrder

end TopologyByExample.IsolatedMore

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.MiscMoreEmbedding
section _Consolidated_007

/-!
# Finite-dimensional embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace EuclideanEmbeddable

open PolishSpaces

/-- The compact Hilbert cube cannot embed in a finite real power. -/
theorem noCube : ¬ EuclideanEmbeddable (ℕ → unitInterval) := by
  rintro ⟨ι, hi, f, hf⟩
  let _ := Fintype.ofFinite ι
  let n := Fintype.card ι
  let e : Fin n ≃ ι := (Fintype.equivFin ι).symm
  let φ : ℝ ≃o Ioo (-1 : ℝ) 1 := orderIsoIooNegOneOne ℝ
  let g : (ℕ → unitInterval) → Metric.closedBall (0 : Fin n → ℝ) 1 :=
    fun x ↦ ⟨fun i ↦ (φ (f x (e i))).val, by
      rw [Metric.mem_closedBall, dist_zero_right]
      apply (pi_norm_le_iff_of_nonneg zero_le_one).mpr
      intro i
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨(φ _).property.1.le, (φ _).property.2.le⟩⟩
  have hg : Continuous g := Continuous.subtype_mk
    (continuous_pi fun i ↦ continuous_subtypeVal.comp
      (φ.continuous.comp ((continuous_apply (e i)).comp hf.continuous))) _
  have hinj : Function.Injective g := by
    intro x y h
    refine hf.injective (funext fun i ↦ ?_)
    obtain ⟨j, rfl⟩ := e.surjective i
    exact φ.injective (Subtype.ext (congrFun (congrArg Subtype.val h) j))
  let _ := CWComplexes.finiteDimensional_closedBall_fin n
  exact not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hinj))

/-- The countable real power contains a Hilbert cube. -/
theorem noRealPower : ¬ EuclideanEmbeddable (ℕ → ℝ) := by
  let f : (ℕ → unitInterval) → (ℕ → ℝ) := fun x n ↦ x n
  have hc : Continuous f := continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  have hi : Function.Injective f := fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)
  exact fun h ↦ noCube (of_embedding (hc.isClosedEmbedding hi).isEmbedding h)

private lemma same_nat {m n : ℕ} (h : dist (m : ℝ) (n : ℝ) < 1) : m = n := by
  rw [Real.dist_eq, abs_lt] at h
  rcases lt_trichotomy m n with hmn | hmn | hmn
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    linarith
  · exact hmn
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hmn
    linarith

/-- Two extra coordinates repair the inverse at a countable closed discrete set. -/
theorem of_exceptional {X Y : Type} [TopologicalSpace X] [MetrizableSpace X]
    [TopologicalSpace Y] (hY : EuclideanEmbeddable Y)
    (f : X → Y) (hf : Continuous f) (hi : Function.Injective f)
    (s : Set X) [Countable s] [DiscreteTopology s] (hs : IsClosed s)
    (ho : ∀ x ∉ s, 𝓝 x = comap f (𝓝 (f x))) : EuclideanEmbeddable X := by
  let _ := metrizableSpaceMetric X
  obtain ⟨k, hk⟩ := Countable.exists_injective_nat s
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hs
    (⟨fun x ↦ (k x : ℝ), continuous_of_discreteTopology⟩ : C(s, ℝ))
  have eq (x : s) : g x = k x := DFunLike.congr_fun hg x
  let t := (fun a ↦ (a, g a)) '' s
  let d := fun x ↦ Metric.infDist (x, g x) t
  have hd : Continuous d :=
    (Metric.continuous_infDist_pt t).comp (continuous_id.prodMk g.continuous)
  let F := fun x ↦ (f x, g x, d x)
  have hF : Continuous F := hf.prodMk (g.continuous.prodMk hd)
  refine of_embedding (f := F) ⟨isInducing_iff_nhds.mpr ?_, fun _ _ h ↦ hi
    (congrArg Prod.fst h)⟩ (prod hY (prod real real))
  intro x
  refine le_antisymm (tendsto_iff_comap.mp (hF.continuousAt)) ?_
  by_cases hx : x ∈ s
  · have ht : (x, g x) ∈ t := ⟨x, hx, rfl⟩
    have hz : d x = 0 := Metric.infDist_zero_of_mem ht
    have h₁ : Tendsto g (comap F (𝓝 (F x))) (𝓝 (g x)) :=
      (continuous_fst.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    have h₂ : Tendsto d (comap F (𝓝 (F x))) (𝓝 (d x)) :=
      (continuous_snd.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    rw [hz] at h₂
    refine Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_
    have hp : 0 < min ε (1 / 2 : ℝ) := by positivity
    filter_upwards [h₁ (Metric.ball_mem_nhds _ (show 0 < (1 / 2 : ℝ) by norm_num)),
      h₂ (gt_mem_nhds hp)] with y hy hy'
    obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := (Metric.infDist_lt_iff
      (show t.Nonempty from ⟨_, ht⟩)).mp hy'
    rw [Prod.dist_eq, max_lt_iff] at h
    have hae : a = x := by
      apply congrArg Subtype.val (hk (a₁ := (⟨a, ha⟩ : s)) (a₂ := ⟨x, hx⟩) ?_)
      apply same_nat
      rw [← eq, ← eq]
      change dist (g a) (g x) < 1
      have h₃ : dist (g y) (g a) < 1 / 2 := lt_of_lt_of_le h.2 (min_le_right ..)
      change dist (g y) (g x) < 1 / 2 at hy
      linarith [dist_triangle_left (g a) (g x) (g y), dist_comm (g a) (g y),
        dist_comm (g x) (g y)]
    subst a
    exact lt_of_lt_of_le h.1 (min_le_left ..)
  · rw [ho x hx]
    exact tendsto_iff_comap.mp (show Tendsto (Prod.fst ∘ F) _ _ from
      continuous_fst.continuousAt.tendsto.comp tendsto_comap)

open RationalTangentDisc in
/-- The usual plane coordinates require correction only at the rational boundary. -/
theorem rationalTangent : EuclideanEmbeddable RationalTangentDisc := by
  have hc : axisPart.Countable := by
    apply (countable_range ofRat).mono
    intro x hx
    obtain ⟨q, hq⟩ := exists_rat_of_mem_carrier x.val_mem hx
    exact ⟨q, val_injective hq.symm⟩
  let _ := hc.to_subtype
  have hf := Niemytzki.continuous_toPlane.comp continuous_val
  refine of_exceptional (prod real real) _ hf
    (Niemytzki.toPlane_injective.comp val_injective) axisPart
    (isClosed_eq hf.snd continuous_const) ?_
  intro x hx
  rw [nhds_eq_comap, Niemytzki.nhds_of_ne_zero hx, comap_comap]
  rfl

end EuclideanEmbeddable

namespace NestedRectangles

/-- The limit line would occupy a real interval approached by other rectangles. -/
theorem noRealLine : ¬ EmbeddableInRealLine NestedRectangles := by
  rintro ⟨f, hf⟩
  let l : ℝ → NestedRectangles := fun y ↦ ⟨(1, y), Or.inl (by simp)⟩
  have hl : Continuous l := (continuous_const.prodMk continuous_id).subtype_mk _
  have ne : f (l 0) ≠ f (l 1) :=
    fun h ↦ zero_ne_one (congrArg (fun x : NestedRectangles ↦ x.val.2) (hf.injective h))
  obtain ⟨a, b, hab⟩ : ∃ a b : ℝ, f (l a) < f (l b) :=
    ne.lt_or_gt.elim (fun h ↦ ⟨0, 1, h⟩) (fun h ↦ ⟨1, 0, h⟩)
  have sub : Icc (f (l a)) (f (l b)) ⊆ range (f ∘ l) :=
    (isPreconnected_range (hf.continuous.comp hl)).Icc_subset ⟨a, rfl⟩ ⟨b, rfl⟩
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨y, rfl⟩ := sub ⟨hac.le, hcb.le⟩
  let p := fun n ↦ ((halfWidth n, y) : ℝ × ℝ)
  have ht : Tendsto p atTop (𝓝 (l y).val) := tendsto_halfWidth.prodMk_nhds tendsto_const_nhds
  have hm : f ⁻¹' Ioo (f (l a)) (f (l b)) ∈ 𝓝 (l y) :=
    hf.continuous.continuousAt (Ioo_mem_nhds hac hcb)
  rw [IsEmbedding.subtypeVal.nhds_eq_comap] at hm
  obtain ⟨u, hu, hsub⟩ := hm
  obtain ⟨n, hnu, hn⟩ := ((ht.eventually hu).and
    (tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop |y|))).exists
  have hpn : p n ∈ nestedRectangles := Or.inr (mem_iUnion.mpr
    ⟨n, Or.inl ⟨abs_of_pos (halfWidth_pos n), hn.trans (by simp)⟩⟩)
  have hh : f ⟨p n, hpn⟩ ∈ Ioo (f (l a)) (f (l b)) := hsub hnu
  obtain ⟨z, hz⟩ := sub (Ioo_subset_Icc_self hh)
  exact (halfWidth_lt_one n).ne' (congrArg (fun x : NestedRectangles ↦ x.val.1)
    (hf.injective hz))

end NestedRectangles

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.MiscMoreSub
section _Consolidated_008

/-!
# Separating functions and countable dense subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem submetrizable_of_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace Y] {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    SubmetrizableSpace X := by
  refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
  let : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

namespace KatetovSubspace

/-- The ultrafilter limit of the rational enumeration separates the chosen points. -/
theorem submetrizable : SubmetrizableSpace (KatetovSubspace (hyperfilter ℕ)) := by
  let v := hyperfilter ℕ
  have choice (x : KatetovSubspace v) : ∃ r : ℝ,
      (∃ k, x.val = pure k ∧ r = rat k) ∨ (Irrational r ∧ x.val = point v r) := by
    rcases x.property with ⟨k, hk⟩ | ⟨r, hr, he⟩
    · exact ⟨_, Or.inl ⟨k, hk.symm, rfl⟩⟩
    · exact ⟨r, Or.inr ⟨hr, he.symm⟩⟩
  choose f hf using choice
  have tend (x : KatetovSubspace v) : Tendsto (fun k ↦ (rat k : ℝ)) x.val (𝓝 (f x)) := by
    rcases hf x with ⟨k, hk, he⟩ | ⟨_, he⟩
    · rw [hk, he]
      exact tendsto_pure_nhds _ _
    · rw [he]
      exact fun _ h ↦ setOf_mem_point hyperfilter_le_cofinite h
  apply submetrizable_of_map (f := f)
  · refine continuous_iff_continuousAt.mpr fun x s hs ↦ ?_
    obtain ⟨u, hu, huc, hus⟩ := exists_mem_nhds_isClosed_subset hs
    change f ⁻¹' s ∈ 𝓝 x
    filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt
      ((ultrafilter_isOpen_basic {k | (rat k : ℝ) ∈ u}).mem_nhds (tend x hu)))] with y hy
    exact hus (huc.mem_of_tendsto (tend y) hy)
  · intro x y h
    apply Subtype.ext
    rcases hf x with ⟨k, hk, ek⟩ | ⟨hx, ex⟩ <;> rcases hf y with ⟨l, hl, el⟩ | ⟨hy, ey⟩
    · have e : k = l := rat.injective (Rat.cast_injective (ek.symm.trans (h.trans el)))
      rw [hk, hl, e]
    · exact (hy.ne_rat _ (h.symm.trans ek)).elim
    · exact (hx.ne_rat _ (h.trans el)).elim
    · rw [ex, ey, h]

end KatetovSubspace

namespace DeletedRadius

/-- In each ordinary basic open set sample points coinitial in horizontal coordinate. -/
theorem hereditarilySeparable : HereditarilySeparableSpace DeletedRadius := by
  refine ⟨fun s ↦ ?_⟩
  let g (p : s) := toPlane p.val
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis (ℝ × ℝ)
  have pick (u : Set (ℝ × ℝ)) : ∃ t : Set s, t.Countable ∧
      ∀ x : s, g x ∈ u → ∃ y ∈ t, g y ∈ u ∧ (g y).1 ≤ (g x).1 := by
    let R := (fun x ↦ (g x).1) '' (g ⁻¹' u)
    obtain ⟨A, ha, hA⟩ := RightOrderTopologies.countableCoinitial_of_embeds
      (X := R) ⟨Subtype.val, fun _ _ h ↦ h⟩
    have rep (r : R) : ∃ y : s, g y ∈ u ∧ (g y).1 = r := r.property
    choose y hy hey using rep
    refine ⟨y '' A, ha.image y, fun x hx ↦ ?_⟩
    obtain ⟨r, hr, hle⟩ := hA ⟨_, x, hx, rfl⟩
    exact ⟨y r, mem_image_of_mem _ hr, hy r, (hey r).le.trans hle⟩
  choose t ht h using pick
  refine ⟨⋃ u ∈ B, t u, hc.biUnion (fun u _ ↦ ht u), fun x ↦ ?_⟩
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨r, hr, hsub⟩ := hv x.val hx
  obtain ⟨u, hu, hxu, hud⟩ := hb.exists_subset_of_mem_open
    (DeletedDiscPlane.mem_disc_self (g x) hr) (DeletedDiscPlane.isOpen_disc _ _)
  obtain ⟨y, hy, hyu, hle⟩ := h u x hxu
  refine ⟨y, hsub ⟨g y, ⟨hud hyu, fun hh ↦ ?_⟩, rfl⟩, mem_biUnion hu hy⟩
  exact (sub_nonpos.mpr hle).not_gt hh.2

end DeletedRadius

namespace BingExampleG

private theorem miss_cut {x : Michael} (hx : x.val.support.Finite) :
    ∃ q : ℚ, Iio (q : ℝ) ∉ x.val.support ∧ Ici (q : ℝ) ∉ x.val.support := by
  have h₁ := hx.preimage (f := fun q : ℚ ↦ Iio (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Iio_injective h))
  have h₂ := hx.preimage (f := fun q : ℚ ↦ Ici (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Ici_injective h))
  obtain ⟨q, hq⟩ := (h₁.union h₂).exists_notMem
  exact ⟨q, not_or.mp hq⟩

/-- Each rational cut either separates principal points or records an isolated
point that rejects both sides. -/
theorem michael_submetrizable : SubmetrizableSpace Michael := by
  classical
  let code (x : Michael) (q : ℚ) : Bool ⊕ Michael :=
    if Iio (q : ℝ) ∈ x.val.support then Sum.inl true
    else if Ici (q : ℝ) ∈ x.val.support then Sum.inl false else Sum.inr x
  let f (x : Michael) (q : ℚ) := WithTopology.toTopology ⊥ (code x q)
  apply submetrizable_of_map (f := f)
  · refine continuous_pi fun q ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hp : x.val ∈ range point
    · have hm : cyl x.val {Iio (q : ℝ), Ici (q : ℝ)} ∈ 𝓝 x.val :=
        (isClopen_cyl _ _).2.mem_nhds (mem_cyl_self _ _)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      have h₁ := hy (Iio (q : ℝ)) (by simp)
      have h₂ := hy (Ici (q : ℝ)) (by simp)
      have h₃ : Iio (q : ℝ) ∈ x.val.support ∨ Ici (q : ℝ) ∈ x.val.support := by
        obtain ⟨r, hr⟩ := hp
        rw [← hr]
        exact lt_or_ge r _
      rcases h₃ with h | h
      · simp [f, code, h, h₁.mpr h]
      · simp [f, code, h, h₁, h₂.mpr h]
    · have hm := (isOpen_singleton_of_not_principal hp).mem_nhds (mem_singleton x.val)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      rw [show y = x from Subtype.ext hy]
  · have separate {x y : Michael} (h : f x = f y) (hx : x.val.support.Finite) : x = y := by
      obtain ⟨q, h₁, h₂⟩ := miss_cut hx
      have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
      simp only [code, ite_eq_right h₁, ite_eq_right h₂] at he
      split_ifs at he
      simp_all only [Sum.inr.injEq]
    intro x y h
    rcases x.property with ⟨a, ha⟩ | hx
    · rcases y.property with ⟨b, hb⟩ | hy
      · have cuts (q : ℚ) : a < q ↔ b < q := by
          have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
          simp only [code, ← ha, ← hb, point, mem_ofPred_eq, mem_Iio, mem_Ici] at he
          split_ifs at he <;> simp_all only [reduceCtorEq, Sum.inl.injEq]
        have eq : a = b := by
          rcases lt_trichotomy a b with h | h | h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mp hq)).elim
          · exact h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mpr hq)).elim
        exact Subtype.ext (ha.symm.trans ((congrArg point eq).trans hb))
      · exact (separate h.symm hy).symm
    · exact separate h hx

end BingExampleG

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.ParaClosures
section _Consolidated_009

/-!
# Obstructions to paracompactness from specializations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a paracompact space the closure of each point is compact. -/
theorem compact_point_closure_of_paracompact {X : Type*} [TopologicalSpace X]
    [ParacompactSpace X] (x : X) : IsCompact (closure ({x} : Set X)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let K := closure ({x} : Set X)
  let W (i : ι) := U i ∪ Kᶜ
  obtain ⟨a,ha⟩ := mem_iUnion.mp (hc (subset_closure (mem_singleton x)))
  have hw : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases h : y ∈ K
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hc h)
      exact mem_iUnion.mpr ⟨i,.inl hi⟩
    exact mem_iUnion.mpr ⟨a,.inr h⟩
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement W
    (fun i ↦ (ho i).union isClosed_closure.isOpen_compl) hw
  obtain ⟨B,hb,hfin⟩ := hf x
  refine ⟨hfin.toFinset,fun y hy ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv y
  have hx : x ∈ V i := specLE_iff_forall_isOpen.mp hy _ (hvo i) hi
  have hn : (V i ∩ B).Nonempty := ⟨x,hx,mem_of_mem_nhds hb⟩
  exact mem_iUnion₂.mpr ⟨i,by simpa using hn,(hs i hi).resolve_right fun h ↦ h hy⟩

/-- A point closure in the Hofmann–Lawson space extends to arbitrarily large
heights below one. -/
theorem HofmannLawsonSpace.not_paracompactSpace : ¬ParacompactSpace HofmannLawsonSpace := by
  intro h
  obtain ⟨p⟩ := (inferInstance : Nonempty HofmannLawsonSpace)
  have hk := compact_point_closure_of_paracompact p
  obtain ⟨q,hq,he,hm⟩ := exists_max_fibre_of_isCompact hk
    ⟨p,subset_closure (mem_singleton _),rfl⟩
  obtain ⟨z,hz,_,he'⟩ := exists_matching_lowerOpenUnit p.val.1.val
    q.val.2.val.property.1.le q.val.2.val.property.2 le_rfl
  let y : HofmannLawsonSpace := ⟨(p.val.1,z),he'⟩
  have hy : SpecLE y p := specLE_iff.mpr ⟨rfl,(specLE_iff.mp hq).2.trans hz.le⟩
  exact hz.not_ge (hm y hy rfl)

namespace CopiesCoherence

open OpenProblems.Solutions.TbeOp4888

/-- Projecting a locally finite open refinement through the copies gives
a locally finite open refinement downstairs. -/
theorem paracompact_of_copies {X : Type} [TopologicalSpace X] [ParacompactSpace (Copies X)] :
    ParacompactSpace X := by
  classical
  let p := (Copies.base : Copies X → X)
  have hp : IsOpenQuotientMap p := isOpenQuotientMap_base
  constructor
  intro ι U ho hc
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement (fun i ↦ p ⁻¹' U i)
    (fun i ↦ (ho i).preimage hp.continuous) (by rw [← preimage_iUnion,hc,preimage_univ])
  refine ⟨ι,fun i ↦ p '' V i,fun i ↦ hp.isOpenMap _ (hvo i),?_,?_,
    fun i ↦ ⟨i,image_subset_iff.mpr (hs i)⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv (⟨x,0⟩ : Copies X)
    exact mem_iUnion.mpr ⟨i,_,hi,rfl⟩
  intro x
  obtain ⟨B,hb,hfin⟩ := hf ⟨x,0⟩
  obtain ⟨_,⟨A,ha,F,hF,rfl⟩,hx,hb'⟩ := cylinder_basis.mem_nhds_iff.mp hb
  refine ⟨A,ha.mem_nhds hx.1,hfin.subset ?_⟩
  rintro i ⟨_,⟨y,hy,rfl⟩,hA⟩
  obtain ⟨_,⟨W,_,G,hG,rfl⟩,hyw,hw⟩ := cylinder_basis.mem_nhds_iff.mp
    ((hvo i).mem_nhds hy)
  obtain ⟨n,hn⟩ := ((hF.union hG).image Copies.index).exists_notMem
  exact ⟨⟨y.base,n⟩,hw ⟨hyw.1,fun h ↦ hn ⟨_,.inr h,rfl⟩⟩,
    hb' ⟨hA,fun h ↦ hn ⟨_,.inl h,rfl⟩⟩⟩

/-- The copies are not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_paracompactSpace paracompact_of_copies

end CopiesCoherence

namespace BranchingChains

open Point

/-- Any neighbourhood meets infinitely many members of a refinement
separating the bottom points. -/
theorem not_paracompactSpace : ¬ ParacompactSpace Point := by
  intro h
  let U (s : Finset ℕ) := {x | ∀ t, x = pt t 0 → t = s}
  have ho (s) : IsOpen (U s) := by
    refine ⟨fun a ha b hab ↦ ?_, fun t _ ↦ ⟨1,by simp [U]⟩⟩
    rintro t rfl
    cases a with
    | tip _ => exact hab.elim
    | pt u n =>
      obtain ⟨rfl,hn⟩ := hab
      exact ha _ (congrArg (pt u) (Nat.eq_zero_of_le_zero hn))
  have hc : (⋃ s, U s) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨index x,?_⟩
    rintro s rfl
    rfl
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho hc
  obtain ⟨W,hw,hfin⟩ := hf (tip ∅)
  obtain ⟨B,hb,hbo,hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨t,ht,n,hn⟩ := spread hbo ⟨_,hx⟩ _ hfin
  obtain ⟨s,hv'⟩ := iUnion_eq_univ_iff.mp hv (pt t 0)
  obtain rfl := hs s hv' t rfl
  exact ht ⟨_,(hvo _).1 _ hv' (pt t n) ⟨rfl,Nat.zero_le n⟩,hb hn⟩

end BranchingChains

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.ParaIsolated
section _Consolidated_010

/-!
# Compact subsets and paracompactness in non-Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A compact set together with isolated points gives a paracompact space. -/
theorem paracompactSpace_of_compact_and_isolated {K : Set X} (hK : IsCompact K)
    (hiso : ∀ x ∉ K, IsOpen ({x} : Set X)) : ParacompactSpace X := by
  refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
  obtain ⟨t, htU, htf, hKt⟩ := hK.elim_finite_subcover_image (c := id) hUo
    (by simp only [id, ← sUnion_eq_biUnion, hU, subset_univ])
  simp only [id] at hKt
  have hcov : ∀ x, ∃ u ∈ U, x ∈ u := fun x ↦ mem_sUnion.1 (hU.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  choose u hu hxu using hcov
  set W := ⋃₀ t
  have hKW : K ⊆ W := by simp only [W, sUnion_eq_biUnion]; exact hKt
  have hWo : IsOpen W := isOpen_sUnion fun v hv ↦ hUo v (htU hv)
  refine ⟨t ∪ (fun x ↦ {x}) '' Wᶜ, ?_, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨x, hx, rfl⟩)
    · exact hUo v (htU hv)
    · exact hiso x fun h ↦ hx (hKW h)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
      exact mem_sUnion.2 ⟨v, Or.inl hv, hxv⟩
    · exact mem_sUnion.2 ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · refine locallyFinite_subtype_iff.2 fun x ↦ ?_
    by_cases hx : x ∈ W
    · refine ⟨W, hWo.mem_nhds hx, htf.subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvW⟩
      · exact hv
      · exact absurd (singleton_inter_nonempty.1 hvW) hy
    · refine ⟨{x}, (hiso x fun h ↦ hx (hKW h)).mem_nhds rfl, (htf.insert {x}).subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvx⟩
      · exact Or.inr hv
      · obtain ⟨z, hzy, hzx⟩ := hvx
        rw [mem_singleton_iff] at hzy hzx
        subst hzy hzx
        exact Or.inl rfl
  · rintro v (hv | ⟨x, -, rfl⟩)
    · exact ⟨v, htU hv, subset_rfl⟩
    · exact ⟨u x, hu x, singleton_subset_iff.2 (hxu x)⟩


/-- A paracompact space with a dense compact subset is compact. -/
theorem compactSpace_of_dense_compact [ParacompactSpace X] {K : Set X}
    (hk : IsCompact K) (hd : Dense K) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
  refine ⟨(hf.finite_nonempty_inter_compact hk).toFinset,fun x _ ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
  obtain ⟨y,hy,hy'⟩ := hd.exists_mem_open (hvo i) ⟨x,hi⟩
  exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ K).Nonempty from ⟨y,hy',hy⟩),hs i hi⟩

/-- The two exceptional points are compact. -/
theorem CrossFan.paracompactSpace : ParacompactSpace CrossFan := by
  apply paracompactSpace_of_compact_and_isolated
    (show IsCompact ({CrossFan.p,CrossFan.q} : Set CrossFan) from (by simp))
  intro x h
  cases x <;> simp_all [CrossFan.open_pt]

/-- The non-isolated copy has its cofinite topology. -/
theorem UltrafilterCofinite.paracompactSpace : ParacompactSpace UltrafilterCofinite := by
  apply paracompactSpace_of_compact_and_isolated (UltrafilterCofinite.compact_core univ)
  rintro (n|n) h
  · exact (h (mem_image_of_mem _ (mem_univ n))).elim
  exact UltrafilterCofinite.open_isolated n

open Filter
namespace ColumnLimitGrid

/-- The grid with its corner is compact and dense, but the full space is not compact. -/
theorem not_paracompactSpace : ¬ParacompactSpace ColumnLimitGrid := by
  intro h
  have ht : Tendsto grid cofinite (𝓝 corner) := tendsto_nhds.mpr fun _ hu ↦ hu.1
  apply not_compactSpace
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (_|n|p)
  · exact subset_closure (mem_insert _ _)
  case grid => exact subset_closure (mem_insert_of_mem _ (mem_range_self p))
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨i,hi⟩ := (hu.2 _ hx).exists
  exact ⟨_,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end ColumnLimitGrid

namespace Spaces.WilanskyUltrafilterSpace

/-- The naturals with their cofinite limit form a dense compact subspace. -/
theorem not_paracompactSpace : ¬ParacompactSpace Space := by
  intro h
  have ht : Tendsto nat cofinite (𝓝 (tip none)) := tendsto_nhds.mpr fun _ hu ↦ hu none
  apply not_compact
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (n|l)
  · exact subset_closure (mem_insert_of_mem _ (mem_range_self n))
  apply mem_closure_iff.mpr
  intro U hu hx
  have : NeBot (traceFilter l) := by cases l <;> unfold traceFilter <;> infer_instance
  obtain ⟨i,hi⟩ := Filter.nonempty_of_mem (hu l hx)
  exact ⟨nat i,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end Spaces.WilanskyUltrafilterSpace

namespace CodedCylinderSpace

/-- Every neighbourhood of the empty word is dense. -/
theorem not_paracompactSpace : ¬ParacompactSpace Point := by
  intro h
  apply not_weaklyLocallyCompactSpace
  have : CompactSpace Point := by
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
    obtain ⟨W,hw,hfin⟩ := hf root
    obtain ⟨B,hb,ho',hr⟩ := mem_nhds_iff.mp hw
    refine ⟨hfin.toFinset,fun x _ ↦ ?_⟩
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
    obtain ⟨y,hy,hv'⟩ := root_meets ho' hr (hvo i) ⟨x,hi⟩
    exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ W).Nonempty from ⟨y,hv',hb hy⟩),hs i hi⟩
  infer_instance

end CodedCylinderSpace

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.ParaOrigins
section _Consolidated_011

/-!
# Paracompact powers of spaces with finitely many origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- If a compact parameter space continuously enumerates the fibres over a
paracompact base, the total space is paracompact. -/
theorem paracompact_of_compact_parameter {X Y K : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace K] [ParacompactSpace X] [CompactSpace K]
    (p : Y → X) (hp : Continuous p) (f : X × K → Y) (hf : Continuous f)
    (he : ∀ y, ∃ k, f (p y, k) = y) : ParacompactSpace Y := by
  classical
  constructor
  intro ι U ho hc
  have step (x : X) : ∃ F : Finset ι, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      p ⁻¹' W ⊆ ⋃ i ∈ F, U i := by
    have hcov : {x} ×ˢ (univ : Set K) ⊆ ⋃ i, f ⁻¹' U i := by
      rw [← preimage_iUnion,hc,preimage_univ]; exact subset_univ _
    obtain ⟨F,hF⟩ := (isCompact_singleton.prod isCompact_univ).elim_finite_subcover _
      (fun i ↦ (ho i).preimage hf) hcov
    obtain ⟨A,B,ha,_,hx,hb,hs⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
      (isOpen_biUnion fun i _ ↦ (ho i).preimage hf) hF
    refine ⟨F,A,ha,hx (mem_singleton _),fun y hy ↦ ?_⟩
    obtain ⟨k,hk⟩ := he y
    obtain ⟨i,hi,hmem⟩ := mem_iUnion₂.mp (hs (show (p y, k) ∈ A ×ˢ B from ⟨hy,hb trivial⟩))
    exact mem_iUnion₂.mpr ⟨i,hi,hk ▸ (show f (p y, k) ∈ U i from hmem)⟩
  choose F W hw hx hs using step
  obtain ⟨V,hvo,hv,hf',hsub⟩ := precise_refinement W hw
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,hx x⟩)
  let G (i : ι) := U i ∩ p ⁻¹' (⋃ x, ⋃ (_ : i ∈ F x), V x)
  refine ⟨ι,G,fun i ↦ (ho i).inter ((isOpen_iUnion fun x ↦
    isOpen_iUnion fun _ ↦ hvo x).preimage hp), ?_, ?_, fun i ↦ ⟨i, inter_subset_left⟩⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x,hx⟩ := iUnion_eq_univ_iff.mp hv (p y)
    obtain ⟨i,hi,hyi⟩ := mem_iUnion₂.mp (hs x (show y ∈ p ⁻¹' W x from hsub x hx))
    exact mem_iUnion.mpr ⟨i,hyi,mem_iUnion₂.mpr ⟨x,hi,hx⟩⟩
  intro y
  obtain ⟨A,ha,hfin⟩ := hf' (p y)
  refine ⟨p ⁻¹' A,hp.continuousAt.preimage_mem_nhds ha,
    (hfin.biUnion fun x _ ↦ (F x).finite_toSet).subset ?_⟩
  rintro i ⟨z,⟨_,hz⟩,hza⟩
  obtain ⟨x,hi,hv⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨x,⟨p z,hv,hza⟩,hi⟩

namespace WithOrigins

/-- Splitting a point finitely many times preserves paracompactness of a power. -/
theorem paracompact_power {X : Type*} [TopologicalSpace X] {I J : Type*} [Finite I]
    {p : X} [ParacompactSpace (J → X)] : ParacompactSpace (J → WithOrigins X p I) := by
  let _ : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  let P (y : J → WithOrigins X p I) := fun j ↦ proj (y j)
  let g (z : X × I) : WithOrigins X p I := mk z.1 z.2
  have hg : Continuous g := continuous_prod_of_discrete_right.mpr fun i ↦ continuous_chart i
  let f (z : (J → X) × (J → I)) := fun j ↦ g (z.1 j,z.2 j)
  have hp : Continuous P := continuous_pi fun j ↦ continuous_proj.comp (continuous_apply j)
  have hf : Continuous f := continuous_pi fun j ↦ hg.comp
    (((continuous_apply j).comp continuous_fst).prodMk ((continuous_apply j).comp continuous_snd))
  refine paracompact_of_compact_parameter P hp f hf fun y ↦ ?_
  choose x i h using fun j ↦ exists_mk (y j)
  refine ⟨i,funext fun j ↦ ?_⟩
  change mk (proj (y j)) (i j) = y j
  rw [← h j,proj_mk]

end WithOrigins

/-- The countable product of the line with two origins is paracompact. -/
theorem LineWithOrigins.paracompact_countable_power : ParacompactSpace (ℕ → LineWithOrigins Bool) :=
  have : ParacompactSpace (ℕ → ℝ) := paracompactSpace_of_pseudoMetrizableSpace
  WithOrigins.paracompact_power

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.RadialTests
section _Consolidated_012

/-!
# Pseudoradiality tests on two spaces with exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open RadialMore

/-- If at most one point is nonisolated, pseudoradiality implies radiality. -/
theorem radial_of_single_exception {X : Type*} [TopologicalSpace X]
    (p : X) (ho : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (h : Pseudo X) : RadialSpace X := by
  classical
  constructor
  intro A x hx
  by_contra hn
  have hxa : x ∉ A := by
    intro hm
    let S : Set X := {x}
    have : Nonempty S := ⟨⟨x, rfl⟩⟩
    let : LinearOrder S := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT S := IsWellOrder.wf (r := WellOrderingRel)
    refine hn ⟨S, inferInstance, inferInstance, inferInstance, singleton_subset_iff.mpr hm, ?_⟩
    exact tendsto_const_nhds.congr (fun i ↦ (show i.val = x from i.property).symm)
  have hxp : x = p := by
    by_contra hx'
    obtain ⟨y, he, hy⟩ := mem_closure_iff.mp hx _ (ho _ hx') rfl
    exact hxa ((show y = x from he) ▸ hy)
  subst p
  refine hxa (closure_minimal Subset.rfl (h.out A ?_) hx)
  intro S _ _ _ hs y ht
  by_cases hy : y = x
  · subst y
    exact (hn ⟨S, inferInstance, inferInstance, inferInstance, hs, ht⟩).elim
  obtain ⟨i, hi⟩ := (ht.eventually ((ho _ hy).eventually_mem rfl)).exists
  exact (show (i : X) = y from hi) ▸ hs i.property

namespace OmegaOneOmegaTwoPSpace

/-- The two-cardinal P-space has no other nonisolated point that could detect nonclosedness. -/
theorem not_pseudo : ¬Pseudo OmegaOneOmegaTwoPSpace := by
  apply mt (radial_of_single_exception pt _) not_radialSpace
  rintro (_ | ⟨a, b⟩) h
  · exact (h rfl).elim
  exact (isClopen_pair_singleton a b).isOpen

end OmegaOneOmegaTwoPSpace

namespace FiniteSupportScott

open Space

/-- The finite supports are radially closed although the full point lies in their closure. -/
theorem not_pseudo : ¬Pseudo Space := by
  intro h
  have hc : ChainClosed (range fin) := by
    intro S _ _ _ hs x ht
    cases x with
    | fin F => exact mem_range_self _
    | miss r =>
      obtain ⟨s, he⟩ := (ht.eventually ((open_miss r).eventually_mem rfl)).exists
      obtain ⟨F, hf⟩ := hs s.property
      exact Space.noConfusion (hf.trans (show s.val = miss r from he))
    | full =>
      have all (r : ℝ) : ∃ i : S, ∀ j ≥ i, r ∈ support (j : Space) :=
        eventually_atTop.mp (ht.eventually ((coordinate r).eventually_mem (mem_univ r)))
      choose i hi using all
      have count : (⋃ n : ℕ, support (i n).val).Countable := by
        apply countable_iUnion
        intro n
        obtain ⟨F, he⟩ := hs (i n).property
        rw [← he]
        exact F.countable_toSet
      obtain ⟨r, _, hr⟩ := not_subset.mp (fun hsub ↦ not_countable_univ (count.mono hsub))
      obtain ⟨F, he⟩ := hs (i r).property
      exfalso
      apply infinite_range_of_injective (Nat.cast_injective (R := ℝ))
      apply F.finite_toSet.subset
      rintro _ ⟨n, rfl⟩
      have hle : i n ≤ i r := le_of_not_ge fun hge ↦ hr (mem_iUnion.mpr ⟨n, hi r _ hge⟩)
      have hn := hi n _ hle
      rw [← he] at hn
      exact hn
  obtain ⟨F, hn⟩ := (op.mp (h.out _ hc).isOpen_compl).2 (by simp)
  exact hn (mem_range_self _)

end FiniteSupportScott

end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.TriageBatch8Theorems
section _Consolidated_013

/-!
# Triage batch 8 theorems

Formalizations resolving implication candidates from open-problem triage batch 8:

* `TopologyByExample.omegaOne_not_finitelyManyOrbits`: the first uncountable ordinal `ω₁`
  has infinitely many autohomeomorphism orbits (witnessed by Cantor–Bendixson derived sets
  at `ω^n`), refuting that `T₀` countable dense homogeneous spaces have finitely many orbits.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample

universe u

/-- The `n`-th iterated Cantor–Bendixson derived set of a topological space. -/
def cbDerived (X : Type u) [TopologicalSpace X] : ℕ → Set X
  | 0 => Set.univ
  | n + 1 => {x ∈ cbDerived X n | x ∈ closure (cbDerived X n \ {x})}

/-- Autohomeomorphisms preserve every finite Cantor–Bendixson derived set. -/
theorem mem_cbDerived_iff_of_homeomorph {X : Type u} [TopologicalSpace X] (h : X ≃ₜ X) :
    ∀ n x, h x ∈ cbDerived X n ↔ x ∈ cbDerived X n
  | 0, _ => Iff.rfl
  | n + 1, x => by
    have ih : h '' cbDerived X n = cbDerived X n := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact (mem_cbDerived_iff_of_homeomorph h n z).2 hz
      · intro hy
        exact ⟨h.symm y, (mem_cbDerived_iff_of_homeomorph h n (h.symm y)).1 (by simpa using hy),
          by simp⟩
    have hdiff : h '' (cbDerived X n \ {x}) = cbDerived X n \ {h x} := by
      rw [Set.image_sdiff h.injective, ih, Set.image_singleton]
    have hcl : h x ∈ closure (cbDerived X n \ {h x}) ↔ x ∈ closure (cbDerived X n \ {x}) := by
      rw [← hdiff, ← h.image_closure, h.injective.mem_set_image]
    exact and_congr (mem_cbDerived_iff_of_homeomorph h n x) hcl

/-- Cantor–Bendixson derived sets are nested downward. -/
theorem cbDerived_antitone {X : Type u} [TopologicalSpace X] :
    Antitone (cbDerived X) :=
  antitone_nat_of_succ_le fun _ _ hx ↦ hx.1

private theorem ord_mul_pos {a b : Ordinal.{0}} (ha : 0 < a) (hb : 0 < b) : 0 < a * b :=
  pos_iff_ne_zero.2 (mul_ne_zero ha.ne' hb.ne')

private theorem ord_mul_lt_mul_left {a b c : Ordinal.{0}} (ha : 0 < a) (hbc : b < c) :
    a * b < a * c :=
  (Ordinal.isNormal_mul_right ha).strictMono hbc

private theorem ord_mul_le_mul_left {a b c : Ordinal.{0}} (hbc : b ≤ c) :
    a * b ≤ a * c := by
  by_cases ha : a = 0
  · simp [ha]
  · exact (Ordinal.isNormal_mul_right (pos_iff_ne_zero.2 ha)).monotone hbc

private theorem ord_add_lt_add_left {a b c : Ordinal.{0}} (hbc : b < c) :
    a + b < a + c :=
  (Ordinal.isNormal_add_right a).strictMono hbc

private theorem omega0_pow_lt_omega_one : ∀ n : ℕ, (ω : Ordinal.{0}) ^ n < ω₁
  | 0 => by
    have h01 : (ω : Ordinal.{0}) < ω₁ := by
      rw [← Ordinal.omega_zero]
      exact Ordinal.omega_strictMono (by norm_num : (0 : Ordinal) < 1)
    simpa using Ordinal.one_lt_omega0.trans h01
  | n + 1 => by
    rw [pow_succ]
    have h1 : ((ω : Ordinal.{0}) ^ n).card < Cardinal.aleph 1 := by
      rw [← Cardinal.lt_ord, Cardinal.ord_aleph]
      exact omega0_pow_lt_omega_one n
    have h2 : (ω : Ordinal.{0}).card < Cardinal.aleph 1 := by
      rw [Ordinal.card_omega0]
      exact Cardinal.aleph0_lt_aleph_one
    have hmul : ((ω : Ordinal.{0}) ^ n * ω).card < Cardinal.aleph 1 := by
      rw [Ordinal.card_mul]
      exact Cardinal.mul_lt_of_lt Cardinal.aleph0_lt_aleph_one.le h1 h2
    rwa [← Cardinal.lt_ord, Cardinal.ord_aleph] at hmul

private theorem omega0_pow_pos (n : ℕ) : (0 : Ordinal.{0}) < (ω : Ordinal.{0}) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ]
    exact ord_mul_pos ih Ordinal.omega0_pos

private theorem exists_omega0_mul_of_isSuccLimit {a : Ordinal.{0}} (ha : Order.IsSuccLimit a) :
    ∃ q : Ordinal.{0}, 0 < q ∧ a = ω * q := by
  have hmod : a % ω = 0 := by
    by_contra hne
    have hlt : a % ω < ω := Ordinal.mod_lt a Ordinal.omega0_ne_zero
    obtain ⟨k, hk⟩ := Ordinal.lt_omega0.1 hlt
    rcases k with _ | k
    · exact hne (by simpa using hk)
    · have hdiv := Ordinal.div_add_mod a ω
      have heq : a = Order.succ (ω * (a / ω) + (k : Ordinal)) := by
        rw [Order.succ_eq_add_one, add_assoc, ← Nat.cast_succ, ← hk, hdiv]
      exact Order.not_isSuccLimit_succ (ω * (a / ω) + (k : Ordinal)) (heq ▸ ha)
  refine ⟨a / ω, ?_, ?_⟩
  · by_contra hq
    have hq0 : a / ω = 0 := le_antisymm (not_lt.1 hq) zero_le
    have ha0 : a = 0 := by
      have := Ordinal.div_add_mod a ω
      rw [hq0, mul_zero, zero_add, hmod] at this
      exact this.symm
    exact ha.ne_bot ha0
  · have := Ordinal.div_add_mod a ω
    rw [hmod, add_zero] at this
    exact this.symm

private theorem isSuccLimit_omega0_mul {q : Ordinal.{0}} (hq : 0 < q) :
    Order.IsSuccLimit ((ω : Ordinal.{0}) * q) := by
  refine ⟨fun hmin ↦ not_lt_of_ge (hmin zero_le) (ord_mul_pos Ordinal.omega0_pos hq), ?_⟩
  intro c hc
  have hlt : c < ω * q := hc.lt
  have hdiv_lt : c / ω < q := by
    by_contra hge
    have hle : ω * q ≤ c :=
      (ord_mul_le_mul_left (not_lt.1 hge)).trans (Ordinal.mul_div_le c ω)
    exact not_le_of_gt hlt hle
  have hmod_lt : c % ω < ω := Ordinal.mod_lt c Ordinal.omega0_ne_zero
  have hmod_succ : c % ω + 1 < ω := by
    rw [← Order.succ_eq_add_one]
    exact Ordinal.isSuccLimit_omega0.succ_lt hmod_lt
  have hsucc_lt : Order.succ c < ω * q := by
    rw [Order.succ_eq_add_one]
    calc c + 1
        = ω * (c / ω) + (c % ω + 1) := by rw [← add_assoc, Ordinal.div_add_mod]
      _ < ω * (c / ω) + ω := ord_add_lt_add_left hmod_succ
      _ = ω * (c / ω + 1) := by rw [mul_add, mul_one]
      _ = ω * Order.succ (c / ω) := by rw [Order.succ_eq_add_one]
      _ ≤ ω * q := ord_mul_le_mul_left (Order.succ_le_of_lt hdiv_lt)
  exact not_le_of_gt hsucc_lt (hc.succ_eq.symm ▸ le_rfl)

private theorem toOrd_bot : (⊥ : OmegaOne).toOrd = 0 := by
  change (OmegaOne.mk.symm (OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩) : Ordinal.{0}) = 0
  simp

private theorem exists_Ioc_subset_of_isOpen {x : OmegaOne} {U : Set OmegaOne}
    (hUo : IsOpen U) (hxU : x ∈ U) (hnebot : x ≠ ⊥) :
    ∃ a : OmegaOne, a < x ∧ Set.Ioc a x ⊆ U := by
  obtain ⟨a, b, ⟨hax, hxb⟩, hab⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨⊥, bot_lt_iff_ne_bot.2 hnebot⟩
      ⟨Order.succ x, Order.lt_succ x⟩).1 (hUo.mem_nhds hxU)
  exact ⟨a, hax, fun z hz ↦ hab ⟨hz.1, lt_of_le_of_lt hz.2 hxb⟩⟩

private theorem mem_cbDerived_omegaOne_succ (n : ℕ) (x : OmegaOne) :
    x ∈ cbDerived OmegaOne (n + 1) ↔
      ∃ q : Ordinal.{0}, 0 < q ∧ x.toOrd = (ω : Ordinal.{0}) ^ (n + 1) * q := by
  induction n generalizing x with
  | zero =>
    simp only [cbDerived, mem_ofPred_eq, mem_univ, true_and]
    constructor
    · intro hx
      have hlim : Order.IsSuccLimit x.toOrd := by
        by_contra hnot
        by_cases hx0 : x.toOrd = 0
        · have hxbot : x = ⊥ := OmegaOne.toOrd_injective (hx0.trans toOrd_bot.symm)
          have hopen : IsOpen ({x} : Set OmegaOne) := by
            rw [hxbot]
            have : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iic ⊥ := by ext z; simp
            rw [this]
            exact OmegaOne.isOpen_Iic ⊥
          rw [mem_closure_iff] at hx
          obtain ⟨y, hyU, hy⟩ := hx {x} hopen rfl
          exact hy.2 hyU
        · rcases Ordinal.zero_or_succ_or_isSuccLimit x.toOrd with h0 | ⟨b, hb⟩ | hlim'
          · exact hx0 h0
          · have hblt : b < ω₁ :=
              lt_trans (hb ▸ Order.lt_succ b) (OmegaOne.toOrd_lt_omega_one x)
            let y : OmegaOne := OmegaOne.mk ⟨b, hblt⟩
            have hyx : y < x := by
              rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk, ← hb]
              exact Order.lt_succ b
            have hopen : IsOpen (Set.Ioc y x) := isOpen_Ioi.inter (OmegaOne.isOpen_Iic x)
            have hsub : Set.Ioc y x = {x} := by
              ext z
              simp only [mem_Ioc, mem_singleton_iff]
              constructor
              · rintro ⟨hyz, hzx⟩
                apply le_antisymm hzx
                rw [← OmegaOne.toOrd_le_toOrd, ← hb]
                have : b < z.toOrd := by
                  simpa [y] using OmegaOne.toOrd_lt_toOrd.2 hyz
                exact Order.succ_le_of_lt this
              · rintro rfl
                exact ⟨hyx, le_rfl⟩
            rw [hsub] at hopen
            rw [mem_closure_iff] at hx
            obtain ⟨z, hzU, hz⟩ := hx {x} hopen rfl
            exact hz.2 hzU
          · exact hnot hlim'
      obtain ⟨q, hq, hxq⟩ := exists_omega0_mul_of_isSuccLimit hlim
      exact ⟨q, hq, by simpa using hxq⟩
    · rintro ⟨q, hq, hx⟩
      have hx' : x.toOrd = ω * q := by simpa using hx
      have hlim : Order.IsSuccLimit x.toOrd := hx' ▸ isSuccLimit_omega0_mul hq
      rw [mem_closure_iff]
      intro U hUo hxU
      have hnebot : x ≠ ⊥ := fun hbot ↦ hlim.ne_bot (hbot ▸ toOrd_bot)
      obtain ⟨a, hax, hsub⟩ := exists_Ioc_subset_of_isOpen hUo hxU hnebot
      have hlt : a.toOrd < x.toOrd := OmegaOne.toOrd_lt_toOrd.2 hax
      have hmid : Order.succ a.toOrd < x.toOrd := hlim.succ_lt hlt
      let z : OmegaOne := OmegaOne.mk ⟨Order.succ a.toOrd,
        lt_trans hmid (OmegaOne.toOrd_lt_omega_one x)⟩
      have haz : a < z := by
        rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
        exact Order.lt_succ _
      have hzx : z < x := by
        rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
        exact hmid
      exact ⟨z, hsub ⟨haz, hzx.le⟩, mem_univ z, hzx.ne⟩
  | succ n ih =>
    constructor
    · intro hx
      obtain ⟨q, hq, hxq⟩ := (ih x).1 hx.1
      have hqlim : Order.IsSuccLimit q := by
        by_contra hnot
        rcases Ordinal.zero_or_succ_or_isSuccLimit q with h0 | ⟨b, hb⟩ | hlim'
        · exact hq.ne' h0
        · have hblt : (ω : Ordinal.{0}) ^ (n + 1) * b < x.toOrd := by
            rw [hxq, ← hb]
            exact ord_mul_lt_mul_left (omega0_pow_pos (n + 1)) (Order.lt_succ b)
          let y : OmegaOne := OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (n + 1) * b,
            lt_trans hblt (OmegaOne.toOrd_lt_omega_one x)⟩
          have hyx : y < x := by
            rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
            exact hblt
          have hopen : IsOpen (Set.Ioc y x) := isOpen_Ioi.inter (OmegaOne.isOpen_Iic x)
          have hcl : x ∈ closure (cbDerived OmegaOne (n + 1) \ {x}) := hx.2
          rw [mem_closure_iff] at hcl
          obtain ⟨z, hzIoc, hzcb, hzx⟩ := hcl (Set.Ioc y x) hopen ⟨hyx, le_rfl⟩
          obtain ⟨r, hr, hzr⟩ := (ih z).1 hzcb
          have hrz_lt : r < Order.succ b := by
            by_contra hge
            have hle : Order.succ b ≤ r := not_lt.1 hge
            have : x.toOrd ≤ z.toOrd := by
              rw [hxq, ← hb, hzr]
              exact ord_mul_le_mul_left hle
            exact hzx (le_antisymm hzIoc.2 (OmegaOne.toOrd_le_toOrd.1 this))
          have hrb : r ≤ b := Order.lt_succ_iff.1 hrz_lt
          have hzy : z.toOrd ≤ y.toOrd := by
            rw [hzr, OmegaOne.toOrd_mk]
            exact ord_mul_le_mul_left hrb
          exact not_lt_of_ge (OmegaOne.toOrd_le_toOrd.1 hzy) hzIoc.1
        · exact hnot hlim'
      obtain ⟨r, hr, hqr⟩ := exists_omega0_mul_of_isSuccLimit hqlim
      refine ⟨r, hr, ?_⟩
      rw [hxq, hqr, ← mul_assoc, ← pow_succ]
    · rintro ⟨r, hr, hxr⟩
      have hxr' : x.toOrd = (ω : Ordinal.{0}) ^ (n + 1) * (ω * r) := by
        rw [hxr, pow_succ, mul_assoc]
      refine ⟨(ih x).2 ⟨ω * r, ord_mul_pos Ordinal.omega0_pos hr, hxr'⟩, ?_⟩
      rw [mem_closure_iff]
      intro U hUo hxU
      have hqpos : (0 : Ordinal.{0}) < ω * r := ord_mul_pos Ordinal.omega0_pos hr
      have hxpos : (0 : Ordinal.{0}) < x.toOrd := by
        rw [hxr']
        exact ord_mul_pos (omega0_pow_pos (n + 1)) hqpos
      have hnebot : x ≠ ⊥ := fun hbot ↦ hxpos.ne' (hbot ▸ toOrd_bot)
      obtain ⟨a, hax, hsub⟩ := exists_Ioc_subset_of_isOpen hUo hxU hnebot
      have halt : a.toOrd < (ω : Ordinal.{0}) ^ (n + 1) * (ω * r) :=
        hxr' ▸ OmegaOne.toOrd_lt_toOrd.2 hax
      have hqlim : Order.IsSuccLimit (ω * r) := isSuccLimit_omega0_mul hr
      have hdiv_lt : a.toOrd / (ω : Ordinal.{0}) ^ (n + 1) < ω * r := by
        by_contra hge
        have hle : (ω : Ordinal.{0}) ^ (n + 1) * (ω * r) ≤ a.toOrd :=
          (ord_mul_le_mul_left (not_lt.1 hge)).trans (Ordinal.mul_div_le a.toOrd _)
        exact not_le_of_gt halt hle
      let q' : Ordinal.{0} := Order.succ (a.toOrd / (ω : Ordinal.{0}) ^ (n + 1))
      have hq'lt : q' < ω * r := hqlim.succ_lt hdiv_lt
      have hq'pos : 0 < q' := lt_of_le_of_lt zero_le (Order.lt_succ _)
      have ha_lt_z : a.toOrd < (ω : Ordinal.{0}) ^ (n + 1) * q' := by
        have h1 := Ordinal.div_add_mod a.toOrd ((ω : Ordinal.{0}) ^ (n + 1))
        have h2 := Ordinal.mod_lt a.toOrd (omega0_pow_pos (n + 1)).ne'
        calc a.toOrd
            = (ω : Ordinal.{0}) ^ (n + 1) * (a.toOrd / (ω : Ordinal.{0}) ^ (n + 1)) +
                a.toOrd % (ω : Ordinal.{0}) ^ (n + 1) := h1.symm
          _ < (ω : Ordinal.{0}) ^ (n + 1) * (a.toOrd / (ω : Ordinal.{0}) ^ (n + 1)) +
                (ω : Ordinal.{0}) ^ (n + 1) := ord_add_lt_add_left h2
          _ = (ω : Ordinal.{0}) ^ (n + 1) * q' := by
                rw [show q' = a.toOrd / (ω : Ordinal.{0}) ^ (n + 1) + 1 from
                  Order.succ_eq_add_one _, mul_add, mul_one]
      have hz_lt_x : (ω : Ordinal.{0}) ^ (n + 1) * q' < x.toOrd := by
        rw [hxr']
        exact ord_mul_lt_mul_left (omega0_pow_pos (n + 1)) hq'lt
      let z : OmegaOne := OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (n + 1) * q',
        lt_trans hz_lt_x (OmegaOne.toOrd_lt_omega_one x)⟩
      have haz : a < z := by
        rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
        exact ha_lt_z
      have hzx : z < x := by
        rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
        exact hz_lt_x
      exact ⟨z, hsub ⟨haz, hzx.le⟩, (ih z).2 ⟨q', hq'pos, OmegaOne.toOrd_mk _⟩, hzx.ne⟩

/-- The first uncountable ordinal `ω₁` has infinitely many autohomeomorphism orbits: for each
`n ≥ 1`, the ordinal `ω^n` lies in the `n`-th Cantor–Bendixson derived set but not the
`(n + 1)`-th, so the points `ω^(n + 1)` lie in pairwise distinct orbits. -/
theorem omegaOne_not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace OmegaOne := by
  rintro ⟨hfin⟩
  let p : ℕ → OmegaOne := fun n ↦ OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (n + 1),
    omega0_pow_lt_omega_one (n + 1)⟩
  have hmem : ∀ n, p n ∈ cbDerived OmegaOne (n + 1) := fun n ↦
    (mem_cbDerived_omegaOne_succ n (p n)).2 ⟨1, zero_lt_one, by simp [p]⟩
  have hnotmem : ∀ n, p n ∉ cbDerived OmegaOne (n + 2) := by
    intro n hn
    obtain ⟨q, hq, hqeq⟩ := (mem_cbDerived_omegaOne_succ (n + 1) (p n)).1 hn
    have hqeq' : (ω : Ordinal.{0}) ^ (n + 1) * 1 = (ω : Ordinal.{0}) ^ (n + 1) * (ω * q) := by
      calc (ω : Ordinal.{0}) ^ (n + 1) * 1
          = (p n).toOrd := by simp [p]
        _ = (ω : Ordinal.{0}) ^ (n + 2) * q := hqeq
        _ = (ω : Ordinal.{0}) ^ (n + 1) * (ω * q) := by rw [pow_succ, mul_assoc]
    have h1 : (1 : Ordinal.{0}) = ω * q :=
      (Ordinal.isNormal_mul_right (omega0_pow_pos (n + 1))).strictMono.injective hqeq'
    have h1le : (1 : Ordinal.{0}) ≤ q := by
      simpa [Order.succ_eq_add_one] using Order.succ_le_of_lt hq
    have hle : ω ≤ (1 : Ordinal.{0}) := by
      calc ω = ω * 1 := (mul_one _).symm
        _ ≤ ω * q := ord_mul_le_mul_left h1le
        _ = 1 := h1.symm
    exact not_lt_of_ge hle Ordinal.one_lt_omega0
  have hinj : Function.Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid OmegaOne) (p n)) := by
    intro m n hmn
    obtain ⟨h, hh⟩ := Quotient.exact hmn
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · have hpm : p m ∈ cbDerived OmegaOne (n + 1) :=
        (mem_cbDerived_iff_of_homeomorph h (n + 1) (p m)).1 (hh ▸ hmem n)
      exact (hnotmem m (cbDerived_antitone (Nat.succ_le_of_lt (Nat.succ_lt_succ hlt)) hpm)).elim
    · rfl
    · have hpn : p n ∈ cbDerived OmegaOne (m + 1) := by
        have hpm' : h (p m) ∈ cbDerived OmegaOne (m + 1) :=
          (mem_cbDerived_iff_of_homeomorph h (m + 1) (p m)).2 (hmem m)
        exact hh ▸ hpm'
      exact (hnotmem n (cbDerived_antitone (Nat.succ_le_of_lt (Nat.succ_lt_succ hgt)) hpn)).elim
  have : Finite ℕ := Finite.of_injective _ hinj
  exact not_finite ℕ

end TopologyByExample

end
end _Consolidated_013
