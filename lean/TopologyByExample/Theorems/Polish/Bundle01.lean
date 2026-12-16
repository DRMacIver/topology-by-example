/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Card
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.Polish.Bundle01`

Consolidated from 28 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BaireBranchFamily
section _Consolidated_001

/-!
# The almost disjoint family of branches of `ℕ^{<ω}`

Code the finite sequences of natural numbers by natural numbers. Each `x : ℕ → ℕ` gives the set
`branch x` of codes of its finite prefixes. These sets are infinite, and two distinct branches
share only finitely many prefixes, so they form an almost disjoint family on `ℕ` indexed by the
Baire space `ℕ → ℕ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BaireBranches

open Set

/-- Code of a finite prefix, including its length. -/
def prefixCode (x : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (⟨n, fun i ↦ x i⟩ : Σ n : ℕ, Fin n → ℕ)

/-- A member of the almost disjoint family of all branches through the tree of
finite sequences of natural numbers. -/
def branch (x : ℕ → ℕ) : Set ℕ := range (prefixCode x)

/-- The prefix codes along one branch have distinct lengths. -/
theorem branch_infinite (x : ℕ → ℕ) : (branch x).Infinite := by
  refine infinite_range_of_injective (fun n m h ↦ ?_)
  exact congrArg Sigma.fst (Encodable.encode_injective h)

/-- The first differing digit bounds the lengths of common prefixes. -/
theorem branch_ad {x y : ℕ → ℕ} (hne : x ≠ y) : (branch x ∩ branch y).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ((finite_Iic i).image (prefixCode x)).subset ?_
  rintro k ⟨⟨n, rfl⟩, m, hm⟩
  have he : (⟨m, fun j ↦ y j⟩ : Σ n : ℕ, Fin n → ℕ) = ⟨n, fun j ↦ x j⟩ :=
    Encodable.encode_injective hm
  obtain ⟨rfl, hv⟩ := Sigma.mk.inj he
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun h ↦ hi ?_), rfl⟩
  exact (congrFun (eq_of_heq hv) ⟨i, h⟩).symm

end TopologyByExample.BaireBranches

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BaireRealEmbedding
section _Consolidated_002

/-!
# An explicit real embedding of Baire space

Each natural number is encoded by the binary sequence with exactly that
coordinate true. This embeds the discrete naturals in Cantor space. Applying
the encoding coordinatewise and using the canonical countable-power Cantor
homeomorphism embeds Baire space into the real Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- A natural number encoded by its singleton characteristic sequence. -/
def singletonCode (n k : ℕ) : Bool := decide (n = k)

/-- The singleton characteristic sequences embed the discrete naturals. -/
theorem isEmbedding_singletonCode : IsEmbedding singletonCode := by
  have hi : Function.Injective singletonCode := by
    intro n m h
    have he := congrFun h n
    have hmn : m = n := by simpa [singletonCode] using he.symm
    exact hmn.symm
  refine ⟨isInducing_iff_nhds.mpr (fun n ↦ ?_), hi⟩
  apply le_antisymm
  · have hc : Continuous singletonCode := continuous_of_discreteTopology
    exact (hc.tendsto n).le_comap
  · rw [nhds_discrete ℕ]
    apply le_pure_iff.mpr
    apply mem_comap.mpr
    refine ⟨{u : ℕ → Bool | u n = true}, ?_, ?_⟩
    · have ho : IsOpen {u : ℕ → Bool | u n = true} :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          (show Continuous (fun u : ℕ → Bool ↦ u n) from continuous_apply n)
      exact ho.mem_nhds (by simp [singletonCode])
    · intro m hm
      simpa only [singletonCode, mem_preimage, mem_ofPred_eq, decide_eq_true_eq,
        mem_singleton_iff] using hm

/-- The concrete map of Baire space into the real Cantor set. -/
def baireReal (f : ℕ → ℕ) : ℝ :=
  (cantorSetHomeomorphNatToBool.symm
    (cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n)))).val

/-- The concrete Baire-space code is a topological embedding into the reals. -/
theorem isEmbedding_baireReal : IsEmbedding baireReal := by
  exact IsEmbedding.subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp
    (cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
      (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))))

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BaireUncountableOpen
section _Consolidated_003

/-!
# Open sets in Baire spaces without isolated points are uncountable

In a Baire `T₁` space without isolated points every nonempty open set is uncountable:
the complements of the points of a countable open set are dense open sets, and their
intersection misses it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- In a Baire `T₁` space without isolated points, every nonempty open set is uncountable. -/
theorem notCountableOfIsOpen {X : Type*} [TopologicalSpace X] [BaireSpace X] [T1Space X]
    (hiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hc
  have hd : Dense (⋂ x ∈ U, ({x}ᶜ : Set X)) :=
    dense_biInter_of_isOpen (fun x _ ↦ isOpen_compl_singleton) hc
      (fun x _ ↦ dense_compl_singleton_iff_not_open.2 (hiso x))
  obtain ⟨y, hyU, hy⟩ := hd.inter_open_nonempty U hU hne
  exact (mem_iInter₂.1 hy y hyU) rfl

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BernsteinMeagreReservoir
section _Consolidated_004

/-!
# Meagre sets with continuum many points in every interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology
namespace TopologyByExample.BernsteinMeagreReservoir

/-- Nondegenerate closed connected plane sets. -/
abbrev PlaneContinuum :=
  {C : Set (ℝ × ℝ) // IsClosed C ∧ IsPreconnected C ∧ C.Nontrivial}

/-- A closed totally disconnected real set is nowhere dense. -/
theorem nowhereDense_of_closed_totallyDisconnected {S : Set ℝ}
    (hS : IsClosed S) (ht : IsTotallyDisconnected S) : IsNowhereDense S := by
  rw [IsNowhereDense, hS.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
  have hsub : Metric.ball x r ⊆ S := hball.trans interior_subset
  have he := ht _ hsub Metric.isPreconnected_ball
    (Metric.mem_ball_self hr)
    (show x + r / 2 ∈ Metric.ball x r from by
      rw [Metric.mem_ball, Real.dist_eq]
      have : |x + r / 2 - x| = r / 2 := by rw [add_sub_cancel_left, abs_of_pos (half_pos hr)]
      rw [this]
      exact half_lt_self hr)
  linarith

/-- The middle-thirds Cantor set is totally disconnected. -/
theorem totallyDisconnected_cantorSet : IsTotallyDisconnected cantorSet := by
  have : TotallyDisconnectedSpace cantorSet :=
    cantorSetHomeomorphNatToBool.isEmbedding.isTotallyDisconnected_range.mp
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  exact totallyDisconnectedSpace_subtype_iff.mp this

/-- Rational intervals index the scaled copies. -/
abbrev IntervalIndex := {p : ℚ × ℚ // p.1 < p.2}

/-- The affine map placing the Cantor set inside a rational interval. -/
def affine (p : IntervalIndex) : ℝ ≃ₜ ℝ :=
  (Homeomorph.mulLeft₀ ((p.val.2 : ℝ) - p.val.1)
    (sub_ne_zero.mpr (by exact_mod_cast ne_of_gt p.property))).trans
    (Homeomorph.addLeft (p.val.1 : ℝ))

/-- One scaled compact copy of the Cantor set. -/
def copy (p : IntervalIndex) : Set ℝ := affine p '' cantorSet

/-- The countable union of all rationally scaled Cantor copies. -/
def realReservoir : Set ℝ := ⋃ p : IntervalIndex, copy p

/-- Each scaled copy is nowhere dense. -/
theorem nowhereDense_copy (p : IntervalIndex) : IsNowhereDense (copy p) := by
  apply nowhereDense_of_closed_totallyDisconnected
  · exact (isCompact_cantorSet.image (affine p).continuous).isClosed
  · exact (affine p).isEmbedding.isTotallyDisconnected_image.mpr totallyDisconnected_cantorSet

/-- The real reservoir is meagre. -/
theorem isMeagre_realReservoir : IsMeagre realReservoir :=
  isMeagre_iUnion fun p ↦ (nowhereDense_copy p).isMeagre

/-- Every scaled copy has cardinality continuum. -/
theorem cardinal_copy (p : IntervalIndex) : #(copy p) = continuum := by
  rw [copy, mk_image_eq (affine p).injective,
    mk_congr cantorSetHomeomorphNatToBool.toEquiv]
  simp only [mk_arrow, mk_bool, mk_nat, lift_ofNat, lift_aleph0, two_power_aleph0]

/-- A scaled copy lies in its indexing closed interval. -/
theorem copy_subset_interval (p : IntervalIndex) :
    copy p ⊆ Icc (p.val.1 : ℝ) (p.val.2 : ℝ) := by
  rintro z ⟨x, hx, rfl⟩
  have hx' := cantorSet_subset_unitInterval hx
  have hp : (p.val.1 : ℝ) < p.val.2 := by exact_mod_cast p.property
  change (p.val.1 : ℝ) ≤ p.val.1 + (p.val.2 - p.val.1) * x ∧
    p.val.1 + (p.val.2 - p.val.1) * x ≤ p.val.2
  constructor <;> nlinarith [hx'.1, hx'.2]

/-- Every nonempty real open interval contains continuum many reservoir points. -/
theorem cardinal_inter_interval {a b : ℝ} (hab : a < b) :
    #↥(realReservoir ∩ Ioo a b) = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
  obtain ⟨r, hqr, hrb⟩ := exists_rat_btwn hqb
  let p : IntervalIndex := ⟨(q, r), by exact_mod_cast hqr⟩
  have hsub : copy p ⊆ realReservoir ∩ Ioo a b := by
    intro z hz
    have hi := copy_subset_interval p hz
    refine ⟨mem_iUnion.mpr ⟨p, hz⟩, ?_, ?_⟩
    · exact haq.trans_le hi.1
    · exact hi.2.trans_lt hrb
  rw [← cardinal_copy p]
  exact mk_le_mk_of_subset hsub

/-- The plane reservoir consists of the horizontal and vertical lines with
reservoir coordinates. -/
def planeReservoir : Set (ℝ × ℝ) :=
  Prod.fst ⁻¹' realReservoir ∪ Prod.snd ⁻¹' realReservoir

/-- The plane reservoir is meagre. -/
theorem isMeagre_planeReservoir : IsMeagre planeReservoir := by
  exact (isMeagre_realReservoir.preimage_of_isOpenMap continuous_fst isOpenMap_fst).union
    (isMeagre_realReservoir.preimage_of_isOpenMap continuous_snd isOpenMap_snd)

/-- A nonconstant real projection of a continuum supplies continuum many
points in the plane reservoir. -/
theorem cardinal_inter_of_projection (C : PlaneContinuum)
    (f : (ℝ × ℝ) → ℝ) (hf : Continuous f)
    (hres : f ⁻¹' realReservoir ⊆ planeReservoir)
    {x y : ℝ × ℝ} (hx : x ∈ C.val) (hy : y ∈ C.val) (hxy : f x < f y) :
    #↥(C.val ∩ planeReservoir) = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have hi : Icc (f x) (f y) ⊆ f '' C.val :=
    (C.property.2.1.image f hf.continuousOn).Icc_subset
      (mem_image_of_mem f hx) (mem_image_of_mem f hy)
  have hsub : realReservoir ∩ Ioo (f x) (f y) ⊆ f '' (C.val ∩ planeReservoir) := by
    intro z hz
    obtain ⟨w, hw, rfl⟩ := hi (Ioo_subset_Icc_self hz.2)
    exact ⟨w, ⟨hw, hres hz.1⟩, rfl⟩
  have hle := mk_le_mk_of_subset hsub
  rw [cardinal_inter_interval hxy] at hle
  exact hle.trans mk_image_le

/-- Every nondegenerate closed connected plane set has continuum many reservoir points. -/
theorem cardinal_inter_continuum (C : PlaneContinuum) :
    #↥(C.val ∩ planeReservoir) = continuum := by
  obtain ⟨x, hx, y, hy, hxy⟩ := C.property.2.2
  by_cases hfst : x.1 = y.1
  · have hsnd : x.2 ≠ y.2 := fun h ↦ hxy (Prod.ext hfst h)
    rcases lt_or_gt_of_ne hsnd with h | h
    · exact cardinal_inter_of_projection C Prod.snd continuous_snd
        (fun _ hz ↦ Or.inr hz) hx hy h
    · exact cardinal_inter_of_projection C Prod.snd continuous_snd
        (fun _ hz ↦ Or.inr hz) hy hx h
  · rcases lt_or_gt_of_ne hfst with h | h
    · exact cardinal_inter_of_projection C Prod.fst continuous_fst
        (fun _ hz ↦ Or.inl hz) hx hy h
    · exact cardinal_inter_of_projection C Prod.fst continuous_fst
        (fun _ hz ↦ Or.inl hz) hy hx h

/-- The meagre plane set meets each nondegenerate closed connected set in
continuum many points. -/
theorem reservoir_properties : IsMeagre planeReservoir ∧
    ∀ C : PlaneContinuum, #↥(C.val ∩ planeReservoir) = continuum :=
  ⟨isMeagre_planeReservoir, cardinal_inter_continuum⟩

/-- A closed nowhere dense set stays nowhere dense in a dense subspace. -/
theorem nowhereDense_preimage_dense {X : Type*} [TopologicalSpace X]
    {S F : Set X} (hS : Dense S) (hF : IsClosed F) (hn : IsNowhereDense F) :
    IsNowhereDense (((↑) : S → X) ⁻¹' F) := by
  rw [IsNowhereDense, (hF.preimage continuous_subtypeVal).closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨U, hU, he⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp
    (isOpen_interior : IsOpen (interior (((↑) : S → X) ⁻¹' F)))
  have hxU : x.val ∈ U := by
    change x ∈ ((↑) : S → X) ⁻¹' U
    rwa [he]
  have hd : Dense Fᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    simpa [IsNowhereDense, hF.closure_eq] using hn
  obtain ⟨z, hzU, hzF⟩ := hd.inter_open_nonempty U hU ⟨x.val, hxU⟩
  obtain ⟨w, hw, hwS⟩ := hS.inter_open_nonempty (U ∩ Fᶜ)
    (hU.inter hF.isOpen_compl) ⟨z, hzU, hzF⟩
  have hwI : (⟨w, hwS⟩ : S) ∈ interior (((↑) : S → X) ⁻¹' F) := by
    rw [← he]
    exact hw.1
  have hwF : (⟨w, hwS⟩ : S) ∈ ((↑) : S → X) ⁻¹' F := interior_subset hwI
  exact hw.2 hwF

/-- A dense subspace contained in a meagre ambient set is meagre in itself. -/
theorem meagre_univ_of_dense_subset {X : Type*} [TopologicalSpace X]
    {S M : Set X} (hS : Dense S) (hM : IsMeagre M) (hSM : S ⊆ M) :
    IsMeagre (univ : Set S) := by
  obtain ⟨T, hT, hTc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  apply isMeagre_iff_countable_union_isNowhereDense.mpr
  refine ⟨(fun F : Set X ↦ ((↑) : S → X) ⁻¹' closure F) '' T, ?_, hTc.image _, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact nowhereDense_preimage_dense hS isClosed_closure (hT F hF).closure
  · intro x _
    obtain ⟨F, hF, hxF⟩ := hcover (hSM x.property)
    exact mem_sUnion.mpr ⟨_, ⟨F, hF, rfl⟩, subset_closure hxF⟩

end TopologyByExample.BernsteinMeagreReservoir

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BernsteinRecursion
section _Consolidated_005

/-!
# Paired Bernstein recursion of length continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Ordinal
namespace TopologyByExample.BernsteinRecursion

/-- The initial ordinal of cardinality continuum, represented in the base universe. -/
abbrev Index := continuum.{0}.ord.ToType

/-- There are continuum many stages. -/
theorem cardinal_index : #Index = continuum := Cardinal.mk_ord_toType _

/-- Every proper initial segment has cardinality strictly below continuum. -/
theorem cardinal_initial (a : Index) : #(Iio a) < continuum := by
  have h : Cardinal.ord #Index = typeLT Index := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a h

variable {X : Type}

/-- A continuum-sized set has a point outside any set smaller than continuum. -/
theorem exists_outside {C M : Set X} (hC : #C = continuum) (hM : #M < continuum) :
    ∃ x ∈ C, x ∉ M := by
  classical
  by_contra hn
  have hs : C ⊆ M := by
    intro x hx
    by_contra hm
    exact hn ⟨x, hx, hm⟩
  have hle := mk_le_mk_of_subset hs
  rw [hC] at hle
  exact hM.not_ge hle

/-- One stage selects two fresh points of the prescribed continuum-sized set. -/
theorem exists_pair (C : Index → Set X) (hC : ∀ a, #(C a) = continuum)
    (a : Index) (old : ∀ b, b < a → X × X) :
    ∃ p : X × X, p.1 ∈ C a ∧ p.2 ∈ C a ∧ p.1 ≠ p.2 ∧
      ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
        p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
  let M : Set X := range (fun b : Iio a ↦ (old b b.property).1) ∪
    range (fun b : Iio a ↦ (old b b.property).2)
  have hm : #M < continuum := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le
      (mk_range_le.trans_lt (cardinal_initial a))
      (mk_range_le.trans_lt (cardinal_initial a)))
  obtain ⟨x, hx, hxm⟩ := exists_outside (hC a) hm
  have hm' : #(insert x M : Set X) < continuum := mk_insert_le.trans_lt
    (add_one_lt_of_lt aleph0_lt_continuum.le hm)
  obtain ⟨y, hy, hym⟩ := exists_outside (hC a) hm'
  refine ⟨(x, y), hx, hy, ?_, ?_⟩
  · intro he
    exact hym (Or.inl he.symm)
  · intro b hb
    exact ⟨fun he ↦ hxm (Or.inl ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hxm (Or.inr ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hym (Or.inr (Or.inl ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hym (Or.inr (Or.inr ⟨⟨b, hb⟩, he.symm⟩))⟩

/-- The paired transfinite recursion for prescribed continuum-sized subsets. -/
def pairs (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) : Index → X × X :=
  wellFounded_lt.fix fun a old ↦ (exists_pair C hC a old).choose

/-- Every chosen pair lies in its prescribed set and avoids both coordinates of earlier pairs. -/
theorem pairs_spec (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) (a : Index) :
    (pairs C hC a).1 ∈ C a ∧ (pairs C hC a).2 ∈ C a ∧
    (pairs C hC a).1 ≠ (pairs C hC a).2 ∧
    ∀ b < a, (pairs C hC a).1 ≠ (pairs C hC b).1 ∧
      (pairs C hC a).1 ≠ (pairs C hC b).2 ∧
      (pairs C hC a).2 ≠ (pairs C hC b).1 ∧
      (pairs C hC a).2 ≠ (pairs C hC b).2 := by
  rw [pairs, WellFounded.fix_eq]
  exact (exists_pair C hC a (fun b _ ↦ pairs C hC b)).choose_spec

/-- The first coordinate sequence is injective. -/
theorem first_injective (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Function.Injective (fun a ↦ (pairs C hC a).1) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec C hC b).2.2.2 a h).1 he.symm)
  · exact h
  · exact False.elim (((pairs_spec C hC a).2.2.2 b h).1 he)

/-- No first-coordinate point equals any second-coordinate point. -/
theorem disjoint_ranges (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Disjoint (range (fun a ↦ (pairs C hC a).1)) (range (fun a ↦ (pairs C hC a).2)) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨b, he⟩
  rcases lt_trichotomy a b with h | rfl | h
  · exact ((pairs_spec C hC b).2.2.2 a h).2.2.1 he
  · exact (pairs_spec C hC a).2.2.1 he.symm
  · exact ((pairs_spec C hC a).2.2.2 b h).2.1 he.symm

end TopologyByExample.BernsteinRecursion

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.BernsteinUncountableClosed
section _Consolidated_006

/-!
# A Bernstein set for the uncountable closed subsets of the real line

There are exactly continuum many uncountable closed subsets of `ℝ`, each of cardinality continuum,
so the recursion of `TopologyByExample.BernsteinRecursion` gives a set `bern` such that `bern`
and its complement meet every uncountable closed subset of `ℝ`. Here we record that the complement
meets every such set and that `bern` is uncountable.

The declarations are in the namespace `TopologyByExample.BernsteinUncountableClosed`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.BernsteinUncountableClosed

/-- Uncountable closed subsets of the real line. -/
abbrev UClosed := {C : Set ℝ // IsClosed C ∧ ¬ C.Countable}

/-- Every uncountable closed subset of `ℝ` has cardinality continuum. -/
theorem cardinal_member (C : UClosed) : #C.val = continuum := by
  apply le_antisymm
  · exact (mk_set_le C.val).trans mk_real.le
  · obtain ⟨f, hfC, -, hf⟩ := C.property.1.exists_nat_bool_injection_of_not_countable C.property.2
    have h1 : #(ℕ → Bool) ≤ #C.val :=
      mk_le_of_injective (f := fun x ↦ (⟨f x, hfC ⟨x, rfl⟩⟩ : C.val))
        fun x y h ↦ hf (congrArg Subtype.val h)
    have h2 : #(ℕ → Bool) = continuum := by
      rw [← two_power_aleph0, ← mk_bool, ← mk_nat, ← power_def]
    rw [← h2]
    exact h1

/-- There are at most continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family_le : #UClosed ≤ continuum := by
  obtain ⟨Bs, hBc, _, hB⟩ := exists_countable_basis ℝ
  let : Countable Bs := hBc.to_subtype
  let code : UClosed → Set Bs := fun C ↦ {b | (b : Set ℝ) ⊆ C.valᶜ}
  have hi : Function.Injective code := by
    intro C D he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff C.property.1.isOpen_compl D.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #UClosed ≤ #(Set Bs) := mk_le_of_injective hi
    _ = 2 ^ #Bs := mk_set
    _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- Unit intervals as uncountable closed sets. -/
def unitIcc (r : ℝ) : UClosed :=
  ⟨Icc r (r + 1), isClosed_Icc, fun h ↦ by
    have := h.le_aleph0
    rw [mk_Icc_real (by linarith)] at this
    exact (not_le.2 aleph0_lt_continuum) this⟩

/-- There are exactly continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family : #UClosed = continuum := by
  apply le_antisymm cardinal_family_le
  have hi : Function.Injective unitIcc := by
    intro r s h
    have h' : Icc r (r + 1) = Icc s (s + 1) := congrArg Subtype.val h
    have hr : r ∈ Icc s (s + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    have hs : s ∈ Icc r (r + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    exact le_antisymm hs.1 hr.1
  simpa only [mk_real] using mk_le_of_injective hi

/-- An enumeration of the uncountable closed sets by the continuum. -/
def enumeration : BernsteinRecursion.Index ≃ UClosed :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans cardinal_family.symm)).some

/-- The recursively chosen pairs of points. -/
def pairs : BernsteinRecursion.Index → ℝ × ℝ :=
  BernsteinRecursion.pairs (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _)

/-- The Bernstein set: the first points of the chosen pairs. -/
def bern : Set ℝ := range fun a ↦ (pairs a).1

/-- Every uncountable closed set meets the complement of the Bernstein set. -/
theorem meets_compl {C : Set ℝ} (hC : IsClosed C) (hunc : ¬ C.Countable) :
    (C ∩ bernᶜ).Nonempty := by
  obtain ⟨a, ha⟩ := enumeration.surjective ⟨C, hC, hunc⟩
  have hspec := BernsteinRecursion.pairs_spec (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _) a
  refine ⟨(pairs a).2, ?_, ?_⟩
  · have := hspec.2.1
    rw [ha] at this
    exact this
  · intro hx
    exact (BernsteinRecursion.disjoint_ranges (fun a ↦ (enumeration a).val)
      (fun _ ↦ cardinal_member _)).le_bot ⟨hx, mem_range_self a⟩

/-- The Bernstein set is uncountable. -/
theorem not_countable_bern : ¬ bern.Countable := by
  intro h
  have hinj := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  have h1 : #BernsteinRecursion.Index ≤ #bern :=
    mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
      fun a b hab ↦ hinj (congrArg Subtype.val hab)
  rw [BernsteinRecursion.cardinal_index] at h1
  exact (not_le.2 aleph0_lt_continuum) (h1.trans h.le_aleph0)

end TopologyByExample.BernsteinUncountableClosed

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTransfersAux
section _Consolidated_007

/-!
# Interpolation at closed discrete attachment points

A real function continuous on a closed set extends while taking prescribed compatible
values on a closed discrete set of attachment points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BiconnectedBridgeTree

/-- Extend prescribed values on a closed discrete set and a compatible continuous function
on a closed set. -/
theorem exists_extension_on_ports {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    (ports closed : Set Y) (hports : ∀ t ⊆ ports, IsClosed t) (hclosed : IsClosed closed)
    (a b : Y → ℝ) (hb : ContinuousOn b closed) (hab : EqOn a b (ports ∩ closed)) :
    ∃ g : C(Y, ℝ), EqOn g a ports ∧ EqOn g b closed := by
  classical
  let f := ports.piecewise a b
  have hfa : EqOn f a ports := piecewise_eqOn _ _ _
  have hfb : EqOn f b closed := by
    intro y hy
    by_cases hp : y ∈ ports
    · exact (hfa hp).trans (hab ⟨hp, hy⟩)
    · simp [f, hp]
  have hd : IsDiscrete ports := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun t ht ↦ ⟨t, hports t ht, inter_eq_left.mpr ht⟩
  have : DiscreteTopology ports := isDiscrete_iff_discreteTopology.mp hd
  have hcont : ContinuousOn f (ports ∪ closed) :=
    (continuousOn_iff_continuous_domRestrict.mpr continuous_of_discreteTopology).union_of_isClosed
      (hb.congr hfb) (hports _ Subset.rfl) hclosed
  let v : C(↥(ports ∪ closed), ℝ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hcont⟩
  obtain ⟨g, hg⟩ := v.exists_restrict_eq ((hports _ Subset.rfl).union hclosed)
  have hgf : EqOn g f (ports ∪ closed) := fun x hx ↦
    DFunLike.congr_fun hg ⟨x, hx⟩
  exact ⟨g, (hgf.mono subset_union_left).trans hfa,
    (hgf.mono subset_union_right).trans hfb⟩

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.BiconnectedStrong
section _Consolidated_008

/-!
# Real-valued functions and biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]

/-- Real-valued functions are constant on continuous images of locally connected
preconnected spaces in a biconnected space. -/
theorem BiconnectedSpace.eq_comp_of_continuous [BiconnectedSpace X]
    [LocallyConnectedSpace D] [PreconnectedSpace D] {f : X → ℝ} {g : D → X}
    (hf : Continuous f) (hg : Continuous g) (x y : D) : f (g x) = f (g y) := by
  by_contra hxy
  obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
  have small {x y : D} {u : Set ℝ} (hne : f (g x) ≠ f (g y))
      (hu : IsOpen u) (hx : f (g x) ∈ u) :
      ∃ a ⊆ f ⁻¹' u, IsPreconnected a ∧ ¬a.Subsingleton := by
    by_contra hn
    push Not at hn
    let F := (f ∘ g) ⁻¹' {f (g x)}
    have hclosed : IsClosed F := isClosed_singleton.preimage (hf.comp hg)
    have hopen : IsOpen F := by
      apply isOpen_iff_mem_nhds.mpr
      intro t ht
      have he : f (g t) = f (g x) := ht
      have htu : f (g t) ∈ u := he ▸ hx
      obtain ⟨a, has, hao, hta, hac⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        ‹LocallyConnectedSpace D› t _ (((hu.preimage hf).preimage hg).mem_nhds htu)
      have hs := hn (g '' a) (image_subset_iff.mpr has)
        (hac.isPreconnected.image g hg.continuousOn)
      exact Filter.mem_of_superset (hao.mem_nhds hta) fun z hz ↦
        (congrArg f (hs (mem_image_of_mem g hz) (mem_image_of_mem g hta))).trans he
    have hall : F = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x, rfl⟩
    exact hne (show f (g y) = f (g x) from (hall ▸ mem_univ y : y ∈ F)).symm
  obtain ⟨a, hau, hac, han⟩ := small hxy hu hxu
  obtain ⟨b, hbv, hbc, hbn⟩ := small (Ne.symm hxy) hv hyv
  exact (BiconnectedSpace.subsingleton_or_subsingleton hac hbc
    ((hd.preimage f).mono hau hbv)).elim han hbn

/-- A locally connected space with a biconnected topology is strongly connected. -/
theorem stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
    [BiconnectedSpace X] [LocallyConnectedSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  exact BiconnectedSpace.eq_comp_of_continuous f.continuous continuous_id x y

/-- A path-connected space with a biconnected topology is strongly connected. -/
theorem stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
    [BiconnectedSpace X] [PathPreconnectedSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  simpa using BiconnectedSpace.eq_comp_of_continuous f.continuous p.continuous 0 1
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.BiconnectedT0
section _Consolidated_009

/-!
# Separation in infinite biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Removing one of two inseparable points preserves preconnectedness. -/
theorem IsPreconnected.diff_singleton_of_inseparable {s : Set X} (hs : IsPreconnected s)
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) (hb : b ∈ s) :
    IsPreconnected (s \ {a}) := by
  classical
  let f : X → X := fun x ↦ if x = a then b else x
  have hf : Continuous f := (continuous_congr_of_inseparable (f := id) (g := f)
    (fun x ↦ by by_cases h : x = a; · simpa [f, h] using hab
                · simpa [f, h] using (Inseparable.refl x))).mp continuous_id
  have he : f '' s = s \ {a} := by
    ext x
    simp only [mem_image, mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨y, hy, rfl⟩
      by_cases h : y = a <;> simp [f, h, hb, hne.symm, hy]
    · rintro ⟨hx, hxa⟩
      exact ⟨x, hx, by simp [f, hxa]⟩
  rw [← he]
  exact hs.image f hf.continuousOn

/-- The complement of a nondegenerate connected set is totally disconnected
in a biconnected space. -/
theorem BiconnectedSpace.isTotallyDisconnected_compl [BiconnectedSpace X]
    {s : Set X} (hs : IsPreconnected s) (hn : ¬s.Subsingleton) :
    IsTotallyDisconnected sᶜ := by
  intro t ht hc
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs hc
    (Set.disjoint_left.mpr fun _ hx hy ↦ ht hy hx)).resolve_left hn

/-- An inseparable pair in a biconnected space with at least four points is closed. -/
theorem BiconnectedSpace.isClosed_pair_of_four [BiconnectedSpace X]
    (hfour : ∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c)
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) : IsClosed ({a,b} : Set X) := by
  classical
  have hp : IsPreconnected ({a,b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hn : ¬({a,b} : Set X).Subsingleton := fun h ↦ hne (h (by simp) (by simp))
  have ht := BiconnectedSpace.isTotallyDisconnected_compl hp hn
  have hc (c : X) (hca : c ≠ a) (hcb : c ≠ b) : IsPreconnected ({c}ᶜ : Set X) := by
    have hcp : c ∈ ({a,b} : Set X)ᶜ := by simp [hca, hcb]
    have he : connectedComponentIn ({a,b} : Set X)ᶜ c = {c} := by
      apply Set.Subset.antisymm
      · intro z hz
        exact ht _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn
          hz (mem_connectedComponentIn hcp)
      · exact singleton_subset_iff.mpr (mem_connectedComponentIn hcp)
    rw [← he]
    exact isPreconnected_compl_connectedComponentIn_compl hp hcp
  apply isClosed_of_closure_subset
  intro c hccl
  by_contra hnot
  have hca : c ≠ a := fun h ↦ hnot (by simp [h])
  have hcb : c ≠ b := fun h ↦ hnot (by simp [h])
  have hccl' : c ∈ closure ({a} : Set X) := by
    apply closure_minimal (t := closure ({a} : Set X)) ?_ isClosed_closure hccl
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hpair : IsPreconnected ({a,c} : Set X) :=
    (isPreconnected_singleton (x := a)).subset_closure (by simp)
      (insert_subset (subset_closure (by simp)) (singleton_subset_iff.mpr hccl'))
  have hrest := IsPreconnected.diff_singleton_of_inseparable (hc c hca hcb) hab hne
    (by simpa using hcb.symm)
  obtain ⟨d, hd⟩ := hfour a b c
  rcases BiconnectedSpace.subsingleton_or_subsingleton hpair hrest (by
    apply Set.disjoint_left.mpr
    simp only [mem_insert_iff, mem_singleton_iff, mem_sdiff, mem_compl_iff]
    grind) with h | h
  · exact hca (h (by simp) (by simp)).symm
  · exact hd.2.1 (h (by simp [hd.1, hd.2.2]) (by simp [hne.symm, hcb.symm]))

/-- One part of an open separation outside an inseparable pair remains connected
when one point of the pair is added. -/
theorem isPreconnected_insert_of_inseparable_partition [PreconnectedSpace X]
    {a b : X} (hab : Inseparable a b) {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hd : Disjoint U V)
    (hcov : U ∪ V = ({a,b} : Set X)ᶜ) : IsPreconnected (insert a U) := by
  classical
  let f : X → X := fun x ↦ if x ∈ U then x else a
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro O hO
    by_cases haO : a ∈ O
    · have hbO : b ∈ O := (hab.mem_open_iff hO).mp haO
      have he : f ⁻¹' O = O ∪ V := by
        ext x
        have hc := congrArg (fun s : Set X ↦ x ∈ s) hcov
        have hdis := Set.disjoint_left.mp hd
        simp only [mem_union, mem_compl_iff, mem_insert_iff, mem_singleton_iff] at hc
        simp only [mem_preimage, f, mem_union]
        split_ifs <;> grind
      rw [he]
      exact hO.union hV
    · have he : f ⁻¹' O = O ∩ U := by
        ext x
        simp only [mem_preimage, f, mem_inter_iff]
        split_ifs <;> tauto
      rw [he]
      exact hO.inter hU
  have he : f '' univ = insert a U := by
    ext x
    simp only [mem_image, mem_univ, true_and, mem_insert_iff]
    constructor
    · rintro ⟨y, rfl⟩
      by_cases hy : y ∈ U <;> simp [f, hy]
    · rintro (rfl | hx)
      · exact ⟨x, by simp [f]⟩
      · exact ⟨x, by simp [f, hx]⟩
  rw [← he]
  exact isPreconnected_univ.image f hf.continuousOn

/-- Every biconnected space with at least four points is T₀. -/
theorem BiconnectedSpace.t0Space_of_four [BiconnectedSpace X]
    (hfour : ∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c) : T0Space X := by
  classical
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra hne
  have hp : IsPreconnected ({a,b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hn : ¬({a,b} : Set X).Subsingleton := fun h ↦ hne (h (by simp) (by simp))
  have ht := BiconnectedSpace.isTotallyDisconnected_compl hp hn
  have hclosed := BiconnectedSpace.isClosed_pair_of_four hfour hab hne
  have hnc : ¬ IsPreconnected ({a,b} : Set X)ᶜ := by
    intro h
    have hs := ht _ Subset.rfl h
    obtain ⟨c, hc⟩ := hfour a b b
    obtain ⟨d, hd⟩ := hfour a b c
    exact hd.2.2 (hs (by simp [hd.1, hd.2.1]) (by simp [hc.1, hc.2.1]))
  unfold IsPreconnected at hnc
  push Not at hnc
  obtain ⟨u,v,hu,hv,hcov,hun,hvn,hdis⟩ := hnc
  let U := u ∩ ({a,b} : Set X)ᶜ
  let V := v ∩ ({a,b} : Set X)ᶜ
  have hU : IsOpen U := hu.inter hclosed.isOpen_compl
  have hV : IsOpen V := hv.inter hclosed.isOpen_compl
  have he : U ∪ V = ({a,b} : Set X)ᶜ := by ext x; simp only [U,V,mem_union,mem_inter_iff]; grind
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    exact (Set.eq_empty_iff_forall_notMem.mp hdis) x ⟨hx.2, hx.1, hy.1⟩
  have hcU := isPreconnected_insert_of_inseparable_partition hab hU hV hd he
  have hcV := isPreconnected_insert_of_inseparable_partition hab.symm hV hU hd.symm
    (by simpa [union_comm, Set.pair_comm] using he)
  rcases BiconnectedSpace.subsingleton_or_subsingleton hcU hcV (by
    apply Set.disjoint_left.mpr
    intro x hx hy
    rcases hx with rfl | hx
    · rcases hy with h | hy
      · exact hne h
      · exact hy.2 (by simp)
    · rcases hy with rfl | hy
      · exact hx.2 (by simp)
      · exact Set.disjoint_left.mp hd hx hy) with h | h
  · obtain ⟨x,hx,hxu⟩ := hun
    have hxa : x ≠ a := fun h ↦ hx (by simp [h])
    exact hxa (h (Or.inr ⟨hxu,hx⟩) (Or.inl rfl))
  · obtain ⟨x,hx,hxv⟩ := hvn
    have hxb : x ≠ b := fun h ↦ hx (by simp [h])
    exact hxb (h (Or.inr ⟨hxv,hx⟩) (Or.inl rfl))
/-- An inseparable pair in an infinite biconnected space is closed. -/
theorem BiconnectedSpace.isClosed_pair [BiconnectedSpace X] [Infinite X]
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) : IsClosed ({a,b} : Set X) := by
  classical
  apply BiconnectedSpace.isClosed_pair_of_four ?_ hab hne
  intro x y z
  obtain ⟨d, hd⟩ := Infinite.exists_notMem_finset ({x,y,z} : Finset X)
  exact ⟨d, by simpa using hd⟩

/-- Every infinite biconnected space is T₀. -/
theorem BiconnectedSpace.t0Space_of_infinite [BiconnectedSpace X] [Infinite X] : T0Space X := by
  classical
  apply BiconnectedSpace.t0Space_of_four
  intro a b c
  obtain ⟨d, hd⟩ := Infinite.exists_notMem_finset ({a,b,c} : Finset X)
  exact ⟨d, by simpa using hd⟩

/-- A biconnected space which is not T₀ is covered by at most three points. -/
theorem BiconnectedSpace.exists_three_cover_of_not_t0 [BiconnectedSpace X] (h : ¬T0Space X) :
    ∃ a b c : X, ∀ d, d = a ∨ d = b ∨ d = c := by
  have hf : ¬∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c :=
    fun hf ↦ h (BiconnectedSpace.t0Space_of_four hf)
  push Not at hf
  obtain ⟨a, b, c, hc⟩ := hf
  exact ⟨a, b, c, fun d ↦ by simpa only [or_iff_not_imp_left] using hc d⟩

/-- A biconnected space that is not T₀ is finite. -/
theorem BiconnectedSpace.finite_of_not_t0 [BiconnectedSpace X] (h : ¬T0Space X) :
    Finite X := not_infinite_iff_finite.mp fun _ ↦ h BiconnectedSpace.t0Space_of_infinite

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.AlexandrovBiconnectedCoherent
section _Consolidated_010

/-!
# Alexandrov biconnected spaces are coherent

In an Alexandrov-discrete space every point `a` has a least open neighbourhood
`nhdsKer {a} = {b | b ⤳ a}`, which is compact. A compact saturated set is a finite union of such
sets, so coherence reduces to the compactness of `nhdsKer {a} ∩ nhdsKer {c}`.

Suppose this intersection `W` is not compact. Then neither of `a`, `c` specializes to the other,
and `W` contains points `w₁` and `w₂` with `w₂` not specializing to `w₁` (otherwise
`W = nhdsKer {w₁}`). The pairs `{w₁, a}` and `{w₂, c}` are disjoint, each has two points, and each
is connected since its first point specializes to its second. In a biconnected space the
complement of a connected set with two points is totally disconnected, which is a contradiction.
So an Alexandrov-discrete biconnected space is coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.AlexandrovBiconnectedCoherent

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set whose first point specializes to the second is preconnected. -/
theorem isPreconnected_pair_of_specializes {b a : X} (h : b ⤳ a) :
    IsPreconnected ({b, a} : Set X) := by
  apply (isPreconnected_singleton (x := b)).subset_closure (by simp)
  exact insert_subset (subset_closure (by simp))
    (singleton_subset_iff.2 (specializes_iff_mem_closure.1 h))

variable [AlexandrovDiscrete X]

/-- The least open neighbourhood of a point is compact. -/
theorem isCompact_nhdsKer_singleton (a : X) : IsCompact (nhdsKer {a}) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦
    ⟨a, mem_nhdsKer_singleton.2 (specializes_rfl), ?_⟩
  rw [← principal_nhdsKer_singleton]
  exact hf

/-- A saturated set contains the least open neighbourhood of each of its points. -/
theorem nhdsKer_subset_of_isSaturated {K : Set X} (hK : TopologyByExample.IsSaturated K)
    {x : X} (hx : x ∈ K) : nhdsKer {x} ⊆ K := by
  intro b hb
  rw [← hK]
  intro U hU
  exact (nhdsKer_singleton_subset_iff_mem_nhds.2 (hU.1.mem_nhds (hU.2 hx))) hb

variable [TopologyByExample.BiconnectedSpace X]

/-- In an Alexandrov-discrete biconnected space, the intersection of two least open
neighbourhoods is compact. -/
theorem isCompact_nhdsKer_inter (a c : X) : IsCompact (nhdsKer {a} ∩ nhdsKer {c}) := by
  by_contra hW
  have hac : ¬ a ⤳ c := fun h ↦ hW (by
    rw [inter_eq_left.2 (specializes_iff_nhdsKer_subset.1 h)]
    exact isCompact_nhdsKer_singleton a)
  have hca : ¬ c ⤳ a := fun h ↦ hW (by
    rw [inter_eq_right.2 (specializes_iff_nhdsKer_subset.1 h)]
    exact isCompact_nhdsKer_singleton c)
  obtain ⟨w₁, hw₁a, hw₁c⟩ : (nhdsKer {a} ∩ nhdsKer {c}).Nonempty :=
    ne_empty_iff_nonempty.1 fun h ↦ hW (h ▸ isCompact_empty)
  rw [mem_nhdsKer_singleton] at hw₁a hw₁c
  obtain ⟨w₂, ⟨hw₂a, hw₂c⟩, hw₂⟩ : ∃ w₂ ∈ nhdsKer {a} ∩ nhdsKer {c}, ¬ w₂ ⤳ w₁ := by
    by_contra h
    push Not at h
    refine hW ?_
    have : nhdsKer {a} ∩ nhdsKer {c} = nhdsKer {w₁} := by
      refine Subset.antisymm (fun z hz ↦ mem_nhdsKer_singleton.2 (h z hz)) fun z hz ↦ ?_
      rw [mem_nhdsKer_singleton] at hz
      exact ⟨mem_nhdsKer_singleton.2 (hz.trans hw₁a), mem_nhdsKer_singleton.2 (hz.trans hw₁c)⟩
    rw [this]
    exact isCompact_nhdsKer_singleton w₁
  rw [mem_nhdsKer_singleton] at hw₂a hw₂c
  have hs := isPreconnected_pair_of_specializes hw₁a
  have hns : ¬ ({w₁, a} : Set X).Subsingleton := fun h ↦
    hac ((h (by simp) (by simp) : w₁ = a) ▸ hw₁c)
  have ht := isPreconnected_pair_of_specializes hw₂c
  have htsub : ({w₂, c} : Set X) ⊆ ({w₁, a} : Set X)ᶜ := by
    intro z hz
    rcases hz with rfl | rfl
    · rintro (h | h)
      · exact hw₂ (h ▸ specializes_rfl)
      · exact hac (h ▸ hw₂c)
    · rintro (h | h)
      · exact hca (h ▸ hw₁a)
      · exact hac (h ▸ specializes_rfl)
  have hsub := BiconnectedSpace.isTotallyDisconnected_compl hs hns _ htsub ht
  exact hca ((hsub (by simp) (by simp) : w₂ = c) ▸ hw₂a)

/-- An Alexandrov-discrete biconnected space is coherent. -/
theorem coherentSpace : TopologyByExample.CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ hs₁ hK₂ hs₂ ↦ ?_⟩
  have hcov : ∀ K : Set X, K ⊆ ⋃ x ∈ K, nhdsKer {x} := fun K x hx ↦
    mem_biUnion hx (mem_nhdsKer_singleton.2 (specializes_rfl))
  obtain ⟨F₁, hF₁K, hF₁, hK₁F⟩ := hK₁.elim_finite_subcover_image
    (fun x _ ↦ isOpen_nhdsKer) (hcov K₁)
  obtain ⟨F₂, hF₂K, hF₂, hK₂F⟩ := hK₂.elim_finite_subcover_image
    (fun x _ ↦ isOpen_nhdsKer) (hcov K₂)
  have heq : K₁ ∩ K₂ = ⋃ x ∈ F₁, ⋃ y ∈ F₂, nhdsKer {x} ∩ nhdsKer {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (iUnion₂_subset fun x hx ↦ iUnion₂_subset fun y hy ↦
      inter_subset_inter (nhdsKer_subset_of_isSaturated hs₁ (hF₁K hx))
        (nhdsKer_subset_of_isSaturated hs₂ (hF₂K hy)))
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (hK₁F hz.1)
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (hK₂F hz.2)
    exact mem_biUnion hx (mem_biUnion hy ⟨hzx, hzy⟩)
  rw [heq]
  exact hF₁.isCompact_biUnion fun x _ ↦ hF₂.isCompact_biUnion fun y _ ↦ isCompact_nhdsKer_inter x y

end TopologyByExample.AlexandrovBiconnectedCoherent

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.BiconnectedNonT0
section _Consolidated_011

/-!
# A biconnected space that is not `T₀` is extremally disconnected

A biconnected space that is not `T₀` has at most three points
(`TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0`), two of which, `a ≠ b`, are
inseparable. Suppose two nonempty open sets `U` and `V` were disjoint. They cannot cover the space,
which is preconnected, so there are points `x ∈ U`, `y ∈ V` and `d ∉ U ∪ V`; any two of them are
separated by `U` or `V`. Adding `a`, or `b` if `a` is one of `x, y, d`, gives four distinct points,
which is impossible. So any two nonempty open sets meet, the closure of every nonempty open set is
the whole space, and the space is extremally disconnected.

The declarations are in the namespace `TopologyByExample.BiconnectedNonT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedNonT0

variable {X : Type*} [TopologicalSpace X]

/-- Four pairwise distinct points cannot all lie among three given points. -/
theorem not_four_of_three_cover {Y : Type*} {u v w : Y} (hcov : ∀ e : Y, e = u ∨ e = v ∨ e = w)
    {p₁ p₂ p₃ p₄ : Y} (h12 : p₁ ≠ p₂) (h13 : p₁ ≠ p₃) (h14 : p₁ ≠ p₄) (h23 : p₂ ≠ p₃)
    (h24 : p₂ ≠ p₄) (h34 : p₃ ≠ p₄) : False := by
  rcases hcov p₁ with rfl | rfl | rfl <;> rcases hcov p₂ with rfl | rfl | rfl <;>
    rcases hcov p₃ with rfl | rfl | rfl <;> rcases hcov p₄ with rfl | rfl | rfl <;>
    simp_all

/-- In a biconnected space that is not `T₀`, any two nonempty open sets meet. -/
theorem inter_nonempty [BiconnectedSpace X] (h : ¬T0Space X) {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty) : (U ∩ V).Nonempty := by
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  obtain ⟨u, v, w, hcov⟩ := BiconnectedSpace.exists_three_cover_of_not_t0 h
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  obtain ⟨x, hx⟩ := hUn
  obtain ⟨y, hy⟩ := hVn
  have hyU : y ∉ U := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) y ⟨h, hy⟩
  have hxV : x ∉ V := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) x ⟨hx, h⟩
  obtain ⟨d, hd⟩ : ∃ d, d ∉ U ∪ V := by
    by_contra! hall
    obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV (fun z _ ↦ hall z) ⟨x, trivial, hx⟩
      ⟨y, trivial, hy⟩
    exact (eq_empty_iff_forall_notMem.1 hUV) z hz
  have hdU : d ∉ U := fun h ↦ hd (Or.inl h)
  have hdV : d ∉ V := fun h ↦ hd (Or.inr h)
  have hxy : x ≠ y := by rintro rfl; exact hyU hx
  have hxd : x ≠ d := by rintro rfl; exact hdU hx
  have hyd : y ≠ d := by rintro rfl; exact hdV hy
  have key : ∀ p q : X, Inseparable p q → p ∈ ({x, y, d} : Set X) →
      q ∈ ({x, y, d} : Set X) → p = q := by
    intro p q hpq hp hq
    have h1 := hpq.mem_open_iff hU
    have h2 := hpq.mem_open_iff hV
    rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;> tauto
  by_cases ha : a ∈ ({x, y, d} : Set X)
  · have hb : b ∉ ({x, y, d} : Set X) := fun hb ↦ hne (key a b hab ha hb)
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hb
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm hb.1) hyd (Ne.symm hb.2.1)
      (Ne.symm hb.2.2)
  · simp only [mem_insert_iff, mem_singleton_iff, not_or] at ha
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm ha.1) hyd (Ne.symm ha.2.1)
      (Ne.symm ha.2.2)

/-- A biconnected space that is not `T₀` is extremally disconnected. -/
theorem extremallyDisconnected [BiconnectedSpace X] (h : ¬T0Space X) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUn
  · simp
  convert isOpen_univ
  refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun V hV hz ↦ ?_
  rw [inter_comm]
  exact inter_nonempty h hU hV hUn ⟨z, hz⟩

end TopologyByExample.BiconnectedNonT0

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.BiconnectedSmallNormal
section _Consolidated_012

/-!
# Complete normality of non-T₀ biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- A space with at most two topological indistinguishability classes is completely normal. -/
theorem completelyNormalSpace_of_two_inseparable_classes (a b : X)
    (h : ∀ x, Inseparable a x ∨ Inseparable b x) : CompletelyNormalSpace X := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, subset_rfl, disjoint_empty _⟩
  have memcl {A : Set X} {u v : X} (hu : u ∈ A) (huv : Inseparable u v) : v ∈ closure A :=
    closure_mono (singleton_subset_iff.mpr hu) (specializes_iff_mem_closure.mp huv.specializes)
  have hxy : ¬Inseparable x y := fun hxy ↦ Set.disjoint_left.mp hst (memcl hx hxy) hy
  have hcover (z : X) : z ∈ closure s ∨ z ∈ closure t := by
    rcases h x with hax | hbx <;> rcases h y with hay | hby
    · exact (hxy (hax.symm.trans hay)).elim
    · exact (h z).elim (fun haz ↦ Or.inl (memcl hx (hax.symm.trans haz)))
        (fun hbz ↦ Or.inr (memcl hy (hby.symm.trans hbz)))
    · exact (h z).elim (fun haz ↦ Or.inr (memcl hy (hay.symm.trans haz)))
        (fun hbz ↦ Or.inl (memcl hx (hbx.symm.trans hbz)))
    · exact (hxy (hbx.symm.trans hby)).elim
  apply separatedNhds_iff_disjoint.mp
  refine ⟨(closure t)ᶜ, (closure s)ᶜ, isClosed_closure.isOpen_compl,
    isClosed_closure.isOpen_compl, ?_, ?_, ?_⟩
  · exact fun x hx ht ↦ Set.disjoint_left.mp hts hx ht
  · exact fun y hy hs ↦ Set.disjoint_left.mp hst hs hy
  · exact Set.disjoint_left.mpr fun z hz ht ↦ (hcover z).elim ht hz

/-- A biconnected space which is not T₀ is completely normal. -/
theorem completelyNormalSpace_of_biconnected_not_t0 [BiconnectedSpace X]
    (h : ¬T0Space X) : CompletelyNormalSpace X := by
  classical
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  obtain ⟨u, v, w, hcov⟩ := BiconnectedSpace.exists_three_cover_of_not_t0 h
  have hsmall : ({a,b}ᶜ : Set X).Subsingleton := by
    intro c hc d hd
    have ha := hcov a
    have hb := hcov b
    have hcc := hcov c
    have hdd := hcov d
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hc hd
    grind
  by_cases hex : ∃ c : X, c ≠ a ∧ c ≠ b
  · obtain ⟨c, hca, hcb⟩ := hex
    apply completelyNormalSpace_of_two_inseparable_classes a c
    intro z
    by_cases hza : z = a
    · exact Or.inl (hza ▸ Inseparable.refl a)
    by_cases hzb : z = b
    · exact Or.inl (hzb ▸ hab)
    have hzc : z = c := hsmall (by simp [hza, hzb]) (by simp [hca, hcb])
    exact Or.inr (hzc ▸ Inseparable.refl c)
  · apply completelyNormalSpace_of_two_inseparable_classes a a
    intro z
    by_cases hza : z = a
    · exact Or.inl (hza ▸ Inseparable.refl a)
    have hzb : z = b := by by_contra hzb; exact hex ⟨z, hza, hzb⟩
    exact Or.inl (hzb ▸ hab)
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CantorSupport
section _Consolidated_013

/-!
# Compact finite-support cores of Cantor space

The binary sequences with at most n true coordinates form a closed compact
set. All finite-support sequences form a countable set. Truncating a binary
sequence produces a point in one of these compact cores, with the original
finite prefix unchanged. These are the compact cores used in the actual
finite-power scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The natural coordinates at which a binary sequence is true. -/
def support (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- All finite-support binary sequences. -/
def finiteSupport : Set (ℕ → Bool) := {x | (support x).Finite}

/-- The finite-support binary sequences form a countable set. -/
theorem countable_finiteSupport : finiteSupport.Countable := by
  classical
  let code (x : finiteSupport) := x.property.toFinset
  have hi : Function.Injective code := by
    intro x y h
    apply Subtype.ext
    funext n
    have he : (x.val n = true) ↔ (y.val n = true) := by
      change n ∈ support x.val ↔ n ∈ support y.val
      rw [← Finite.mem_toFinset, ← Finite.mem_toFinset]
      exact Finset.ext_iff.mp h n
    cases hx : x.val n <;> cases hy : y.val n <;> simp_all
  exact hi.countable

/-- A binary sequence has at most n true coordinates if all finite subsets of its support do. -/
def supportBound (n : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ F : Finset ℕ, (↑F : Set ℕ) ⊆ support x → F.card ≤ n}

/-- A uniform finite bound on the support forces the support to be finite. -/
theorem supportBound_subset_finiteSupport (n : ℕ) : supportBound n ⊆ finiteSupport := by
  intro x hx
  by_contra h
  obtain ⟨F, hF, hc⟩ := (show (support x).Infinite from h).exists_subset_card_eq (n + 1)
  have hle := hx F hF
  rw [hc] at hle
  exact Nat.not_succ_le_self _ hle

/-- The compact cores increase with their support bound. -/
theorem supportBound_mono : Monotone supportBound := by
  intro n m h x hx F hF
  exact (hx F hF).trans h

/-- Every finite-support sequence belongs to some compact core. -/
theorem finiteSupport_eq_iUnion_supportBound : finiteSupport = ⋃ n, supportBound n := by
  classical
  apply Subset.antisymm
  · intro x hx
    refine mem_iUnion.mpr ⟨hx.toFinset.card, ?_⟩
    intro F hF
    exact Finset.card_le_card fun k hk ↦ hx.mem_toFinset.mpr (hF hk)
  · exact iUnion_subset supportBound_subset_finiteSupport

/-- A finite bound on the number of true coordinates is a closed condition. -/
theorem isClosed_supportBound (n : ℕ) : IsClosed (supportBound n) := by
  classical
  have he : supportBound n = ⋂ F : Finset ℕ, ⋂ (_ : n < F.card),
      (⋂ k ∈ F, {x : ℕ → Bool | x k = true})ᶜ := by
    ext x
    simp only [supportBound, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    constructor
    · intro h F hlt htrue
      exact (not_lt_of_ge (h F htrue)) hlt
    · intro h F htrue
      exact le_of_not_gt fun hlt ↦ h F hlt htrue
  rw [he]
  apply isClosed_iInter
  intro F
  apply isClosed_iInter
  intro _
  apply IsOpen.isClosed_compl
  exact isOpen_biInter_finset fun k _ ↦
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun x : ℕ → Bool ↦ x k) from continuous_apply k)

/-- Each finite-support core is compact in Cantor space. -/
theorem isCompact_supportBound (n : ℕ) : IsCompact (supportBound n) :=
  (isClosed_supportBound n).isCompact

/-- A binary sequence truncated to a finite initial segment. -/
def truncate (x : ℕ → Bool) (m : ℕ) : ℕ → Bool := fun k ↦ if k < m then x k else false

/-- Truncation retains the prescribed finite prefix. -/
theorem truncate_apply_of_lt (x : ℕ → Bool) {k m : ℕ} (h : k < m) : truncate x m k = x k :=
  ite_eq_left h

/-- The support of a truncation is the finite set of true coordinates before the cutoff. -/
theorem support_truncate (x : ℕ → Bool) (m : ℕ) :
    support (truncate x m) = ↑((Finset.range m).filter fun k ↦ x k = true) := by
  ext k
  simp only [support, truncate, mem_ofPred_eq, Finset.mem_coe, Finset.mem_filter,
    Finset.mem_range]
  split_ifs <;> simp_all

/-- Every truncation has finite support. -/
theorem truncate_mem_finiteSupport (x : ℕ → Bool) (m : ℕ) : truncate x m ∈ finiteSupport := by
  change (support (truncate x m)).Finite
  rw [support_truncate]
  exact Finset.finite_toSet _

/-- Counting the true coordinates before a cutoff places the truncation in the compact core. -/
theorem truncate_mem_supportBound {x : ℕ → Bool} {m n : ℕ}
    (h : ((Finset.range m).filter fun k ↦ x k = true).card ≤ n) :
    truncate x m ∈ supportBound n := by
  intro F hF
  rw [support_truncate] at hF
  exact (Finset.card_le_card hF).trans h

end TopologyByExample.ScaleSets

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
section _Consolidated_014

/-!
# Completely regular pseudocompact spaces are Baire spaces

Let `f n` be dense open sets and `W` a nonempty open set missing `⋂ n, f n`. By regularity choose
nonempty open sets `U 0 = W` and `U (n + 1)` with closure inside `U n ∩ f n`. The closures of the
`U (n + 1)` have empty intersection, so the sets `U (n + 1)` form a locally finite family. By
complete regularity pick continuous `h n : X → [0, 1]` vanishing off `U (n + 1)` and equal to `1`
at some point of it. The locally finite sum `∑ n, n * h n` is continuous and unbounded, which a
pseudocompact space does not allow. No `T₁` axiom is assumed.

Main result: `TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace PseudocompactSpace

/-- A completely regular pseudocompact space is a Baire space. -/
theorem baireSpace_of_completelyRegular [CompletelyRegularSpace X] [PseudocompactSpace X] :
    BaireSpace X := by
  refine ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro W hW hWne
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  let S := {V : Set X // IsOpen V ∧ V.Nonempty}
  have step : ∀ (n : ℕ) (V : S), ∃ V' : S, closure V'.val ⊆ V.val ∩ f n := by
    intro n V
    obtain ⟨x, hxV, hxf⟩ := (hfd n).inter_open_nonempty V.val V.property.1 V.property.2
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
      ((V.property.1.inter (hfo n)).mem_nhds ⟨hxV, hxf⟩)
    exact ⟨⟨interior t, isOpen_interior, x, mem_interior_iff_mem_nhds.2 ht⟩,
      (closure_minimal interior_subset htc).trans hts⟩
  choose g hg using step
  let U : ℕ → S := fun n => Nat.rec ⟨W, hW, hWne⟩ (fun n V => g n V) n
  have hU : ∀ n, closure (U (n + 1)).val ⊆ (U n).val ∩ f n := fun n => hg n (U n)
  have hanti : Antitone fun n => (U n).val :=
    antitone_nat_of_succ_le fun n => subset_closure.trans ((hU n).trans inter_subset_left)
  -- every point avoids the closure of some `U (n + 1)`
  have hex : ∀ x, ∃ N, x ∉ closure (U (N + 1)).val := by
    intro x
    by_contra h
    push Not at h
    have hxW : x ∈ W := ((hU 0) (h 0)).1
    have hxf : x ∈ ⋂ n, f n := mem_iInter.2 fun n => ((hU n) (h n)).2
    have : x ∈ W ∩ ⋂ n, f n := ⟨hxW, hxf⟩
    rw [hempty] at this
    exact this
  -- bump functions
  have bump : ∀ n, ∃ x ∈ (U (n + 1)).val, ∃ h : X → ℝ, Continuous h ∧ h x = 1 ∧
      (∀ y, 0 ≤ h y) ∧ support h ⊆ (U (n + 1)).val := by
    intro n
    obtain ⟨x, hx⟩ := (U (n + 1)).property.2
    obtain ⟨φ, hφc, hφx, hφK⟩ := CompletelyRegularSpace.completely_regular x _
      (U (n + 1)).property.1.isClosed_compl (fun h => h hx)
    refine ⟨x, hx, fun y => 1 - (φ y : ℝ), continuous_const.sub
      (continuous_subtypeVal.comp hφc), by simp [hφx], fun y => by
        simp only [sub_nonneg]; exact (φ y).property.2, fun y hy => ?_⟩
    by_contra hyU
    exact hy (by simp [hφK hyU])
  choose x hx h hhc hhx hhnn hhs using bump
  let term : ℕ → X → ℝ := fun n y => (n : ℝ) * h n y
  have hlf : LocallyFinite fun n => support (term n) := by
    refine LocallyFinite.subset (f := fun n => (U (n + 1)).val) ?_
      (fun n y hy => hhs n fun h0 => hy (by simp [term, h0]))
    intro y
    obtain ⟨N, hN⟩ := hex y
    refine ⟨(closure (U (N + 1)).val)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hN,
      (finite_lt_nat N).subset fun n hn => ?_⟩
    by_contra hnN
    obtain ⟨z, hz1, hz2⟩ := hn
    exact hz2 (subset_closure (hanti (Nat.succ_le_succ (not_lt.1 hnN)) hz1))
  let F : C(X, ℝ) := ⟨fun y => ∑ᶠ n, term n y,
    continuous_finsum (fun n => continuous_const.mul (hhc n)) hlf⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range F).1
  set m := ⌈M⌉₊ + 1
  have hle : term m (x m) ≤ F (x m) :=
    single_le_finsum m ((hlf.point_finite (x m)).subset fun n hn => hn)
      fun n => mul_nonneg n.cast_nonneg (hhnn n _)
  have hterm : term m (x m) = m := by simp [term, hhx]
  have hFM : F (x m) ≤ M := hM ⟨x m, rfl⟩
  have : (m : ℝ) ≤ M := hterm ▸ hle.trans hFM
  have : ((⌈M⌉₊ : ℕ) : ℝ) + 1 ≤ M := by exact_mod_cast this
  linarith [Nat.le_ceil M]

end PseudocompactSpace

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.DenseTraceBiconnected
section _Consolidated_015

/-!
# Connected intervals in the rational and irrational extensions of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RealExtension.DenseTrace

variable {X : Type*} [TopologicalSpace X] {e : X ≃ ℝ} {D : Set ℝ}

/-- In a real-line extension with dense trace, Euclidean connected open sets remain connected. -/
theorem isPreconnected_preimage_of_isOpen (h : DenseTrace e D) {V : Set ℝ}
    (ho : IsOpen V) (hc : IsPreconnected V) : IsPreconnected (e ⁻¹' V) := by
  let f (x : e ⁻¹' V) := e x.val
  let t := induced f inferInstance
  have hr : range f = V := by
    ext r
    constructor
    · rintro ⟨x, rfl⟩
      exact x.property
    · intro hr
      exact ⟨⟨e.symm r, by simpa⟩, e.apply_symm_apply _⟩
  have hct : @PreconnectedSpace (e ⁻¹' V) t := by
    constructor
    have hi : @IsInducing _ _ t _ f := ⟨rfl⟩
    apply hi.isPreconnected_image.mp
    rwa [image_univ, hr]
  let : TopologicalSpace (e ⁻¹' V) := instTopologicalSpaceSubtype
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_of_closure_eq hct
  intro A hA
  have hAo := (ho.preimage h.continuous).isOpenEmbedding_subtypeVal.isOpenMap _ hA
  ext x
  rw [closure_subtype, closure_induced, h.closure_eq hAo]
  change e x.val ∈ closure (e '' (Subtype.val '' A)) ↔ e x.val ∈ closure (f '' A)
  rw [image_image]

/-- Every real-line extension with dense trace fails to be biconnected. -/
theorem not_biconnected (h : DenseTrace e D) : ¬ BiconnectedSpace X := by
  intro _
  let a := e ⁻¹' Iio 0
  let b := e ⁻¹' Ioi 0
  have ha : IsPreconnected a := h.isPreconnected_preimage_of_isOpen isOpen_Iio isPreconnected_Iio
  have hb : IsPreconnected b := h.isPreconnected_preimage_of_isOpen isOpen_Ioi isPreconnected_Ioi
  have hd : Disjoint a b := Set.disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂
  rcases BiconnectedSpace.subsingleton_or_subsingleton ha hb hd with hs | hs
  · have h₁ : e.symm (-1) ∈ a := by simp [a]
    have h₂ : e.symm (-2) ∈ a := by simp [a]
    exact (by norm_num : (-1 : ℝ) ≠ -2) (e.symm.injective (hs h₁ h₂))
  · have h₁ : e.symm 1 ∈ b := by simp [b]
    have h₂ : e.symm 2 ∈ b := by simp [b]
    exact (by norm_num : (1 : ℝ) ≠ 2) (e.symm.injective (hs h₁ h₂))

end TopologyByExample.RealExtension.DenseTrace

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.MillerBaireSections
section _Consolidated_016

/-!
# Uncountable sections of dense G-delta subsets of products

A dense G-delta subset of a product of Baire spaces has dense vertical
sections for a dense set of first coordinates, when the second factor has
a countable base. If the second factor is nonempty, T1, and has no isolated
points, each such section is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BaireSections

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open dense subset of a product meets every nonempty open vertical window
over a dense open set of horizontal coordinates. -/
theorem open_dense_projection_window {U : Set (X × Y)} (hUo : IsOpen U)
    (hUd : Dense U) {V : Set Y} (hVo : IsOpen V) (hVn : V.Nonempty) :
    IsOpen (Prod.fst '' (U ∩ Prod.snd ⁻¹' V)) ∧
      Dense (Prod.fst '' (U ∩ Prod.snd ⁻¹' V)) := by
  refine ⟨isOpenMap_fst _ (hUo.inter (hVo.preimage continuous_snd)), ?_⟩
  apply dense_iff_inter_open.mpr
  intro W hWo hWn
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hxy⟩ :=
    hUd.inter_open_nonempty (W ×ˢ V) (hWo.prod hVo) (hWn.prod hVn)
  exact ⟨x, hx, (x, y), ⟨hxy, hy⟩, rfl⟩

/-- Dense G-delta sets have dense vertical sections over a dense set of points
in a Baire first factor, if the Baire second factor has a countable base. -/
theorem dense_setOf_dense_section [BaireSpace X] [BaireSpace Y]
    [SecondCountableTopology Y] {S : Set (X × Y)} (hSg : IsGδ S) (hSd : Dense S) :
    Dense {x : X | Dense ((fun y : Y ↦ (x, y)) ⁻¹' S)} := by
  obtain ⟨U, hUo, hSU⟩ := hSg.eq_iInter_nat
  have hUd (n : ℕ) : Dense (U n) := hSd.mono (by
    rw [hSU]
    exact iInter_subset U n)
  let A (i : ℕ × countableBasis Y) : Set X :=
    Prod.fst '' (U i.1 ∩ Prod.snd ⁻¹' (i.2 : Set Y))
  have hA (i : ℕ × countableBasis Y) : IsOpen (A i) ∧ Dense (A i) :=
    open_dense_projection_window (hUo i.1) (hUd i.1)
      (isOpen_of_mem_countableBasis i.2.property)
      (nonempty_of_mem_countableBasis i.2.property)
  apply (dense_iInter_of_isOpen (fun i ↦ (hA i).1) (fun i ↦ (hA i).2)).mono
  intro x hx
  have hd (n : ℕ) : Dense ((fun y : Y ↦ (x, y)) ⁻¹' U n) := by
    apply (isBasis_countableBasis Y).dense_iff.mpr
    intro V hV _
    obtain ⟨⟨z, y⟩, ⟨hu, hy⟩, he⟩ := mem_iInter.mp hx (n, ⟨V, hV⟩)
    change z = x at he
    subst z
    exact ⟨y, hy, hu⟩
  change Dense ((fun y : Y ↦ (x, y)) ⁻¹' S)
  rw [hSU, preimage_iInter]
  exact dense_iInter_of_isOpen
    (fun n ↦ (hUo n).preimage (continuous_const.prodMk continuous_id)) hd

/-- In a nonempty Baire T1 space without isolated points, a dense G-delta set
cannot be countable. -/
theorem not_countable_of_dense_isGδ [BaireSpace Y] [T1Space Y]
    [PerfectSpace Y] [Nonempty Y] {S : Set Y} (hSg : IsGδ S) (hSd : Dense S) :
    ¬S.Countable := by
  intro hSc
  have : Countable S := hSc.to_subtype
  have he : Sᶜ = ⋂ s : S, ({(s : Y)}ᶜ : Set Y) := by
    ext y
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
    constructor
    · intro hy i hi h
      exact hy (h.symm ▸ hi)
    · intro hy h
      exact hy y h rfl
  have hcd : Dense Sᶜ := by
    rw [he]
    exact dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton)
      (fun s ↦ dense_compl_singleton (s : Y))
  obtain ⟨y, hy, hny⟩ := (hSd.inter_of_Gδ hSg hSc.isGδ_compl hcd).nonempty
  exact hny hy

/-- A dense G-delta subset of this product has an uncountable vertical section. -/
theorem exists_uncountable_section [BaireSpace X] [Nonempty X] [BaireSpace Y]
    [SecondCountableTopology Y] [T1Space Y] [PerfectSpace Y] [Nonempty Y]
    {S : Set (X × Y)} (hSg : IsGδ S) (hSd : Dense S) :
    ∃ x : X, ¬((fun y : Y ↦ (x, y)) ⁻¹' S).Countable := by
  obtain ⟨x, hx⟩ := (dense_setOf_dense_section hSg hSd).nonempty
  exact ⟨x, not_countable_of_dense_isGδ
    (hSg.preimage (continuous_const.prodMk continuous_id)) hx⟩

end TopologyByExample.BaireSections

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
section _Consolidated_017

/-!
# Non-T₁ biconnected spaces without a dispersion point have exactly three points

This file proves without any auxiliary connectedness or separation hypotheses that every non-T₁,
biconnected space without a dispersion point has exactly three points, and is therefore finite and
completely normal.

## Proof overview

Because `X` is not T₁, there exist distinct points `a ≠ b` with `b ∈ closure {a}`. Then `{a, b}`
is a nondegenerate connected subset, so biconnectedness forces `{a, b}ᶜ` to be totally disconnected.
Suppose for contradiction that `{a, b}ᶜ` has at least two distinct points.

1. **Two dispersion points lemma.** Any preconnected set `Y` admitting two distinct points `p ≠ q`
   such that both `Y \ {p}` and `Y \ {q}` are totally disconnected must satisfy `Y ⊆ {p, q}`:
   otherwise `Y \ {p}` splits into two nonempty separated subsets `U, V`, both `insert p U` and
   `insert p V` are preconnected, and the side missing `q` contradicts total disconnectedness of
   `Y \ {q}`.
2. **No third specialization-adjacent point.** No `x ∉ {a, b}` can satisfy `x ∈ closure {a}`,
   `a ∈ closure {x}`, `x ∈ closure {b}`, or `b ∈ closure {x}`. Indeed, if `SpecAdj x a`, then any
   nondegenerate preconnected `C ⊆ {a}ᶜ` has both `b` and `x` as dispersion points, forcing
   `C = {b, x}` to be connected; meanwhile `{x}ᶜ` is preconnected (as the complement of a component
   of `{a, b}ᶜ`) and has both `a` and `b` as dispersion points, forcing `{x}ᶜ ⊆ {a, b}` and hence
   `({a, b}ᶜ).Subsingleton`, contradiction. Consequently `{a, b}` is closed in `X`.
3. **Splitting and transporting.** Since `b` is not a dispersion point, `{b}ᶜ` contains a
   nondegenerate preconnected set `C`, which must contain `a` and at least two points of `{a, b}ᶜ`
   (as a two-point connected set `{a, z}` would violate step 2). Splitting the totally disconnected
   set `C \ {a}` into nonempty separated sets `U, V` yields nondegenerate preconnected sets
   `insert a U` and `insert a V`. Because `b ∈ closure {a}` and `{a, b}` is closed, the map
   `ψ : ({b}ᶜ : Set X) → X` sending `a ↦ b` and fixing `{a, b}ᶜ` is continuous, transporting
   `insert a V` to the nondegenerate preconnected set `insert b V` disjoint from `insert a U` —
   contradicting biconnectedness.

Thus `({a, b}ᶜ).Subsingleton`, giving `Nat.card X = 3`, `Finite X`, and `CompletelyNormalSpace X`.

## Main statements

* `TopologyByExample.finite_of_not_t1_biconnected_not_dispersion`
* `TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion`
* `TopologyByExample.card_le_three_of_not_t1_biconnected_not_dispersion`
* `TopologyByExample.card_eq_three_of_not_t1_biconnected_not_dispersion`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Symmetric specialization adjacency: `x` and `y` are comparable in the specialization
preorder. -/
private def SpecAdj (x y : X) : Prop :=
  y ∈ closure ({x} : Set X) ∨ x ∈ closure ({y} : Set X)

private theorem SpecAdj.symm {x y : X} (h : SpecAdj x y) : SpecAdj y x :=
  Or.symm h

omit [TopologicalSpace X] in
private theorem not_subsingleton_pair {u v : X} (h : u ≠ v) : ¬ ({u, v} : Set X).Subsingleton :=
  fun hs ↦ h (hs (mem_insert u {v}) (Or.inr (mem_singleton v)))

private theorem isPreconnected_pair_of_specAdj {x y : X} (h : SpecAdj x y) :
    IsPreconnected ({x, y} : Set X) := by
  rcases h with hxy | hyx
  · refine (isPreconnected_singleton (x := x)).subset_closure (by simp) ?_
    exact insert_subset (subset_closure (mem_singleton x)) (singleton_subset_iff.mpr hxy)
  · rw [pair_comm]
    refine (isPreconnected_singleton (x := y)).subset_closure (by simp) ?_
    exact insert_subset (subset_closure (mem_singleton y)) (singleton_subset_iff.mpr hyx)

private theorem specAdj_of_isPreconnected_pair {x y : X}
    (h : IsPreconnected ({x, y} : Set X)) : SpecAdj x y := by
  by_contra hnot
  have hnot_yx : y ∉ closure ({x} : Set X) := fun hy ↦ hnot (Or.inl hy)
  have hnot_xy : x ∉ closure ({y} : Set X) := fun hx ↦ hnot (Or.inr hx)
  obtain ⟨z, hz, hz1, hz2⟩ := h (closure ({y} : Set X))ᶜ (closure ({x} : Set X))ᶜ
    isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl
    (by
      intro z hz
      rcases hz with rfl | rfl
      · exact Or.inl hnot_xy
      · exact Or.inr hnot_yx)
    ⟨x, by simp, hnot_xy⟩ ⟨y, by simp, hnot_yx⟩
  rcases hz with rfl | rfl
  · exact hz2 (subset_closure (mem_singleton z))
  · exact hz1 (subset_closure (mem_singleton z))

/-- If `Y` is preconnected and `Y \ {q}` splits into two separated subsets `U` and `V` that are
relatively closed in `Y \ {q}`, then `insert q U` is preconnected. -/
private theorem isPreconnected_insert_of_separated_compl {Y U V : Set X} {q : X}
    (hY : IsPreconnected Y) (hq : q ∈ Y)
    (hUsub : U ⊆ Y \ {q}) (hVsub : V ⊆ Y \ {q})
    (hUcl : ∀ x ∈ Y \ {q}, x ∈ closure U → x ∈ U)
    (hVcl : ∀ x ∈ Y \ {q}, x ∈ closure V → x ∈ V)
    (hdis : Disjoint U V) (hcov : U ∪ V = Y \ {q}) :
    IsPreconnected (insert q U) := by
  intro A B hA hB hsub hA_ne hB_ne
  have hqAB : q ∈ A ∨ q ∈ B := hsub (mem_insert q U)
  have main : ∀ {A' B' : Set X}, IsOpen A' → IsOpen B' → insert q U ⊆ A' ∪ B' →
      q ∈ A' → ((insert q U) ∩ B').Nonempty → ((insert q U) ∩ (A' ∩ B')).Nonempty := by
    intro A' B' hA' hB' hsub' hqA' hB'_ne
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hclF : closure (U ∩ B') ∩ Y ⊆ U ∩ B' := by
      intro x ⟨hxcl, hxY⟩
      have hx_notA' : x ∉ A' := by
        intro hxA'
        obtain ⟨z, hzA', hzU, hzB'⟩ := mem_closure_iff.mp hxcl A' hA' hxA'
        exact (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨Or.inr hzU, hzA', hzB'⟩
      have hxq : x ≠ q := fun h ↦ hx_notA' (h ▸ hqA')
      have hxU : x ∈ U := hUcl x ⟨hxY, hxq⟩ (closure_mono inter_subset_left hxcl)
      have hxB' : x ∈ B' := (hsub' (Or.inr hxU)).resolve_left hx_notA'
      exact ⟨hxU, hxB'⟩
    let W1 : Set X := B' ∩ (closure V)ᶜ
    let W2 : Set X := (closure (U ∩ B'))ᶜ
    have hW1 : IsOpen W1 := hB'.inter isClosed_closure.isOpen_compl
    have hW2 : IsOpen W2 := isClosed_closure.isOpen_compl
    have hYcov : Y ⊆ W1 ∪ W2 := by
      intro x hxY
      by_cases hx : x ∈ closure (U ∩ B')
      · left
        have ⟨hxU, hxB'⟩ := hclF ⟨hx, hxY⟩
        refine ⟨hxB', fun hxVcl ↦ ?_⟩
        have hxV : x ∈ V := hVcl x (hUsub hxU) hxVcl
        exact Set.disjoint_left.mp hdis hxU hxV
      · exact Or.inr hx
    have hYW1 : (Y ∩ W1).Nonempty := by
      obtain ⟨z, hzins, hzB'⟩ := hB'_ne
      have hzq : z ≠ q := fun h ↦
        (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨hzins, h ▸ hqA', hzB'⟩
      have hzU : z ∈ U := by
        rcases hzins with rfl | hzU
        · exact (hzq rfl).elim
        · exact hzU
      have hzVcl : z ∉ closure V := fun hzVcl ↦
        Set.disjoint_left.mp hdis hzU (hVcl z (hUsub hzU) hzVcl)
      exact ⟨z, (hUsub hzU).1, hzB', hzVcl⟩
    have hYW2 : (Y ∩ W2).Nonempty := by
      refine ⟨q, hq, fun hqcl ↦ ?_⟩
      have ⟨hqU, _⟩ := hclF ⟨hqcl, hq⟩
      exact (hUsub hqU).2 rfl
    obtain ⟨w, hwY, ⟨hwB', hwVcl⟩, hw_notcl⟩ := hY W1 W2 hW1 hW2 hYcov hYW1 hYW2
    have hw_notUB' : w ∉ U ∩ B' := fun h ↦ hw_notcl (subset_closure h)
    have hw_notU : w ∉ U := fun h ↦ hw_notUB' ⟨h, hwB'⟩
    have hwq : w ≠ q := fun h ↦
      (Set.eq_empty_iff_forall_notMem.mp hemp) w ⟨h ▸ mem_insert q U, h ▸ hqA', hwB'⟩
    have hwV : w ∈ V := by
      have : w ∈ U ∪ V := hcov.symm ▸ ⟨hwY, hwq⟩
      exact this.resolve_left hw_notU
    exact hwVcl (subset_closure hwV)
  rcases hqAB with hqA | hqB
  · exact main hA hB hsub hqA hB_ne
  · obtain ⟨w, hw, hwB, hwA⟩ := main hB hA (by simpa [union_comm] using hsub) hqB hA_ne
    exact ⟨w, hw, hwA, hwB⟩

/-- If `Y` is preconnected and `Y \ {p}` is not preconnected, then `Y \ {p}` partitions into two
nonempty disjoint subsets `U` and `V` such that both `insert p U` and `insert p V` are
preconnected. -/
private theorem exists_preconnected_split_of_not_isPreconnected_diff {Y : Set X} {p : X}
    (hY : IsPreconnected Y) (hp : p ∈ Y) (hnc : ¬ IsPreconnected (Y \ {p})) :
    ∃ U V : Set X, U.Nonempty ∧ V.Nonempty ∧ Disjoint U V ∧ U ∪ V = Y \ {p} ∧
      IsPreconnected (insert p U) ∧ IsPreconnected (insert p V) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed] at hnc
  push Not at hnc
  obtain ⟨F₁, F₂, hF₁, hF₂, hcov, hFdis, hnotF₂, hnotF₁⟩ := hnc
  let U : Set X := (Y \ {p}) ∩ F₁
  let V : Set X := (Y \ {p}) ∩ F₂
  have hUsub : U ⊆ Y \ {p} := inter_subset_left
  have hVsub : V ⊆ Y \ {p} := inter_subset_left
  have hUV_dis : Disjoint U V := by
    rw [Set.disjoint_left]
    intro z ⟨hz, hz₁⟩ ⟨_, hz₂⟩
    exact (Set.eq_empty_iff_forall_notMem.mp hFdis) z ⟨hz, hz₁, hz₂⟩
  have hUV_cov : U ∪ V = Y \ {p} := by
    ext z
    simp only [U, V, mem_union, mem_inter_iff]
    constructor
    · rintro (⟨hz, _⟩ | ⟨hz, _⟩) <;> exact hz
    · intro hz
      rcases hcov hz with h1 | h2
      · exact Or.inl ⟨hz, h1⟩
      · exact Or.inr ⟨hz, h2⟩
  have hUcl : ∀ x ∈ Y \ {p}, x ∈ closure U → x ∈ U := fun x hx hcl ↦
    ⟨hx, hF₁.closure_subset_iff.mpr inter_subset_right hcl⟩
  have hVcl : ∀ x ∈ Y \ {p}, x ∈ closure V → x ∈ V := fun x hx hcl ↦
    ⟨hx, hF₂.closure_subset_iff.mpr inter_subset_right hcl⟩
  have hU_ne : U.Nonempty := by
    obtain ⟨z, hz, hz_not2⟩ := Set.not_subset.mp hnotF₁
    exact ⟨z, hz, (hcov hz).resolve_right hz_not2⟩
  have hV_ne : V.Nonempty := by
    obtain ⟨z, hz, hz_not1⟩ := Set.not_subset.mp hnotF₂
    exact ⟨z, hz, (hcov hz).resolve_left hz_not1⟩
  refine ⟨U, V, hU_ne, hV_ne, hUV_dis, hUV_cov, ?_, ?_⟩
  · exact isPreconnected_insert_of_separated_compl hY hp hUsub hVsub hUcl hVcl hUV_dis hUV_cov
  · exact isPreconnected_insert_of_separated_compl hY hp hVsub hUsub hVcl hUcl hUV_dis.symm
      ((union_comm V U).trans hUV_cov)

/-- A preconnected subset with two distinct dispersion points has at most those two points. -/
private theorem subset_pair_of_two_dispersion_points {Y : Set X} {p q : X}
    (hY : IsPreconnected Y) (hp : p ∈ Y) (hq : q ∈ Y) (hpq : p ≠ q)
    (htp : IsTotallyDisconnected (Y \ {p})) (htq : IsTotallyDisconnected (Y \ {q})) :
    Y ⊆ {p, q} := by
  intro r hr
  by_contra hrpq
  have hrp : r ≠ p := fun h ↦ hrpq (by simp [h])
  have hrq : r ≠ q := fun h ↦ hrpq (by simp [h])
  have hnc : ¬ IsPreconnected (Y \ {p}) := fun hc ↦
    hrq (htp _ Subset.rfl hc ⟨hr, hrp⟩ ⟨hq, hpq.symm⟩)
  obtain ⟨U, V, hU_ne, hV_ne, hdis, hcov, hpU, hpV⟩ :=
    exists_preconnected_split_of_not_isPreconnected_diff hY hp hnc
  have hqUV : q ∈ U ∪ V := hcov.symm ▸ ⟨hq, hpq.symm⟩
  rcases hqUV with hqU | hqV
  · obtain ⟨v, hvV⟩ := hV_ne
    have hv_mem : v ∈ Y \ {p} := hcov ▸ Or.inr hvV
    have hsub : insert p V ⊆ Y \ {q} := by
      intro z hz
      rcases hz with rfl | hzV
      · exact ⟨hp, hpq⟩
      · exact ⟨(hcov ▸ Or.inr hzV : z ∈ Y \ {p}).1, fun h ↦
          Set.disjoint_left.mp hdis hqU (h ▸ hzV)⟩
    exact hv_mem.2 (htq _ hsub hpV (Or.inr hvV) (mem_insert p V))
  · obtain ⟨u, huU⟩ := hU_ne
    have hu_mem : u ∈ Y \ {p} := hcov ▸ Or.inl huU
    have hsub : insert p U ⊆ Y \ {q} := by
      intro z hz
      rcases hz with rfl | hzU
      · exact ⟨hp, hpq⟩
      · exact ⟨(hcov ▸ Or.inl hzU : z ∈ Y \ {p}).1, fun h ↦
          Set.disjoint_left.mp hdis (h ▸ hzU) hqV⟩
    exact hu_mem.2 (htq _ hsub hpU (Or.inr huU) (mem_insert p U))

/-- In a biconnected space without a dispersion point, if `a ≠ b` satisfy `SpecAdj a b` and
`{a, b}ᶜ` has at least two points, then no `x ∉ {a, b}` satisfies `SpecAdj x a`. -/
private theorem not_specAdj_of_compl_pair_not_subsingleton [BiconnectedSpace X]
    (hndisp : ¬ HasDispersionPoint X) {a b x : X} (hab : a ≠ b) (hadj : SpecAdj a b)
    (hnot_sub : ¬ (({a, b} : Set X)ᶜ).Subsingleton) (hx : x ∉ ({a, b} : Set X)) :
    ¬ SpecAdj x a := by
  intro hxa
  have hxa_ne : x ≠ a := fun h ↦ hx (by simp [h])
  have hxb_ne : x ≠ b := fun h ↦ hx (by simp [h])
  have hab_conn : IsPreconnected ({a, b} : Set X) := isPreconnected_pair_of_specAdj hadj
  have htd_ab : IsTotallyDisconnected (({a, b} : Set X)ᶜ) :=
    BiconnectedSpace.isTotallyDisconnected_compl hab_conn (not_subsingleton_pair hab)
  have htd_xa : IsTotallyDisconnected (({x, a} : Set X)ᶜ) :=
    BiconnectedSpace.isTotallyDisconnected_compl
      (isPreconnected_pair_of_specAdj hxa) (not_subsingleton_pair hxa_ne)
  have hnot_td_a : ¬ IsTotallyDisconnected ({a}ᶜ : Set X) := fun h ↦ hndisp ⟨⟨a, h⟩⟩
  rw [IsTotallyDisconnected] at hnot_td_a
  push Not at hnot_td_a
  obtain ⟨C, hC_sub, hC_conn, hC_nontriv⟩ := hnot_td_a
  have hC_notsub : ¬ C.Subsingleton := hC_nontriv.not_subsingleton
  have hbC : b ∈ C := by
    by_contra hb
    refine hC_notsub (htd_ab C (fun z hz hzab ↦ ?_) hC_conn)
    rcases hzab with rfl | rfl
    · exact hC_sub hz rfl
    · exact hb hz
  have hxC : x ∈ C := by
    by_contra hx'
    refine hC_notsub (htd_xa C (fun z hz hzxa ↦ ?_) hC_conn)
    rcases hzxa with rfl | rfl
    · exact hx' hz
    · exact hC_sub hz rfl
  have hCb_td : IsTotallyDisconnected (C \ {b}) := by
    intro s hs_sub hs_conn
    refine htd_ab s (fun z hz hzab ↦ ?_) hs_conn
    rcases hzab with rfl | rfl
    · exact hC_sub (hs_sub hz).1 rfl
    · exact (hs_sub hz).2 rfl
  have hCx_td : IsTotallyDisconnected (C \ {x}) := by
    intro s hs_sub hs_conn
    refine htd_xa s (fun z hz hzxa ↦ ?_) hs_conn
    rcases hzxa with rfl | rfl
    · exact (hs_sub hz).2 rfl
    · exact hC_sub (hs_sub hz).1 rfl
  have hC_sub_bx : C ⊆ {b, x} :=
    subset_pair_of_two_dispersion_points hC_conn hbC hxC hxb_ne.symm hCb_td hCx_td
  have hC_eq_bx : C = {b, x} :=
    Set.Subset.antisymm hC_sub_bx (insert_subset hbC (singleton_subset_iff.mpr hxC))
  have hbx_conn : IsPreconnected ({b, x} : Set X) := hC_eq_bx ▸ hC_conn
  have htd_bx : IsTotallyDisconnected (({b, x} : Set X)ᶜ) :=
    BiconnectedSpace.isTotallyDisconnected_compl hbx_conn (not_subsingleton_pair hxb_ne.symm)
  have hcomp_x : connectedComponentIn (({a, b} : Set X)ᶜ) x = {x} := by
    apply Set.Subset.antisymm
    · intro y hy
      exact htd_ab _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn
        hy (mem_connectedComponentIn hx)
    · exact singleton_subset_iff.mpr (mem_connectedComponentIn hx)
  have hx_compl_conn : IsPreconnected ({x}ᶜ : Set X) := by
    rw [← hcomp_x]
    exact isPreconnected_compl_connectedComponentIn_compl hab_conn hx
  have hxa_td : IsTotallyDisconnected (({x}ᶜ : Set X) \ {a}) := by
    intro s hs_sub hs_conn
    refine htd_xa s (fun z hz hzxa ↦ ?_) hs_conn
    rcases hzxa with rfl | rfl
    · exact (hs_sub hz).1 rfl
    · exact (hs_sub hz).2 rfl
  have hxb_td : IsTotallyDisconnected (({x}ᶜ : Set X) \ {b}) := by
    intro s hs_sub hs_conn
    refine htd_bx s (fun z hz hzbx ↦ ?_) hs_conn
    rcases hzbx with rfl | rfl
    · exact (hs_sub hz).2 rfl
    · exact (hs_sub hz).1 rfl
  have hx_compl_sub : ({x}ᶜ : Set X) ⊆ {a, b} :=
    subset_pair_of_two_dispersion_points hx_compl_conn hxa_ne.symm hxb_ne.symm hab hxa_td hxb_td
  apply hnot_sub
  intro u hu v hv
  have hux : u = x := by
    by_contra h
    exact hu (hx_compl_sub h)
  have hvx : v = x := by
    by_contra h
    exact hv (hx_compl_sub h)
  exact hux.trans hvx.symm

/-- Core theorem: in a biconnected space without a dispersion point, any strict specialization pair
`a ≠ b` with `b ∈ closure {a}` has subsingleton complement `{a, b}ᶜ`. -/
private theorem compl_pair_subsingleton_of_not_t1_pair [BiconnectedSpace X]
    (hndisp : ¬ HasDispersionPoint X) {a b : X} (hab : a ≠ b) (hbcl : b ∈ closure ({a} : Set X)) :
    (({a, b} : Set X)ᶜ).Subsingleton := by
  classical
  by_contra hnot_sub
  have hadj : SpecAdj a b := Or.inl hbcl
  have htd_ab : IsTotallyDisconnected (({a, b} : Set X)ᶜ) :=
    BiconnectedSpace.isTotallyDisconnected_compl
      (isPreconnected_pair_of_specAdj hadj) (not_subsingleton_pair hab)
  have hno_a : ∀ z : X, z ∉ ({a, b} : Set X) → ¬ SpecAdj z a := fun z hz ↦
    not_specAdj_of_compl_pair_not_subsingleton hndisp hab hadj hnot_sub hz
  have hno_b : ∀ z : X, z ∉ ({a, b} : Set X) → ¬ SpecAdj z b := fun z hz ↦
    not_specAdj_of_compl_pair_not_subsingleton hndisp hab.symm hadj.symm
      (by simpa [pair_comm] using hnot_sub) (by simpa [pair_comm] using hz)
  have hab_closed : IsClosed ({a, b} : Set X) := by
    apply isClosed_of_closure_subset
    intro z hz
    by_contra hzab
    have hz' : z ∈ closure ({a} : Set X) ∪ closure ({b} : Set X) := by
      rw [← closure_union, singleton_union]
      exact hz
    rcases hz' with hza | hzb
    · exact hno_a z hzab (Or.inr hza)
    · exact hno_b z hzab (Or.inr hzb)
  have hnot_td_b : ¬ IsTotallyDisconnected ({b}ᶜ : Set X) := fun h ↦ hndisp ⟨⟨b, h⟩⟩
  rw [IsTotallyDisconnected] at hnot_td_b
  push Not at hnot_td_b
  obtain ⟨C, hC_sub, hC_conn, hC_nontriv⟩ := hnot_td_b
  have hC_notsub : ¬ C.Subsingleton := hC_nontriv.not_subsingleton
  have haC : a ∈ C := by
    by_contra ha
    refine hC_notsub (htd_ab C (fun z hz hzab ↦ ?_) hC_conn)
    rcases hzab with rfl | rfl
    · exact ha hz
    · exact hC_sub hz rfl
  have hCa_notsub : ¬ (C \ {a}).Subsingleton := by
    intro hsub
    obtain ⟨z₁, hz₁C, hz₁a⟩ : ∃ z₁ ∈ C, z₁ ≠ a := by
      by_contra h
      push Not at h
      exact hC_notsub (fun u hu v hv ↦ (h u hu).trans (h v hv).symm)
    have hC_eq : C = {a, z₁} := by
      apply Set.Subset.antisymm
      · intro w hwC
        by_cases hwa : w = a
        · exact Or.inl hwa
        · exact Or.inr (hsub ⟨hwC, hwa⟩ ⟨hz₁C, hz₁a⟩)
      · exact insert_subset haC (singleton_subset_iff.mpr hz₁C)
    have hz₁_not_ab : z₁ ∉ ({a, b} : Set X) := by
      intro h
      rcases h with rfl | rfl
      · exact hz₁a rfl
      · exact hC_sub hz₁C rfl
    have hspec : SpecAdj a z₁ := specAdj_of_isPreconnected_pair (hC_eq ▸ hC_conn)
    exact hno_a z₁ hz₁_not_ab hspec.symm
  have hCa_nc : ¬ IsPreconnected (C \ {a}) := by
    intro hc
    refine hCa_notsub (htd_ab (C \ {a}) (fun z ⟨hzC, hza⟩ hzab ↦ ?_) hc)
    rcases hzab with rfl | rfl
    · exact hza rfl
    · exact hC_sub hzC rfl
  obtain ⟨U, V, hU_ne, hV_ne, hUV_dis, hUV_cov, haU_conn, haV_conn⟩ :=
    exists_preconnected_split_of_not_isPreconnected_diff hC_conn haC hCa_nc
  have hU_sub : U ⊆ ({a, b} : Set X)ᶜ := fun z hz hzab ↦ by
    have hzCa : z ∈ C \ {a} := hUV_cov ▸ Or.inl hz
    rcases hzab with rfl | rfl
    · exact hzCa.2 rfl
    · exact hC_sub hzCa.1 rfl
  have hV_sub : V ⊆ ({a, b} : Set X)ᶜ := fun z hz hzab ↦ by
    have hzCa : z ∈ C \ {a} := hUV_cov ▸ Or.inr hz
    rcases hzab with rfl | rfl
    · exact hzCa.2 rfl
    · exact hC_sub hzCa.1 rfl
  let ψ : ({b}ᶜ : Set X) → X := fun x ↦ if x.val = a then b else x.val
  have hψ_cont : Continuous ψ := by
    rw [continuous_def]
    intro O hO
    by_cases hbO : b ∈ O
    · have haO : a ∈ O := by
        obtain ⟨w, hwO, hwa⟩ := mem_closure_iff.mp hbcl O hO hbO
        exact (mem_singleton_iff.mp hwa) ▸ hwO
      have hpre : ψ ⁻¹' O = Subtype.val ⁻¹' O := by
        ext ⟨x, hxb⟩
        simp only [mem_preimage, ψ]
        split_ifs with hxa
        · subst hxa
          exact iff_of_true hbO haO
        · rfl
      rw [hpre]
      exact hO.preimage continuous_subtypeVal
    · have hpre : ψ ⁻¹' O = Subtype.val ⁻¹' (O ∩ ({a, b} : Set X)ᶜ) := by
        ext ⟨x, hxb⟩
        simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_insert_iff,
          mem_singleton_iff, not_or, ψ]
        have hxb' : x ≠ b := hxb
        split_ifs with hxa
        · exact iff_of_false hbO (fun h ↦ h.2.1 hxa)
        · exact ⟨fun hxO ↦ ⟨hxO, hxa, hxb'⟩, fun h ↦ h.1⟩
      rw [hpre]
      exact (hO.inter hab_closed.isOpen_compl).preimage continuous_subtypeVal
  have haV_sub_bc : insert a V ⊆ ({b}ᶜ : Set X) := by
    intro z hz
    rcases hz with rfl | hzV
    · exact hab
    · exact fun h ↦ hV_sub hzV (Or.inr h)
  have hpre_conn : IsPreconnected ((Subtype.val : ({b}ᶜ : Set X) → X) ⁻¹' insert a V) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg :
        (Subtype.val : ({b}ᶜ : Set X) → X) '' (Subtype.val ⁻¹' insert a V) = insert a V := by
      rw [image_preimage_eq_inter_range, Subtype.range_coe_subtype, Set.ofPred_mem_eq,
        inter_eq_left.mpr haV_sub_bc]
    rwa [himg]
  have hbV_eq : ψ '' ((Subtype.val : ({b}ᶜ : Set X) → X) ⁻¹' insert a V) = insert b V := by
    ext y
    simp only [mem_image, mem_preimage, mem_insert_iff, ψ]
    constructor
    · rintro ⟨⟨x, hxb⟩, hxa | hxV, rfl⟩
      · change x = a at hxa
        simp [hxa]
      · have hxa' : x ≠ a := fun h ↦ hV_sub hxV (Or.inl h)
        simp [hxa', hxV]
    · rintro (rfl | hyV)
      · exact ⟨⟨a, hab⟩, Or.inl rfl, by simp⟩
      · have hya : y ≠ a := fun h ↦ hV_sub hyV (Or.inl h)
        have hyb : y ≠ b := fun h ↦ hV_sub hyV (Or.inr h)
        exact ⟨⟨y, hyb⟩, Or.inr hyV, by simp [hya]⟩
  have hbV_conn : IsPreconnected (insert b V) := hbV_eq ▸ hpre_conn.image ψ hψ_cont.continuousOn
  have haU_notsub : ¬ (insert a U).Subsingleton := by
    intro hs
    obtain ⟨u, huU⟩ := hU_ne
    exact hU_sub huU (Or.inl (hs (Or.inr huU) (Or.inl rfl)))
  have hbV_notsub : ¬ (insert b V).Subsingleton := by
    intro hs
    obtain ⟨v, hvV⟩ := hV_ne
    exact hV_sub hvV (Or.inr (hs (Or.inr hvV) (Or.inl rfl)))
  have hdis_ins : Disjoint (insert a U) (insert b V) := by
    rw [Set.disjoint_left]
    intro z hz1 hz2
    rcases hz1 with rfl | hzU <;> rcases hz2 with heq | hzV
    · exact hab heq
    · exact hV_sub hzV (Or.inl rfl)
    · exact hU_sub hzU (Or.inr heq)
    · exact Set.disjoint_left.mp hUV_dis hzU hzV
  exact (BiconnectedSpace.subsingleton_or_subsingleton haU_conn hbV_conn hdis_ins).elim
    haU_notsub hbV_notsub

/-- A biconnected space with at most three points and no dispersion point is completely normal. -/
private theorem completelyNormalSpace_of_compl_pair_subsingleton
    [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) {a b : X}
    (hsub : (({a, b} : Set X)ᶜ).Subsingleton) : CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hxA⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨y, hyB⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
  exfalso
  have hxy : x ≠ y := fun h ↦ Set.disjoint_left.mp hAB (h ▸ subset_closure hxA) hyB
  have hnot_yx : y ∉ closure ({x} : Set X) := fun h ↦
    Set.disjoint_left.mp hAB (closure_mono (singleton_subset_iff.mpr hxA) h) hyB
  have hnot_xy : x ∉ closure ({y} : Set X) := fun h ↦
    Set.disjoint_left.mp hBA hxA (closure_mono (singleton_subset_iff.mpr hyB) h)
  have htd_xy : IsTotallyDisconnected ({x, y} : Set X) := by
    intro s hs_sub hs_conn u hu v hv
    by_contra huv
    have hs_eq : s = {x, y} := by
      apply Set.Subset.antisymm hs_sub
      rcases hs_sub hu with hux | huy <;> rcases hs_sub hv with hvx | hvy
      · exact (huv (hux.trans hvx.symm)).elim
      · rw [← hux, ← hvy]
        exact insert_subset hu (singleton_subset_iff.mpr hv)
      · rw [← huy, ← hvx, pair_comm]
        exact insert_subset hu (singleton_subset_iff.mpr hv)
      · exact (huv (huy.trans hvy.symm)).elim
    exact (specAdj_of_isPreconnected_pair (hs_eq ▸ hs_conn)).elim hnot_yx hnot_xy
  have hcompl_sub : (({x, y} : Set X)ᶜ).Subsingleton := by
    have hfin_three : ∃ c : X, (univ : Set X) ⊆ {a, b, c} := by
      by_cases hne : (({a, b} : Set X)ᶜ).Nonempty
      · obtain ⟨c, hc⟩ := hne
        refine ⟨c, fun z _ ↦ ?_⟩
        by_cases hzab : z ∈ ({a, b} : Set X)
        · rcases hzab with rfl | rfl <;> simp
        · exact Or.inr (Or.inr (hsub hzab hc))
      · refine ⟨a, fun z _ ↦ ?_⟩
        by_contra hz
        exact hne ⟨z, fun h ↦ by rcases h with rfl | rfl <;> exact hz (by simp)⟩
    obtain ⟨c, hc_cov⟩ := hfin_three
    intro u hu v hv
    have hu3 : u = a ∨ u = b ∨ u = c := hc_cov (mem_univ u)
    have hv3 : v = a ∨ v = b ∨ v = c := hc_cov (mem_univ v)
    have hx3 : x = a ∨ x = b ∨ x = c := hc_cov (mem_univ x)
    have hy3 : y = a ∨ y = b ∨ y = c := hc_cov (mem_univ y)
    have hux : u ≠ x := fun h ↦ hu (by simp [h])
    have huy : u ≠ y := fun h ↦ hu (by simp [h])
    have hvx : v ≠ x := fun h ↦ hv (by simp [h])
    have hvy : v ≠ y := fun h ↦ hv (by simp [h])
    grind
  by_cases hne : (({x, y} : Set X)ᶜ).Nonempty
  · obtain ⟨z, hz⟩ := hne
    have hEq : ({z}ᶜ : Set X) = {x, y} := by
      ext w
      simp only [mem_compl_iff, mem_singleton_iff, mem_insert_iff]
      constructor
      · intro hwz
        by_contra hwxy
        exact hwz (hcompl_sub hwxy hz)
      · rintro (rfl | rfl) h
        · exact hz (by simp [h])
        · exact hz (by simp [h])
    exact hndisp ⟨⟨z, hEq ▸ htd_xy⟩⟩
  · have hEq : ({x}ᶜ : Set X) = {y} := by
      ext w
      simp only [mem_compl_iff, mem_singleton_iff]
      constructor
      · intro hwx
        by_contra hwy
        exact hne ⟨w, fun h ↦ by rcases h with rfl | rfl <;> contradiction⟩
      · rintro rfl
        exact hxy.symm
    exact hndisp ⟨⟨x, hEq ▸ isTotallyDisconnected_singleton⟩⟩

private theorem exists_non_t1_pair (hnt1 : ¬ T1Space X) :
    ∃ a b : X, a ≠ b ∧ b ∈ closure ({a} : Set X) := by
  by_contra h
  push Not at h
  apply hnt1
  refine ⟨fun a ↦ ?_⟩
  rw [← closure_eq_iff_isClosed]
  apply Set.Subset.antisymm _ subset_closure
  intro b hb
  by_contra hba
  exact h a b (Ne.symm hba) hb

omit [TopologicalSpace X] in
private theorem finite_of_compl_pair_subsingleton {a b : X}
    (hsub : (({a, b} : Set X)ᶜ).Subsingleton) : Finite X := by
  have huniv : (univ : Set X).Finite := by
    have hEq : (univ : Set X) = {a, b} ∪ ({a, b} : Set X)ᶜ := (union_compl_self _).symm
    rw [hEq]
    exact ((finite_singleton b).insert a).union hsub.finite
  exact Set.finite_univ_iff.mp huniv

/-! ### Main theorems -/

/-- Every non-T₁, biconnected space without a dispersion point is finite. -/
theorem finite_of_not_t1_biconnected_not_dispersion
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) : Finite X := by
  obtain ⟨a, b, hab, hbcl⟩ := exists_non_t1_pair hnt1
  exact finite_of_compl_pair_subsingleton
    (compl_pair_subsingleton_of_not_t1_pair hndisp hab hbcl)

/-- Every non-T₁, biconnected space without a dispersion point is completely normal. -/
theorem completelyNormalSpace_of_not_t1_biconnected_not_dispersion
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) :
    CompletelyNormalSpace X := by
  obtain ⟨a, b, hab, hbcl⟩ := exists_non_t1_pair hnt1
  exact completelyNormalSpace_of_compl_pair_subsingleton hndisp
    (compl_pair_subsingleton_of_not_t1_pair hndisp hab hbcl)

/-- Every non-T₁, biconnected space without a dispersion point has at most three points. -/
theorem card_le_three_of_not_t1_biconnected_not_dispersion
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) :
    Nat.card X ≤ 3 := by
  classical
  obtain ⟨a, b, hab, hbcl⟩ := exists_non_t1_pair hnt1
  have hsub := compl_pair_subsingleton_of_not_t1_pair hndisp hab hbcl
  have hfin : Finite X := finite_of_compl_pair_subsingleton hsub
  let := Fintype.ofFinite X
  rw [Nat.card_eq_fintype_card]
  by_cases hne : (({a, b} : Set X)ᶜ).Nonempty
  · obtain ⟨c, hc⟩ := hne
    have hcov : (Finset.univ : Finset X) ⊆ {a, b, c} := by
      intro x _
      by_cases hx : x ∈ ({a, b} : Set X)
      · rcases hx with rfl | rfl <;> simp
      · have hxc : x = c := hsub hx hc
        simp [hxc]
    calc
      Fintype.card X = (Finset.univ : Finset X).card := rfl
      _ ≤ ({a, b, c} : Finset X).card := Finset.card_le_card hcov
      _ ≤ 3 := by
        calc
          ({a, b, c} : Finset X).card ≤ ({b, c} : Finset X).card + 1 := Finset.card_insert_le _ _
          _ ≤ ({c} : Finset X).card + 1 + 1 := Nat.add_le_add_right (Finset.card_insert_le _ _) 1
          _ = 3 := by simp
  · have hcov : (Finset.univ : Finset X) ⊆ {a, b} := by
      intro x _
      by_contra hx
      exact hne ⟨x, fun h ↦ by rcases h with rfl | rfl <;> exact hx (by simp)⟩
    calc
      Fintype.card X = (Finset.univ : Finset X).card := rfl
      _ ≤ ({a, b} : Finset X).card := Finset.card_le_card hcov
      _ ≤ 2 := by
        calc
          ({a, b} : Finset X).card ≤ ({b} : Finset X).card + 1 := Finset.card_insert_le _ _
          _ = 2 := by simp
      _ ≤ 3 := by omega

/-- Every non-T₁, biconnected space without a dispersion point has exactly three points. -/
theorem card_eq_three_of_not_t1_biconnected_not_dispersion
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) :
    Nat.card X = 3 := by
  classical
  obtain ⟨a, b, hab, hbcl⟩ := exists_non_t1_pair hnt1
  have hsub := compl_pair_subsingleton_of_not_t1_pair hndisp hab hbcl
  have hle : Nat.card X ≤ 3 :=
    card_le_three_of_not_t1_biconnected_not_dispersion hnt1 hndisp
  have hfin : Finite X := finite_of_compl_pair_subsingleton hsub
  let := Fintype.ofFinite X
  have hne : (({a, b} : Set X)ᶜ).Nonempty := by
    by_contra hemp
    have hEq : ({a}ᶜ : Set X) = {b} := by
      ext x
      simp only [mem_compl_iff, mem_singleton_iff]
      constructor
      · intro hxa
        by_contra hxb
        exact hemp ⟨x, fun h ↦ by rcases h with rfl | rfl <;> contradiction⟩
      · rintro rfl
        exact hab.symm
    exact hndisp ⟨⟨a, hEq ▸ isTotallyDisconnected_singleton⟩⟩
  obtain ⟨c, hc⟩ := hne
  have hca : c ≠ a := fun h ↦ hc (by simp [h])
  have hcb : c ≠ b := fun h ↦ hc (by simp [h])
  have hge : 3 ≤ Nat.card X := by
    rw [Nat.card_eq_fintype_card]
    have hcard : ({a, b, c} : Finset X).card = 3 := by
      rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_singleton]
      · simp [hcb.symm]
      · simp [hab, hca.symm]
    rw [← hcard]
    exact Finset.card_le_univ _
  omega

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PlaneBaire
section _Consolidated_018

/-!
# Topologies on the plane between the Euclidean topology and the cross topology are Baire

Let `X` be a space in bijection `e : ℝ × ℝ ≃ X` with the plane, such that the topology of `X` is
finer than the Euclidean one (`e.symm` is continuous) and every horizontal and every vertical line
carries a topology at least as coarse as its Euclidean one (`x ↦ e (x, b)` and `y ↦ e (a, y)` are
continuous). Then `X` is a Baire space.

Suppose a nonempty open set `U` of `X` lay in the union of closed sets `F n` with empty interiors.
Pick `e (a, b) ∈ U`. The vertical line through it meets `U` in a set containing an interval
`I` about `b`. For each `y ∈ I` the horizontal line at height `y` meets `U` in a nonempty open set
covered by the closed sets `F n`, so by the Baire category theorem for `ℝ` some `F n` contains a
segment `(q₁, q₂) × {y}` with rational ends. Countably many triples `(n, q₁, q₂)` arise, so, again
by the Baire category theorem, the heights `y` with one of them are dense in some open interval `J`.
For `x ∈ (q₁, q₂)` the vertical line at `x` meets the closed set `F n` in a closed set containing
those heights, so it contains `J`. Thus `F n` contains `e '' ((q₁, q₂) × J)`, which is open since
the topology is finer than the Euclidean one: a contradiction.

The finest topology satisfying the hypotheses is the *cross topology*, in which a set is open when
it meets every horizontal and every vertical line in an open set; the radial plane
(`TopologyByExample.RadialPlane`) also satisfies them.

## Main statements

* `TopologyByExample.baireSpace_of_continuous_horizontal_vertical`: the theorem.
* `TopologyByExample.exists_subset_of_isOpen_subset_iUnion`: the Baire category theorem localized
  to an open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

/-- **The Baire category theorem, localized**: in a Baire space, if a nonempty open set lies in the
union of countably many closed sets, then one of them contains a nonempty open set. -/
theorem exists_subset_of_isOpen_subset_iUnion {Y : Type*} [TopologicalSpace Y] [BaireSpace Y]
    {ι : Type*} [Countable ι] {O : Set Y} (hO : IsOpen O) (hne : O.Nonempty) {C : ι → Set Y}
    (hC : ∀ i, IsClosed (C i)) (hcov : O ⊆ ⋃ i, C i) :
    ∃ i, ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ W ⊆ C i := by
  obtain ⟨y₀, hy₀⟩ := hne
  obtain ⟨i₀, -⟩ := mem_iUnion.1 (hcov hy₀)
  have hD : ⋃ i, (C i ∪ Oᶜ) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ O
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hy)
      exact mem_iUnion.2 ⟨i, Or.inl hi⟩
    · exact mem_iUnion.2 ⟨i₀, Or.inr hy⟩
  have hd := dense_iUnion_interior_of_closed (fun i ↦ (hC i).union hO.isClosed_compl) hD
  obtain ⟨y, hyO, hy⟩ := hd.inter_open_nonempty O hO ⟨y₀, hy₀⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  refine ⟨i, O ∩ interior (C i ∪ Oᶜ), hO.inter isOpen_interior, ⟨y, hyO, hi⟩, ?_⟩
  rintro z ⟨hzO, hz⟩
  exact (interior_subset hz).resolve_right (not_not.2 hzO)

/-- A nonempty open set of real numbers contains an open interval with rational ends. -/
theorem exists_rat_Ioo_subset {W : Set ℝ} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ q₁ q₂ : ℚ, q₁ < q₂ ∧ Ioo (q₁ : ℝ) q₂ ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hx
  obtain ⟨q₁, h1, h2⟩ := exists_rat_btwn (show x - ε < x by linarith)
  obtain ⟨q₂, h3, h4⟩ := exists_rat_btwn (show x < x + ε by linarith)
  refine ⟨q₁, q₂, by exact_mod_cast h2.trans h3, fun z hz ↦ hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith [hz.1, hz.2]

/-- **A topology on the plane between the Euclidean topology and the cross topology is Baire.** Let
`e : ℝ × ℝ ≃ X` be a bijection onto a space `X` such that `e.symm` is continuous (the topology of
`X` is finer than the Euclidean one) and the horizontal and vertical lines `x ↦ e (x, b)` and
`y ↦ e (a, y)` are continuous. Then `X` is a Baire space. -/
theorem baireSpace_of_continuous_horizontal_vertical {X : Type*} [TopologicalSpace X]
    (e : ℝ × ℝ ≃ X) (he : Continuous e.symm) (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b)) : BaireSpace X := by
  rw [baireSpace_iff_interior_iUnion_eq_empty]
  intro F hFc hFnd
  have hFi : ∀ n, interior (F n) = ∅ := fun n ↦ (hFc n).isNowhereDense_iff.1 (hFnd n)
  by_contra hne
  obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.1 hne
  set U := interior (⋃ n, F n)
  have hU : IsOpen U := isOpen_interior
  set a := (e.symm x₀).1
  set b := (e.symm x₀).2
  have hab : e (a, b) = x₀ := by simp [a, b]
  -- an interval of the vertical line through `x₀` lies in `U`
  obtain ⟨δ, hδ, hδU⟩ : ∃ δ > 0, Ioo (b - δ) (b + δ) ⊆ (fun y ↦ e (a, y)) ⁻¹' U := by
    obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.1 (hU.preimage (hv a)) b
      (show e (a, b) ∈ U by rw [hab]; exact hx₀)
    refine ⟨δ, hδ, fun y hy ↦ h ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [hy.1, hy.2]
  -- on each horizontal line through that interval, some `F n` contains a rational segment
  have hrow : ∀ y ∈ Ioo (b - δ) (b + δ), ∃ n : ℕ, ∃ q : ℚ × ℚ, q.1 < q.2 ∧
      ∀ x ∈ Ioo (q.1 : ℝ) q.2, e (x, y) ∈ F n := by
    intro y hy
    obtain ⟨n, W, hW, hWne, hWF⟩ := exists_subset_of_isOpen_subset_iUnion
      (hU.preimage (hh y)) ⟨a, hδU hy⟩ (C := fun n ↦ (fun x ↦ e (x, y)) ⁻¹' F n)
      (fun n ↦ (hFc n).preimage (hh y)) fun x hx ↦ by
        simpa only [mem_preimage, mem_iUnion] using interior_subset (s := ⋃ n, F n) hx
    obtain ⟨q₁, q₂, hq, hsub⟩ := exists_rat_Ioo_subset hW hWne
    exact ⟨n, (q₁, q₂), hq, fun x hx ↦ hWF (hsub hx)⟩
  choose! N Q hQ hNQ using hrow
  -- the heights with the same segment are dense in some open interval `G`
  set Y : ℕ × ℚ × ℚ → Set ℝ := fun i ↦ {y ∈ Ioo (b - δ) (b + δ) | N y = i.1 ∧ Q y = i.2}
  obtain ⟨⟨n, q⟩, G, hG, hGne, hGY⟩ := exists_subset_of_isOpen_subset_iUnion
    (O := Ioo (b - δ) (b + δ)) isOpen_Ioo ⟨b, by constructor <;> linarith⟩
    (C := fun i ↦ closure (Y i)) (fun _ ↦ isClosed_closure)
    fun y hy ↦ mem_iUnion.2 ⟨(N y, Q y), subset_closure ⟨hy, rfl, rfl⟩⟩
  obtain ⟨g, hg⟩ := hGne
  obtain ⟨y₀, hy₀⟩ := closure_nonempty_iff.1 ⟨g, hGY hg⟩
  have hq : (q.1 : ℝ) < q.2 := by
    have := hQ y₀ hy₀.1
    rw [hy₀.2.2] at this
    exact_mod_cast this
  -- so `F n` contains the open box `(q.1, q.2) × G`
  have hbox : ∀ x ∈ Ioo (q.1 : ℝ) q.2, ∀ y ∈ G, e (x, y) ∈ F n := by
    intro x hx y hy
    have hcl : IsClosed ((fun y ↦ e (x, y)) ⁻¹' F n) := (hFc n).preimage (hv x)
    have hYF : Y (n, q) ⊆ (fun y ↦ e (x, y)) ⁻¹' F n := by
      intro y' hy'
      have h := hNQ y' hy'.1
      rw [hy'.2.1, hy'.2.2] at h
      exact h x hx
    exact hcl.closure_subset_iff.2 hYF (hGY hy)
  have hopen : IsOpen (e.symm ⁻¹' (Ioo (q.1 : ℝ) q.2 ×ˢ G)) := (isOpen_Ioo.prod hG).preimage he
  have hsub : e.symm ⁻¹' (Ioo (q.1 : ℝ) q.2 ×ˢ G) ⊆ interior (F n) := by
    refine interior_maximal (fun z hz ↦ ?_) hopen
    have := hbox _ hz.1 _ hz.2
    simpa using this
  rw [hFi n] at hsub
  obtain ⟨x, hx⟩ := nonempty_Ioo.2 hq
  exact hsub (show e.symm (e (x, g)) ∈ Ioo (q.1 : ℝ) q.2 ×ˢ G by simpa using ⟨hx, hg⟩)

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PolishCdhDispersion
section _Consolidated_019

/-!
# Countable dense homogeneity and countable dispersion sets

A countable dispersion set can be moved off any closed set with empty interior
in a separable countable dense homogeneous space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X] [CountableDenseHomogeneousSpace X]
  [HasCountableDispersionSet X]

/-- Every closed set with empty interior in a separable countable dense homogeneous
space with a countable dispersion set is totally disconnected. -/
theorem totallyDisconnected_of_isClosed_interior_eq_empty {K : Set X} (hK : IsClosed K)
    (hKi : interior K = ∅) : IsTotallyDisconnected K := by
  obtain ⟨S, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := X)
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hKd : Dense Kᶜ := by rw [dense_iff_closure_eq, closure_compl, hKi, compl_empty]
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out (D ∪ S) (S ∩ Kᶜ)
    (hDc.union hc) (hd.mono subset_union_right) (hc.mono inter_subset_left)
    (hd.inter_of_isOpen_right hKd hK.isOpen_compl)
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hDt
  intro t htk
  refine ht t fun x hx ↦ ⟨e.symm x, ?_, e.apply_symm_apply x⟩
  intro h
  have hx' : x ∈ S ∩ Kᶜ := by
    rw [← he]
    exact ⟨e.symm x, Or.inl h, e.apply_symm_apply x⟩
  exact hx'.2 (htk hx)

/-- In a nowhere locally compact separable Hausdorff CDH space, a countable dispersion
set forces punctiformity. -/
theorem punctiform_of_cdh_countableDispersionSet [T2Space X] [NowhereLocallyCompactSpace X] :
    PunctiformSpace X where
  out K hK hconn := totallyDisconnected_of_isClosed_interior_eq_empty hK.isClosed
    (NowhereLocallyCompactSpace.out K hK) K Subset.rfl hconn

end TopologyByExample.PolishSpaces

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.PolishGraph
section _Consolidated_020

/-!
# Polish graphs from coordinatewise approximation

A countable separating family of continuous coordinates detects equality
with the proposed graph value. Only the coordinates need to converge.
The topology of the target need not be induced by these coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Countable ι]

/-- A graph restricted to a Gδ domain is Gδ if a countable separating family of its
real coordinates are pointwise limits there of continuous functions on the ambient space. -/
theorem isGδ_graphOn_of_tendsto_coordinates {s : Set X} (hs : IsGδ s)
    {f : X → Y} {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ s, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    IsGδ {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} := by
  let V (i : ι) (k n : ℕ) := {z : X × Y | dist (u i n z.1) (p i z.2) < 1 / (k + 1 : ℝ)}
  have ho (i : ι) (k n : ℕ) : IsOpen (V i k n) :=
    isOpen_lt (((hu i n).comp continuous_fst).dist ((hp i).comp continuous_snd)) continuous_const
  suffices {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} =
      Prod.fst ⁻¹' s ∩ ⋂ i, ⋂ k, ⋂ N, ⋃ n ≥ N, V i k n by
    rw [this]
    exact (hs.preimage continuous_fst).inter (IsGδ.iInter fun i ↦ IsGδ.iInter fun k ↦
      IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho i k n)
  ext z
  simp only [mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_iUnion, V]
  refine and_congr_right fun hz ↦ ⟨fun he i k N ↦ ?_, fun H ↦ hsep _ _ fun i ↦ ?_⟩
  · rw [← he]
    obtain ⟨m, hm⟩ := eventually_atTop.1
      (Metric.tendsto_nhds.1 (h _ hz i) (1 / (k + 1 : ℝ)) (by positivity))
    exact ⟨max m N, le_max_right .., hm _ (le_max_left ..)⟩
  · by_contra hne
    have hd := half_pos (dist_pos.mpr hne)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
    obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendsto_nhds.1 (h _ hz i) _ hd)
    obtain ⟨n, hn, hnk⟩ := H i k N
    have hh := dist_triangle_left (p i (f z.1)) (p i z.2) (u i n z.1)
    have ha := hN n hn
    change dist (u i n z.1) _ < _ at ha
    linarith

/-- Countably many exceptional inputs are allowed when the graph over them is closed. -/
theorem polishSpace_graph_of_tendsto_coordinates [PolishSpace X] [PolishSpace Y]
    {s : Set X} (hs : s.Countable) {f : X → Y}
    (hc : IsClosed {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2})
    {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ sᶜ, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    PolishSpace (Function.graph f) := by
  have he : Function.graph f = {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} ∪
      {z : X × Y | z.1 ∈ sᶜ ∧ f z.1 = z.2} := by
    ext z
    by_cases hz : z.1 ∈ s <;> simp [Function.graph, hz]
  rw [he]
  exact (hc.isGδ.union (isGδ_graphOn_of_tendsto_coordinates hs.isGδ_compl hp hsep hu h)).polishSpace

/-- A continuous bijection whose inverse preserves connected Polish subspaces reflects
and preserves total disconnectedness on Gδ sets. This applies simultaneously to the
complements of all countable sets in a Polish space. -/
theorem isTotallyDisconnected_preimage_iff_of_preconnected_lifts [PolishSpace X]
    (f : Y → X) (hf : Continuous f) (hb : Function.Bijective f)
    (hlift : ∀ C : Set X, PolishSpace C → IsPreconnected C → IsPreconnected (f ⁻¹' C))
    {s : Set X} (hs : IsGδ s) :
    IsTotallyDisconnected (f ⁻¹' s) ↔ IsTotallyDisconnected s := by
  constructor
  · intro ht t hts htc x hx y hy
    let C := connectedComponentIn s x
    have hC : IsGδ C := by
      obtain ⟨F, hF, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
        (s := connectedComponent (⟨x, hts hx⟩ : s)) isClosed_connectedComponent
      unfold C
      rw [connectedComponentIn_eq_image (hts hx), he, Subtype.range_coe]
      exact hF.isGδ.inter hs
    have hsub : t ⊆ C := htc.subset_connectedComponentIn hx hts
    have hsmall := ht _ (preimage_mono (connectedComponentIn_subset s x))
      (hlift C hC.polishSpace isPreconnected_connectedComponentIn)
    obtain ⟨a, ha⟩ := hb.surjective x
    obtain ⟨b, hb'⟩ := hb.surjective y
    exact ha.symm.trans ((congrArg f (hsmall (x := a) (y := b)
      (show f a ∈ C from ha.symm ▸ hsub hx) (show f b ∈ C from hb'.symm ▸ hsub hy))).trans hb')
  · intro ht t hts htc x hx y hy
    exact hb.injective (ht _ (image_subset_iff.mpr hts) (htc.image f hf.continuousOn)
      (mem_image_of_mem f hx) (mem_image_of_mem f hy))

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.PolishGroupDispersion
section _Consolidated_021

/-!
# Countable dispersion sets in Baire groups

A compact connected set in a nowhere locally compact Hausdorff Baire group can be
moved off any countable set by inversion followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

/-- A nowhere locally compact Hausdorff Baire group with a countable dispersion set
is punctiform. -/
theorem group_baire_nowhereLocallyCompact_cds_punctiform {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [T2Space X] [BaireSpace X]
    [NowhereLocallyCompactSpace X] [HasCountableDispersionSet X] : PunctiformSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let _ : Group X := g
  have _ : IsTopologicalGroup X := hg
  obtain ⟨D, hD, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have := hD.to_subtype
  refine ⟨fun K hK hc ↦ ?_⟩
  let F (d : D) := (fun x ↦ d.val * x) '' K
  have hF (d : D) : IsCompact (F d) := hK.image (continuous_const.mul continuous_id)
  have hd : Dense (⋂ d : D, (F d)ᶜ) :=
    dense_iInter_of_isOpen (fun d ↦ (hF d).isClosed.isOpen_compl) fun d ↦ by
      rw [← interior_eq_empty_iff_dense_compl]
      exact NowhereLocallyCompactSpace.out _ (hF d)
  obtain ⟨a, ha⟩ := hd.nonempty
  let f (x : X) := a * x⁻¹
  have hf : Continuous f := continuous_const.mul continuous_inv
  have hsub : f '' K ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact mem_iInter.mp ha ⟨f x, h⟩ ⟨x, hx, inv_mul_cancel_right a x⟩
  have hs := ht _ hsub (hc.image f hf.continuousOn)
  intro x hx y hy
  exact inv_injective (mul_left_cancel (hs (mem_image_of_mem f hx) (mem_image_of_mem f hy)))

end TopologyByExample.PolishSpaces

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.PolishLineCompact
section _Consolidated_022

/-!
# Connected homogeneous spaces with a compact summand

A nontrivial connected homogeneous subspace of a linearly ordered space has no
endpoints. If it is closed, its complement cannot be both nonempty and compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

private theorem no_top_of_homogeneous {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    {t : X} (ht : IsTop t) : False := by
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, ha⟩ := exists_ne t
  obtain ⟨b, hab, hbt⟩ := exists_between (lt_of_le_of_ne (ht a) ha)
  obtain ⟨h, hh⟩ := HomogeneousSpace.out t b
  let c := max (h.symm a) (h.symm t)
  have hlt {z : X} (hz : z ≠ b) : h.symm z < t := by
    refine lt_of_le_of_ne (ht _) fun he ↦ hz ?_
    rw [← hh, ← he, h.apply_symm_apply]
  have hc : c < t := max_lt (hlt hab.ne) (hlt hbt.ne')
  let f (x : X) := h (min x c)
  have hf : Continuous f := h.continuous.comp (continuous_id.min continuous_const)
  have hfa : f (h.symm a) = a := by
    simp only [f, c, min_eq_left (le_max_left _ _), h.apply_symm_apply]
  have hft : f (h.symm t) = t := by
    simp only [f, c, min_eq_left (le_max_right _ _), h.apply_symm_apply]
  obtain ⟨z, hz⟩ := intermediate_value_univ (h.symm a) (h.symm t) hf
    (show b ∈ Icc (f (h.symm a)) (f (h.symm t)) by rw [hfa, hft]; exact ⟨hab.le, hbt.le⟩)
  exact (lt_of_le_of_lt (min_le_right z c) hc).ne (h.injective (hz.trans hh.symm))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] {s : Set Y} [Nontrivial s] [HomogeneousSpace s]
    (hs : IsPreconnected s) (hc : IsClosed s) (hk : IsCompact sᶜ)
    {x y : Y} (hx : x ∈ s) (hy : y ∉ s) (hge : x ≤ y) : False := by
  have : OrdConnected s := hs.ordConnected
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.mp hs
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hge⟩
  have hn : p ∉ s := hp.1.1
  have hlub : IsLUB s p := by
    constructor
    · intro z hz
      exact le_of_not_gt fun h ↦ hn (hs.Icc_subset hx hz ⟨hp.1.2, h.le⟩)
    · intro b hb
      refine hp.2 ⟨?_, hb hx⟩
      intro h
      exact no_top_of_homogeneous (t := (⟨b, h⟩ : s)) (fun z ↦ hb z.property)
  exact hn (hlub.mem_of_isClosed ⟨x, hx⟩ hc)

private theorem compact_complement_empty {X Y : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) (hc : IsClosed (range f))
    (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) : False := by
  have hnt : Nontrivial (range f) := hf.toHomeomorph.injective.nontrivial
  have hhom := Homeomorph.homogeneousSpace_of_homeomorph hf.toHomeomorph
  have hs := isPreconnected_range hf.continuous
  obtain ⟨x, hx⟩ := range_nonempty f
  rcases le_total x y with h | h
  · exact no_complement_above hs hc hk hx hy h
  · exact @no_complement_above Yᵒᵈ _ _ _ (range f) hnt hhom hs hc hk x y hx hy h

/-- The topological sum of a connected homogeneous noncompact space and any
nonempty compact space is not linearly orderable. -/
theorem homogeneousSumCompact_not_linearlyOrderable {X K : Type*} [TopologicalSpace X]
    [TopologicalSpace K] [PreconnectedSpace X] [HomogeneousSpace X]
    [Nonempty K] [CompactSpace K] (hn : ¬CompactSpace X) :
    ¬∃ o : LinearOrder (X ⊕ K), @OrderTopology (X ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  rcases subsingleton_or_nontrivial X with h | h
  · exact hn inferInstance
  refine @compact_complement_empty X (X ⊕ K) _ _ _ h _ o ho Sum.inl .inl
    isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

end TopologyByExample.PolishSpaces

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.PolishLocalCut
section _Consolidated_023

/-!
# Local cut points from a countable dispersion set

Deleting the dispersion set disconnects an open component. The closures of the
two sides meet in a nonempty countable closed set. An isolated point of this
intersection separates a sufficiently small connected open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem dense_compl_of_countable_nlc [T1Space X] [BaireSpace X]
    [NowhereLocallyCompactSpace X] {D : Set X} (hd : D.Countable) : Dense Dᶜ := by
  have := hd.to_subtype
  have h : Dense (⋂ x : D, ({x.val} : Set X)ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl) fun x ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact NowhereLocallyCompactSpace.out _ isCompact_singleton
  refine h.mono fun x hx hxd ↦ ?_
  have hm : x ∈ ({x} : Set X)ᶜ := mem_iInter.mp hx (⟨x, hxd⟩ : D)
  exact hm rfl

private theorem isolate_on_countable_closed [IsCompletelyMetrizableSpace X]
    {B : Set X} (hb : IsClosed B) (hc : B.Countable) (hne : B.Nonempty) :
    ∃ x ∈ B, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ∩ B ⊆ {x} := by
  have := hc.to_subtype
  have := hne.to_subtype
  have := hb.isCompletelyMetrizableSpace
  have h : HasIsolatedPoint B :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨W, ho, he⟩ := isOpen_induced_iff.mp hx
  refine ⟨x, x.property, W, ho, ?_, ?_⟩
  · exact show x ∈ Subtype.val ⁻¹' W from he.symm ▸ mem_singleton x
  · rintro y ⟨hy, hyB⟩
    have hz : (⟨y, hyB⟩ : B) ∈ Subtype.val ⁻¹' W := hy
    rw [he] at hz
    exact congrArg Subtype.val (mem_singleton_iff.mp hz)

/-- A nonempty locally connected, completely metrizable, nowhere locally compact
space with a countable dispersion set has a local cut point. -/
theorem exists_local_cut_of_cds [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X]
    [HasCountableDispersionSet X] [NowhereLocallyCompactSpace X] [Nonempty X] :
    ∃ (V : Set X) (x : X), IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ ¬ IsPreconnected (V \ {x}) := by
  obtain ⟨p⟩ := ‹Nonempty X›
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  let U := connectedComponent p
  have hu : IsClopen U := isClopen_connectedComponent
  have hp : p ∈ U := mem_connectedComponent
  let E := U ∩ Dᶜ
  have he : U ⊆ closure E := (dense_compl_of_countable_nlc hd).open_subset_closure_inter hu.isOpen
  have hn : ¬ IsPreconnected E := by
    intro h
    have hsub : U.Subsingleton := fun _ ha _ hb ↦
      (ht E inter_subset_right h).closure (he ha) (he hb)
    exact (NowhereLocallyCompactSpace.out U hsub.isCompact ▸
      (hu.isOpen.interior_eq.symm ▸ hp : p ∈ interior U) : p ∈ (∅ : Set X))
  simp only [isPreconnected_closed_iff, not_forall] at hn
  obtain ⟨A, C, ha, hc, hac, hpa, hpc, hdis⟩ := hn
  let P := E ∩ A
  let Q := E ∩ C
  have hcov : U ⊆ closure P ∪ closure Q := by
    rw [← closure_union]
    refine he.trans (closure_mono fun x hx ↦ ?_)
    exact (hac hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)
  let B := U ∩ (closure P ∩ closure Q)
  have hne : B.Nonempty := by
    have hconn : IsPreconnected U := isPreconnected_connectedComponent
    apply isPreconnected_closed_iff.mp hconn
      _ _ isClosed_closure isClosed_closure hcov
    · obtain ⟨a, he', ha'⟩ := hpa
      exact ⟨a, he'.1, subset_closure ⟨he', ha'⟩⟩
    · obtain ⟨c, he', hc'⟩ := hpc
      exact ⟨c, he'.1, subset_closure ⟨he', hc'⟩⟩
  have hb : IsClosed B := hu.isClosed.inter (isClosed_closure.inter isClosed_closure)
  have hsubD : B ⊆ D := by
    refine fun x hx ↦ by_contra fun h ↦ hdis ⟨x, ⟨hx.1, h⟩, ?_, ?_⟩
    · exact closure_minimal (show P ⊆ A from inter_subset_right) ha hx.2.1
    · exact closure_minimal (show Q ⊆ C from inter_subset_right) hc hx.2.2
  obtain ⟨x, hx, W, hw, hxw, hwB⟩ := isolate_on_countable_closed hb (hd.mono hsubD) hne
  obtain ⟨V, hv, ho, hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x
      (W ∩ U) ((hw.inter hu.isOpen).mem_nhds ⟨hxw, hx.1⟩)
  refine ⟨V, x, ho, hconn, hxv, fun h ↦ ?_⟩
  have hmeet {R : Set X} (hr : R ⊆ E) (hxr : x ∈ closure R) :
      ((V \ {x}) ∩ closure R).Nonempty := by
    obtain ⟨y, hyv, hyr⟩ := mem_closure_iff.mp hxr V ho hxv
    refine ⟨y, ⟨hyv, ?_⟩, subset_closure hyr⟩
    rintro rfl
    exact (hr hyr).2 (hsubD hx)
  obtain ⟨y, hy, hp', hq'⟩ := isPreconnected_closed_iff.mp h _ _
    isClosed_closure isClosed_closure (fun y hy ↦ hcov (hv hy.1).2)
    (hmeet (show P ⊆ E from inter_subset_left) hx.2.1)
    (hmeet (show Q ⊆ E from inter_subset_left) hx.2.2)
  exact hy.2 (hwB ⟨(hv hy.1).1, (hv hy.1).2, hp', hq'⟩)

end TopologyByExample.PolishSpaces

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.PolishSpacesUniformCDH
section _Consolidated_024

/-!
# Countable dense homogeneity by uniformly continuous extensions

A complete metric space is countable dense homogeneous if a homeomorphism and
its inverse can be perturbed uniformly by arbitrarily small amounts, keeping
finitely many matches fixed and sending one further point into any dense set.
The proof alternates between the two countable dense sets and takes uniform
limits of the successive homeomorphisms and their inverses.

The back-and-forth proof was written by Gemini (Google DeepMind's AI model, via
Antigravity) under the direction of Lucas Wiman (lucaswiman), and generalized
by Codex (OpenAI's AI model) under his direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolishSpaces

open Set Filter Topology Function

/-- The extension property for an autohomeomorphism with uniformly continuous
forward and inverse maps. -/
def UniformCDHExtensions (X : Type*) [MetricSpace X] : Prop :=
  ∀ (H : X ≃ₜ X), UniformContinuous H → UniformContinuous H.symm →
    ∀ (A : Finset X) {D : Set X}, Dense D →
      ∀ {a : X}, a ∉ A → ∀ {ε : ℝ}, 0 < ε →
        ∃ (H' : X ≃ₜ X) (b : X), UniformContinuous H' ∧ UniformContinuous H'.symm ∧
          b ∈ D ∧ H' a = b ∧ (∀ x ∈ A, H' x = H x) ∧
          (∀ x, dist (H' x) (H x) < ε) ∧ (∀ y, dist (H'.symm y) (H.symm y) < ε)

variable {X : Type*} [MetricSpace X]

/-- State carried through the uniformly continuous back-and-forth construction. -/
private structure UCDHState (X : Type*) [MetricSpace X] (D₁ D₂ : Set X) where
  H : X ≃ₜ X
  hH : UniformContinuous H
  hHinv : UniformContinuous H.symm
  A : Finset X
  B : Finset X
  hAD₁ : ∀ x ∈ A, x ∈ D₁
  hBD₂ : ∀ y ∈ B, y ∈ D₂
  hmap : ∀ x, x ∈ A ↔ H x ∈ B

private theorem ucdh_step_even {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₂d : Dense D₂)
    (s : UCDHState X D₁ D₂) {a : X} (haD₁ : a ∈ D₁) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      a ∈ s'.A ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  classical
  by_cases hmem : a ∈ s.A
  · exact ⟨s, hmem, fun _ hx ↦ ⟨hx, rfl⟩, fun _ hy ↦ ⟨hy, rfl⟩,
      fun _ ↦ by simp, fun _ ↦ by simp⟩
  · obtain ⟨H', b, hH', hH'inv, hbD₂, hHa, hfix, hd1, hd2⟩ :=
      hExtend s.H s.hH s.hHinv s.A hD₂d hmem (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ k)
    refine ⟨⟨H', hH', hH'inv, insert a s.A, insert b s.B,
      fun x hx ↦ (Finset.mem_insert.1 hx).elim (· ▸ haD₁) (s.hAD₁ x),
      fun y hy ↦ (Finset.mem_insert.1 hy).elim (· ▸ hbD₂) (s.hBD₂ y),
      fun x ↦ ?_⟩, Finset.mem_insert_self a s.A, ?_, ?_, fun x ↦ (hd1 x).le, fun y ↦ (hd2 y).le⟩
    · simp only [Finset.mem_insert]
      constructor
      · rintro (rfl | hxA)
        · exact Or.inl hHa
        · exact Or.inr (by rw [hfix x hxA]; exact (s.hmap x).1 hxA)
      · rintro (hHb | hHB)
        · exact Or.inl (H'.injective (hHb.trans hHa.symm))
        · right
          have hpre : s.H.symm (H' x) ∈ s.A :=
            (s.hmap _).2 (by simpa using hHB)
          have h3 := hfix (s.H.symm (H' x)) hpre
          simp only [Homeomorph.apply_symm_apply] at h3
          exact H'.injective h3.symm ▸ hpre
    · intro x hxA
      exact ⟨Finset.mem_insert_of_mem hxA, hfix x hxA⟩
    · intro y hyB
      refine ⟨Finset.mem_insert_of_mem hyB, ?_⟩
      have hxA : s.H.symm y ∈ s.A := (s.hmap _).2 (by simpa using hyB)
      have h1 := hfix (s.H.symm y) hxA
      simp only [Homeomorph.apply_symm_apply] at h1
      exact H'.injective (by simpa using h1.symm)

private theorem ucdh_step_odd {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₁d : Dense D₁)
    (s : UCDHState X D₁ D₂) {b : X} (hbD₂ : b ∈ D₂) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      b ∈ s'.B ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  let sFlip : UCDHState X D₂ D₁ :=
    ⟨s.H.symm, s.hHinv, s.hH, s.B, s.A, s.hBD₂, s.hAD₁,
      fun y ↦ by
        have := (s.hmap (s.H.symm y)).symm
        simpa using this⟩
  obtain ⟨t, hbA, hfixA, hfixB, hd1, hd2⟩ := ucdh_step_even hExtend hD₁d sFlip hbD₂ k
  refine ⟨⟨t.H.symm, t.hHinv, t.hH, t.B, t.A, t.hBD₂, t.hAD₁,
    fun x ↦ by
      have := (t.hmap (t.H.symm x)).symm
      simpa using this⟩, hbA, hfixB, hfixA, hd2, hd1⟩

private theorem dist_le_two_mul_half_pow {f : ℕ → X → X}
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∀ m d x, dist (f m x) (f (m + d) x) ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) := by
  intro m d
  induction d with
  | zero => intro x; simp
  | succ d ih =>
    intro x
    have h1 := ih x
    have h2 : dist (f (m + d) x) (f (m + d + 1) x) ≤ (1 / 2 : ℝ) ^ (m + d) := by
      rw [dist_comm]; exact hstep (m + d) x
    calc dist (f m x) (f (m + (d + 1)) x)
        ≤ dist (f m x) (f (m + d) x) + dist (f (m + d) x) (f (m + d + 1) x) :=
          dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) + (1 / 2 : ℝ) ^ (m + d) :=
          add_le_add h1 h2
      _ = 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ (d + 1)) := by
          rw [pow_add, pow_succ]; ring

private theorem exists_uniform_limit [CompleteSpace X] {f : ℕ → X → X}
    (hcont : ∀ n, Continuous (f n))
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ g : X → X, Continuous g ∧
      (∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) ∧
      (∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m) := by
  have hbound : ∀ m n x, m ≤ n → dist (f m x) (f n x) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m n x hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    have h := dist_le_two_mul_half_pow hstep m d x
    have hpos : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ d := by positivity
    have hmpos : (0 : ℝ) ≤ 2 * (1 / 2 : ℝ) ^ m := by positivity
    nlinarith
  have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
      (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
  have hcauchy : ∀ x, CauchySeq (fun n ↦ f n x) := fun x ↦ by
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hNlt : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN N le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f m x) (f n x) ≤ dist (f N x) (f m x) + dist (f N x) (f n x) := by
          rw [dist_comm (f N x) (f m x)]; exact dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ N + 2 * (1 / 2 : ℝ) ^ N :=
          add_le_add (hbound N m x hm) (hbound N n x hn)
      _ < ε / 2 + ε / 2 := add_lt_add hNlt hNlt
      _ = ε := add_halves ε
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete (hcauchy x)
  have hlim_bound : ∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m := fun m x ↦
    le_of_tendsto (tendsto_const_nhds.dist (hg x))
      (eventually_atTop.2 ⟨m, fun n hn ↦ hbound m n x hn⟩)
  have hg_cont : Continuous g := by
    rw [Metric.continuous_iff]
    intro x ε hε
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 3) (by linarith)
    have hmlt : 2 * (1 / 2 : ℝ) ^ m < ε / 3 := by
      have := hm m le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    obtain ⟨δ, hδpos, hδ⟩ := (Metric.continuous_iff.1 (hcont m)) x (ε / 3) (by linarith)
    refine ⟨δ, hδpos, fun y hy ↦ ?_⟩
    have h1 : dist (g y) (f m y) ≤ 2 * (1 / 2 : ℝ) ^ m := by
      rw [dist_comm]; exact hlim_bound m y
    calc dist (g y) (g x) ≤ dist (g y) (f m y) + dist (f m y) (g x) := dist_triangle _ _ _
      _ ≤ dist (g y) (f m y) + (dist (f m y) (f m x) + dist (f m x) (g x)) :=
          add_le_add le_rfl (dist_triangle _ _ _)
      _ < ε := by linarith [hδ y hy, hlim_bound m x]
  exact ⟨g, hg_cont, hg, hlim_bound⟩

/-- Uniformly continuous extensions on finite matched sets give countable dense homogeneity
in a complete metric space. -/
theorem cdh_of_uniformExtensions [CompleteSpace X] [Nonempty X]
    (hExtend : UniformCDHExtensions X) : CountableDenseHomogeneousSpace X := by
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  have hD₁ne : D₁.Nonempty := hD₁d.nonempty_iff.2 ‹Nonempty X›
  have hD₂ne : D₂.Nonempty := hD₂d.nonempty_iff.2 ‹Nonempty X›
  have _ : Countable D₁ := hD₁c.to_subtype
  have _ : Nonempty D₁ := hD₁ne.to_subtype
  have _ : Countable D₂ := hD₂c.to_subtype
  have _ : Nonempty D₂ := hD₂ne.to_subtype
  obtain ⟨e₁, he₁⟩ := exists_surjective_nat D₁
  obtain ⟨e₂, he₂⟩ := exists_surjective_nat D₂
  let init : UCDHState X D₁ D₂ :=
    ⟨Homeomorph.refl _, uniformContinuous_id, uniformContinuous_id, ∅, ∅,
      fun _ h ↦ (Finset.notMem_empty _ h).elim,
      fun _ h ↦ (Finset.notMem_empty _ h).elim, fun _ ↦ Iff.rfl⟩
  let step : ℕ → UCDHState X D₁ D₂ → UCDHState X D₁ D₂ := fun k s ↦
    if k % 2 = 0 then
      (ucdh_step_even hExtend hD₂d s (e₁ (k / 2)).property k).choose
    else
      (ucdh_step_odd hExtend hD₁d s (e₂ (k / 2)).property k).choose
  let S : ℕ → UCDHState X D₁ D₂ := Nat.rec init step
  have hstep_props : ∀ k,
      (∀ x ∈ (S k).A, x ∈ (S (k + 1)).A ∧ (S (k + 1)).H x = (S k).H x) ∧
      (∀ y ∈ (S k).B, y ∈ (S (k + 1)).B ∧ (S (k + 1)).H.symm y = (S k).H.symm y) ∧
      (∀ x, dist ((S (k + 1)).H x) ((S k).H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist ((S (k + 1)).H.symm y) ((S k).H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
    intro k
    by_cases hk : k % 2 = 0
    · have hspec := (ucdh_step_even hExtend hD₂d (S k) (e₁ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
    · have hspec := (ucdh_step_odd hExtend hD₁d (S k) (e₂ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
  have hA_mono : ∀ {m n x}, m ≤ n → x ∈ (S m).A → x ∈ (S n).A ∧ (S n).H x = (S m).H x := by
    intro m n x hmn hx
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hx, rfl⟩
    | succ k _ ih =>
      obtain ⟨hxk, hHk⟩ := ih
      obtain ⟨hxk1, hHk1⟩ := (hstep_props k).1 x hxk
      exact ⟨hxk1, hHk1.trans hHk⟩
  have hB_mono : ∀ {m n y}, m ≤ n → y ∈ (S m).B →
      y ∈ (S n).B ∧ (S n).H.symm y = (S m).H.symm y := by
    intro m n y hmn hy
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hy, rfl⟩
    | succ k _ ih =>
      obtain ⟨hyk, hHk⟩ := ih
      obtain ⟨hyk1, hHk1⟩ := (hstep_props k).2.1 y hyk
      exact ⟨hyk1, hHk1.trans hHk⟩
  obtain ⟨f, hf_cont, hf_lim, hf_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.continuous) (fun k x ↦ (hstep_props k).2.2.1 x)
  obtain ⟨g, hg_cont, hg_lim, hg_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.symm.continuous) (fun k y ↦ (hstep_props k).2.2.2 y)
  have hgf : LeftInverse g f := fun x ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hg_cont.continuousAt.tendsto.comp (hf_lim x)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (g (f x)) (g ((S m).H x)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (g ((S m).H x)) x ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hg_bd m ((S m).H x)
      simpa [dist_comm] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (g (f x)) x ≤ dist (g (f x)) (g ((S m).H x)) + dist (g ((S m).H x)) x :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  have hfg : RightInverse g f := fun y ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hf_cont.continuousAt.tendsto.comp (hg_lim y)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (f (g y)) (f ((S m).H.symm y)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (f ((S m).H.symm y)) y ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hf_bd m ((S m).H.symm y)
      simpa [dist_comm] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f (g y)) y ≤ dist (f (g y)) (f ((S m).H.symm y)) + dist (f ((S m).H.symm y)) y :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  let H : X ≃ₜ X :=
    { toFun := f, invFun := g, left_inv := hgf, right_inv := hfg,
      continuous_toFun := hf_cont, continuous_invFun := hg_cont }
  refine ⟨H, ?_⟩
  ext y
  simp only [mem_image]
  constructor
  · rintro ⟨x, hxD₁, rfl⟩
    obtain ⟨j, hj⟩ := he₁ ⟨x, hxD₁⟩
    have hmem : x ∈ (S (2 * j + 1)).A := by
      have hspec := (ucdh_step_even hExtend hD₂d (S (2 * j)) (e₁ j).property (2 * j)).choose_spec.1
      have hmod : (2 * j) % 2 = 0 := by omega
      have hdiv : (2 * j) / 2 = j := by omega
      have hval : (e₁ j).val = x := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 1, (S n).H x = (S (2 * j + 1)).H x :=
      fun n hn ↦ (hA_mono hn hmem).2
    have hfx : f x = (S (2 * j + 1)).H x :=
      tendsto_nhds_unique (hf_lim x) (tendsto_atTop_of_eventually_const hconst)
    change f x ∈ D₂
    rw [hfx]
    exact (S (2 * j + 1)).hBD₂ _ (((S (2 * j + 1)).hmap x).1 hmem)
  · intro hyD₂
    obtain ⟨j, hj⟩ := he₂ ⟨y, hyD₂⟩
    have hmem : y ∈ (S (2 * j + 2)).B := by
      have hspec :=
        (ucdh_step_odd hExtend hD₁d (S (2 * j + 1)) (e₂ j).property (2 * j + 1)).choose_spec.1
      have hmod : (2 * j + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * j + 1) / 2 = j := by omega
      have hval : (e₂ j).val = y := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 2, (S n).H.symm y = (S (2 * j + 2)).H.symm y :=
      fun n hn ↦ (hB_mono hn hmem).2
    have hgy : g y = (S (2 * j + 2)).H.symm y :=
      tendsto_nhds_unique (hg_lim y) (tendsto_atTop_of_eventually_const hconst)
    refine ⟨g y, ?_, hfg y⟩
    rw [hgy]
    exact (S (2 * j + 2)).hAD₁ _
      (((S (2 * j + 2)).hmap _).2 (by simpa using hmem))

end TopologyByExample.PolishSpaces

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.ProductRealBaire
section _Consolidated_025

/-!
# Baire property of products of real lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ProductRealBaire
variable {ι : Type*}

/-- A cylinder with compact coordinate restrictions of nonempty interior. -/
structure Box (ι : Type*) where
  /-- Coordinates on which the cylinder imposes a restriction. -/
  support : Finset ι
  /-- Compact sets with nonempty interior supplying the coordinate restrictions. -/
  compact : ι → PositiveCompacts ℝ

/-- The allowed values of a coordinate. -/
def Box.coord (B : Box ι) (i : ι) : Set ℝ :=
  by
    classical
    exact if i ∈ B.support then B.compact i else univ
/-- The closed cylinder. -/
def Box.carrier (B : Box ι) : Set (ι → ℝ) := {x | ∀ i, x i ∈ B.coord i}
/-- The open cylinder obtained by taking coordinate interiors. -/
def Box.core (B : Box ι) : Set (ι → ℝ) :=
  {x | ∀ i ∈ B.support, x i ∈ interior (B.compact i : Set ℝ)}

/-- The core is open. -/
theorem Box.isOpen_core (B : Box ι) : IsOpen B.core := by
  classical
  have h := isOpen_biInter_finset (s := B.support)
    (f := fun i ↦ (fun x : ι → ℝ ↦ x i) ⁻¹' interior (B.compact i : Set ℝ))
    (fun i _ ↦ isOpen_interior.preimage (continuous_apply (A := fun _ : ι ↦ ℝ) i))
  convert h using 1
  ext x
  simp [Box.core]
/-- The core is nonempty. -/
theorem Box.core_nonempty (B : Box ι) : B.core.Nonempty := by
  choose x hx using fun i ↦ (B.compact i).interior_nonempty
  exact ⟨x, fun i _ ↦ hx i⟩
/-- The core lies in the closed cylinder. -/
theorem Box.core_subset (B : Box ι) : B.core ⊆ B.carrier := by
  classical
  intro x hx i
  by_cases hi : i ∈ B.support
  · simpa [Box.coord, hi] using interior_subset (hx i hi)
  · simp [Box.coord, hi]

/-- Every nonempty open set contains such a cylinder. -/
theorem exists_box {U : Set (ι → ℝ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : Box ι, B.carrier ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨F, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  have hK (i : ι) : ∃ K : PositiveCompacts ℝ, i ∈ F → (K : Set ℝ) ⊆ A i := by
    by_cases hi : i ∈ F
    · obtain ⟨K, hK⟩ := (hA i hi).1.exists_positiveCompacts_closure_subset ⟨x i, (hA i hi).2⟩
      exact ⟨K, fun _ ↦ subset_closure.trans hK⟩
    · obtain ⟨K, _⟩ := (isOpen_univ : IsOpen (univ : Set ℝ)).exists_positiveCompacts_closure_subset
        ⟨0, mem_univ _⟩
      exact ⟨K, fun h ↦ (hi h).elim⟩
  choose K hK using hK
  refine ⟨⟨F, K⟩, fun y hy ↦ hAU fun i hi ↦ hK i hi ?_⟩
  have hyi : y i ∈ (if i ∈ F then (K i : Set ℝ) else univ) := hy i
  split_ifs at hyi with h
  · exact hyi
  · exact (h hi).elim

/-- Each coordinate restriction is closed. -/
theorem Box.isClosed_coord (B : Box ι) (i : ι) : IsClosed (B.coord i) := by
  classical
  unfold Box.coord
  split_ifs
  · exact (B.compact i).isCompact.isClosed
  · exact isClosed_univ
/-- Inclusion of cylinders entails inclusion of each coordinate restriction. -/
theorem Box.coord_mono {A B : Box ι} (h : A.carrier ⊆ B.carrier) (i : ι) :
    A.coord i ⊆ B.coord i := by
  classical
  obtain ⟨x, hx⟩ := A.core_nonempty.mono A.core_subset
  intro t ht
  have hy : Function.update x i t ∈ A.carrier := by
    intro j
    by_cases hj : j = i
    · subst j
      simpa using ht
    · simpa [Function.update_of_ne hj] using hx j
  simpa using h hy i

/-- A decreasing sequence of compact-coordinate cylinders has a point in common. -/
theorem nonempty_iInter (B : ℕ → Box ι) (h : Antitone (fun n ↦ (B n).carrier)) :
    (⋂ n, (B n).carrier).Nonempty := by
  classical
  have hcoord (i : ι) : (⋂ n, (B n).coord i).Nonempty := by
    have ha : Antitone (fun n ↦ (B n).coord i) := fun n m hnm ↦ Box.coord_mono (h hnm) i
    by_cases hi : ∃ m, i ∈ (B m).support
    · obtain ⟨m, hm⟩ := hi
      have hc : IsCompact ((B m).coord i) := by
        simpa [Box.coord, hm] using ((B m).compact i).isCompact
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        (fun n ↦ (B (n + m)).coord i)
        (fun n ↦ ha (by omega))
        (fun n ↦ by
          obtain ⟨y, hy⟩ := (B (n + m)).core_nonempty.mono (B (n + m)).core_subset
          exact ⟨y i, hy i⟩)
        (by simpa using hc) (fun n ↦ (B (n + m)).isClosed_coord i)
      refine ⟨x, mem_iInter.mpr fun n ↦ ha (Nat.le_add_right n m) ?_⟩
      exact mem_iInter.mp hx n
    · refine ⟨0, mem_iInter.mpr fun n ↦ ?_⟩
      simp [Box.coord, show i ∉ (B n).support from fun hn ↦ hi ⟨n, hn⟩]
  choose x hx using hcoord
  exact ⟨x, mem_iInter.mpr fun n i ↦ mem_iInter.mp (hx i) n⟩

/-- An arbitrary product of real lines is a Baire space. -/
theorem baireSpace : BaireSpace (ι → ℝ) := by
  classical
  constructor
  intro U ho hd
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨B₀, hB₀⟩ := exists_box hO hOne
  have step (n : ℕ) (B : Box ι) : ∃ C : Box ι, C.carrier ⊆ B.core ∩ U n :=
    exists_box (B.isOpen_core.inter (ho n))
      ((hd n).inter_open_nonempty _ B.isOpen_core B.core_nonempty)
  choose next hnext using step
  let B : ℕ → Box ι := Nat.rec B₀ next
  have hs (n : ℕ) : (B (n + 1)).carrier ⊆ (B n).core ∩ U n := hnext n (B n)
  have ha : Antitone (fun n ↦ (B n).carrier) := antitone_nat_of_succ_le
    fun n ↦ (hs n).trans (inter_subset_left.trans (B n).core_subset)
  obtain ⟨x, hx⟩ := nonempty_iInter B ha
  exact ⟨x, hB₀ (mem_iInter.mp hx 0), mem_iInter.mpr fun n ↦ (hs n (mem_iInter.mp hx (n+1))).2⟩
end TopologyByExample.ProductRealBaire

end
end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.T0BiconnectedNoDispersionObstructions
section _Consolidated_026

/-!
# Finiteness and complete normality of T₀ non-T₁ dispersion-free biconnected spaces

This file proves that if a T₀, non-T₁, biconnected space without a dispersion point is either
locally connected or path connected, then it has at most three points and is therefore finite
and completely normal.

The core argument observes that a non-T₁ pair `a ≠ b` with `b ∈ closure {a}` makes `{a, b}` a
nondegenerate connected set, forcing `{a, b}ᶜ` to be totally disconnected. Either local
connectedness or path connectedness forces every point `x ∉ {a, b}` to be specialization-adjacent
to `a` or `b`. If there were two distinct points `c, d ∉ {a, b}`, biconnectedness would force
every `x ∉ {a, b}` to be adjacent only to one endpoint `p ∈ {a, b}`, making `Y = {p}ᶜ` connected
with at least three points while every `Y \ {y}` is totally disconnected — impossible by splitting
`Y \ {q}` into two separated sets and adjoining `q` to the side avoiding a third point.

## Main statements

* `TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_locallyConnected`
* `TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_locallyConnected`
* `TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_pathConnected`
* `TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_pathConnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Symmetric specialization adjacency: `x` and `y` are comparable in the specialization
preorder. -/
private def SpecAdj_m026 (x y : X) : Prop :=
  y ∈ closure ({x} : Set X) ∨ x ∈ closure ({y} : Set X)

omit [TopologicalSpace X] in
private theorem not_subsingleton_pair_m026 {u v : X} (h : u ≠ v) :
    ¬ ({u, v} : Set X).Subsingleton :=
  fun hs ↦ h (hs (mem_insert u {v}) (Or.inr (mem_singleton v)))

private theorem isPreconnected_pair_of_specAdj_m026 {x y : X} (h : SpecAdj_m026 x y) :
    IsPreconnected ({x, y} : Set X) := by
  rcases h with hxy | hyx
  · refine (isPreconnected_singleton (x := x)).subset_closure (by simp) ?_
    exact insert_subset (subset_closure (mem_singleton x)) (singleton_subset_iff.mpr hxy)
  · rw [pair_comm]
    refine (isPreconnected_singleton (x := y)).subset_closure (by simp) ?_
    exact insert_subset (subset_closure (mem_singleton y)) (singleton_subset_iff.mpr hyx)

/-- If `Y` is preconnected and `Y \ {q}` splits into two separated subsets `U` and `V` that are
relatively closed in `Y \ {q}`, then `insert q U` is preconnected. -/
private theorem isPreconnected_insert_of_separated_compl_m026 {Y U V : Set X} {q : X}
    (hY : IsPreconnected Y) (hq : q ∈ Y)
    (hUsub : U ⊆ Y \ {q}) (hVsub : V ⊆ Y \ {q})
    (hUcl : ∀ x ∈ Y \ {q}, x ∈ closure U → x ∈ U)
    (hVcl : ∀ x ∈ Y \ {q}, x ∈ closure V → x ∈ V)
    (hdis : Disjoint U V) (hcov : U ∪ V = Y \ {q}) :
    IsPreconnected (insert q U) := by
  intro A B hA hB hsub hA_ne hB_ne
  have hqAB : q ∈ A ∨ q ∈ B := hsub (mem_insert q U)
  have main : ∀ {A' B' : Set X}, IsOpen A' → IsOpen B' → insert q U ⊆ A' ∪ B' →
      q ∈ A' → ((insert q U) ∩ B').Nonempty → ((insert q U) ∩ (A' ∩ B')).Nonempty := by
    intro A' B' hA' hB' hsub' hqA' hB'_ne
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hclF : closure (U ∩ B') ∩ Y ⊆ U ∩ B' := by
      intro x ⟨hxcl, hxY⟩
      have hx_notA' : x ∉ A' := by
        intro hxA'
        obtain ⟨z, hzA', hzU, hzB'⟩ := mem_closure_iff.mp hxcl A' hA' hxA'
        exact (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨Or.inr hzU, hzA', hzB'⟩
      have hxq : x ≠ q := fun h ↦ hx_notA' (h ▸ hqA')
      have hxU : x ∈ U := hUcl x ⟨hxY, hxq⟩ (closure_mono inter_subset_left hxcl)
      have hxB' : x ∈ B' := (hsub' (Or.inr hxU)).resolve_left hx_notA'
      exact ⟨hxU, hxB'⟩
    let W1 : Set X := B' ∩ (closure V)ᶜ
    let W2 : Set X := (closure (U ∩ B'))ᶜ
    have hW1 : IsOpen W1 := hB'.inter isClosed_closure.isOpen_compl
    have hW2 : IsOpen W2 := isClosed_closure.isOpen_compl
    have hYcov : Y ⊆ W1 ∪ W2 := by
      intro x hxY
      by_cases hx : x ∈ closure (U ∩ B')
      · left
        have ⟨hxU, hxB'⟩ := hclF ⟨hx, hxY⟩
        refine ⟨hxB', fun hxVcl ↦ ?_⟩
        have hxV : x ∈ V := hVcl x (hUsub hxU) hxVcl
        exact Set.disjoint_left.mp hdis hxU hxV
      · exact Or.inr hx
    have hYW1 : (Y ∩ W1).Nonempty := by
      obtain ⟨z, hzins, hzB'⟩ := hB'_ne
      have hzq : z ≠ q := fun h ↦
        (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨hzins, h ▸ hqA', hzB'⟩
      have hzU : z ∈ U := by
        rcases hzins with rfl | hzU
        · exact (hzq rfl).elim
        · exact hzU
      have hzVcl : z ∉ closure V := fun hzVcl ↦
        Set.disjoint_left.mp hdis hzU (hVcl z (hUsub hzU) hzVcl)
      exact ⟨z, (hUsub hzU).1, hzB', hzVcl⟩
    have hYW2 : (Y ∩ W2).Nonempty := by
      refine ⟨q, hq, fun hqcl ↦ ?_⟩
      have ⟨hqU, _⟩ := hclF ⟨hqcl, hq⟩
      exact (hUsub hqU).2 rfl
    obtain ⟨w, hwY, ⟨hwB', hwVcl⟩, hw_notcl⟩ := hY W1 W2 hW1 hW2 hYcov hYW1 hYW2
    have hw_notUB' : w ∉ U ∩ B' := fun h ↦ hw_notcl (subset_closure h)
    have hw_notU : w ∉ U := fun h ↦ hw_notUB' ⟨h, hwB'⟩
    have hwq : w ≠ q := fun h ↦
      (Set.eq_empty_iff_forall_notMem.mp hemp) w ⟨h ▸ mem_insert q U, h ▸ hqA', hwB'⟩
    have hwV : w ∈ V := by
      have : w ∈ U ∪ V := hcov.symm ▸ ⟨hwY, hwq⟩
      exact this.resolve_left hw_notU
    exact hwVcl (subset_closure hwV)
  rcases hqAB with hqA | hqB
  · exact main hA hB hsub hqA hB_ne
  · obtain ⟨w, hw, hwB, hwA⟩ := main hB hA (by simpa [union_comm] using hsub) hqB hA_ne
    exact ⟨w, hw, hwA, hwB⟩

/-- Core structural lemma: in a biconnected space without a dispersion point, if `a ≠ b` satisfy
`SpecAdj_m026 a b` and every `x ∉ {a, b}` satisfies `SpecAdj_m026 x a ∨ SpecAdj_m026 x b`, then
`{a, b}ᶜ` has at most one point (so `X` has at most three points). -/
private theorem compl_pair_subsingleton_of_forall_specAdj [BiconnectedSpace X]
    (hndisp : ¬ HasDispersionPoint X) {a b : X} (hab : a ≠ b) (hadj : SpecAdj_m026 a b)
    (hall : ∀ x : X, x ∉ ({a, b} : Set X) → SpecAdj_m026 x a ∨ SpecAdj_m026 x b) :
    (({a, b} : Set X)ᶜ).Subsingleton := by
  have hab_conn : IsPreconnected ({a, b} : Set X) := isPreconnected_pair_of_specAdj_m026 hadj
  have hab_notsub : ¬ ({a, b} : Set X).Subsingleton := not_subsingleton_pair_m026 hab
  have htd_ab : IsTotallyDisconnected (({a, b} : Set X)ᶜ) := by
    intro s hs_sub hs_conn
    have hdis : Disjoint ({a, b} : Set X) s := disjoint_compl_right.mono_right hs_sub
    exact (BiconnectedSpace.subsingleton_or_subsingleton hab_conn hs_conn hdis).resolve_left
      hab_notsub
  intro c hc d hd
  by_contra hcd
  have hno_cross : ∀ {u v : X}, u ∉ ({a, b} : Set X) → v ∉ ({a, b} : Set X) → u ≠ v →
      SpecAdj_m026 u a → SpecAdj_m026 v b → False := by
    intro u v hu hv huv hua hvb
    have hua_ne : u ≠ a := fun h ↦ hu (by simp [h])
    have hvb_ne : v ≠ b := fun h ↦ hv (by simp [h])
    have hdis : Disjoint ({u, a} : Set X) {v, b} := by
      rw [Set.disjoint_left]
      intro z hzu hzv
      rcases hzu with rfl | rfl <;> rcases hzv with heq | heq
      · exact huv heq
      · exact hu (by simp [heq])
      · exact hv (by simp [heq.symm])
      · exact hab heq
    exact (BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_pair_of_specAdj_m026 hua) (isPreconnected_pair_of_specAdj_m026 hvb) hdis).elim
      (not_subsingleton_pair_m026 hua_ne) (not_subsingleton_pair_m026 hvb_ne)
  have hstar : ∃ p q : X, ({p, q} : Set X) = {a, b} ∧ p ≠ q ∧
      ∀ x : X, x ∉ ({p, q} : Set X) → SpecAdj_m026 x p := by
    rcases hall c hc with hca_adj | hcb_adj
    · refine ⟨a, b, rfl, hab, fun x hx ↦ (hall x hx).resolve_right fun hxb_adj ↦ ?_⟩
      by_cases hxc : x = c
      · subst hxc
        rcases hall d hd with hda_adj | hdb_adj
        · exact hno_cross hd hc (Ne.symm hcd) hda_adj hxb_adj
        · exact hno_cross hc hd hcd hca_adj hdb_adj
      · exact hno_cross hc hx (Ne.symm hxc) hca_adj hxb_adj
    · refine ⟨b, a, pair_comm b a, hab.symm, fun x hx ↦ ?_⟩
      rw [pair_comm] at hx
      exact (hall x hx).resolve_left fun hxa_adj ↦ by
        by_cases hxc : x = c
        · subst hxc
          rcases hall d hd with hda_adj | hdb_adj
          · exact hno_cross hd hc (Ne.symm hcd) hda_adj hcb_adj
          · exact hno_cross hc hd hcd hxa_adj hdb_adj
        · exact hno_cross hx hc hxc hxa_adj hcb_adj
  obtain ⟨p, q, hpq_eq, hpq, hstar_p⟩ := hstar
  have htd_pq : IsTotallyDisconnected (({p, q} : Set X)ᶜ) := hpq_eq ▸ htd_ab
  have hcpq : c ∉ ({p, q} : Set X) := hpq_eq ▸ hc
  have hdpq : d ∉ ({p, q} : Set X) := hpq_eq ▸ hd
  have hcp : c ≠ p := fun h ↦ hcpq (by simp [h])
  have hcq : c ≠ q := fun h ↦ hcpq (by simp [h])
  have hdp : d ≠ p := fun h ↦ hdpq (by simp [h])
  have hdq : d ≠ q := fun h ↦ hdpq (by simp [h])
  have hnot_td_p : ¬ IsTotallyDisconnected ({p}ᶜ : Set X) := fun h ↦
    hndisp ⟨⟨p, h⟩⟩
  rw [IsTotallyDisconnected] at hnot_td_p
  push Not at hnot_td_p
  obtain ⟨C, hC_sub, hC_conn, hC_nontriv⟩ := hnot_td_p
  have hC_notsub : ¬ C.Subsingleton := hC_nontriv.not_subsingleton
  have hC_eq : C = {p}ᶜ := by
    apply Set.Subset.antisymm hC_sub
    intro x hx
    have hxp : x ≠ p := hx
    by_cases hxq : x = q
    · subst hxq
      by_contra hqC
      have hC_sub' : C ⊆ ({p, x} : Set X)ᶜ := by
        intro z hzC hzpq
        rcases hzpq with rfl | rfl
        · exact hC_sub hzC rfl
        · exact hqC hzC
      exact hC_notsub (htd_pq C hC_sub' hC_conn)
    · have hxpq : x ∉ ({p, q} : Set X) := by
        intro h
        rcases h with rfl | rfl
        · exact hxp rfl
        · exact hxq rfl
      by_contra hxC
      have hdis : Disjoint ({x, p} : Set X) C := by
        rw [Set.disjoint_left]
        intro z hzp hzC
        rcases hzp with rfl | rfl
        · exact hxC hzC
        · exact hC_sub hzC rfl
      exact (BiconnectedSpace.subsingleton_or_subsingleton
        (isPreconnected_pair_of_specAdj_m026 (hstar_p x hxpq)) hC_conn hdis).elim
        (not_subsingleton_pair_m026 hxp) hC_notsub
  have hY_conn : IsPreconnected ({p}ᶜ : Set X) := hC_eq ▸ hC_conn
  have htd_c : IsTotallyDisconnected (({p}ᶜ : Set X) \ {c}) := by
    intro s hs_sub hs_conn
    have hdis : Disjoint ({c, p} : Set X) s := by
      rw [Set.disjoint_left]
      intro z hzp hzs
      rcases hzp with rfl | rfl
      · exact (hs_sub hzs).2 rfl
      · exact (hs_sub hzs).1 rfl
    exact (BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_pair_of_specAdj_m026 (hstar_p c hcpq)) hs_conn hdis).resolve_left
      (not_subsingleton_pair_m026 hcp)
  have hYq_not_conn : ¬ IsPreconnected (({p}ᶜ : Set X) \ {q}) := by
    intro hconn
    have hsub : (({p}ᶜ : Set X) \ {q}) ⊆ ({p, q} : Set X)ᶜ := by
      intro z ⟨hzp, hzq⟩ hzpq
      rcases hzpq with rfl | rfl
      · exact hzp rfl
      · exact hzq rfl
    exact hcd (htd_pq _ hsub hconn ⟨hcp, hcq⟩ ⟨hdp, hdq⟩)
  rw [isPreconnected_iff_subset_of_disjoint_closed] at hYq_not_conn
  push Not at hYq_not_conn
  obtain ⟨F₁, F₂, hF₁, hF₂, hcov, hFdis, hnotF₂, hnotF₁⟩ := hYq_not_conn
  let U : Set X := (({p}ᶜ : Set X) \ {q}) ∩ F₁
  let V : Set X := (({p}ᶜ : Set X) \ {q}) ∩ F₂
  have hUsub : U ⊆ ({p}ᶜ : Set X) \ {q} := inter_subset_left
  have hVsub : V ⊆ ({p}ᶜ : Set X) \ {q} := inter_subset_left
  have hUV_dis : Disjoint U V := by
    rw [Set.disjoint_left]
    intro z ⟨hz, hz₁⟩ ⟨_, hz₂⟩
    exact (Set.eq_empty_iff_forall_notMem.mp hFdis) z ⟨hz, hz₁, hz₂⟩
  have hUV_cov : U ∪ V = ({p}ᶜ : Set X) \ {q} := by
    ext z
    simp only [U, V, mem_union, mem_inter_iff]
    constructor
    · rintro (⟨hz, _⟩ | ⟨hz, _⟩) <;> exact hz
    · intro hz
      rcases hcov hz with h1 | h2
      · exact Or.inl ⟨hz, h1⟩
      · exact Or.inr ⟨hz, h2⟩
  have hUcl : ∀ x ∈ ({p}ᶜ : Set X) \ {q}, x ∈ closure U → x ∈ U := fun x hx hcl ↦
    ⟨hx, hF₁.closure_subset_iff.mpr inter_subset_right hcl⟩
  have hVcl : ∀ x ∈ ({p}ᶜ : Set X) \ {q}, x ∈ closure V → x ∈ V := fun x hx hcl ↦
    ⟨hx, hF₂.closure_subset_iff.mpr inter_subset_right hcl⟩
  have hU_ne : U.Nonempty := by
    obtain ⟨z, hz, hz_not2⟩ := Set.not_subset.mp hnotF₁
    exact ⟨z, hz, (hcov hz).resolve_right hz_not2⟩
  have hV_ne : V.Nonempty := by
    obtain ⟨z, hz, hz_not1⟩ := Set.not_subset.mp hnotF₂
    exact ⟨z, hz, (hcov hz).resolve_left hz_not1⟩
  have hqY : q ∈ ({p}ᶜ : Set X) := hpq.symm
  have hcYq : c ∈ ({p}ᶜ : Set X) \ {q} := ⟨hcp, hcq⟩
  have hqU_conn : IsPreconnected (insert q U) :=
    isPreconnected_insert_of_separated_compl_m026 hY_conn hqY hUsub hVsub hUcl hVcl hUV_dis hUV_cov
  have hqV_conn : IsPreconnected (insert q V) :=
    isPreconnected_insert_of_separated_compl_m026 hY_conn hqY hVsub hUsub hVcl hUcl hUV_dis.symm
      ((union_comm V U).trans hUV_cov)
  have hcUV : c ∈ U ∨ c ∈ V := by
    rw [← mem_union, hUV_cov]
    exact hcYq
  rcases hcUV with hcU | hcV
  · obtain ⟨v, hvV⟩ := hV_ne
    have hsub_c : insert q V ⊆ ({p}ᶜ : Set X) \ {c} := by
      intro z hz
      rcases hz with rfl | hzV
      · exact ⟨hqY, hcq.symm⟩
      · exact ⟨(hVsub hzV).1, fun h ↦ Set.disjoint_left.mp hUV_dis hcU (h ▸ hzV)⟩
    have hvq : v = q := htd_c _ hsub_c hqV_conn (Or.inr hvV) (mem_insert q V)
    exact (hVsub hvV).2 hvq
  · obtain ⟨u, huU⟩ := hU_ne
    have hsub_c : insert q U ⊆ ({p}ᶜ : Set X) \ {c} := by
      intro z hz
      rcases hz with rfl | hzU
      · exact ⟨hqY, hcq.symm⟩
      · exact ⟨(hUsub hzU).1, fun h ↦ Set.disjoint_left.mp hUV_dis (h ▸ hzU) hcV⟩
    have huq : u = q := htd_c _ hsub_c hqU_conn (Or.inr huU) (mem_insert q U)
    exact (hUsub huU).2 huq

/-- A biconnected space with at most three points and no dispersion point is completely
normal (in fact every pair of points is specialization-comparable). -/
private theorem completelyNormalSpace_of_compl_pair_subsingleton_m026
    [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X) {a b : X}
    (hsub : (({a, b} : Set X)ᶜ).Subsingleton) : CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hxA⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨y, hyB⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
  exfalso
  have hxy : x ≠ y := fun h ↦ Set.disjoint_left.mp hAB (h ▸ subset_closure hxA) hyB
  have hnot_yx : y ∉ closure ({x} : Set X) := fun h ↦
    Set.disjoint_left.mp hAB (closure_mono (singleton_subset_iff.mpr hxA) h) hyB
  have hnot_xy : x ∉ closure ({y} : Set X) := fun h ↦
    Set.disjoint_left.mp hBA hxA (closure_mono (singleton_subset_iff.mpr hyB) h)
  have htd_xy : IsTotallyDisconnected ({x, y} : Set X) := by
    intro s hs_sub hs_conn u hu v hv
    by_contra huv
    have hs_eq : s = {x, y} := by
      apply Set.Subset.antisymm hs_sub
      rcases hs_sub hu with hux | huy <;> rcases hs_sub hv with hvx | hvy
      · exact (huv (hux.trans hvx.symm)).elim
      · rw [← hux, ← hvy]
        exact insert_subset hu (singleton_subset_iff.mpr hv)
      · rw [← huy, ← hvx, pair_comm]
        exact insert_subset hu (singleton_subset_iff.mpr hv)
      · exact (huv (huy.trans hvy.symm)).elim
    rw [hs_eq] at hs_conn
    have hdis := hs_conn (closure ({y} : Set X))ᶜ (closure ({x} : Set X))ᶜ
      isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl
      (by
        intro z hz
        rcases hz with rfl | rfl
        · exact Or.inl hnot_xy
        · exact Or.inr hnot_yx)
      ⟨x, by simp, hnot_xy⟩ ⟨y, by simp, hnot_yx⟩
    obtain ⟨z, hz, hz1, hz2⟩ := hdis
    rcases hz with rfl | rfl
    · exact hz2 (subset_closure (mem_singleton z))
    · exact hz1 (subset_closure (mem_singleton z))
  have hcompl_sub : (({x, y} : Set X)ᶜ).Subsingleton := by
    have hfin_three : ∃ c : X, (univ : Set X) ⊆ {a, b, c} := by
      by_cases hne : (({a, b} : Set X)ᶜ).Nonempty
      · obtain ⟨c, hc⟩ := hne
        refine ⟨c, fun z _ ↦ ?_⟩
        by_cases hzab : z ∈ ({a, b} : Set X)
        · rcases hzab with rfl | rfl <;> simp
        · exact Or.inr (Or.inr (hsub hzab hc))
      · refine ⟨a, fun z _ ↦ ?_⟩
        by_contra hz
        exact hne ⟨z, fun h ↦ by rcases h with rfl | rfl <;> exact hz (by simp)⟩
    obtain ⟨c, hc_cov⟩ := hfin_three
    intro u hu v hv
    have hu3 : u = a ∨ u = b ∨ u = c := hc_cov (mem_univ u)
    have hv3 : v = a ∨ v = b ∨ v = c := hc_cov (mem_univ v)
    have hx3 : x = a ∨ x = b ∨ x = c := hc_cov (mem_univ x)
    have hy3 : y = a ∨ y = b ∨ y = c := hc_cov (mem_univ y)
    have hux : u ≠ x := fun h ↦ hu (by simp [h])
    have huy : u ≠ y := fun h ↦ hu (by simp [h])
    have hvx : v ≠ x := fun h ↦ hv (by simp [h])
    have hvy : v ≠ y := fun h ↦ hv (by simp [h])
    grind
  by_cases hne : (({x, y} : Set X)ᶜ).Nonempty
  · obtain ⟨z, hz⟩ := hne
    have hEq : ({z}ᶜ : Set X) = {x, y} := by
      ext w
      simp only [mem_compl_iff, mem_singleton_iff, mem_insert_iff]
      constructor
      · intro hwz
        by_contra hwxy
        exact hwz (hcompl_sub hwxy hz)
      · rintro (rfl | rfl) h
        · exact hz (by simp [h])
        · exact hz (by simp [h])
    exact hndisp ⟨⟨z, hEq ▸ htd_xy⟩⟩
  · have hEq : ({x}ᶜ : Set X) = {y} := by
      ext w
      simp only [mem_compl_iff, mem_singleton_iff]
      constructor
      · intro hwx
        by_contra hwy
        exact hne ⟨w, fun h ↦ by rcases h with rfl | rfl <;> contradiction⟩
      · rintro rfl
        exact hxy.symm
    exact hndisp ⟨⟨x, hEq ▸ isTotallyDisconnected_singleton⟩⟩

omit [TopologicalSpace X] in
private theorem finite_of_compl_pair_subsingleton_m026 {a b : X}
    (hsub : (({a, b} : Set X)ᶜ).Subsingleton) : Finite X := by
  have huniv : (univ : Set X).Finite := by
    have hEq : (univ : Set X) = {a, b} ∪ ({a, b} : Set X)ᶜ := (union_compl_self _).symm
    rw [hEq]
    exact ((finite_singleton b).insert a).union hsub.finite
  exact Set.finite_univ_iff.mp huniv

private theorem exists_non_t1_pair_m026 (hnt1 : ¬ T1Space X) :
    ∃ a b : X, a ≠ b ∧ b ∈ closure ({a} : Set X) := by
  by_contra h
  push Not at h
  apply hnt1
  refine ⟨fun a ↦ ?_⟩
  rw [← closure_eq_iff_isClosed]
  apply Set.Subset.antisymm _ subset_closure
  intro b hb
  by_contra hba
  exact h a b (Ne.symm hba) hb

private theorem forall_specAdj_of_locallyConnected [BiconnectedSpace X]
    [LocallyConnectedSpace X] {a b : X} (hab : a ≠ b) (hadj : SpecAdj_m026 a b) :
    ∀ x : X, x ∉ ({a, b} : Set X) → SpecAdj_m026 x a ∨ SpecAdj_m026 x b := by
  have hab_conn : IsPreconnected ({a, b} : Set X) := isPreconnected_pair_of_specAdj_m026 hadj
  have hab_notsub : ¬ ({a, b} : Set X).Subsingleton := not_subsingleton_pair_m026 hab
  have htd_ab : IsTotallyDisconnected (({a, b} : Set X)ᶜ) := by
    intro s hs_sub hs_conn
    exact (BiconnectedSpace.subsingleton_or_subsingleton hab_conn hs_conn
      (disjoint_compl_right.mono_right hs_sub)).resolve_left hab_notsub
  intro x hx
  by_cases hxa : x ∈ closure ({a} : Set X)
  · exact Or.inl (Or.inr hxa)
  by_cases hxb : x ∈ closure ({b} : Set X)
  · exact Or.inr (Or.inr hxb)
  let V : Set X := (closure ({a} : Set X) ∪ closure ({b} : Set X))ᶜ
  have hV_open : IsOpen V := (isClosed_closure.union isClosed_closure).isOpen_compl
  have hxV : x ∈ V := fun h ↦ h.elim hxa hxb
  have hV_sub : V ⊆ ({a, b} : Set X)ᶜ := by
    intro z hz hzab
    rcases hzab with rfl | rfl
    · exact hz (Or.inl (subset_closure (mem_singleton z)))
    · exact hz (Or.inr (subset_closure (mem_singleton z)))
  have hcomp_eq : connectedComponentIn V x = {x} := by
    apply Set.Subset.antisymm
    · intro y hy
      exact htd_ab _ ((connectedComponentIn_subset V x).trans hV_sub)
        isPreconnected_connectedComponentIn hy (mem_connectedComponentIn hxV)
    · exact singleton_subset_iff.mpr (mem_connectedComponentIn hxV)
  have hx_open : IsOpen ({x} : Set X) := hcomp_eq ▸ hV_open.connectedComponentIn
  have hx_not_closed : ¬ IsClosed ({x} : Set X) := by
    intro hx_closed
    have huniv : ({x} : Set X) = univ :=
      IsClopen.eq_univ ⟨hx_closed, hx_open⟩ (singleton_nonempty x)
    have ha_mem : a ∈ ({x} : Set X) := huniv.symm ▸ mem_univ a
    exact hx (by simp [mem_singleton_iff.mp ha_mem])
  have hnot_sub : ¬ closure ({x} : Set X) ⊆ {x} := fun h ↦
    hx_not_closed (closure_eq_iff_isClosed.mp (Set.Subset.antisymm h subset_closure))
  obtain ⟨y, hy_cl, hyx⟩ := Set.not_subset.mp hnot_sub
  have hy_ab : y ∈ ({a, b} : Set X) := by
    by_contra hy_not
    have hpair_sub : ({x, y} : Set X) ⊆ ({a, b} : Set X)ᶜ := by
      intro z hz
      rcases hz with rfl | rfl
      · exact hx
      · exact hy_not
    have hpair_conn : IsPreconnected ({x, y} : Set X) :=
      isPreconnected_pair_of_specAdj_m026 (Or.inl hy_cl)
    exact hyx (htd_ab _ hpair_sub hpair_conn (by simp) (by simp))
  rcases hy_ab with rfl | rfl
  · exact Or.inl (Or.inl hy_cl)
  · exact Or.inr (Or.inl hy_cl)

private theorem forall_specAdj_of_pathPreconnected [BiconnectedSpace X]
    [PathPreconnectedSpace X] {a b : X} (hab : a ≠ b) (hadj : SpecAdj_m026 a b) :
    ∀ x : X, x ∉ ({a, b} : Set X) → SpecAdj_m026 x a ∨ SpecAdj_m026 x b := by
  have hab_conn : IsPreconnected ({a, b} : Set X) := isPreconnected_pair_of_specAdj_m026 hadj
  have hab_notsub : ¬ ({a, b} : Set X).Subsingleton := not_subsingleton_pair_m026 hab
  have htd_ab : IsTotallyDisconnected (({a, b} : Set X)ᶜ) := by
    intro s hs_sub hs_conn
    exact (BiconnectedSpace.subsingleton_or_subsingleton hab_conn hs_conn
      (disjoint_compl_right.mono_right hs_sub)).resolve_left hab_notsub
  intro x hx
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined x a
  let S : Set ℝ := Subtype.val '' {t : I | γ t ∈ ({a, b} : Set X)}
  have hS_ne : S.Nonempty := ⟨(1 : I).val, ⟨1, by simp [γ.target], rfl⟩⟩
  have hS_bdd : BddBelow S := ⟨0, by rintro _ ⟨t, -, rfl⟩; exact t.property.1⟩
  let t₀r : ℝ := sInf S
  have ht₀_mem : t₀r ∈ Icc (0 : ℝ) 1 := by
    constructor
    · exact le_csInf hS_ne (by rintro _ ⟨t, -, rfl⟩; exact t.property.1)
    · exact csInf_le hS_bdd ⟨1, by simp [γ.target], rfl⟩
  let t₀ : I := ⟨t₀r, ht₀_mem⟩
  have hconst_lt : ∀ t : I, t.val < t₀r → γ t = x := by
    intro t ht
    have hpre : IsPreconnected (γ '' Iio t₀) :=
      isPreconnected_Iio.image γ γ.continuous.continuousOn
    have hsub : γ '' Iio t₀ ⊆ ({a, b} : Set X)ᶜ := by
      rintro _ ⟨u, hu, rfl⟩ hu_ab
      have hu' : u.val < t₀r := hu
      have hle : t₀r ≤ u.val := csInf_le hS_bdd ⟨u, hu_ab, rfl⟩
      linarith
    have h0_lt : (0 : I) < t₀ := lt_of_le_of_lt t.property.1 ht
    exact htd_ab _ hsub hpre ⟨t, ht, rfl⟩ ⟨0, h0_lt, γ.source⟩
  by_cases ht₀_ab : γ t₀ ∈ ({a, b} : Set X)
  · have ht₀_pos : 0 < t₀r := by
      by_contra hle
      have h0 : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₀.property.1)
      have : x ∈ ({a, b} : Set X) := by
        simpa [h0, γ.source] using ht₀_ab
      exact hx this
    have hcl : γ t₀ ∈ closure ({x} : Set X) := by
      rw [mem_closure_iff]
      intro U hU hγU
      have hopen : IsOpen (γ ⁻¹' U) := hU.preimage γ.continuous
      rw [Metric.isOpen_iff] at hopen
      obtain ⟨ε, hε, hball⟩ := hopen t₀ hγU
      let s_val : ℝ := max 0 (t₀r - ε / 2)
      have hs_mem : s_val ∈ Icc (0 : ℝ) 1 := by
        constructor
        · exact le_max_left _ _
        · exact max_le (by norm_num) (by linarith [t₀.property.2])
      let s : I := ⟨s_val, hs_mem⟩
      have hs_lt : s.val < t₀r := max_lt ht₀_pos (by linarith)
      have hs_dist : dist s t₀ < ε := by
        change |s_val - t₀r| < ε
        rw [abs_of_neg (by linarith)]
        have : t₀r - ε / 2 ≤ s_val := le_max_right _ _
        linarith
      exact ⟨γ s, hball hs_dist, hconst_lt s hs_lt⟩
    rcases ht₀_ab with ha | hb
    · exact Or.inl (Or.inl (ha ▸ hcl))
    · exact Or.inr (Or.inl (hb ▸ hcl))
  · have hγt₀_eq : γ t₀ = x := by
      by_cases ht₀_pos : 0 < t₀r
      · have hpre : IsPreconnected (γ '' Iic t₀) :=
          isPreconnected_Iic.image γ γ.continuous.continuousOn
        have hsub : γ '' Iic t₀ ⊆ ({a, b} : Set X)ᶜ := by
          rintro _ ⟨u, hu, rfl⟩ hu_ab
          have hu' : u.val ≤ t₀r := hu
          rcases lt_or_eq_of_le hu' with hlt | heq
          · exact hx (hconst_lt u hlt ▸ hu_ab)
          · have : u = t₀ := Subtype.ext heq
            exact ht₀_ab (this ▸ hu_ab)
        exact htd_ab _ hsub hpre ⟨t₀, le_rfl, rfl⟩ ⟨0, t₀.property.1, γ.source⟩
      · have h0 : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp ht₀_pos) t₀.property.1)
        simp [h0]
    have hcl : x ∈ closure ({a, b} : Set X) := by
      rw [mem_closure_iff]
      intro U hU hxU
      have hopen : IsOpen (γ ⁻¹' U) := hU.preimage γ.continuous
      rw [Metric.isOpen_iff] at hopen
      have ht₀U : t₀ ∈ γ ⁻¹' U := by
        change γ t₀ ∈ U
        rwa [hγt₀_eq]
      obtain ⟨ε, hε, hball⟩ := hopen t₀ ht₀U
      obtain ⟨r, ⟨t, ht_ab, rfl⟩, hrt⟩ := Real.lt_sInf_add_pos hS_ne hε
      have hle : t₀r ≤ t.val := csInf_le hS_bdd ⟨t, ht_ab, rfl⟩
      have hdist : dist t t₀ < ε := by
        change |t.val - t₀r| < ε
        rw [abs_of_nonneg (by linarith)]
        linarith
      exact ⟨γ t, hball hdist, ht_ab⟩
    have hcl' : x ∈ closure ({a} : Set X) ∪ closure ({b} : Set X) := by
      rw [← closure_union, singleton_union]
      exact hcl
    rcases hcl' with hxa | hxb
    · exact Or.inl (Or.inr hxa)
    · exact Or.inr (Or.inr hxb)

/-! ### Main theorems -/

/-- Every non-T₁, biconnected, locally connected space without a dispersion point is finite. -/
theorem finite_of_not_t1_biconnected_not_dispersion_locallyConnected
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X)
    [LocallyConnectedSpace X] : Finite X := by
  obtain ⟨a, b, hab, hcl⟩ := exists_non_t1_pair_m026 hnt1
  exact finite_of_compl_pair_subsingleton_m026
    (compl_pair_subsingleton_of_forall_specAdj hndisp hab (Or.inl hcl)
      (forall_specAdj_of_locallyConnected hab (Or.inl hcl)))

/-- Every non-T₁, biconnected, locally connected space without a dispersion point is
completely normal. -/
theorem completelyNormalSpace_of_not_t1_biconnected_not_dispersion_locallyConnected
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X)
    [LocallyConnectedSpace X] : CompletelyNormalSpace X := by
  obtain ⟨a, b, hab, hcl⟩ := exists_non_t1_pair_m026 hnt1
  exact completelyNormalSpace_of_compl_pair_subsingleton_m026 hndisp
    (compl_pair_subsingleton_of_forall_specAdj hndisp hab (Or.inl hcl)
      (forall_specAdj_of_locallyConnected hab (Or.inl hcl)))

/-- Every non-T₁, biconnected, path-connected space without a dispersion point is finite. -/
theorem finite_of_not_t1_biconnected_not_dispersion_pathConnected
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X)
    [PathPreconnectedSpace X] : Finite X := by
  obtain ⟨a, b, hab, hcl⟩ := exists_non_t1_pair_m026 hnt1
  exact finite_of_compl_pair_subsingleton_m026
    (compl_pair_subsingleton_of_forall_specAdj hndisp hab (Or.inl hcl)
      (forall_specAdj_of_pathPreconnected hab (Or.inl hcl)))

/-- Every non-T₁, biconnected, path-connected space without a dispersion point is
completely normal. -/
theorem completelyNormalSpace_of_not_t1_biconnected_not_dispersion_pathConnected
    (hnt1 : ¬ T1Space X) [BiconnectedSpace X] (hndisp : ¬ HasDispersionPoint X)
    [PathPreconnectedSpace X] : CompletelyNormalSpace X := by
  obtain ⟨a, b, hab, hcl⟩ := exists_non_t1_pair_m026 hnt1
  exact completelyNormalSpace_of_compl_pair_subsingleton_m026 hndisp
    (compl_pair_subsingleton_of_forall_specAdj hndisp hab (Or.inl hcl)
      (forall_specAdj_of_pathPreconnected hab (Or.inl hcl)))

end TopologyByExample

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.TaggedCantor
section _Consolidated_027

/-!
# Tagged disjoint subspaces of Cantor space

Prepending a binary tag places two embedded spaces in disjoint clopen
regions of Cantor space. Their topological sum therefore embeds into Cantor
space. The Baire-space code reuses the singleton-coordinate encoding already
used for its real embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples

/-- The existing singleton code viewed in Cantor space before its real embedding. -/
def baireCantor (f : ℕ → ℕ) : ℕ → Bool :=
  cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n))

/-- The Baire code is a topological embedding into Cantor space. -/
theorem isEmbedding_baireCantor : IsEmbedding baireCantor :=
  cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
    (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))

/-- Prepend a fixed binary tag to a sequence. -/
def tagged (b : Bool) (x : ℕ → Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => x n

/-- Prepending a fixed tag is continuous. -/
theorem continuous_tagged (b : Bool) : Continuous (tagged b) := by
  apply continuous_pi
  intro n
  cases n with
  | zero => exact continuous_const
  | succ n => exact continuous_apply n

/-- The tail map continuously recovers the input, so tagging is an embedding. -/
theorem isEmbedding_tagged (b : Bool) : IsEmbedding (tagged b) :=
  (show Function.LeftInverse (fun x : ℕ → Bool ↦ fun n ↦ x (n + 1)) (tagged b)
    from fun _ ↦ rfl).isEmbedding (continuous_pi fun _ ↦ continuous_apply _) (continuous_tagged b)

/-- The condition of having a fixed first binary coordinate is closed. -/
theorem isClosed_first_coordinate (b : Bool) : IsClosed {x : ℕ → Bool | x 0 = b} :=
  isClosed_eq (continuous_apply 0) continuous_const

/-- Two differently tagged Cantor embeddings jointly embed their topological sum. -/
theorem isEmbedding_tagged_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → ℕ → Bool} {g : Y → ℕ → Bool} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (Sum.elim (tagged false ∘ f) (tagged true ∘ g)) := by
  have hfc : closure (range (tagged false ∘ f)) ⊆ {x : ℕ → Bool | x 0 = false} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate false)
  have hgc : closure (range (tagged true ∘ g)) ⊆ {x : ℕ → Bool | x 0 = true} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate true)
  apply ((isEmbedding_tagged false).comp hf).sumElim ((isEmbedding_tagged true).comp hg)
  · apply Set.disjoint_left.mpr
    rintro x hx ⟨y, rfl⟩
    have h := hfc hx
    cases h
  · apply Set.disjoint_left.mpr
    rintro x ⟨y, rfl⟩ hx
    have h := hgc hx
    cases h

end TopologyByExample.ScaleSets

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.UltraconnectedBiconnected
section _Consolidated_028

/-!
# Finiteness and complete normality of dispersion-free ultraconnected biconnected spaces

Every ultraconnected biconnected space without a dispersion point has at most three points,
and is therefore finite and completely normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If `Y` is preconnected and `Y \ {q}` splits into two separated sets `U` and `V`
that are closed in `Y \ {q}`, then `insert q U` is preconnected. -/
private theorem isPreconnected_insert_of_clopen_compl_singleton {Y U V : Set X} {q : X}
    (hY : IsPreconnected Y) (hq : q ∈ Y)
    (hUsub : U ⊆ Y \ {q}) (hVsub : V ⊆ Y \ {q})
    (hUcl : ∀ x ∈ Y \ {q}, x ∈ closure U → x ∈ U)
    (hVcl : ∀ x ∈ Y \ {q}, x ∈ closure V → x ∈ V)
    (hdis : Disjoint U V) (hcov : U ∪ V = Y \ {q}) :
    IsPreconnected (insert q U) := by
  intro A B hA hB hsub hA_ne hB_ne
  have hqAB : q ∈ A ∨ q ∈ B := hsub (mem_insert q U)
  have main : ∀ {A' B' : Set X}, IsOpen A' → IsOpen B' → insert q U ⊆ A' ∪ B' →
      q ∈ A' → ((insert q U) ∩ B').Nonempty → ((insert q U) ∩ (A' ∩ B')).Nonempty := by
    intro A' B' hA' hB' hsub' hqA' hB'_ne
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hclF : closure (U ∩ B') ∩ Y ⊆ U ∩ B' := by
      intro x ⟨hxcl, hxY⟩
      have hx_notA' : x ∉ A' := by
        intro hxA'
        obtain ⟨z, hzA', hzU, hzB'⟩ := mem_closure_iff.mp hxcl A' hA' hxA'
        exact (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨Or.inr hzU, hzA', hzB'⟩
      have hxq : x ≠ q := fun h ↦ hx_notA' (h ▸ hqA')
      have hxU : x ∈ U := hUcl x ⟨hxY, hxq⟩ (closure_mono inter_subset_left hxcl)
      have hxB' : x ∈ B' := (hsub' (Or.inr hxU)).resolve_left hx_notA'
      exact ⟨hxU, hxB'⟩
    let W1 : Set X := B' ∩ (closure V)ᶜ
    let W2 : Set X := (closure (U ∩ B'))ᶜ
    have hW1 : IsOpen W1 := hB'.inter isClosed_closure.isOpen_compl
    have hW2 : IsOpen W2 := isClosed_closure.isOpen_compl
    have hYcov : Y ⊆ W1 ∪ W2 := by
      intro x hxY
      by_cases hx : x ∈ closure (U ∩ B')
      · left
        have ⟨hxU, hxB'⟩ := hclF ⟨hx, hxY⟩
        refine ⟨hxB', fun hxVcl ↦ ?_⟩
        have hxV : x ∈ V := hVcl x (hUsub hxU) hxVcl
        exact Set.disjoint_left.mp hdis hxU hxV
      · exact Or.inr hx
    have hYW1 : (Y ∩ W1).Nonempty := by
      obtain ⟨z, hzins, hzB'⟩ := hB'_ne
      have hzq : z ≠ q := fun h ↦
        (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨hzins, h ▸ hqA', hzB'⟩
      have hzU : z ∈ U := by
        rcases hzins with rfl | hzU
        · exact (hzq rfl).elim
        · exact hzU
      have hzVcl : z ∉ closure V := fun hzVcl ↦
        Set.disjoint_left.mp hdis hzU (hVcl z (hUsub hzU) hzVcl)
      exact ⟨z, (hUsub hzU).1, hzB', hzVcl⟩
    have hYW2 : (Y ∩ W2).Nonempty := by
      refine ⟨q, hq, fun hqcl ↦ ?_⟩
      have ⟨hqU, _⟩ := hclF ⟨hqcl, hq⟩
      exact (hUsub hqU).2 rfl
    obtain ⟨w, hwY, ⟨hwB', hwVcl⟩, hw_notcl⟩ := hY W1 W2 hW1 hW2 hYcov hYW1 hYW2
    have hw_notUB' : w ∉ U ∩ B' := fun h ↦ hw_notcl (subset_closure h)
    have hw_notU : w ∉ U := fun h ↦ hw_notUB' ⟨h, hwB'⟩
    have hwq : w ≠ q := fun h ↦
      (Set.eq_empty_iff_forall_notMem.mp hemp) w ⟨h ▸ mem_insert q U, h ▸ hqA', hwB'⟩
    have hwV : w ∈ V := by
      have : w ∈ U ∪ V := hcov.symm ▸ ⟨hwY, hwq⟩
      exact this.resolve_left hw_notU
    exact hwVcl (subset_closure hwV)
  rcases hqAB with hqA | hqB
  · exact main hA hB hsub hqA hB_ne
  · obtain ⟨w, hw, hwB, hwA⟩ := main hB hA (by simpa [union_comm] using hsub) hqB hA_ne
    exact ⟨w, hw, hwA, hwB⟩

/-- Every nonempty T₀ ultraconnected biconnected space with at least four points has a
dispersion point. -/
theorem hasDispersionPoint_of_ultraconnected_biconnected_of_four
    [Nonempty X] [T0Space X] [UltraconnectedSpace X] [BiconnectedSpace X]
    (hfour : ∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c) : HasDispersionPoint X := by
  classical
  by_cases htop : ∃ p : X, ∀ x : X, p ∈ closure ({x} : Set X)
  · obtain ⟨p, hp⟩ := htop
    refine ⟨p, ?_⟩
    have hconn_of_mem : ∀ S : Set X, p ∈ S → IsPreconnected S := by
      intro S hpS U V hU hV hsub ⟨x, hxS, hxU⟩ ⟨y, hyS, hyV⟩
      rcases hsub hpS with hpU | hpV
      · obtain ⟨w, hwU, hwy⟩ := mem_closure_iff.mp (hp y) U hU hpU
        rw [mem_singleton_iff.mp hwy] at hwU
        exact ⟨y, hyS, hwU, hyV⟩
      · obtain ⟨w, hwV, hwx⟩ := mem_closure_iff.mp (hp x) V hV hpV
        rw [mem_singleton_iff.mp hwx] at hwV
        exact ⟨x, hxS, hxU, hwV⟩
    intro C hCsub hCconn
    by_contra hCns
    have hCeq : C = ({p}ᶜ : Set X) := by
      apply Set.Subset.antisymm hCsub
      intro x hx
      by_contra hxC
      have hDc : IsPreconnected Cᶜ := hconn_of_mem Cᶜ (fun hpC ↦ hCsub hpC rfl)
      rcases BiconnectedSpace.subsingleton_or_subsingleton hCconn hDc
        disjoint_compl_right with h | h
      · exact hCns h
      · exact hx (h hxC (fun hpC ↦ hCsub hpC rfl))
    let Y : Set X := {p}ᶜ
    have hYconn : IsPreconnected Y := by simpa only [Y, ← hCeq] using hCconn
    have hYmin : ∀ S ⊆ Y, IsPreconnected S → ¬S.Subsingleton → S = Y := by
      intro S hSY hSc hSn
      apply Set.Subset.antisymm hSY
      intro x hx
      by_contra hxS
      have hDc : IsPreconnected Sᶜ := hconn_of_mem Sᶜ (fun hpS ↦ hSY hpS rfl)
      rcases BiconnectedSpace.subsingleton_or_subsingleton hSc hDc
        disjoint_compl_right with h | h
      · exact hSn h
      · exact hx (h hxS (fun hpS ↦ hSY hpS rfl))
    obtain ⟨q, hqp, -, -⟩ := hfour p p p
    have hqY : q ∈ Y := hqp
    have hYq_ns : ¬(Y \ {q}).Subsingleton := by
      intro hsub
      obtain ⟨r, hrp, hrq, -⟩ := hfour p q q
      obtain ⟨s, hsp, hsq, hsr⟩ := hfour p q r
      exact hsr (hsub ⟨hsp, hsq⟩ ⟨hrp, hrq⟩)
    have hYq_nc : ¬IsPreconnected (Y \ {q}) := by
      intro hc
      have heq := hYmin (Y \ {q}) sdiff_subset hc hYq_ns
      have : q ∈ Y \ {q} := heq.symm ▸ hqY
      exact this.2 rfl
    unfold IsPreconnected at hYq_nc
    push Not at hYq_nc
    obtain ⟨A, B, hA, hB, hABcov, ⟨u, huYq, huA⟩, ⟨v, hvYq, hvB⟩, hABdis⟩ := hYq_nc
    let U : Set X := (Y \ {q}) ∩ A
    let V : Set X := (Y \ {q}) ∩ B
    have hdis : Disjoint U V := by
      rw [Set.disjoint_left]
      intro x hxU hxV
      exact (Set.eq_empty_iff_forall_notMem.mp hABdis) x ⟨hxU.1, hxU.2, hxV.2⟩
    have hcov : U ∪ V = Y \ {q} := by
      ext x
      simp only [U, V, mem_union, mem_inter_iff]
      constructor
      · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
      · intro hx
        rcases hABcov hx with h | h
        · exact Or.inl ⟨hx, h⟩
        · exact Or.inr ⟨hx, h⟩
    have hUcl : ∀ x ∈ Y \ {q}, x ∈ closure U → x ∈ U := by
      intro x hxYq hxcl
      rcases hABcov hxYq with hxA | hxB
      · exact ⟨hxYq, hxA⟩
      · obtain ⟨w, hwB, hwU⟩ := mem_closure_iff.mp hxcl B hB hxB
        exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hABdis) w ⟨hwU.1, hwU.2, hwB⟩)
    have hVcl : ∀ x ∈ Y \ {q}, x ∈ closure V → x ∈ V := by
      intro x hxYq hxcl
      rcases hABcov hxYq with hxA | hxB
      · obtain ⟨w, hwA, hwV⟩ := mem_closure_iff.mp hxcl A hA hxA
        exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hABdis) w ⟨hwV.1, hwA, hwV.2⟩)
      · exact ⟨hxYq, hxB⟩
    have hins_conn : IsPreconnected (insert q U) :=
      isPreconnected_insert_of_clopen_compl_singleton hYconn hqY inter_subset_left
        inter_subset_left hUcl hVcl hdis hcov
    have hins_sub : insert q U ⊆ Y := insert_subset hqY (inter_subset_left.trans sdiff_subset)
    have hins_ns : ¬(insert q U).Subsingleton := by
      intro hs
      exact huYq.2 (hs (Or.inr ⟨huYq, huA⟩) (mem_insert q U))
    have heq := hYmin (insert q U) hins_sub hins_conn hins_ns
    have hv_in : v ∈ insert q U := heq.symm ▸ hvYq.1
    rcases hv_in with hvq | hvU
    · exact hvYq.2 hvq
    · exact (Set.eq_empty_iff_forall_notMem.mp hABdis) v ⟨hvYq, hvU.2, hvB⟩
  · push Not at htop
    -- Every point has a strictly larger specialization.
    have hstrict : ∀ x : X, ∃ z : X, z ≠ x ∧ x ⤳ z := by
      intro x
      obtain ⟨y, hy⟩ := htop x
      obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
      have hne : z ≠ x := fun h ↦ hy (h ▸ hzy)
      exact ⟨z, hne, specializes_iff_mem_closure.mpr hzx⟩
    obtain ⟨a₀⟩ := ‹Nonempty X›
    obtain ⟨a₁, ha₁_ne, ha₀₁⟩ := hstrict a₀
    let A : Set X := {a₀, a₁}
    let B : Set X := Aᶜ
    have hA_conn : IsPreconnected A :=
      (isPreconnected_singleton (x := a₀)).subset_closure (by simp [A])
        (insert_subset (subset_closure (by simp))
          (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp ha₀₁)))
    have hA_ns : ¬A.Subsingleton := fun hs ↦ ha₁_ne (hs (by simp [A]) (by simp [A]))
    have hB_conn : IsPreconnected B := by
      intro U V hU hV hcov ⟨u, huB, huU⟩ ⟨v, hvB, hvV⟩
      obtain ⟨w₁, hw₁u, hw₁v⟩ := UltraconnectedSpace.closure_inter_closure_nonempty u v
      obtain ⟨w₂, hw₂w₁, hw₂a₁⟩ := UltraconnectedSpace.closure_inter_closure_nonempty w₁ a₁
      obtain ⟨z, hzw₂_ne, hw₂z⟩ := hstrict w₂
      have hu_w₁ : u ⤳ w₁ := specializes_iff_mem_closure.mpr hw₁u
      have hv_w₁ : v ⤳ w₁ := specializes_iff_mem_closure.mpr hw₁v
      have hw₁_w₂ : w₁ ⤳ w₂ := specializes_iff_mem_closure.mpr hw₂w₁
      have ha₁_w₂ : a₁ ⤳ w₂ := specializes_iff_mem_closure.mpr hw₂a₁
      have huz : u ⤳ z := (hu_w₁.trans hw₁_w₂).trans hw₂z
      have hvz : v ⤳ z := (hv_w₁.trans hw₁_w₂).trans hw₂z
      have hza₀ : z ≠ a₀ := by
        intro h
        subst h
        have ha₁z : a₁ ⤳ z := ha₁_w₂.trans hw₂z
        exact ha₁_ne (ha₁z.antisymm ha₀₁).eq
      have hza₁ : z ≠ a₁ := by
        intro h
        subst h
        exact hzw₂_ne (hw₂z.antisymm ha₁_w₂).symm.eq
      have hzB : z ∈ B := by
        simp only [B, A, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or]
        exact ⟨hza₀, hza₁⟩
      rcases hcov hzB with hzU | hzV
      · exact ⟨v, hvB, hvz.mem_open hU hzU, hvV⟩
      · exact ⟨u, huB, huU, huz.mem_open hV hzV⟩
    have hB_ns : ¬B.Subsingleton := by
      intro hs
      obtain ⟨c, hca₀, hca₁, -⟩ := hfour a₀ a₁ a₁
      obtain ⟨d, hda₀, hda₁, hdc⟩ := hfour a₀ a₁ c
      have hcB : c ∈ B := by simp [B, A, hca₀, hca₁]
      have hdB : d ∈ B := by simp [B, A, hda₀, hda₁]
      exact hdc (hs hdB hcB)
    exact False.elim ((BiconnectedSpace.subsingleton_or_subsingleton hA_conn hB_conn
      disjoint_compl_right).elim hA_ns hB_ns)

/-- A nonempty ultraconnected biconnected space with no dispersion point is covered by at most
three points. -/
theorem exists_three_cover_of_ultraconnected_biconnected_not_dispersion
    [Nonempty X] [UltraconnectedSpace X] [BiconnectedSpace X]
    (hdisp : ¬HasDispersionPoint X) :
    ∃ a b c : X, ∀ d, d = a ∨ d = b ∨ d = c := by
  by_cases ht0 : T0Space X
  · have hf : ¬∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c :=
      fun hf ↦ hdisp (hasDispersionPoint_of_ultraconnected_biconnected_of_four hf)
    push Not at hf
    obtain ⟨a, b, c, hc⟩ := hf
    exact ⟨a, b, c, fun d ↦ by simpa only [or_iff_not_imp_left] using hc d⟩
  · exact BiconnectedSpace.exists_three_cover_of_not_t0 ht0

/-- Every ultraconnected biconnected space without a dispersion point is finite. -/
theorem finite_of_ultraconnected_biconnected_not_dispersion
    [UltraconnectedSpace X] [BiconnectedSpace X] (hdisp : ¬HasDispersionPoint X) :
    Finite X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  · obtain ⟨a, b, c, hcov⟩ :=
      exists_three_cover_of_ultraconnected_biconnected_not_dispersion hdisp
    have huniv : (univ : Set X) ⊆ ({a, b, c} : Set X) := fun d _ ↦ by
      rcases hcov d with rfl | rfl | rfl <;> simp
    exact finite_univ_iff.mp (((finite_singleton c).insert b |>.insert a).subset huniv)

/-- Every ultraconnected biconnected space without a dispersion point is completely normal. -/
theorem completelyNormalSpace_of_ultraconnected_biconnected_not_dispersion
    [UltraconnectedSpace X] [BiconnectedSpace X] (hdisp : ¬HasDispersionPoint X) :
    CompletelyNormalSpace X := by
  by_cases ht0 : T0Space X
  · refine ⟨fun s t hst hts ↦ ?_⟩
    rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact separatedNhds_iff_disjoint.mp
        ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩
    rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
    · exact separatedNhds_iff_disjoint.mp
        ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, subset_rfl, disjoint_empty _⟩
    have : Nonempty X := ⟨x⟩
    obtain ⟨a, b, c, hcov⟩ :=
      exists_three_cover_of_ultraconnected_biconnected_not_dispersion hdisp
    obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    have hzx_s : z ∈ closure s := closure_mono (singleton_subset_iff.mpr hx) hzx
    have hzy_t : z ∈ closure t := closure_mono (singleton_subset_iff.mpr hy) hzy
    have hne_xy : x ≠ y := fun h ↦ Set.disjoint_left.mp hst (subset_closure hx) (h ▸ hy)
    have hne_zx : z ≠ x := fun h ↦ Set.disjoint_left.mp hts hx (h ▸ hzy_t)
    have hne_zy : z ≠ y := fun h ↦ Set.disjoint_left.mp hst hzx_s (h ▸ hy)
    -- Since `x, y, z` are three distinct points and `X` is covered by `{a, b, c}`, `X = {x, y, z}`.
    have hxyz : ∀ w : X, w = x ∨ w = y ∨ w = z := by
      intro w
      have h1 := hcov x; have h2 := hcov y; have h3 := hcov z; have h4 := hcov w
      grind
    -- Then `z` is a dispersion point: `{z}ᶜ = {x, y}` is discrete, hence totally disconnected!
    exfalso
    apply hdisp
    refine ⟨z, ?_⟩
    intro C hCsub hCconn
    by_contra hCns
    obtain ⟨u, huC, v, hvC, huv⟩ := Set.not_subsingleton_iff.mp hCns
    have hu_xy : u = x ∨ u = y := by
      rcases hxyz u with rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact (hCsub huC rfl).elim
    have hv_xy : v = x ∨ v = y := by
      rcases hxyz v with rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact (hCsub hvC rfl).elim
    have hxC : x ∈ C := by rcases hu_xy with rfl | rfl <;> rcases hv_xy with rfl | rfl <;> tauto
    have hyC : y ∈ C := by rcases hu_xy with rfl | rfl <;> rcases hv_xy with rfl | rfl <;> tauto
    have hU : IsOpen (closure ({y} : Set X))ᶜ := isClosed_closure.isOpen_compl
    have hV : IsOpen (closure ({x} : Set X))ᶜ := isClosed_closure.isOpen_compl
    have hxU : x ∈ (closure ({y} : Set X))ᶜ := fun h ↦
      Set.disjoint_left.mp hts hx (closure_mono (singleton_subset_iff.mpr hy) h)
    have hyV : y ∈ (closure ({x} : Set X))ᶜ := fun h ↦
      Set.disjoint_left.mp hst (closure_mono (singleton_subset_iff.mpr hx) h) hy
    have hCcov : C ⊆ (closure ({y} : Set X))ᶜ ∪ (closure ({x} : Set X))ᶜ := by
      intro w hwC
      rcases hxyz w with rfl | rfl | rfl
      · exact Or.inl hxU
      · exact Or.inr hyV
      · exact (hCsub hwC rfl).elim
    obtain ⟨w, hwC, hwU, hwV⟩ := hCconn _ _ hU hV hCcov ⟨x, hxC, hxU⟩ ⟨y, hyC, hyV⟩
    rcases hxyz w with rfl | rfl | rfl
    · exact hwV (subset_closure rfl)
    · exact hwU (subset_closure rfl)
    · exact hCsub hwC rfl
  · exact completelyNormalSpace_of_biconnected_not_t0 ht0

end TopologyByExample

end

end _Consolidated_028
