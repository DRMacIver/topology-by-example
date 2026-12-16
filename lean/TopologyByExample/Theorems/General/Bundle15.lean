/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Nat.Nth
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Monotone.Basic
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.MetricSpace.Ultra.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Order.Separable
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.General.Bundle06
import all TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
import all TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.General.Bundle20
import all TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.General.Bundle15`

Consolidated from 23 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BoundingScale
section _Consolidated_001

/-!
# Constructing a bounding scale

Transfinite recursion through the initial ordinal of the bounding number
builds a strictly eventually increasing unbounded family. Every function
in the family is itself strictly increasing. At each stage the earlier
functions have a common eventual bound by the minimum defining the bounding
number; the construction also dominates the corresponding member of a
fixed unbounded family. The omega-one witness interface follows from the
same minimum and the uncountable lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Function
open scoped Ordinal

namespace TopologyByExample.CardinalCharacteristics

/-- Any natural-valued function has a strictly increasing pointwise majorant. -/
theorem exists_strictMono_majorant (f : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ ∀ n, f n ≤ g n := by
  let g : ℕ → ℕ := fun n ↦ Nat.rec (f 0) (fun n x ↦ max (f (n + 1)) (x + 1)) n
  refine ⟨g, strictMono_nat_of_lt_succ (fun n ↦ ?_), ?_⟩
  · exact (Nat.lt_succ_self (g n)).trans_le (le_max_right _ _)
  · intro n
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_left _ _

/-- Stages of a bounding scale form the initial ordinal of the bounding number. -/
abbrev BoundingIndex := boundingNumber.ord.ToType

/-- The scale index has exactly the bounding number of elements. -/
theorem cardinal_boundingIndex : #BoundingIndex = boundingNumber := mk_ord_toType _

/-- Each proper initial segment is smaller than the bounding number. -/
theorem cardinal_initial_boundingIndex (a : BoundingIndex) : #(Iio a) < boundingNumber := by
  have he : Cardinal.ord #BoundingIndex = typeLT BoundingIndex := by
    rw [cardinal_boundingIndex, Ordinal.type_toType]
  simpa only [cardinal_boundingIndex] using Cardinal.mk_Iio_lt a he

/-- There is an unbounded family indexed by the initial ordinal of the bounding number. -/
theorem exists_indexed_unbounded : ∃ f : BoundingIndex → ℕ → ℕ, IsUnbounded (range f) := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  let e : BoundingIndex ≃ F := Classical.choice (Cardinal.eq.mp
    (cardinal_boundingIndex.trans hc.symm))
  refine ⟨fun a ↦ (e a).val, ?_⟩
  have hr : range (fun a ↦ (e a).val) = F := by
    ext f
    constructor
    · rintro ⟨a, rfl⟩
      exact (e a).property
    · intro hf
      obtain ⟨a, ha⟩ := e.surjective ⟨f, hf⟩
      exact ⟨a, congrArg Subtype.val ha⟩
  rwa [hr]

namespace BoundingScale

/-- Every history of earlier functions has an eventual bound. -/
theorem bounded_history (a : BoundingIndex) (old : Iio a → ℕ → ℕ) :
    IsEventuallyBounded (range old) :=
  isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

/-- A new increasing function dominates its prescribed target and strictly exceeds the history. -/
theorem exists_next (a : BoundingIndex) (old : Iio a → ℕ → ℕ) (f : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ (∀ n, f n ≤ g n) ∧
      ∀ b : Iio a, ∀ᶠ n in atTop, old b n < g n := by
  obtain ⟨h, hh⟩ := bounded_history a old
  obtain ⟨g, hg, hfg⟩ := exists_strictMono_majorant (fun n ↦ max (f n) (h n + 1))
  refine ⟨g, hg, fun n ↦ (le_max_left _ _).trans (hfg n), ?_⟩
  intro b
  filter_upwards [hh (old b) (mem_range_self b)] with n hn
  exact (Nat.lt_succ_of_le hn).trans_le ((le_max_right _ _).trans (hfg n))

/-- The next function is chosen from the proved extension theorem. -/
def next (a : BoundingIndex) (old : Iio a → ℕ → ℕ) (f : ℕ → ℕ) : ℕ → ℕ :=
  (exists_next a old f).choose

/-- The actual transfinite scale recursion. -/
def family (f : BoundingIndex → ℕ → ℕ) : BoundingIndex → ℕ → ℕ :=
  wellFounded_lt.fix (fun a old ↦ next a (fun b ↦ old b.val b.property) (f a))

/-- The recursion equation records exactly the earlier functions used at a stage. -/
theorem family_eq (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    family f a = next a (fun b ↦ family f b.val) (f a) := by
  rw [family, WellFounded.fix_eq]

/-- Each function in the recursion is strictly increasing on the naturals. -/
theorem strictMono_family (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    StrictMono (family f a) := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.1

/-- The recursion pointwise dominates each prescribed target. -/
theorem le_family (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) (n : ℕ) :
    f a n ≤ family f a n := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.2.1 n

/-- Later functions strictly eventually dominate earlier ones. -/
theorem eventually_lt_family (f : BoundingIndex → ℕ → ℕ)
    {a b : BoundingIndex} (hab : a < b) : ∀ᶠ n in atTop, family f a n < family f b n := by
  rw [family_eq f b]
  exact (exists_next b (fun c ↦ family f c.val) (f b)).choose_spec.2.2 ⟨a, hab⟩

/-- Dominating a prescribed unbounded family keeps the recursion unbounded. -/
theorem unbounded_family {f : BoundingIndex → ℕ → ℕ} (hf : IsUnbounded (range f)) :
    IsUnbounded (range (family f)) := by
  rintro ⟨g, hg⟩
  apply hf
  refine ⟨g, ?_⟩
  rintro h ⟨a, rfl⟩
  have hfa : f a ≤ᶠ[atTop] family f a := Eventually.of_forall (le_family f a)
  exact hfa.trans (hg _ (mem_range_self a))

end BoundingScale

/-- A strictly increasing unbounded scale exists at the bounding number. -/
theorem exists_bounding_scale : ∃ f : BoundingIndex → ℕ → ℕ,
    (∀ a, StrictMono (f a)) ∧
    (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) := by
  obtain ⟨f, hf⟩ := exists_indexed_unbounded
  exact ⟨BoundingScale.family f, BoundingScale.strictMono_family f,
    fun _ _ h ↦ BoundingScale.eventually_lt_family f h, BoundingScale.unbounded_family hf⟩

/-- The bounding number is aleph one exactly when an omega-one unbounded family exists. -/
theorem boundingNumber_eq_aleph_one_iff : boundingNumber = aleph 1 ↔
    ∃ f : OmegaOne → ℕ → ℕ, IsUnbounded (range f) := by
  constructor
  · intro hb
    obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
    let e : OmegaOne ≃ F := Classical.choice (Cardinal.eq.mp
      (OrdinalCardinalities.omegaOne.trans (hc.trans hb).symm))
    refine ⟨fun a ↦ (e a).val, ?_⟩
    rintro ⟨g, hg⟩
    apply hF
    refine ⟨g, ?_⟩
    intro f hf
    obtain ⟨a, ha⟩ := e.surjective ⟨f, hf⟩
    simpa only [ha] using hg _ (mem_range_self a)
  · rintro ⟨f, hf⟩
    apply le_antisymm _ aleph_one_le_boundingNumber
    exact hf.boundingNumber_le.trans (mk_range_le.trans OrdinalCardinalities.omegaOne.le)

/-- Under b=aleph one the increasing scale can be indexed by the canonical omega one. -/
theorem exists_omegaOne_bounding_scale (hb : boundingNumber = aleph 1) :
    ∃ f : OmegaOne → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  let e : OmegaOne ≃o BoundingIndex := by
    unfold BoundingIndex
    rw [hb, Cardinal.ord_aleph]
    exact OrderIso.refl _
  refine ⟨f ∘ e, fun a ↦ hm (e a), fun a b h ↦ hi _ _ (e.strictMono h), ?_⟩
  rwa [range_comp, e.surjective.range_eq, image_univ]

/-- An unbounded omega-one family can be normalized to a strictly increasing scale. -/
theorem normalize_omegaOne_unbounded {f : OmegaOne → ℕ → ℕ}
    (hf : IsUnbounded (range f)) :
    ∃ g : OmegaOne → ℕ → ℕ, (∀ a, StrictMono (g a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n) ∧ IsUnbounded (range g) :=
  exists_omegaOne_bounding_scale (boundingNumber_eq_aleph_one_iff.mpr ⟨f, hf⟩)

/-- The bounding number is regular: a smaller cofinal part of a scale remains unbounded. -/
theorem isRegular_boundingNumber : Cardinal.IsRegular boundingNumber := by
  obtain ⟨f, _, hi, hu⟩ := exists_bounding_scale
  obtain ⟨S, hS, hcS⟩ := Ordinal.exists_ord_cof_eq BoundingIndex
  have huS : IsUnbounded (range (fun a : S ↦ f a.val)) := by
    rintro ⟨g, hg⟩
    apply hu
    refine ⟨g, ?_⟩
    rintro z ⟨a, rfl⟩
    obtain ⟨b, hb, hab⟩ := hS a
    have hfb : f a ≤ᶠ[atTop] f b := by
      rcases hab.eq_or_lt with h | h
      · subst b
        exact Eventually.of_forall (fun _ ↦ le_rfl)
      · exact (hi a b h).mono (fun _ h ↦ h.le)
    exact hfb.trans (hg _ (mem_range_self (⟨b, hb⟩ : S)))
  refine ⟨aleph0_lt_boundingNumber.le, ?_⟩
  have hs : #S = boundingNumber.ord.cof := by
    have h := congrArg Ordinal.card hcS
    simpa only [Ordinal.card_type, Cardinal.card_ord, Ordinal.cof_toType] using h
  exact huS.boundingNumber_le.trans (mk_range_le.trans hs.le)

end TopologyByExample.CardinalCharacteristics

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BoxCozero
section _Consolidated_002

/-!
# Cozero complementation and the real box product

A closed continuous map into a P-space detects an obstruction to cozero
complementation. We apply this to the nabla quotient, using a one-sided
variant of the box in Christopher Sorg's answer to MathOverflow 510295.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- A closed continuous map into a P-space sends exteriors of cozero sets
to closed sets when the domain is cozero complemented. -/
theorem CozeroComplementedSpace.closed_exterior {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [h : CozeroComplementedSpace X] [PSpace Y]
    {q : X → Y} (hq : Continuous q) (hc : IsClosedMap q) {U : Set X} (hu : IsCozero U) :
    IsClosed (q '' (closure U)ᶜ) := by
  obtain ⟨V, hv, hd, hden⟩ := h.out U hu
  have hs : V ⊆ (closure U)ᶜ := by
    intro x hx h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h V hv.isOpen hx
    exact disjoint_left.mp hd hz' hz
  have ht : (closure U)ᶜ ⊆ closure V := by
    intro x hx
    have := hden x
    rw [closure_union] at this
    exact this.resolve_left hx
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  have hcl : IsClosed (q '' V) := by
    obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
    have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
    rw [he', image_iUnion, ← isOpen_compl_iff, compl_iUnion]
    exact PSpace.isOpen_iInter _ fun i ↦ (hc _ (ho i).isClosed_compl).isOpen_compl
  have hsame : q '' V = q '' (closure U)ᶜ := by
    refine subset_antisymm (image_mono hs) ?_
    exact (image_mono ht).trans ((image_closure_subset_closure_image hq).trans
      hcl.closure_subset)
  exact hsame ▸ hcl

namespace BoxRealPower

/-- The box-open positive orthant has the zero sequence in its closure. -/
private theorem zero_closure : (⟨fun _ ↦ 0⟩ : Space) ∈ closure positiveSequences := by
  refine mem_closure_iff.mpr fun W hw hx ↦ ?_
  obtain ⟨_, ⟨U, ho, rfl⟩, hu, hs⟩ := basis.exists_subset_of_mem_open hx hw
  have h (i : ℕ) : ∃ t ∈ U i, 0 < t := by
    have hc : (0 : ℝ) ∈ closure (Ioi 0) := by rw [closure_Ioi]; exact le_rfl
    exact mem_closure_iff.mp hc (U i) (ho i) (hu i)
  choose x hx hx' using h
  exact ⟨⟨x⟩, hs hx, hx'⟩

/-- The countable real box product is not cozero complemented. -/
theorem not_cozero : ¬CozeroComplementedSpace Space := by
  intro h
  let U : Set Space := {x | ∀ i, 0 ≤ x.coord i}ᶜ
  have hu : IsCozero U := by
    have hc : IsClosed {x : ℕ → ℝ | ∀ i, 0 ≤ x i} :=
      by
        rw [ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
    unfold IsCozero U
    rw [compl_compl]
    exact (isZeroSet_of_closed_perfectlyNormal hc).preimage continuous_toProduct
  have hs : positiveSequences ⊆ (closure U)ᶜ := by
    intro x hx hc
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ isOpen_positiveSequences hx
    exact hy' (fun i ↦ (hy i).le)
  have : PSpace Nabla := by
    constructor
    intro s h
    obtain ⟨V, ho, rfl⟩ := h.eq_iInter_nat
    exact nabla_isOpen_iInter V ho
  have hc := CozeroComplementedSpace.closed_exterior isQuotientMap_toNabla.continuous
    isClosedMap_toNabla hu
  let z : Space := ⟨fun _ ↦ 0⟩
  have hz : z ∈ toNabla ⁻¹' (toNabla '' (closure U)ᶜ) :=
    (hc.preimage isQuotientMap_toNabla.continuous).closure_subset_iff.mpr
      (hs.trans (subset_preimage_image toNabla _)) zero_closure
  obtain ⟨x, hx, he⟩ := hz
  obtain ⟨n, hn⟩ : EventuallyEqual x z := Quotient.exact he
  have he' : x.coord n = 0 := hn n le_rfl
  apply hx
  refine mem_closure_iff.mpr fun W hw hxW ↦ ?_
  obtain ⟨_, ⟨V, ho, rfl⟩, hv, hs⟩ := basis.exists_subset_of_mem_open hxW hw
  have hc : (0 : ℝ) ∈ closure (Iio 0) := by rw [closure_Iio]; exact le_rfl
  obtain ⟨t, ht, hlt⟩ := mem_closure_iff.mp hc _ (ho n) (he' ▸ hv n)
  refine ⟨coordinateLine x n t, hs ?_, fun hy ↦ ?_⟩
  · intro i
    by_cases hi : i = n
    · simpa [coordinateLine, hi] using ht
    · simpa [coordinateLine, hi] using hv i
  · exact (not_lt.mpr (show 0 ≤ t by simpa [coordinateLine] using hy n)) hlt

end BoxRealPower

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CSpaceContraction
section _Consolidated_003

/-!
# Open contractible neighbourhoods in C-spaces

A descending sequence of approximations gives a contraction of the union of the
interiors of their principal upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalHomotopy

/-- In a C-space every neighbourhood contains an open contractible neighbourhood. -/
theorem local_of_cSpace {X : Type*} [TopologicalSpace X] [h : CSpace X] :
    LocalContractible X := by
  classical
  intro x S hs
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  have hstep (z : U) : ∃ w : U, z.val ∈ interior (saturation ({w.val} : Set X)) := by
    obtain ⟨w, hw, h⟩ := h.exists_mem_interior_saturation U hu z z.property
    exact ⟨⟨w, hw⟩, h⟩
  choose g hg using hstep
  let y (n : ℕ) : U := g^[n] ⟨x, hx⟩
  let A (n : ℕ) := interior (saturation ({(y n).val} : Set X))
  have hy (n : ℕ) : (y n).val ∈ A (n + 1) := by
    simp only [A, y, Function.iterate_succ_apply']
    exact hg _
  have ha (n : ℕ) {z : X} (hz : z ∈ A n) : SpecLE (y n).val z := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset hz
  have antitone {m n : ℕ} (h : m ≤ n) : SpecLE (y n).val (y m).val := by
    induction h with
    | refl => exact specLE_refl _
    | @step k _ ih => exact (ha _ (hy k)).trans ih
  let V := ⋃ n, A n
  have hv : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_interior
  have hyV (n : ℕ) : (y n).val ∈ V := mem_iUnion.mpr ⟨_, hy n⟩
  refine ⟨V, hv.mem_nhds (hyV 0), hv, ?_, ?_⟩
  · intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact hus (specLE_iff_forall_isOpen.mp (ha n hn) U hu (y n).property)
  have hex (z : V) : ∃ n, z.val ∈ A n := mem_iUnion.mp z.property
  let k (z : V) := Nat.find (hex z)
  let F (z : V) : X := y (k z)
  have hc : Continuous F := by
    apply continuous_def.mpr
    intro T ht
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have ho : IsOpen (A (k z)) := isOpen_interior
    have hn : (Subtype.val : V → X) ⁻¹' A (k z) ∈ 𝓝 z :=
      (ho.preimage continuous_subtypeVal).mem_nhds (Nat.find_spec (hex z))
    exact Filter.mem_of_superset hn fun w hw ↦
      specLE_iff_forall_isOpen.mp (antitone (Nat.find_min' (hex w) hw)) T ht hz
  let f : C(V, V) := ⟨fun z ↦ ⟨F z, hyV (k z)⟩, hc.subtype_mk _⟩
  let a : V := ⟨(y 0).val, hyV 0⟩
  have h₁ : (ContinuousMap.id V).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (ha _ (Nat.find_spec (hex z))))
  have h₂ : (ContinuousMap.const V a).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (antitone (Nat.zero_le (k z))))
  exact (contractible_iff_id_nullhomotopic V).mpr ⟨a, h₁.trans h₂.symm⟩

end TopologyByExample.LocalHomotopy

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompleteProperties
section _Consolidated_004

/-!
# Completeness and clopen separation

A clopen set and its complement witness separation of the two prescribed sets.
The strong zero-dimensionality condition only asks for this for zero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Set Filter Metric

namespace TopologyByExample

open ZeroSets

/-- Disjoint zero sets admit a clopen separator. -/
class StronglyZeroDimensionalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- One clopen set and its complement suffice. -/
  out : ∀ A B : Set X, IsZeroSet A → IsZeroSet B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ

/-- Disjoint closed sets admit a clopen separator. -/
class UltranormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separate closed sets by a clopen set. -/
  out : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ

/-- Existence of a compatible ultrametric. -/
class UltrametrizableSpace (X : Type*) [t : TopologicalSpace X] : Prop where
  /-- The distance satisfies the strong triangle inequality. -/
  out : ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧
    ∀ x y z, m.dist x z ≤ max (m.dist x y) (m.dist y z)

/-- Existence of a compatible complete uniformity, without a separation requirement. -/
class DieudonneCompleteSpace (X : Type*) [t : TopologicalSpace X] : Prop where
  /-- A complete uniformity inducing the given topology. -/
  out : ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem strong_map (e : X ≃ₜ Y) [StronglyZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace Y := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  obtain ⟨U, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f ∘ e, hf.comp e.continuous, rfl⟩ ⟨g ∘ e, hg.comp e.continuous, rfl⟩
    (hd.preimage e)
  refine ⟨e.symm ⁻¹' U, hu.preimage e.symm.continuous, ?_, ?_⟩
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) ha
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) hb

/-- Strong zero-dimensionality is invariant under homeomorphism. -/
theorem Homeomorph.stronglyZeroDimensional_iff (e : X ≃ₜ Y) :
    StronglyZeroDimensionalSpace X ↔ StronglyZeroDimensionalSpace Y :=
  ⟨fun _ ↦ strong_map e, fun _ ↦ strong_map e.symm⟩

private theorem ultra_map (e : X ≃ₜ Y) [UltranormalSpace X] : UltranormalSpace Y := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ha, hb⟩ := UltranormalSpace.out _ _
    (ha.preimage e.continuous) (hb.preimage e.continuous) (hd.preimage e)
  refine ⟨e.symm ⁻¹' U, hu.preimage e.symm.continuous, ?_, ?_⟩
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) ha
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) hb

/-- Ultranormality is invariant under homeomorphism. -/
theorem Homeomorph.ultranormal_iff (e : X ≃ₜ Y) :
    UltranormalSpace X ↔ UltranormalSpace Y :=
  ⟨fun _ ↦ ultra_map e, fun _ ↦ ultra_map e.symm⟩

/-- Pull back an ultrametric along an embedding. -/
theorem UltrametrizableSpace.of_embedding {f : X → Y} (hf : IsEmbedding f)
    [h : UltrametrizableSpace Y] : UltrametrizableSpace X := by
  obtain ⟨m, ht, hu⟩ := h.out
  refine ⟨MetricSpace.induced f hf.injective m, ?_, fun x y z ↦ hu (f x) (f y) (f z)⟩
  exact (congrArg (TopologicalSpace.induced f) ht).trans hf.eq_induced.symm

/-- Ultrametrizability is invariant under homeomorphism. -/
theorem Homeomorph.ultrametrizable_iff (e : X ≃ₜ Y) :
    UltrametrizableSpace X ↔ UltrametrizableSpace Y :=
  ⟨fun _ ↦ UltrametrizableSpace.of_embedding e.symm.isEmbedding,
    fun _ ↦ UltrametrizableSpace.of_embedding e.isEmbedding⟩

private theorem dieudonne_map (e : X ≃ₜ Y) [h : DieudonneCompleteSpace X] :
    DieudonneCompleteSpace Y := by
  obtain ⟨u, ht, hc⟩ := h.out
  let := u
  let := UniformSpace.comap e.symm u
  have hi : IsUniformInducing e.symm := ⟨rfl⟩
  exact ⟨_, (congrArg (TopologicalSpace.induced e.symm) ht).trans
    e.symm.isEmbedding.eq_induced.symm, (hi.completeSpace_congr e.symm.surjective).mpr hc⟩

/-- Dieudonné completeness is invariant under homeomorphism. -/
theorem Homeomorph.dieudonneComplete_iff (e : X ≃ₜ Y) :
    DieudonneCompleteSpace X ↔ DieudonneCompleteSpace Y :=
  ⟨fun _ ↦ dieudonne_map e, fun _ ↦ dieudonne_map e.symm⟩

/-- A complete compatible metric induces a complete compatible uniformity. -/
theorem dieudonneComplete_of_completelyMetrizable [IsCompletelyMetrizableSpace X] :
    DieudonneCompleteSpace X :=
  ⟨(completelyMetrizableMetric X).toUniformSpace, rfl, complete_completelyMetrizableMetric X⟩

/-- Every ultranormal space is normal. -/
theorem normal_of_ultranormal [UltranormalSpace X] : NormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ha, hb⟩ := UltranormalSpace.out _ _ ha hb hd
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, ha, hb, disjoint_compl_right⟩

/-- Zero sets are closed. -/
theorem strong_of_ultranormal [UltranormalSpace X] : StronglyZeroDimensionalSpace X :=
  ⟨fun A B ha hb ↦ UltranormalSpace.out A B ha.isClosed hb.isClosed⟩

/-- In a normal space disjoint closed sets can be enlarged to disjoint zero sets. -/
theorem ultra_of_normal_strong [NormalSpace X] [StronglyZeroDimensionalSpace X] :
    UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  obtain ⟨U, hu, hU, hV⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f, f.continuous, rfl⟩ ⟨fun x ↦ f x - 1, f.continuous.sub continuous_const, rfl⟩
    (disjoint_left.mpr fun {x} (h : f x = 0) (h' : f x - 1 = 0) ↦
      zero_ne_one (h.symm.trans (sub_eq_zero.mp h')))
  exact ⟨U, hu, fun _ h ↦ hU (h0 h), fun _ h ↦ hV (sub_eq_zero.mpr (h1 h))⟩


/-- Compatible ultrametrics are compatible metrics. -/
theorem metrizable_of_ultrametrizable [h : UltrametrizableSpace X] : MetrizableSpace X := by
  obtain ⟨m, ht, -⟩ := h.out
  cases ht
  let := m
  infer_instance

private theorem ultra_of_metric {Z : Type*} [MetricSpace Z] [IsUltrametricDist Z] :
    UltranormalSpace Z := by
  constructor
  intro A B ha hb hd
  let U := {z | ∃ a ∈ A, ∃ r : ℝ, z ∈ ball a r ∧ ball a r ⊆ Bᶜ}
  have ho : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨a, ha', r, hz, h⟩
    exact mem_of_superset (isOpen_ball.mem_nhds hz) fun _ h' ↦ ⟨a, ha', r, h', h⟩
  have hA : A ⊆ U := by
    intro a h
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
      (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd h))
    exact ⟨a, h, r, mem_ball_self hr, hsub⟩
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hA, ?_⟩
  · rw [isOpen_iff_mem_nhds]
    intro z hz
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
      (ha.isOpen_compl.mem_nhds (show z ∉ A from fun h ↦ hz (hA h)))
    refine mem_of_superset (ball_mem_nhds z hr) ?_
    rintro w hw ⟨a, h, t, hwt, hbt⟩
    rcases IsUltrametricDist.ball_subset_trichotomy z a r t with h₁ | h₂ | h₃
    · exact hz ⟨a, h, t, h₁ (mem_ball_self hr), hbt⟩
    · exact hsub (h₂ (mem_ball_self (pos_of_mem_ball hwt))) h
    · exact disjoint_left.mp h₃ hw hwt
  · rintro z hz ⟨a, -, r, h, hs⟩
    exact hs h hz

/-- Ultrametric balls meeting a closed set and missing a second one give a separator. -/
theorem ultranormal_of_ultrametrizable [h : UltrametrizableSpace X] : UltranormalSpace X := by
  obtain ⟨m, ht, hu⟩ := h.out
  cases ht
  let := m
  have : IsUltrametricDist X := ⟨hu⟩
  exact ultra_of_metric

/-- A countable power of a discrete space carries the first-difference ultrametric. -/
theorem ultrametrizable_nat_power [DiscreteTopology X] : UltrametrizableSpace (ℕ → X) :=
  ⟨PiNat.metricSpace, rfl, PiNat.dist_triangle_nonarch⟩

/-- A real cut can be chosen away from all nonisolated points. -/
theorem strong_of_countable_nonisolated_image
    (h : ∀ f : X → ℝ, Continuous f → (f '' {x | ¬IsOpen ({x} : Set X)}).Countable) :
    StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    · exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let k := fun x ↦ |f x| / (|f x| + |g x|)
  have hk : Continuous k := hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne'
  obtain ⟨r, ⟨h0, h1⟩, hr⟩ := ((h k hk).dense_compl ℝ).inter_open_nonempty _
    isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨{x | k x < r}, ⟨isOpen_compl_iff.mp ?_, isOpen_lt hk continuous_const⟩, ?_, ?_⟩
  · rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases (not_lt.mp (show ¬k x < r from hx)).eq_or_lt with he | hl
    · have ho : IsOpen ({x} : Set X) := by_contra fun hn ↦ hr ⟨x, hn, he.symm⟩
      exact mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    · exact mem_of_superset ((isOpen_lt continuous_const hk).mem_nhds hl) fun y hy ↦
        not_lt.mpr (le_of_lt hy)
  · intro x hx
    change f x = 0 at hx
    change k x < r
    simpa [k, hx] using h0
  · intro x hx
    change g x = 0 at hx
    have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
    change ¬k x < r
    simp [k, hx, he, h1.le]

/-- The nonisolated points of a modified Fort space form a pair. -/
theorem ModifiedFort.stronglyZeroDimensional {D : Type*} :
    StronglyZeroDimensionalSpace (ModifiedFort D) := by
  apply strong_of_countable_nonisolated_image
  intro f _
  apply (countable_range (fun b : Bool ↦ f (infty b))).mono
  rintro _ ⟨x, hx, rfl⟩
  cases x with
  | coe x => exact (hx (isOpen_singleton_some x)).elim
  | infty b => exact ⟨b, rfl⟩

private theorem countable_ordinal_image {f : OmegaOne → ℝ} (hf : Continuous f) :
    (range f).Countable := by
  obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hf
  apply ((OmegaOne.countable_Iic a).image f).mono
  rintro _ ⟨b, rfl⟩
  rcases le_total b a with h | h
  · exact ⟨b, h, rfl⟩
  · exact ⟨a, mem_Iic.mpr le_rfl, (ha _ h).symm⟩

/-- Only the top edge is relevant to the choice of cut. -/
theorem CohenModifiedPlank.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace CohenModifiedPlank := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  apply (countable_ordinal_image (hf.comp continuous_edge)).mono
  rintro _ ⟨x, hx, rfl⟩
  have he : (toProd x).2 = ⊤ := by_contra fun h ↦ hx (isOpen_singleton h)
  refine ⟨(toProd x).1, congrArg f (toProd.injective ?_)⟩
  simp only [edge, Equiv.apply_symm_apply]
  exact Prod.ext rfl he.symm

open WithOrigins _root_.OnePoint in
/-- Each sheet contributes only countably many values. -/
theorem OmegaOnePlusOneDoubledEndpoint.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace OmegaOnePlusOneDoubledEndpoint := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  let g (i : Bool) (a : OmegaOne) := f (chart i (a : OnePoint OmegaOne))
  have hg (i : Bool) : (range (g i)).Countable :=
    countable_ordinal_image ((hf.comp (continuous_chart i)).comp continuous_coe)
  apply (countable_iUnion fun i ↦ (hg i).insert (f (chart i ∞))).mono
  rintro _ ⟨x, -, rfl⟩
  obtain ⟨y, i, rfl⟩ := exists_mk x
  apply mem_iUnion.mpr
  refine ⟨i, ?_⟩
  induction y using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe a => exact Or.inr ⟨a, rfl⟩

/-- The countably many rows have a common bound for eventual constancy. -/
theorem DeletedTychonoffPlank.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace DeletedTychonoffPlank := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  obtain ⟨c, hc⟩ := exists_forall_apply_eq hf
  apply (((OmegaOne.countable_Iic c).prod (to_countable (univ : Set (OnePoint ℕ)))).image
    (fun p ↦ f (mkCoe p.1 p.2))).mono
  rintro _ ⟨p, -, rfl⟩
  by_cases he : p.val.1 ∈ ((↑) '' Iio c : Set (OnePoint OmegaOne))
  · obtain ⟨a, ha, he'⟩ := he
    exact ⟨(a, p.val.2), ⟨mem_Iic.mpr (mem_Iio.mp ha).le, trivial⟩,
      congrArg f (Subtype.ext (Prod.ext he' rfl))⟩
  · exact ⟨(c, p.val.2), ⟨mem_Iic.mpr le_rfl, trivial⟩, (hc p he).symm⟩


/-- A sequence of neighbourhood covers detecting convergence of ultrafilters. -/
def CompleteCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ U : ℕ → X → Set X, (∀ n x, U n x ∈ 𝓝 x) ∧
    ∀ f : Ultrafilter X, (∀ n, ∃ x, U n x ∈ f) → ∃ x, (f : Filter X) ≤ 𝓝 x

/-- A Tychonoff space admitting a complete sequence of neighbourhood covers. -/
class CechCompleteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The separation hypothesis for compactification. -/
  t35 : T35Space X
  /-- A sequence of covers testing convergence. -/
  covers : CompleteCovers X

namespace CechCompleteSpace

/-- A Čech-complete space is Gδ in any Hausdorff space in which it is densely embedded. -/
theorem isGδ_range [h : CechCompleteSpace X] [T2Space Y] {e : X → Y}
    (he : IsDenseEmbedding e) : IsGδ (range e) := by
  obtain ⟨U, hu, hc⟩ := h.covers
  let W (n : ℕ) := {y | ∃ x, U n x ∈ comap e (𝓝 y)}
  have ho (n : ℕ) : IsOpen (W n) := by
    rw [isOpen_iff_mem_nhds]
    rintro y ⟨x, hx⟩
    obtain ⟨s, hs, hsub⟩ := mem_comap.mp hx
    exact mem_of_superset (interior_mem_nhds.mpr hs) fun z hz ↦
      ⟨x, mem_comap.mpr ⟨s, mem_interior_iff_mem_nhds.mp hz, hsub⟩⟩
  refine isGδ_iff_eq_iInter_nat.mpr ⟨W, ho, ?_⟩
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact mem_iInter.mpr fun n ↦ ⟨x, by rw [← he.isInducing.nhds_eq_comap]; exact hu n x⟩
  intro hy
  have := he.isDenseInducing.comap_nhds_neBot y
  let f := Ultrafilter.of (comap e (𝓝 y))
  have hf : (f : Filter X) ≤ comap e (𝓝 y) := Ultrafilter.of_le _
  obtain ⟨x, hx⟩ := hc f fun n ↦ by
    obtain ⟨x, h⟩ := mem_iInter.mp hy n
    exact ⟨x, hf h⟩
  exact ⟨x, tendsto_nhds_unique ((he.continuous.tendsto x).mono_left hx)
    (tendsto_iff_comap.mpr hf)⟩

/-- A Gδ subspace of a compact Hausdorff space is Čech complete. -/
theorem of_isGδ_range [CompactSpace Y] [T2Space Y] {e : X → Y} (he : IsEmbedding e)
    (hg : IsGδ (range e)) : CechCompleteSpace X := by
  obtain ⟨V, ho, hv⟩ := hg.eq_iInter_nat
  have hmem (n : ℕ) (x : X) : e x ∈ V n :=
    mem_iInter.mp (hv ▸ mem_range_self x) n
  choose F hf hc hsub using fun n x ↦ exists_mem_nhds_isClosed_subset
    ((ho n).mem_nhds (hmem n x))
  refine ⟨he.t35Space, fun n x ↦ e ⁻¹' F n x,
    fun n x ↦ he.continuous.continuousAt.preimage_mem_nhds (hf n x), ?_⟩
  intro f h
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds' (f.map e) univ_mem
  have ht : Tendsto e f (𝓝 y) := hy
  have hye : y ∈ range e := by
    rw [hv]
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨x, hx⟩ := h n
    exact hsub n x ((hc n x).mem_of_tendsto ht hx)
  obtain ⟨x, rfl⟩ := hye
  exact ⟨x, by rw [he.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

/-- Closed subspaces inherit complete covers. -/
theorem of_closedEmbedding [h : CechCompleteSpace Y] {e : X → Y} (he : IsClosedEmbedding e) :
    CechCompleteSpace X := by
  have := h.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  refine ⟨he.isEmbedding.t35Space, fun n x ↦ e ⁻¹' U n (e x),
    fun n x ↦ he.continuous.continuousAt.preimage_mem_nhds (hu n (e x)), ?_⟩
  intro f h
  obtain ⟨y, hy⟩ := hc (f.map e) fun n ↦ by
    obtain ⟨x, hx⟩ := h n
    exact ⟨e x, hx⟩
  have ht : Tendsto e f (𝓝 y) := hy
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun x ↦ mem_range_self x)
  exact ⟨x, by rw [he.isEmbedding.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

/-- Product neighbourhoods test convergence in both coordinates. -/
theorem prod [h : CechCompleteSpace X] [k : CechCompleteSpace Y] :
    CechCompleteSpace (X × Y) := by
  have := h.t35
  have := k.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  obtain ⟨V, hv, hd⟩ := k.covers
  refine ⟨inferInstance, fun n p ↦ U n p.1 ×ˢ V n p.2,
    fun n p ↦ prod_mem_nhds (hu n p.1) (hv n p.2), ?_⟩
  intro f h
  choose p hp using h
  obtain ⟨x, hx⟩ := hc (f.map Prod.fst) fun n ↦
    ⟨(p n).1, Ultrafilter.mem_map.mpr (mem_of_superset (hp n) fun _ h' ↦ h'.1)⟩
  obtain ⟨y, hy⟩ := hd (f.map Prod.snd) fun n ↦
    ⟨(p n).2, Ultrafilter.mem_map.mpr (mem_of_superset (hp n) fun _ h' ↦ h'.2)⟩
  have h1 : Tendsto Prod.fst (f : Filter (X × Y)) (𝓝 x) := hx
  have h2 : Tendsto Prod.snd (f : Filter (X × Y)) (𝓝 y) := hy
  exact ⟨(x, y), h1.prodMk_nhds h2⟩

/-- A nonempty product contains both factors as closed subspaces. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CechCompleteSpace (X × Y) ↔ CechCompleteSpace X ∧ CechCompleteSpace Y := by
  constructor
  · intro h
    have := h.t35
    have : T2Space X := (isEmbedding_prodMkLeft (Classical.arbitrary Y)).t2Space
    have : T2Space Y := (isEmbedding_prodMkRight (Classical.arbitrary X)).t2Space
    constructor
    · refine of_closedEmbedding ⟨isEmbedding_prodMkLeft (Classical.arbitrary Y), ?_⟩
      convert (isClosed_singleton (x := Classical.arbitrary Y)).preimage
        (continuous_snd (X := X)) using 1
      ext ⟨x, y⟩
      simp [eq_comm]
    · refine of_closedEmbedding ⟨isEmbedding_prodMkRight (Classical.arbitrary X), ?_⟩
      convert (isClosed_singleton (x := Classical.arbitrary X)).preimage
        (continuous_fst (Y := Y)) using 1
      ext ⟨x, y⟩
      simp [eq_comm]
  · rintro ⟨_, _⟩
    exact prod

/-- Compact neighbourhoods already force ultrafilters to converge. -/
theorem of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] [T2Space X] :
    CechCompleteSpace X := by
  have : T35Space X := @T35Space.mk _ _ inferInstance
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  choose K hc hk using fun x : X ↦ exists_compact_mem_nhds x
  refine ⟨inferInstance, fun _ ↦ K, fun _ ↦ hk, ?_⟩
  intro f h
  obtain ⟨x, hx⟩ := h 0
  obtain ⟨y, -, hy⟩ := (hc x).ultrafilter_le_nhds' f hx
  exact ⟨y, hy⟩

/-- Balls of radii tending to zero detect Cauchy ultrafilters. -/
theorem of_completelyMetrizable [IsCompletelyMetrizableSpace X] : CechCompleteSpace X := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  refine ⟨inferInstance, fun n x ↦ ball x (1 / ((n : ℝ) + 1)),
    fun n x ↦ ball_mem_nhds _ (by positivity), ?_⟩
  intro f h
  apply CompleteSpace.complete
  refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨x, hx⟩ := h n
  refine ⟨_, hx, fun y hy z hz ↦ ?_⟩
  exact lt_of_le_of_lt (dist_triangle_right y z x)
    ((add_lt_add ((mem_ball.mp hy).trans hn) ((mem_ball.mp hz).trans hn)).trans_eq
      (add_halves ε))

end CechCompleteSpace

/-- Čech completeness is invariant under homeomorphism. -/
theorem Homeomorph.cechComplete_iff (e : X ≃ₜ Y) : CechCompleteSpace X ↔ CechCompleteSpace Y :=
  ⟨fun _ ↦ CechCompleteSpace.of_closedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ CechCompleteSpace.of_closedEmbedding e.isClosedEmbedding⟩


/-- In a Čech-complete space a Gδ singleton has countable character. -/
theorem firstCountable_of_cech_of_gdelta [h : CechCompleteSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X := by
  have := h.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  constructor
  intro x
  obtain ⟨V, ho, hv⟩ := (hg x).eq_iInter_nat
  have hx (n : ℕ) : x ∈ V n := mem_iInter.mp (hv ▸ mem_singleton _) n
  choose F hf hfc hsub using fun n ↦ exists_mem_nhds_isClosed_subset
    ((ho n).mem_nhds (hx n))
  apply isCountablyGenerated_of_seq
  refine ⟨fun n ↦ U n x ∩ F n, le_antisymm
    (le_iInf fun n ↦ le_principal_iff.mpr (inter_mem (hu n x) (hf n))) ?_⟩
  rw [le_iff_ultrafilter]
  intro f h
  have hm (n : ℕ) : U n x ∩ F n ∈ f :=
    le_principal_iff.mp (h.trans (iInf_le _ n))
  obtain ⟨y, hy⟩ := hc f fun n ↦ ⟨x, mem_of_superset (hm n) inter_subset_left⟩
  have he : y ∈ ({x} : Set X) := by
    rw [hv]
    exact mem_iInter.mpr fun n ↦ hsub n ((hfc n).mem_of_tendsto
      (show Tendsto id f (𝓝 y) from hy) (mem_of_superset (hm n) inter_subset_right))
  exact mem_singleton_iff.mp he ▸ hy

/-- Perfect normality provides Gδ singletons in a Čech-complete space. -/
theorem firstCountable_of_cech_perfectlyNormal [h : CechCompleteSpace X]
    [PerfectlyNormalSpace X] : FirstCountableTopology X := by
  have := h.t35
  exact firstCountable_of_cech_of_gdelta fun _ ↦ isClosed_singleton.isGδ

/-- A Čech-complete space is Tychonoff. -/
theorem tychonoff_of_cech [h : CechCompleteSpace X] : CompletelyRegularSpace X ∧ T2Space X := by
  have := h.t35
  exact ⟨inferInstance, inferInstance⟩

namespace MysiorPlane

/-- A nonprincipal ultrafilter meeting every stage of this cover sequence must
choose basic sets with one common centre. -/
theorem cechComplete : CechCompleteSpace MysiorPlane := by
  classical
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let U (n : ℕ) (p : MysiorPlane) :=
    if vertical p = 0 then basic (horizontal p) (r n) else {p}
  refine ⟨inferInstance, U, ?_, ?_⟩
  · intro n p
    dsimp [U]
    split
    next h =>
      apply (isOpen_basic _ (hr n)).mem_nhds
      exact (eq_axis_of_vertical_eq_zero h).symm ▸ axis_mem_basic _ (hr n)
    next h => exact (isOpen_singleton h).mem_nhds rfl
  intro f h
  rcases f.le_cofinite_or_eq_pure with hf | ⟨x, rfl⟩
  swap
  · exact ⟨x, pure_le_nhds _⟩
  have ht (n : ℕ) : ∃ x, basic x (r n) ∈ f := by
    obtain ⟨p, hp⟩ := h n
    dsimp [U] at hp
    split at hp
    · exact ⟨_, hp⟩
    · exact (Ultrafilter.compl_notMem_iff.mpr hp (hf (finite_singleton p).compl_mem_cofinite)).elim
  choose x hx using ht
  refine ⟨axis (x 0), (hasBasis_axis _).ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have he : x n = x 0 := by
    by_contra hne
    exact Ultrafilter.compl_notMem_iff.mpr (inter_mem (hx n) (hx 0))
      (hf (finite_inter_basic hne).compl_mem_cofinite)
  have ht' := hx n
  rw [he] at ht'
  exact mem_of_superset ht' (basic_mono _ hn.le)

end MysiorPlane


namespace Niemytzki

/-- Localize the Euclidean image in a compact ball. At an axis limit, only
tangent discs with exactly that base point are possible. -/
theorem cechComplete : CechCompleteSpace Niemytzki := by
  classical
  have : T35Space Niemytzki := @T35Space.mk _ _ inferInstance inferInstance
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let V (n : ℕ) (p : Niemytzki) := if p.toPlane.2 = 0 then
      insert (axisPt p.toPlane.1) (disc p.toPlane.1 (r n))
    else {z : Niemytzki | p.toPlane.2 / 2 ≤ z.toPlane.2}
  have hv (n : ℕ) (p : Niemytzki) : V n p ∈ 𝓝 p := by
    dsimp [V]
    split
    next h =>
      have h' := (hasBasis_nhds_axisPt p.toPlane.1).mem_of_mem (hr n)
      rw [← eq_axisPt h] at h' ⊢
      exact h'
    next h =>
      exact (continuous_snd.comp continuous_toPlane).continuousAt.preimage_mem_nhds
        (Ici_mem_nhds (half_lt_self (lt_of_le_of_ne (snd_nonneg p) (Ne.symm h))))
  refine ⟨inferInstance, fun n p ↦ V n p ∩ toPlane ⁻¹' closedBall p.toPlane 1,
    fun n p ↦ inter_mem (hv n p) (continuous_toPlane.continuousAt.preimage_mem_nhds
      (closedBall_mem_nhds _ zero_lt_one)), ?_⟩
  intro f h
  obtain ⟨p, hp⟩ := h 0
  obtain ⟨y, -, hy⟩ := (isCompact_closedBall p.toPlane 1).ultrafilter_le_nhds'
    (f.map toPlane) (Ultrafilter.mem_map.mpr (mem_of_superset hp inter_subset_right))
  have ht : Tendsto toPlane f (𝓝 y) := hy
  have hpos : 0 ≤ y.2 := mem_Ici.mp ((isClosed_Ici (a := (0 : ℝ))).mem_of_tendsto
    ((continuous_snd.tendsto y).comp ht) (Eventually.of_forall fun z ↦
      mem_Ici.mpr (snd_nonneg z)))
  by_cases hy0 : y.2 = 0
  swap
  · refine ⟨ofPlane y, ?_⟩
    rw [nhds_of_ne_zero (by rwa [toPlane_ofPlane hpos]), toPlane_ofPlane hpos]
    exact tendsto_iff_comap.mp ht
  refine ⟨axisPt y.1, (hasBasis_nhds_axisPt _).ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨q, hq⟩ := h n
  have hV : V n q ∈ f := mem_of_superset hq inter_subset_left
  dsimp [V] at hV
  split at hV
  next hq0 =>
    let C := {z : ℝ × ℝ | (z.1 - q.toPlane.1) ^ 2 + z.2 ^ 2 ≤ 2 * r n * z.2}
    have hc : IsClosed C := isClosed_le (by fun_prop) (by fun_prop)
    have hyC : y ∈ C := by
      apply hc.mem_of_tendsto ht
      refine mem_of_superset hV ?_
      rintro z (rfl | hz)
      · simp [C]
      · exact le_of_lt (show (z.toPlane.1 - q.toPlane.1) ^ 2 + z.toPlane.2 ^ 2 <
          2 * r n * z.toPlane.2 from hz)
    simp [C, hy0] at hyC
    have he : y.1 = q.toPlane.1 := by nlinarith
    rw [he]
    exact mem_of_superset hV (insert_subset_insert (disc_mono hn.le))
  next hq0 =>
    have hle : q.toPlane.2 / 2 ≤ y.2 := mem_Ici.mp
      ((isClosed_Ici (a := q.toPlane.2 / 2)).mem_of_tendsto ((continuous_snd.tendsto y).comp ht) hV)
    exact (hq0 (by linarith [snd_nonneg q])).elim

end Niemytzki

private theorem compression_of_real_injection {f : X → ℝ} (hf : Continuous f)
    (hi : Function.Injective f) : SeparableCompression X := by
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

/-- Forgetting the isolated irrationals gives a continuous injection into the real line. -/
theorem MichaelLine.separableCompression : SeparableCompression MichaelLine :=
  compression_of_real_injection continuous_toReal toReal.injective

/-- Forgetting the lower-limit topology gives a continuous injection into the real line. -/
theorem SorgenfreyLine.separableCompression : SeparableCompression SorgenfreyLine :=
  compression_of_real_injection continuous_toReal toReal.injective


private theorem cech_metrizable_aux [h : CechCompleteSpace X] [ParacompactSpace X]
    [T2Space Y] (D : Development Y) {g : X → Y} (hg : Continuous g) (hi : Function.Injective g) :
    MetrizableSpace X := by
  classical
  have := h.t35
  have := collectionwiseNormalSpace_of_paracompactSpace (X := X)
  obtain ⟨U, hu, hc⟩ := h.covers
  choose R hr hR using fun n x ↦ D.exists_mem n (g x)
  let W (n : ℕ) (x : X) := interior (U n x) ∩ g ⁻¹' R n x
  have ho (n : ℕ) (x : X) : IsOpen (W n x) :=
    isOpen_interior.inter ((D.isOpen _ _ (hr n x)).preimage hg)
  have hw (n : ℕ) : ⋃₀ range (W n) = univ := by
    rw [sUnion_range, iUnion_eq_univ_iff]
    exact fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu n x), hR n x⟩
  choose V hv hvu hvf hsub using fun n ↦ paracompactSpace_iff_sets.mp
    (inferInstance : ParacompactSpace X) _ (forall_mem_range.mpr (ho n)) (hw n)
  let C (n : ℕ) := {s : Set X | IsOpen s ∧ ∀ i ≤ n, ∃ v ∈ V i, s ⊆ v}
  refine metrizableSpace_of_collectionwiseNormal_development ⟨C, fun _ _ h ↦ h.1, ?_, ?_⟩
  · intro n
    apply eq_univ_of_forall
    intro x
    choose A hA ha using fun i ↦ mem_sUnion.mp (show x ∈ ⋃₀ V i by rw [hvu]; trivial)
    refine mem_sUnion.mpr ⟨⋂ i ∈ Iic n, A i,
      ⟨(finite_Iic n).isOpen_biInter fun i _ ↦ hv i _ (hA i),
      fun i hi ↦ ⟨A i, hA i, iInter₂_subset i hi⟩⟩, mem_iInter₂.mpr fun i _ ↦ ha i⟩
  intro x O ho hx
  by_contra! bad
  have hex (n : ℕ) : ∃ y ∈ Oᶜ, ∀ i ≤ n, ∃ v ∈ V i, x ∈ v ∧ y ∈ v := by
    obtain ⟨s, hs, hxs, hbad⟩ := bad n
    obtain ⟨y, hy, hyo⟩ := Set.not_subset.mp hbad
    refine ⟨y, hyo, fun i hi ↦ ?_⟩
    obtain ⟨v, hv, hsub⟩ := hs.2 i hi
    exact ⟨v, hv, hsub hxs, hsub hy⟩
  choose y hy hy' using hex
  let u := Ultrafilter.of (atTop : Filter ℕ)
  let f := u.map y
  have hit (i : ℕ) : ∃ z, x ∈ W i z ∧ W i z ∈ f := by
    obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp (hvf i) x
    have hf : {v ∈ V i | x ∈ v}.Finite :=
      hfin.subset fun v h ↦ ⟨h.1, x, h.2, mem_of_mem_nhds ht⟩
    have hm : ⋃₀ {v ∈ V i | x ∈ v} ∈ f := by
      apply Ultrafilter.mem_map.mpr
      apply Ultrafilter.of_le
      refine mem_of_superset (Ici_mem_atTop i) fun n hn ↦ ?_
      obtain ⟨v, hv, hxv, hyv⟩ := hy' n i hn
      exact mem_sUnion.mpr ⟨v, ⟨hv, hxv⟩, hyv⟩
    obtain ⟨v, ⟨hv, hxv⟩, hvf⟩ := (Ultrafilter.finite_sUnion_mem_iff hf).mp hm
    obtain ⟨_, ⟨z, rfl⟩, h⟩ := hsub i _ hv
    exact ⟨z, h hxv, mem_of_superset hvf h⟩
  choose z hz hzf using hit
  obtain ⟨p, hp⟩ := hc f fun i ↦ ⟨z i,
    mem_of_superset (hzf i) (inter_subset_left.trans interior_subset)⟩
  have ht : Tendsto g f (𝓝 (g x)) := by
    apply tendsto_def.mpr
    intro s hs
    obtain ⟨t, hts, hto, hxt⟩ := mem_nhds_iff.mp hs
    obtain ⟨i, hi⟩ := D.refines _ t hto hxt
    exact mem_of_superset (hzf i) fun _ h ↦ hts (hi _ (hr i _) (hz i).2 h.2)
  have he := hi (tendsto_nhds_unique ((hg.tendsto p).mono_left hp) ht)
  subst p
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem
    (show y ⁻¹' O ∈ (u : Filter ℕ) from hp (ho.mem_nhds hx))
  exact hy n hn

/-- Paracompact Čech-complete spaces with a coarser metric topology are metrizable. -/
theorem metrizable_of_cech_paracompact_submetrizable {Z : Type*} [τ : TopologicalSpace Z]
    [CechCompleteSpace Z] [ParacompactSpace Z] [h : SubmetrizableSpace Z] :
    MetrizableSpace Z := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  let m := @metrizableSpaceMetric Z t hm
  exact @cech_metrizable_aux Z Z τ t _ _ (@t2Space_of_metrizableSpace Z t hm)
    (@metricDevelopment Z m.toPseudoMetricSpace) id (continuous_id_of_le hle) Function.injective_id


/-- A closed subspace of a product of real lines inherits the complete product uniformity. -/
theorem dieudonneComplete_of_realcompact [RealcompactSpace X] : DieudonneCompleteSpace X := by
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  let u := UniformSpace.comap (realEvaluation (X := X)) inferInstance
  refine ⟨u, he.isEmbedding.eq_induced.symm, ?_⟩
  let := u
  have hu : IsUniformInducing (realEvaluation (X := X)) := ⟨rfl⟩
  exact hu.completeSpace he.isClosed_range.isComplete

/-- Uniform spaces are completely regular even without a separation axiom. -/
theorem completelyRegular_of_dieudonneComplete [h : DieudonneCompleteSpace X] :
    CompletelyRegularSpace X := by
  obtain ⟨u, ht, -⟩ := h.out
  cases ht
  let := u
  infer_instance

/-- The constant sequences embed a discrete space in its countable power. -/
theorem ultrametrizable_of_discrete [DiscreteTopology X] : UltrametrizableSpace X := by
  have := ultrametrizable_nat_power (X := X)
  exact UltrametrizableSpace.of_embedding
    (Function.LeftInverse.isEmbedding (g := fun x : X ↦ fun _ : ℕ ↦ x) (f := fun u ↦ u 0)
      (fun _ ↦ rfl) (continuous_apply 0) continuous_of_discreteTopology)

/-- Strong zero-dimensionality supplies a clopen base in a completely regular space. -/
theorem zeroDimensional_of_completelyRegular_strong [CompletelyRegularSpace X]
    [StronglyZeroDimensionalSpace X] : ZeroDimensionalSpace X := by
  refine ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨Set X, fun V ↦ IsClopen V ∧ x ∈ V, id, fun _ h ↦ h.1, ⟨fun s ↦ ?_⟩⟩
  refine ⟨fun hs ↦ ?_, fun ⟨_, h, hv⟩ ↦ mem_of_superset (h.1.isOpen.mem_nhds h.2) hv⟩
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨f, hf, h0, h1⟩ := completelyRegularSpace_iff_isOpen.mp
    (inferInstance : CompletelyRegularSpace X) x U hu hx
  let g : X → ℝ := fun x ↦ f x
  have hg : Continuous g := continuous_subtypeVal.comp hf
  obtain ⟨V, hv, hV, hW⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨g, hg, rfl⟩ ⟨fun x ↦ g x - 1, hg.sub continuous_const, rfl⟩
    (disjoint_left.mpr fun {z} (h : g z = 0) (h' : g z - 1 = 0) ↦
      zero_ne_one (h.symm.trans (sub_eq_zero.mp h')))
  refine ⟨V, ⟨hv, hV (show g x = 0 from congrArg Subtype.val h0)⟩, ?_⟩
  intro y hy
  apply hus
  by_contra hn
  exact hW (sub_eq_zero.mpr (show g y = 1 from congrArg Subtype.val (h1 hn))) hy


/-- For any fixed Hausdorff compactification the cover criterion is equivalent to
the original Gδ criterion. -/
theorem cechComplete_iff_isGδ [CompactSpace Y] [T2Space Y] {e : X → Y}
    (he : IsDenseEmbedding e) : CechCompleteSpace X ↔ IsGδ (range e) :=
  ⟨fun _ ↦ CechCompleteSpace.isGδ_range he,
    CechCompleteSpace.of_isGδ_range he.isEmbedding⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CozeroMore
section _Consolidated_005

/-!
# Cozero complementation in examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function OnePoint

namespace TopologyByExample.CozeroMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem along {g : Y → X} (hg : Continuous g) (hd : DenseRange g)
    (h : ∀ U : Set Y, IsCozero U → ∃ V : Set X, IsCozero V ∧
      Disjoint U (g ⁻¹' V) ∧ Dense (U ∪ g ⁻¹' V)) : CozeroComplementedSpace X := by
  constructor
  intro A ha
  obtain ⟨V, hv, he, ht⟩ := h _ (ha.preimage hg)
  refine ⟨V, hv, disjoint_iff_inter_eq_empty.mpr (eq_empty_of_forall_notMem fun x hx ↦ ?_), ?_⟩
  · obtain ⟨_, ho, ⟨a, rfl⟩⟩ := dense_iff_inter_open.mp hd _ (ha.isOpen.inter hv.isOpen) ⟨x, hx⟩
    exact disjoint_left.mp he (show a ∈ g ⁻¹' A from ho.1) ho.2
  · intro x
    refine closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure (hd x)
    exact (closure_mono (image_preimage_subset g (A ∪ V)))
      (image_closure_subset_closure_image hg ⟨y, ht y, rfl⟩)

private theorem section_of {g : Y → X} {f : X → Y} (hg : Continuous g) (hd : DenseRange g)
    (hf : Continuous f) (he : LeftInverse f g) (hc : CozeroComplementedSpace Y) :
    CozeroComplementedSpace X := by
  apply along hg hd
  intro U hu
  obtain ⟨V, hv, he', ht⟩ := hc.out _ hu
  refine ⟨_, hv.preimage hf, ?_⟩
  rw [← preimage_comp, he.id, preimage_id]
  exact ⟨he', ht⟩

/-- Splitting one non-isolated point preserves cozero complementation. -/
theorem origins [T1Space Y] {p : Y} {I : Type*} [Nonempty I] [(𝓝[≠] p).NeBot]
    (hc : CozeroComplementedSpace Y) : CozeroComplementedSpace (WithOrigins Y p I) :=
  section_of (WithOrigins.continuous_chart (Classical.arbitrary I))
    (WithOrigins.denseRange_chart _) WithOrigins.continuous_proj (fun _ ↦ rfl) hc


/-- Lines with any nonempty set of origins. -/
theorem lines {I : Type*} [Nonempty I] : CozeroComplementedSpace (LineWithOrigins I) :=
  origins perfectlyNormal_cozeroComplemented

/-- The telophase space. -/
theorem telo : CozeroComplementedSpace Telophase :=
  origins perfectlyNormal_cozeroComplemented

/-- Circle with doubled origin. -/
theorem circle : CozeroComplementedSpace CircleTwoOrigins :=
  origins perfectlyNormal_cozeroComplemented

open EverywhereDoubledLine in
/-- The lower copy is a dense section. -/
theorem doubled : CozeroComplementedSpace EverywhereDoubledLine :=
  section_of continuous_lower dense_range_lower continuous_coord (fun _ ↦ rfl)
    perfectlyNormal_cozeroComplemented

private theorem via_open {Z : Type*} [TopologicalSpace Z] [PerfectlyNormalSpace Z]
    {g : Y → X} {f : X → Z} (hg : Continuous g) (hd : DenseRange g) (hf : Continuous f)
    (ho : IsOpenEmbedding (f ∘ g)) : CozeroComplementedSpace X := by
  apply along hg hd
  intro U hu
  let V := (closure U)ᶜ
  have hv : IsCozero ((f ∘ g) '' V) :=
    isZeroSet_of_closed_perfectlyNormal
      (ho.isOpenMap _ isClosed_closure.isOpen_compl).isClosed_compl
  refine ⟨_, hv.preimage hf, ?_⟩
  rw [← preimage_comp, preimage_image_eq _ ho.injective]
  refine ⟨disjoint_left.mpr fun _ ha hb ↦ hb (subset_closure ha), fun x ↦ ?_⟩
  rw [closure_union]
  exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

open ModifiedTelophase in
/-- The finite part is dense and projects openly onto a half-line. -/
theorem modifiedTelo : CozeroComplementedSpace ModifiedTelophase :=
  via_open continuous_emb dense_range_emb continuous_coord ENNReal.isOpenEmbedding_coe

private theorem dense_iso (hs : ScatteredSpace X) : Dense {x : X | IsOpen ({x} : Set X)} := by
  refine dense_iff_inter_open.mpr fun s ho hn ↦ ?_
  obtain ⟨x, hx, U, hu, ht⟩ := scatteredSpace_iff_exists_isolated.mp hs s hn
  exact ⟨x, hx, isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset (inter_mem hu (ho.mem_nhds hx)) ht)⟩

private theorem isolated [T1Space X] {D : Set X} (hd : D.Countable)
    (hi : ∀ x ∈ D, IsOpen ({x} : Set X)) : IsCozero D := by
  simpa using isCozero_sUnion (hd.image (fun x ↦ ({x} : Set X))) (by
    rintro _ ⟨x, hx, rfl⟩
    exact clopen_zero (IsClopen.compl ⟨isClosed_singleton, hi x hx⟩))

private theorem scattered [T1Space X] [Countable X] (hs : ScatteredSpace X) :
    CozeroComplementedSpace X := by
  constructor
  intro U _
  refine ⟨_, isolated (to_countable ({x : X | IsOpen ({x} : Set X)} \ U)) (fun _ h ↦ h.1),
    disjoint_left.mpr fun _ hu hv ↦ hv.2 hu, (dense_iso hs).mono ?_⟩
  exact fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩

/-- Countable scattered lattice. -/
theorem lattice : CozeroComplementedSpace TwoLimitLattice :=
  scattered TwoLimitLattice.scatteredSpace


/-- A dense set of countably many isolated points suffices. -/
theorem opc : CozeroComplementedSpace (OnePoint ArensFort) := by
  have : NoncompactSpace ArensFort := ⟨fun h ↦ ArensFort.not_compactSpace ⟨h⟩⟩
  let D := OnePoint.some '' {x : ArensFort | IsOpen ({x} : Set ArensFort)}
  have hd : Dense D := fun x ↦ by
    refine closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure
      (OnePoint.denseRange_coe x)
    exact image_closure_subset_closure_image OnePoint.continuous_coe
      ⟨y, dense_iso ArensFort.scatteredSpace y, rfl⟩
  constructor
  intro U _
  refine ⟨_, isolated (((to_countable _).image OnePoint.some : D.Countable).mono
    (sdiff_subset (t := U))) ?_, disjoint_left.mpr fun _ hu hv ↦ hv.2 hu,
    hd.mono fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩⟩
  rintro _ ⟨⟨x, hx, rfl⟩, _⟩
  simpa using OnePoint.isOpenEmbedding_coe.isOpenMap {x} hx

open MysiorPlane in
/-- Every subset off the axis is a countable union of clopen sets. -/
theorem mysior : CozeroComplementedSpace MysiorPlane := by
  have hd : Dense {x : MysiorPlane | vertical x ≠ 0} := by
    refine (dense_iso inferInstance).mono fun x hx he ↦ ?_
    rw [eq_axis_of_vertical_eq_zero he] at hx
    obtain ⟨ε, hε, hs⟩ := (hasBasis_axis _).mem_iff.mp
      ((show IsOpen _ from hx).mem_nhds rfl)
    have ht := hs (show point (horizontal x) (ε / 2) ∈ basic _ ε from
      Or.inl ⟨rfl, by change |ε / 2| < ε; rw [abs_of_pos (by positivity)]; linarith⟩)
    have := congrArg vertical (mem_singleton_iff.mp ht)
    change ε / 2 = 0 at this
    linarith
  constructor
  intro U _
  let D := {x : MysiorPlane | vertical x ≠ 0} \ U
  let S (n : ℕ) := {x ∈ D | 1 / ((n : ℝ) + 1) ≤ |vertical x|}
  refine ⟨D, ?_, disjoint_left.mpr fun _ hu hv ↦ hv.2 hu,
    hd.mono fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩⟩
  have he : D = ⋃₀ range S := by
    ext x
    simp only [sUnion_range, mem_iUnion, S, mem_ofPred_eq]
    exact ⟨fun h ↦ (exists_nat_one_div_lt (abs_pos.mpr h.1)).imp fun _ hn ↦
      ⟨h, hn.le⟩, fun ⟨_, h, _⟩ ↦ h⟩
  rw [he]
  apply isCozero_sUnion (countable_range _)
  rintro _ ⟨n, rfl⟩
  apply clopen_zero
  apply IsClopen.compl
  exact ⟨isClosed_of_vertical_bound (show 0 < 1 / ((n : ℝ) + 1) by positivity)
    fun _ hx ↦ hx.2, isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((isOpen_singleton hx.1.1).mem_nhds rfl) (singleton_subset_iff.mpr hx)⟩


open TopologyByExample.KTopology in
/-- Away from zero the ordinary topology suffices. -/
theorem kLine : CozeroComplementedSpace KTopology := by
  let g : ({0}ᶜ : Set ℝ) → KTopology := fun x ↦ toReal.symm x
  have hg : Continuous g := continuous_iff_continuousAt.mpr fun x ↦
    (continuousAt_toReal_symm x.property).comp continuous_subtypeVal.continuousAt
  refine via_open hg ?_ continuous_toReal isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
  refine dense_iff_inter_open.mpr fun s ho hn ↦ ?_
  obtain ⟨U, hu, B, hb, rfl⟩ := isOpen_iff.mp ho
  obtain ⟨x, hx, hk⟩ := dense_iff_inter_open.mp
    ((countable_kSet.insert 0).dense_compl ℝ) U hu
    ⟨_, hn.choose_spec.1⟩
  exact ⟨toReal.symm x, ⟨hx, fun h ↦ hk (.inr (hb h))⟩, ⟨⟨x, fun he ↦ hk (.inl he)⟩, rfl⟩⟩

private theorem gdelta {U : Set X} (h : IsCozero U) : IsGδ Uᶜ := by
  obtain ⟨f, hf, he⟩ := h
  rw [← he]
  exact isClosed_singleton.isGδ.preimage hf

private theorem union {U V : Set X} (hu : IsCozero U) (hv : IsCozero V) :
    IsCozero (U ∪ V) := by
  unfold IsCozero
  rw [compl_union]
  exact ZeroSets.IsZeroSet.inter hu hv

private theorem closed_cover {U : Set X} (h : IsCozero U) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ s ∈ S, IsClosed s) ∧ ⋃₀ S = U := by
  obtain ⟨T, ho, hc, he⟩ := gdelta h
  refine ⟨compl '' T, hc.image _, ?_, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact (ho t ht).isClosed_compl
  · rw [← compl_sInter, ← he, compl_compl]

private theorem miss {U V : Set X} {p : X} (h : Disjoint U V) (hv : IsCozero V)
    (hp : p ∈ closure U) : p ∉ V := by
  intro h'
  obtain ⟨x, hx, he⟩ := mem_closure_iff.mp hp V hv.isOpen h'
  exact disjoint_left.mp h he hx

open MichaelLine in
/-- A countable family of isolated irrationals accumulating at every rational. -/
theorem michael : ¬CozeroComplementedSpace MichaelLine := by
  intro h
  obtain ⟨D, hi, hc, hd⟩ :=
    (IsSeparable.of_separableSpace {x | Irrational x}).exists_countable_dense_subset
  let U := toReal.symm '' D
  have hu : IsCozero U := by
    apply isolated (hc.image _)
    rintro _ ⟨x, hx, rfl⟩
    exact isOpen_singleton (hi hx)
  obtain ⟨V, hv, he, ht⟩ := h.out U hu
  apply not_isGδ_rationals
  convert gdelta (union hu hv) using 1
  ext x
  constructor
  · intro hx
    have ha : x ∈ closure U := by
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨T, ht, hT⟩ := (mem_nhds_of_not_irrational hx).mp hw
      obtain ⟨y, hy, hyD⟩ := mem_closure_iff_nhds.mp
        (closure_minimal hd isClosed_closure (dense_irrational (toReal x))) T ht
      exact ⟨_, hT (show toReal.symm y ∈ _ from hy), ⟨y, hyD, rfl⟩⟩
    exact fun hmem ↦ hmem.elim (by rintro ⟨y, hy, rfl⟩; exact hx (hi hy)) (miss he hv ha)
  · intro hx hi'
    obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp (ht x) _ (isOpen_singleton hi') rfl
    exact hx hm


private theorem fort_like {ι : Type*} [Uncountable ι] [T1Space X] {e : ι → X} {p : X}
    (hi : ∀ x, IsOpen {e x}) (hne : ∀ x, e x ≠ p) (ht : Tendsto e cofinite (𝓝 p)) :
    ¬CozeroComplementedSpace X := by
  intro h
  let f := Infinite.natEmbedding ι
  let U := range (e ∘ f)
  have hu : IsCozero U := by
    apply isolated (countable_range _)
    rintro _ ⟨n, rfl⟩
    exact hi _
  have hp : p ∈ closure U := mem_closure_of_tendsto (ht.comp f.injective.tendsto_cofinite)
    (Eventually.of_forall fun n ↦ mem_range_self n)
  obtain ⟨V, hv, he, hd⟩ := h.out U hu
  obtain ⟨S, hc, hs, hS⟩ := closed_cover (union hu hv)
  have hmiss : p ∉ ⋃₀ S := by
    rw [hS]
    exact fun hm ↦ hm.elim (by rintro ⟨n, hn⟩; exact hne _ hn) (miss he hv hp)
  have hct : (⋃ s ∈ S, e ⁻¹' s).Countable := by
    refine hc.biUnion fun s h ↦ ?_
    have h' : sᶜ ∈ 𝓝 p := (hs s h).isOpen_compl.mem_nhds fun hx ↦
      hmiss (subset_sUnion_of_mem h hx)
    simpa using (mem_cofinite.mp (ht h')).countable
  apply (not_countable_univ (α := ι))
  refine hct.mono fun x _ ↦ ?_
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp (hd (e x)) _ (hi x) rfl
  rw [← hS] at hx
  obtain ⟨s, h, he⟩ := mem_sUnion.mp hx
  exact mem_iUnion₂.mpr ⟨s, h, he⟩

private theorem fort_map [DiscreteTopology Y] [Uncountable Y] [T1Space X]
    {f : OnePoint Y → X} (hf : IsOpenEmbedding f) : ¬CozeroComplementedSpace X := by
  apply fort_like (e := fun y : Y ↦ f y) (p := f ∞)
  · intro y
    simpa using (hf.comp OnePoint.isOpenEmbedding_coe).isOpenMap _ (isOpen_discrete ({y} : Set Y))
  · exact fun y ↦ hf.injective.ne (OnePoint.coe_ne_infty y)
  · have ht := OnePoint.tendsto_coe_infty (X := Y)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at ht
    exact hf.continuous.continuousAt.tendsto.comp ht

/-- Uncountable Fort spaces. -/
theorem fort [DiscreteTopology X] [Uncountable X] :
    ¬CozeroComplementedSpace (OnePoint X) :=
  fort_map IsOpenEmbedding.id

/-- The modified Fort has cofinite neighbourhoods at either special point. -/
theorem modified : ¬CozeroComplementedSpace (ModifiedFort ℝ) :=
  fort_like ModifiedFort.isOpen_singleton_some (fun x ↦ ModifiedFort.some_ne_infty x false)
    fun _ h ↦ mem_cofinite.mpr (ModifiedFort.mem_nhds_infty_iff.mp h).2

/-- An open Fort row in the Thomas plank. -/
theorem thomas : ¬CozeroComplementedSpace ThomasPlank :=
  fort_map (ThomasPlank.isOpenEmbedding_mkNat 0)


private theorem separate [NormalSpace X] {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) : ∃ V : Set X, IsCozero V ∧ Disjoint A V ∧ B ⊆ V := by
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  exact ⟨_, cozero_ne f, disjoint_left.mpr fun _ h k ↦ k (h0 h),
    fun x h ↦ (show f x = 1 from h1 h).trans_ne one_ne_zero⟩

private theorem cover [NormalSpace X] [T1Space X] {D W : Set X}
    (hc : D.Countable) (ho : IsOpen W) (hs : D ⊆ W) :
    ∃ V : Set X, IsCozero V ∧ V ⊆ W ∧ D ⊆ V := by
  choose V hv hdisj hsub using fun x : D ↦ separate ho.isClosed_compl
    (isClosed_singleton (x := x.val)) (disjoint_singleton_right.mpr (not_not.mpr (hs x.property)))
  have := hc.to_subtype
  refine ⟨_, isCozero_sUnion (countable_range V) (forall_mem_range.mpr hv), ?_, ?_⟩
  · refine sUnion_subset fun s h ↦ ?_
    obtain ⟨x, rfl⟩ := h
    exact fun y hy ↦ by_contra fun h ↦ disjoint_left.mp (hdisj x) h hy
  · exact fun x hx ↦ subset_sUnion_of_mem (mem_range_self (f := V) ⟨x, hx⟩)
      (hsub ⟨x, hx⟩ rfl)

private theorem finish [NormalSpace X] [T1Space X] {U V D : Set X} (hv : IsCozero V)
    (he : Disjoint U V) (hc : D.Countable) (hd : Dense ((U ∪ V) ∪ D)) :
    ∃ W : Set X, IsCozero W ∧ Disjoint U W ∧ Dense (U ∪ W) := by
  obtain ⟨B, hb, hs, ht⟩ := cover (hc.mono (inter_subset_left (t := (closure U)ᶜ)))
    isClosed_closure.isOpen_compl inter_subset_right
  refine ⟨_, union hv hb, disjoint_union_right.mpr ⟨he, disjoint_left.mpr fun _ hu hx ↦
    hs hx (subset_closure hu)⟩, fun x ↦ ?_⟩
  refine closure_minimal ?_ isClosed_closure (hd x)
  rintro y ((hu | hv) | hy)
  · exact subset_closure (.inl hu)
  · exact subset_closure (.inr (.inl hv))
  · by_cases hy' : y ∈ closure U
    · exact closure_mono subset_union_left hy'
    exact subset_closure (.inr (.inr (ht ⟨hy, hy'⟩)))

section Ordered

variable {A : Type*} [LinearOrder A]
  (hb : ∀ s : Set A, s.Countable → BddAbove s)

include hb in
private theorem bounded {U : Set X} (hu : IsCozero U) (e : A → X)
    (h : ∀ K : Set X, IsClosed K → K ⊆ U → BddAbove (e ⁻¹' K)) :
    BddAbove (e ⁻¹' U) := by
  obtain ⟨S, hc, hs, hS⟩ := closed_cover hu
  choose b hbound using fun s : S ↦ h s (hs _ s.property)
    (hS ▸ subset_sUnion_of_mem s.property)
  have := hc.to_subtype
  obtain ⟨a, ha⟩ := hb _ (countable_range b)
  refine ⟨a, fun x hx ↦ ?_⟩
  obtain ⟨s, h, hy⟩ := mem_sUnion.mp (hS.symm ▸ (show e x ∈ U from hx))
  exact (hbound ⟨s, h⟩ hy).trans (ha (mem_range_self _))


private theorem disjoint_bounded [ConditionallyCompleteLinearOrder Y] [OrderTopology Y]
    [Nonempty Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    {U V : Set Y} (hu : IsClosed U) (hv : IsClosed V) (he : Disjoint U V)
    (h : ¬BddAbove V) : BddAbove U := by
  by_contra h'
  choose f hf hlf using not_bddAbove_iff.mp h'
  choose g hg hlg using not_bddAbove_iff.mp h
  let a : ℕ → Y := Nat.rec (f (Classical.arbitrary Y)) (fun _ t ↦ f (g t))
  have ha : range a ⊆ U := by
    rintro _ ⟨_ | n, rfl⟩ <;> apply hf
  have hc := isLUB_csSup (range_nonempty a) (hb _ (countable_range a))
  have hd : IsLUB (range (g ∘ a)) (sSup (range a)) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (hlf (g (a n))).le.trans (hc.1 (mem_range_self (n + 1)))
    · intro b h
      refine hc.2 ?_
      rintro _ ⟨n, rfl⟩
      exact (hlg (a n)).le.trans (h (mem_range_self n))
  exact disjoint_left.mp he
    (closure_minimal ha hu (hc.mem_closure (range_nonempty _)))
    (closure_minimal (range_subset_iff.mpr fun n ↦ hg (a n)) hv
      (hd.mem_closure (range_nonempty _)))

private theorem tail [ConditionallyCompleteLinearOrder Y] [OrderTopology Y] [Nonempty Y]
    [NoMaxOrder Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    {U : Set Y} (hu : IsCozero U) :
    ∃ (V : Set Y) (b : Y), IsCozero V ∧ Disjoint U V ∧ Ici b ⊆ U ∪ V := by
  by_cases h : BddAbove Uᶜ
  · obtain ⟨a, ha⟩ := h
    obtain ⟨b, hab⟩ := exists_gt a
    exact ⟨∅, b, clopen_zero isClopen_empty.compl, disjoint_empty _, fun x hx ↦
      .inl (by_contra fun h ↦ hab.not_ge (le_trans hx (ha h)))⟩
  have ht : BddAbove U := bounded hb hu id fun K hk hs ↦
    disjoint_bounded hb hk hu.isOpen.isClosed_compl
      (disjoint_left.mpr fun _ hx hy ↦ hy (hs hx)) h
  obtain ⟨a, ha⟩ := ht
  obtain ⟨b, hab⟩ := exists_gt a
  obtain ⟨V, hv, he, hs⟩ := separate (isClosed_Iic (a := a)) (isClosed_Ici (a := b))
    (disjoint_left.mpr fun _ h k ↦ hab.not_ge (le_trans k h))
  exact ⟨V, b, hv, he.mono_left fun _ h ↦ ha h, hs.trans subset_union_right⟩

private theorem ray [ConditionallyCompleteLinearOrder Y] [OrderTopology Y] [Nonempty Y]
    [NoMaxOrder Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    (hd : ∀ b : Y, ∃ D : Set Y, D.Countable ∧
      ∀ x y, x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y) : CozeroComplementedSpace Y := by
  constructor
  intro U hu
  obtain ⟨V, b, hv, he, hs⟩ := tail hb hu
  obtain ⟨D, hc, ht⟩ := hd b
  refine finish hv he hc (dense_iff_inter_open.mpr fun W ho ⟨x, hx⟩ ↦ ?_)
  rcases le_or_gt b x with h | h
  · exact ⟨x, hx, .inl (hs h)⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' (ho.mem_nhds hx) h
  obtain ⟨d, hD, h1, h2⟩ := ht x y hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, .inr hD⟩

/-- The long ray. -/
theorem longRay : CozeroComplementedSpace LongRay :=
  ray (fun _ ↦ LongRay.bddAbove_of_countable) LongRay.exists_countable_dense_Iic

/-- The open long ray. -/
theorem openRay : CozeroComplementedSpace OpenLongRay :=
  ray (fun _ ↦ OpenLongRay.bddAbove_of_countable) OpenLongRay.exists_countable_dense_Iic

/-- Apply the tail argument at both ends. -/
theorem longLine : CozeroComplementedSpace LongLine := by
  constructor
  intro U hu
  obtain ⟨V, b, hv, he, hs⟩ := tail (Y := LongLine)
    (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).1) hu
  obtain ⟨Z, a, hz, hf, ht⟩ := tail (Y := LongLineᵒᵈ)
    (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).2) hu
  obtain ⟨D, hc, hd⟩ := LongLine.exists_countable_dense a b
  refine finish (union hv hz) (disjoint_union_right.mpr ⟨he, hf⟩) hc
    (dense_iff_inter_open.mpr fun W ho ⟨x, hx⟩ ↦ ?_)
  rcases le_or_gt b x with h | h
  · exact ⟨x, hx, .inl ((union_subset_union_right U subset_union_left) (hs h))⟩
  rcases le_or_gt x (OrderDual.ofDual a) with k | k
  · exact ⟨x, hx, .inl ((union_subset_union_right U subset_union_right) (ht k))⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' (ho.mem_nhds hx) h
  obtain ⟨d, hD, h1, h2⟩ := hd x y k.le hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, .inr hD⟩


variable [TopologicalSpace A] [OrderTopology A] [Nonempty A]

private theorem bounded_infty {K : Set (OnePoint A)} (hk : IsClosed K) (hm : ∞ ∉ K) :
    BddAbove (OnePoint.some ⁻¹' K) := by
  obtain ⟨s, ⟨_, hs⟩, he⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
    (hk.isOpen_compl.mem_nhds hm)
  exact hs.bddAbove.mono fun x hx ↦ by_contra fun h ↦ he (.inl ⟨x, h, rfl⟩) hx

include hb in
private theorem onePoint [NoncompactSpace A] [LocallyCompactSpace A]
    (hk : ∀ a : A, IsCompact (Iic a))
    (hd : ∀ a : A, ∃ D : Set A, D.Countable ∧ Iic a ⊆ closure D) :
    CozeroComplementedSpace (OnePoint A) := by
  constructor
  intro U hu
  have h : ∃ (V : Set (OnePoint A)) (b : A), IsCozero V ∧ Disjoint U V ∧
      ∀ x : A, b < x → (x : OnePoint A) ∈ U ∪ V := by
    by_cases h : ∞ ∈ U
    · obtain ⟨b, hb⟩ := bounded_infty hu.isOpen.isClosed_compl (not_not.mpr h)
      exact ⟨∅, b, clopen_zero isClopen_empty.compl, disjoint_empty _, fun x hx ↦
        .inl (by_contra fun h ↦ hx.not_ge (hb h))⟩
    obtain ⟨b, ht⟩ := bounded hb hu OnePoint.some
      fun _ hc hs ↦ bounded_infty hc (fun hx ↦ h (hs hx))
    have hs : U ⊆ OnePoint.some '' Iic b := by
      rintro (_ | x) hx
      · exact (h hx).elim
      exact ⟨x, ht hx, rfl⟩
    obtain ⟨V, hv, he, hv'⟩ := separate (OnePoint.isClosed_image_coe.mpr ⟨isClosed_Iic, hk b⟩)
      (isClosed_singleton (x := (∞ : OnePoint A))) (by simp [disjoint_singleton_right])
    obtain ⟨a, ha⟩ := bounded_infty hv.isOpen.isClosed_compl (not_not.mpr (hv' rfl))
    exact ⟨V, a, hv, he.mono_left hs, fun x hx ↦
      .inr (by_contra fun h ↦ hx.not_ge (ha h))⟩
  obtain ⟨V, b, hv, he, ht⟩ := h
  obtain ⟨D, hc, hs⟩ := hd b
  refine finish hv he (hc.image OnePoint.some) fun x ↦
    closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure
      (OnePoint.denseRange_coe x)
  rcases le_or_gt y b with hy | hy
  · exact closure_mono subset_union_right
      (image_closure_subset_closure_image OnePoint.continuous_coe ⟨y, hs hy, rfl⟩)
  exact subset_closure (.inl (ht y hy))

/-- The endpoint compactification of the long ray. -/
theorem closedRay : CozeroComplementedSpace (OnePoint LongRay) := by
  apply onePoint (fun _ ↦ LongRay.bddAbove_of_countable)
    (fun a ↦ by simpa using (isCompact_Icc (a := (⊥ : LongRay)) (b := a)))
  intro a
  obtain ⟨b, h⟩ := exists_gt a
  obtain ⟨D, hc, hd⟩ := LongRay.exists_countable_dense_Iic b
  refine ⟨D, hc, fun x hx ↦ mem_closure_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' hw (lt_of_le_of_lt hx h)
  obtain ⟨d, hD, h1, h2⟩ := hd x y hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, hD⟩

/-- The compact ordinal interval. -/
theorem ordinal : CozeroComplementedSpace (OnePoint OmegaOne) :=
  onePoint (fun _ ↦ OmegaOne.bddAbove_of_countable) OmegaOne.isCompact_Iic
    fun a ↦ ⟨Iic a, OmegaOne.countable_Iic a, subset_closure⟩

/-- Splitting the last ordinal still gives a dense section. -/
theorem doubleOrdinal : CozeroComplementedSpace OmegaOnePlusOneDoubledEndpoint :=
  origins ordinal

end Ordered

open LongCircle in
/-- The short end accumulates at infinity but any cozero complement would
have to be bounded on the long end. -/
theorem longCircle : ¬CozeroComplementedSpace (OnePoint OpenLongRay) := by
  intro h
  let a := Classical.arbitrary OpenLongRay
  obtain ⟨D, hc, hd⟩ := OpenLongRay.exists_countable_dense_Iic a
  let W := OnePoint.some '' Iio a
  have ho : IsOpen W := OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Iio
  obtain ⟨U, hu, hs, ht⟩ := cover ((hc.mono (inter_subset_left (t := Iio a))).image
    OnePoint.some) ho (image_mono inter_subset_right)
  have hp : ∞ ∈ closure U := by
    refine closure_minimal ?_ isClosed_closure (infty_mem_closure_Iio a)
    rintro _ ⟨x, hx, rfl⟩
    apply closure_mono ht
    apply image_closure_subset_closure_image OnePoint.continuous_coe
    refine ⟨x, mem_closure_iff_nhds.mpr fun S hS ↦ ?_, rfl⟩
    obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' hS hx
    obtain ⟨d, hD, h1, h2⟩ := hd x y hy.1 hy.2
    exact ⟨d, hyw ⟨h1.le, h2⟩, hD, h2.trans_le hy.2⟩
  obtain ⟨V, hv, he, hd⟩ := h.out U hu
  obtain ⟨b, hb⟩ := bounded (fun _ ↦ OpenLongRay.bddAbove_of_countable) hv OnePoint.some
    fun _ hk hs ↦ bounded_infty hk (fun hx ↦ miss he hv hp (hs hx))
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := dense_iff_inter_open.mp hd _
    (OnePoint.isOpenEmbedding_coe.isOpenMap (Ioi (max a b)) isOpen_Ioi)
    (nonempty_Ioi.image _)
  change max a b < x at hx
  rcases hm with hu | hv
  · obtain ⟨y, hy, hxy⟩ := hs hu
    obtain rfl := OnePoint.coe_injective hxy
    exact (show y < a from hy).not_ge ((le_max_left a b).trans hx.le)
  exact hx.not_ge ((hb hv).trans (le_max_right _ _))


open OmegaOnePlusOnePlusReverseOmega in
/-- The reversed sequence converges to the last ordinal. -/
theorem reverseOmega : ¬CozeroComplementedSpace OmegaOnePlusOnePlusReverseOmega := by
  intro h
  have hu : IsCozero (range ofNat) := by
    apply isolated (countable_range _)
    rintro _ ⟨n, rfl⟩
    exact isOpen_singleton_ofNat n
  have hp : ofTop ⊤ ∈ closure (range ofNat) :=
    mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall mem_range_self)
  obtain ⟨V, hv, he, hd⟩ := h.out _ hu
  let f (a : OmegaOne) := ofTop a
  have ht : BddAbove (f ⁻¹' V) := by
    apply bounded (fun _ ↦ OmegaOne.bddAbove_of_countable) hv
    intro K hk hs
    obtain ⟨b, hb, hs'⟩ := exists_Ioc_subset_of_mem_nhds
      (hk.isOpen_compl.mem_nhds (fun hx ↦ miss he hv hp (hs hx)))
      ⟨f ⊥, ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)⟩
    obtain ⟨a, ha⟩ : ∃ a, b < f a := by
      by_contra! hh
      exact hb.not_ge (isLUB_countableOrdinals.2 (by rintro _ ⟨x, rfl⟩; exact hh x))
    refine ⟨a, fun x hx ↦ le_of_not_gt fun h ↦ ?_⟩
    exact hs' ⟨ha.trans (ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr h)),
      ofTop_le_ofTop.mpr le_top⟩ hx
  obtain ⟨b, hb⟩ := ht
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, ⟨hx, hy⟩, hm⟩ := dense_iff_inter_open.mp hd (Ioo (f b) (ofTop ⊤)) isOpen_Ioo
    ⟨f a, ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr ha), ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)⟩
  rcases hm with ⟨n, rfl⟩ | hv
  · exact (ofTop_lt_ofNat _ _).not_gt hy
  rcases eq_ofTop_or_eq_ofNat x with ⟨_ | x, rfl⟩ | ⟨n, rfl⟩
  · exact lt_irrefl _ hy
  · exact (WithTop.coe_lt_coe.mp (ofTop_lt_ofTop.mp hx)).not_ge (hb hv)
  exact (ofTop_lt_ofNat _ _).not_gt hy

open DeletedTychonoffPlank in
/-- Use the compact ordinal in each clopen row. -/
theorem deleted : CozeroComplementedSpace DeletedTychonoffPlank := by
  constructor
  intro U hu
  choose V hv he hd using fun n : ℕ ↦ ordinal.out _ (hu.preimage (continuous_mkNat n))
  let W (n : ℕ) := {x : DeletedTychonoffPlank | x.val.2 = (n : OnePoint ℕ)} ∩
    (fun x : DeletedTychonoffPlank ↦ x.val.1) ⁻¹' V n
  have hw (n : ℕ) : IsCozero (W n) := by
    have hc : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
      ⟨isClosed_singleton, by
        simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))⟩
    unfold W IsCozero
    rw [compl_inter]
    exact ZeroSets.IsZeroSet.union
      (clopen_zero (hc.preimage (continuous_snd.comp continuous_subtypeVal)).compl)
      ((hv n).preimage (continuous_fst.comp continuous_subtypeVal))
  refine ⟨_, isCozero_sUnion (countable_range W) (forall_mem_range.mpr hw), ?_, ?_⟩
  · refine disjoint_sUnion_right.mpr (forall_mem_range.mpr fun n ↦ disjoint_left.mpr ?_)
    intro x hx hy
    have h' : mkNat x.val.1 n = x := Subtype.ext (Prod.ext rfl hy.1.symm)
    exact disjoint_left.mp (he n) (show x.val.1 ∈ _ from h' ▸ hx) hy.2
  · have hrow (n : ℕ) (x : OnePoint OmegaOne) :
        mkNat x n ∈ closure (U ∪ ⋃₀ range W) := by
      refine closure_mono ?_ (image_closure_subset_closure_image (continuous_mkNat n)
        ⟨x, hd n x, rfl⟩)
      rintro _ ⟨y, hy | hy, rfl⟩
      · exact .inl hy
      exact .inr (subset_sUnion_of_mem (mem_range_self n) ⟨rfl, hy⟩)
    rintro ⟨⟨x, _ | n⟩, h⟩
    · cases x with
      | infty => exact (h rfl).elim
      | coe a =>
        refine closure_minimal ?_ isClosed_closure
          (image_closure_subset_closure_image (continuous_mkCoe_right a)
            ⟨∞, OnePoint.denseRange_coe ∞, rfl⟩)
        rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
        exact hrow n a
    exact hrow n x


private theorem countable_projection [CompactSpace X] {ι : Type*} {c : X → ι} {V : Set X}
    (hv : IsCozero V) (h : ∀ x ∈ V, x ∈ interior (c ⁻¹' {c x})) :
    (c '' V).Countable := by
  obtain ⟨S, hc, hs, hS⟩ := closed_cover hv
  have hp (K : Set X) (hk : K ∈ S) : (c '' K).Countable := by
    obtain ⟨T, ht⟩ := (hs K hk).isCompact.elim_finite_subcover
      (fun t ↦ interior (c ⁻¹' {t})) (fun _ ↦ isOpen_interior)
      (fun x hx ↦ mem_iUnion.mpr ⟨c x, h _ (hS ▸ subset_sUnion_of_mem hk hx)⟩)
    refine T.countable_toSet.mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi, h'⟩ := mem_iUnion₂.mp (ht hx)
    exact (show c x = i from interior_subset h').symm ▸ hi
  refine (hc.biUnion hp).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨s, h, hx⟩ := mem_sUnion.mp (hS.symm ▸ hx)
  exact mem_iUnion₂.mpr ⟨s, h, ⟨x, hx, rfl⟩⟩

private theorem not_lex [LinearOrder X] [OrderTopology X] [CompactSpace X] [DenselyOrdered X]
    (c : X → unitInterval) (l r : unitInterval → X)
    (h₃ : ∀ t, l t < r t) (hl : ∀ w t, w < l t ↔ c w < t)
    (hr : ∀ t w, r t < w ↔ t < c w) : ¬CozeroComplementedSpace X := by
  intro h
  have hc (t : unitInterval) (x : X) (hx : x ∈ Ioo (l t) (r t)) : c x = t :=
    le_antisymm (le_of_not_gt fun h ↦ hx.2.not_ge ((hr _ _).mpr h).le)
      (le_of_not_gt fun h ↦ hx.1.not_ge ((hl _ _).mpr h).le)
  obtain ⟨D, hd, ht⟩ := exists_countable_dense unitInterval
  choose p hp hq using fun t ↦ exists_between (h₃ t)
  let W := ⋃ t ∈ D, Ioo (l t) (r t)
  obtain ⟨U, hu, hs, hu'⟩ := cover (hd.image p)
    (show IsOpen W from isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo) (by
      rintro _ ⟨t, ht, rfl⟩
      exact mem_iUnion₂.mpr ⟨t, ht, hp t, hq t⟩)
  obtain ⟨V, hv, he, hdense⟩ := h.out U hu
  have hV : (c '' V).Countable := by
    apply countable_projection hv
    intro x hx
    obtain ⟨B, ho, hb, hx, hB⟩ := exists_isOpen_ordConnected_mem_subset hv.isOpen hx
    have hle (a b : X) (ha : a ∈ B) (hb' : b ∈ B) : c b ≤ c a := by
      by_contra! h
      obtain ⟨t, hD, ha', hb''⟩ := ht.exists_between h
      exact disjoint_left.mp he (hu' ⟨t, hD, rfl⟩)
        (hB (hb.out ha hb' ⟨((hl _ _).mpr ha').le.trans (hp t).le,
          (hq t).le.trans ((hr _ _).mpr hb'').le⟩))
    exact interior_maximal (fun y hy ↦ le_antisymm (hle x y hx hy) (hle y x hy hx)) ho hx
  apply (not_countable_univ (α := unitInterval))
  refine (hd.union hV).mono fun t _ ↦ ?_
  obtain ⟨x, hx, hm⟩ := dense_iff_inter_open.mp hdense _ isOpen_Ioo
    (nonempty_Ioo.mpr (h₃ t))
  rcases hm with h | h
  · obtain ⟨s, hs, hx'⟩ := mem_iUnion₂.mp (hs h)
    exact .inl (((hc s x hx').symm.trans (hc t x hx)) ▸ hs)
  exact .inr ⟨x, h, hc t x hx⟩

/-- Vertical intervals of the lexicographic square. -/
theorem not_lex_square : ¬CozeroComplementedSpace LexicographicSquare := by
  refine not_lex (fun p ↦ (ofLex p).1) (fun t ↦ toLex (t, 0)) (fun t ↦ toLex (t, 1))
    (fun _ ↦ Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, zero_lt_one⟩))
    (fun w t ↦ ?_) (fun t w ↦ ?_)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.nonneg'.not_gt h.2, Or.inl⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.le_one'.not_gt h.2, Or.inl⟩

open LexicographicHilbertCube in
/-- Constant zero and constant one tails supply the two edges. -/
theorem not_lex_cube : ¬CozeroComplementedSpace LexicographicHilbertCube := by
  refine not_lex (fun p : LexicographicHilbertCube ↦ p 0) (fun t ↦ prefixPoint ⊥ 0 t 0)
    (fun t ↦ prefixPoint ⊥ 0 t 1)
    (fun _ ↦ prefixPoint_tail_lt _ _ _ zero_lt_one) (fun w t ↦ ?_) (fun t w ↦ ?_)
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.nonneg'.not_gt h).elim
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.le_one'.not_gt h).elim

end TopologyByExample.CozeroMore

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.HarmonicSequenceIllustrations
section _Consolidated_006

/-!
# Exact illustrations on the convergent reciprocal sequence

A continuous bijection from a discrete countable space, irrational cuts,
and the open even reciprocals whose closure is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
open scoped OnePoint
namespace TopologyByExample.BookConvergentSequence
open ReciprocalSubsets BookReciprocals

/-- Zero followed by all positive reciprocals. -/
def enumeration : ℕ → FortSpaces.harmonicSet
  | 0 => ⟨0, mem_insert _ _⟩
  | n + 1 => ⟨reciprocal n, mem_insert_of_mem _ (mem_range_self n)⟩

/-- This enumeration is bijective. -/
theorem enumeration_bijective : Function.Bijective enumeration := by
  constructor
  · intro n m h
    have he := congrArg Subtype.val h
    cases n with
    | zero =>
      cases m with
      | zero => rfl
      | succ m => exact False.elim ((ne_of_gt (reciprocal_pos m)) he.symm)
    | succ n =>
      cases m with
      | zero => exact False.elim ((ne_of_gt (reciprocal_pos n)) he)
      | succ m => exact congrArg Nat.succ (isEmbedding_reciprocal.injective he)
  · rintro ⟨x, hx | ⟨n, hn⟩⟩
    · exact ⟨0, Subtype.ext hx.symm⟩
    · exact ⟨n + 1, Subtype.ext hn⟩

/-- The discrete-domain enumeration is continuous. -/
theorem continuous_enumeration : Continuous enumeration := continuous_of_discreteTopology

/-- The continuous bijection does not give a homeomorphism of these spaces. -/
theorem not_homeomorphic : IsEmpty (ℕ ≃ₜ FortSpaces.harmonicSet) := by
  let : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  refine ⟨fun h ↦ ?_⟩
  exact (not_compactSpace_iff.mpr (inferInstance : NoncompactSpace ℕ))
    (h.symm.surjective.compactSpace h.symm.continuous)

/-- Every bijection from an infinite discrete space is continuous but cannot be a homeomorphism. -/
theorem bijection_from_discrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X]
    [Infinite X] (f : X → FortSpaces.harmonicSet) (hf : Function.Bijective f) :
    Function.Bijective f ∧ Continuous f ∧ IsEmpty (X ≃ₜ FortSpaces.harmonicSet) := by
  let : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  refine ⟨hf, continuous_of_discreteTopology, ⟨fun h ↦ ?_⟩⟩
  let : CompactSpace X := h.symm.surjective.compactSpace h.symm.continuous
  have : Finite X := finite_of_compact_of_discrete
  exact _root_.not_finite X

/-- No irrational number belongs to the harmonic set. -/
theorem irrational_not_mem {r : ℝ} (hr : Irrational r) : r ∉ FortSpaces.harmonicSet := by
  rintro (h | ⟨n, hn⟩)
  · exact hr.ne_zero h
  · apply hr.ne_rat (1 / ((n : ℚ) + 1))
    simpa using hn.symm

/-- Cutting the harmonic set at an irrational number gives a clopen set. -/
theorem irrational_cut_clopen {r : ℝ} (hr : Irrational r) :
    IsClopen {x : FortSpaces.harmonicSet | x.val < r} := by
  refine ⟨?_, isOpen_lt continuous_subtypeVal continuous_const⟩
  apply isOpen_compl_iff.mp
  have he : {x : FortSpaces.harmonicSet | x.val < r}ᶜ = {x | r < x.val} := by
    ext x
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
    constructor
    · intro h
      exact lt_of_le_of_ne h (fun he ↦ irrational_not_mem hr (he ▸ x.property))
    · exact le_of_lt
  rw [he]
  exact isOpen_lt continuous_const continuous_subtypeVal

/-- The limit point of the harmonic set. -/
def zeroPoint : FortSpaces.harmonicSet := harmonicHomeomorph ∞

/-- The even positive reciprocals, `1/2, 1/4, ...`. -/
def evenPoint (n : ℕ) : FortSpaces.harmonicSet :=
  harmonicHomeomorph ((2 * n + 1 : ℕ) : OnePoint ℕ)

/-- The intervening odd positive reciprocals, `1, 1/3, ...`. -/
def oddPoint (n : ℕ) : FortSpaces.harmonicSet :=
  harmonicHomeomorph ((2 * n : ℕ) : OnePoint ℕ)

/-- The even subsequence tends to the added zero. -/
theorem tendsto_evenPoint : Tendsto evenPoint atTop (𝓝 zeroPoint) := by
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun n ↦ reciprocal (2 * n + 1)) atTop (𝓝 0)
  apply tendsto_reciprocal.comp
  apply tendsto_atTop_atTop.mpr
  intro b
  exact ⟨b, fun a ha ↦ by omega⟩

/-- The odd subsequence also tends to zero. -/
theorem tendsto_oddPoint : Tendsto oddPoint atTop (𝓝 zeroPoint) := by
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun n ↦ reciprocal (2 * n)) atTop (𝓝 0)
  apply tendsto_reciprocal.comp
  apply tendsto_atTop_atTop.mpr
  intro b
  exact ⟨b, fun a ha ↦ by omega⟩

/-- The even reciprocals are open in the convergent sequence. -/
theorem isOpen_range_evenPoint : IsOpen (range evenPoint) := by
  have h := harmonicHomeomorph.isOpenMap _
    (OnePoint.isOpenEmbedding_coe.isOpenMap _
      (isOpen_discrete (s := range (fun n : ℕ ↦ 2 * n + 1))))
  change IsOpen (range (fun n ↦ harmonicHomeomorph ((2 * n + 1 : ℕ) : OnePoint ℕ)))
  simpa only [← image_comp, ← range_comp, Function.comp_def] using h

/-- Their closure adds precisely zero. -/
theorem closure_evenPoint : closure (range evenPoint) = insert zeroPoint (range evenPoint) := by
  apply subset_antisymm
  · exact closure_minimal (subset_insert _ _) tendsto_evenPoint.isCompact_insert_range.isClosed
  · apply insert_subset_iff.mpr
    exact ⟨mem_closure_of_tendsto tendsto_evenPoint (Eventually.of_forall mem_range_self),
      subset_closure⟩

/-- No odd reciprocal belongs to that closure. -/
theorem oddPoint_not_mem_closure (n : ℕ) : oddPoint n ∉ closure (range evenPoint) := by
  rw [closure_evenPoint]
  rintro (h | ⟨m, hm⟩)
  · have hh := harmonicHomeomorph.injective h
    exact OnePoint.coe_ne_infty _ hh
  · have hh := OnePoint.coe_injective (harmonicHomeomorph.injective hm)
    omega

/-- The closure of this open subset is not open. -/
theorem not_isOpen_closure_evenPoint : ¬IsOpen (closure (range evenPoint)) := by
  intro h
  have hz : zeroPoint ∈ closure (range evenPoint) := by rw [closure_evenPoint]; simp
  have he : ∀ᶠ n in atTop, oddPoint n ∈ closure (range evenPoint) :=
    tendsto_oddPoint (h.mem_nhds hz)
  obtain ⟨n, hn⟩ := he.exists
  exact oddPoint_not_mem_closure n hn

end TopologyByExample.BookConvergentSequence

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MiscMore
section _Consolidated_007

/-!
# Coherent selection and pointwise group operations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace LexicographicIntegerOmegaOne

/-- The order topology supports coordinatewise addition. -/
theorem admitsGroup : AdmitsTopologicalGroupStructure LexicographicIntegerOmegaOne := by
  let : Group LexicographicIntegerOmegaOne :=
    inferInstanceAs (Group (Multiplicative (OmegaOne → ℤ)))
  refine ⟨⟨inferInstance, ?_⟩⟩
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis (x.1 * x.2)).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x.1 a).prod (isOpen_cylinder x.2 a) |>.mem_nhds
      (x := x) ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩] with y hy i hi
    change y.1 i + y.2 i = x.1 i + x.2 i
    rw [hy.1 i hi, hy.2 i hi]
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis x⁻¹).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x a).mem_nhds (x := x) (fun _ _ ↦ rfl)] with y hy i hi
    exact congrArg Neg.neg (hy i hi)

end LexicographicIntegerOmegaOne

namespace ClosedExtension

/-- Extending a nontrivial indiscrete space does not create a closed point. -/
theorem noClosedPoint {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] [Nontrivial X] :
    ¬ HasClosedPoint (ClosedExtension X) := by
  rintro ⟨x, hx⟩
  cases x with
  | point =>
    obtain ⟨y⟩ := (inferInstance : Nonempty X)
    exact point_mem_of_isOpen hx.isOpen_compl ⟨some y, some_ne_point _⟩ rfl
  | coe x =>
    have h := hx.preimage continuous_some
    rcases (IndiscreteTopology.isClosed_iff _).1 h with h | h
    · exact (show (some ⁻¹' ({some x} : Set (ClosedExtension X))).Nonempty from ⟨x, rfl⟩).ne_empty h
    · obtain ⟨y, hy⟩ := exists_ne x
      exact hy (some_injective ((Set.eq_univ_iff_forall.mp h) y))

/-- Neither of the original points nor the new point is closed. -/
theorem pair_noClosedPoint : ¬ HasClosedPoint (ClosedExtension (WithTopology Bool ⊤)) :=
  noClosedPoint

end ClosedExtension

namespace Fortissimo

open CoverGames OmegaOne

private def extras (a b : OmegaOne) (n : ℕ) :=
  {i | i < a ∧ coherentSeq a i ≤ n} ∪
    {i | i < a ∧ i < b ∧ coherentSeq a i ≠ coherentSeq b i}

private theorem finite_extras (a b : OmegaOne) (n : ℕ) : (extras a b n).Finite := by
  apply (finite_coherentSeq_le a n).union
  rcases lt_trichotomy a b with h | rfl | h
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ ⟨hi.1, Ne.symm hi.2.2⟩
  · simp
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ hi.2

/-- Remembering just the last cover suffices to stabilize the coherent ranks
of points missed so far. -/
theorem twoMarkov : Wins .point .fin .two (Fortissimo OmegaOne) := by
  classical
  have hsel (u : Set (Set (Fortissimo OmegaOne))) (x : Fortissimo OmegaOne) :
      ∃ s, Legal .point u → s ∈ u ∧ x ∈ s := by
    by_cases h : Legal .point u
    · obtain ⟨s, hs, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨s, fun _ ↦ ⟨hs, hx rfl⟩⟩
    · exact ⟨∅, fun hu ↦ (h hu).elim⟩
  choose f hf using hsel
  have hb (u : Set (Set (Fortissimo OmegaOne))) :
      ∃ a : OmegaOne, Legal .point u → ∀ i, some i ∉ f u point → i < a := by
    by_cases h : Legal .point u
    · obtain ⟨hs, hp⟩ := hf u point h
      obtain ⟨a, ha⟩ := bddAbove_of_countable (isOpen_iff.mp (h.2.1 _ hs) hp)
      obtain ⟨b, hab⟩ := exists_gt a
      exact ⟨b, fun _ _ hx ↦ (ha hx).trans_lt hab⟩
    · exact ⟨⊥, fun hu ↦ (h hu).elim⟩
  choose a ha using hb
  let F := fun (U : ℕ → Set (Set (Fortissimo OmegaOne))) (n : ℕ) ↦
    insert (f (U n) point) ((fun i ↦ f (U n) (some i)) ''
      extras (a (U n)) (a (U (n - 1))) n)
  refine ⟨F, ?_, fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · intro U V n h
    have e := h (n - 1) (by change n - 1 = n ∨ n - 1 + 1 = n; omega)
    unfold F
    rw [h n (Or.inl rfl), e]
  · refine ⟨?_, ((finite_extras _ _ _).image _).insert _⟩
    rintro s (rfl | ⟨i, _, rfl⟩)
    · exact (hf _ _ (hU n)).1
    · exact (hf _ _ (hU n)).1
  · rintro s ⟨x, rfl⟩
    by_contra! h
    have miss (n : ℕ) : x ∉ f (U n) point :=
      fun hx ↦ h _ (mem_iUnion.mpr ⟨n, Or.inl rfl⟩) (singleton_subset_iff.mpr hx)
    cases x with
    | point => exact miss 0 (hf _ _ (hU 0)).2
    | coe i =>
      have hi n := ha _ (hU n) i (miss n)
      have out (n : ℕ) : i ∉ extras (a (U n)) (a (U (n - 1))) n :=
        fun he ↦ h _ (mem_iUnion.mpr ⟨n, Or.inr ⟨i, he, rfl⟩⟩)
          (singleton_subset_iff.mpr (hf _ (some i) (hU n)).2)
      have eq (n : ℕ) : coherentSeq (a (U n)) i = coherentSeq (a (U 0)) i := by
        induction n with
        | zero => rfl
        | succ n ih =>
          exact Eq.trans (not_ne_iff.mp fun hn ↦ out (n + 1) (Or.inr ⟨hi _, hi n, hn⟩)) ih
      exact out _ (Or.inl ⟨hi _, (eq _).le⟩)

end Fortissimo

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.MoreCompressions
section _Consolidated_008

/-!
# Continuous injections into separable metrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample.SeparableCompression

variable {X Y : Type*} [τ : TopologicalSpace X] [σ : TopologicalSpace Y]

/-- Pull the target topology back along a continuous injection. -/
theorem of_injection [MetrizableSpace Y] [SecondCountableTopology Y] {f : X → Y}
    (hf : Continuous f) (hi : Injective f) : SeparableCompression X := by
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

/-- A small discrete space injects continuously into the real line. -/
theorem discrete [DiscreteTopology X] (h : #X ≤ 𝔠) : SeparableCompression X := by
  have he : Nonempty (X ↪ ℝ) := by
    rw [← lift_mk_le', lift_uzero, mk_real, lift_continuum]
    exact h
  exact of_injection continuous_of_discreteTopology he.some.injective

/-- Take the product of the two coarser topologies. -/
theorem prod (hx : SeparableCompression X) (hy : SeparableCompression Y) :
    SeparableCompression (X × Y) := by
  obtain ⟨t, ht, hm, hs⟩ := hx.exists_topology
  obtain ⟨s, hu, hn, hr⟩ := hy.exists_topology
  let := τ
  let := σ
  constructor
  refine Exists.intro (@instTopologicalSpaceProd X Y t s)
    (And.intro (inf_le_inf (induced_mono ht) (induced_mono hu)) ?_)
  let : TopologicalSpace X := t
  let : TopologicalSpace Y := s
  exact ⟨inferInstance, inferInstance⟩

/-- Take a countable product of the coarser topology. -/
theorem power (hx : SeparableCompression X) : SeparableCompression (ℕ → X) := by
  obtain ⟨t, ht, hm, hs⟩ := hx.exists_topology
  let := τ
  constructor
  refine Exists.intro (@Pi.topologicalSpace ℕ (fun _ ↦ X) (fun _ ↦ t))
    (And.intro (iInf_mono fun i ↦ induced_mono ht) ?_)
  let : TopologicalSpace X := t
  exact ⟨inferInstance, inferInstance⟩

/-- The usual real topology is coarser. -/
theorem k : SeparableCompression KTopology :=
  of_injection KTopology.continuous_toReal KTopology.toReal.injective

/-- Each defining sequence converges in the usual topology. -/
theorem rational : SeparableCompression RationalSequence :=
  of_injection RationalSequence.continuous_toReal RationalSequence.toReal.injective

/-- The Euclidean upper half-plane is a compression. -/
theorem niemytzki : SeparableCompression Niemytzki :=
  of_injection Niemytzki.continuous_toPlane Niemytzki.toPlane_injective

/-- Forget box opens in favour of the product topology. -/
theorem box : SeparableCompression BoxRealPower.Space :=
  of_injection BoxRealPower.continuous_toProduct (fun _ _ h ↦ BoxRealPower.Space.ext h)

/-- The usual subspace topology is coarser. -/
theorem wheel : SeparableCompression WheelWithoutHub :=
  of_injection WheelWithoutHub.continuous_val WheelWithoutHub.val_injective

/-- Euclidean distances are bounded above by radial distances. -/
theorem radial : SeparableCompression RadialMetric :=
  of_injection RadialMetric.continuous_symm_toRad RadialMetric.toRad.symm.injective

open PostOfficeMetric in
/-- The Euclidean triangle inequality bounds the distance via the origin. -/
theorem post : SeparableCompression PostOfficeMetric := by
  refine of_injection ?_ toPO.symm.injective
  apply LipschitzWith.continuous (K := 1)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change dist (toPO.symm x) (toPO.symm y) ≤ _ * podist (toPO.symm x) (toPO.symm y)
  simp only [NNReal.coe_one, one_mul, podist]
  split
  · simp_all
  · rw [dist_eq_norm]
    exact norm_sub_le _ _

open RadialInterval in
/-- The usual inclusion is continuous on each defining line. -/
theorem interval : SeparableCompression RadialInterval := by
  refine of_injection (continuous_of_lineMap ?_) toRI.symm.injective
  intro u _
  change Continuous (fun t : ℝ ↦ (t : ℂ) * u)
  fun_prop

open Ellentuck in
/-- The membership indicators of individual integers form separating coordinates. -/
theorem ellentuck : SeparableCompression Ellentuck := by
  classical
  let f (x : Ellentuck) (n : ℕ) : ℝ := if x ∈ basic {n} univ then 1 else 0
  refine of_injection (f := f) (continuous_pi fun n ↦ ?_) ?_
  · apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
    have hc : IsClopen (basic {n} univ) := ⟨isClosed_basic _ _, isOpen_basic _ _⟩
    simp [hc.frontier_eq]
  intro x y h
  apply val_injective
  ext n
  have he := congrFun h n
  by_cases hx : n ∈ x.val <;> by_cases hy : n ∈ y.val <;> simp_all [f, basic]

end TopologyByExample.SeparableCompression

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.NetworkExtensions
section _Consolidated_009

/-!
# k-networks on extensions

A countable collection of traces can be supplemented by a locally finite
family of singletons to provide finite covers of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Two members whose union is a neighbourhood suffice to obtain finite covers. -/
theorem IsKNetwork.of_pairs {N : Set (Set X)}
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ A ∈ N, ∃ B ∈ N, A ∪ B ∈ 𝓝 x ∧ A ∪ B ⊆ U) :
    IsKNetwork N := by
  intro K hk U ho hku
  choose A ha B hb hn hs using fun x : K ↦ h x U (ho.mem_nhds (hku x.property))
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun x ↦ interior (A x ∪ B x))
    (fun _ ↦ isOpen_interior) fun x hx ↦ mem_iUnion.mpr
      ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr (hn ⟨x, hx⟩)⟩
  refine ⟨_, union_subset (image_subset_iff.mpr fun x _ ↦ ha x)
    (image_subset_iff.mpr fun x _ ↦ hb x),
    (F.finite_toSet.image A).union (F.finite_toSet.image B), ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hf hx)
    rcases interior_subset hx with h | h
    · exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ hi), h⟩
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hi), h⟩
  · refine sUnion_subset ?_
    rintro _ (⟨i, _, rfl⟩ | ⟨i, _, rfl⟩)
    · exact subset_union_left.trans (hs i)
    · exact subset_union_right.trans (hs i)

/-- A countable family of traces and isolated exceptions within neighbourhoods. -/
theorem SigmaLocallyFiniteKNetwork.of_traces {D : Set X} {N : Set (Set X)}
    (hc : N.Countable)
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ A ∈ N, A ⊆ Dᶜ ∧ insert x A ∈ 𝓝 x ∧
      A ⊆ U ∧ (x ∉ D → x ∈ A)) : SigmaLocallyFiniteKNetwork X := by
  let g : D → Set X := fun d ↦ {d.val}
  have hg : LocallyFinite g := by
    intro x
    obtain ⟨A, _, ha, hn, _⟩ := h x univ univ_mem
    refine ⟨_, hn, Set.Subsingleton.finite fun a ha' b hb' ↦ Subtype.ext ?_⟩
    have eq (d : D) (hd : (g d ∩ insert x A).Nonempty) : d.val = x := by
      obtain ⟨y, hy, hy'⟩ := hd
      have he : y = d.val := hy
      subst y
      exact hy'.resolve_right (fun hh ↦ ha hh d.property)
    exact (eq a ha').trans (eq b hb').symm
  obtain ⟨B, he, hf⟩ := finite_layers hc
  let C := fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set X)) n (range g) B
  refine ⟨⟨C, IsKNetwork.of_pairs fun x U hu ↦ ?_, ?_⟩⟩
  · obtain ⟨A, ha, _, hn, hs, hx⟩ := h x U hu
    rw [← he] at ha
    obtain ⟨n, ha⟩ := mem_iUnion.mp ha
    have ha' : A ∈ ⋃ n, C n := mem_iUnion.mpr ⟨n + 1, ha⟩
    by_cases hd : x ∈ D
    · refine ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self (f := g) ⟨x, hd⟩⟩, A, ha', ?_⟩
      rw [singleton_union]
      exact ⟨hn, insert_subset (mem_of_mem_nhds hu) hs⟩
    · rw [insert_eq_of_mem (hx hd)] at hn
      exact ⟨A, ha', A, ha', by rw [union_self]; exact ⟨hn, hs⟩⟩
  · rintro (_ | n)
    · exact hg.on_range
    · have : Finite (C (n + 1)) := (hf n).to_subtype
      exact locallyFinite_of_finite _

namespace PointedExtension

/-- Euclidean basic traces on the distinguished set, together with the other singletons. -/
theorem sigmaLocallyFiniteKNetwork {D : Set ℝ} :
    SigmaLocallyFiniteKNetwork (PointedExtension D) := by
  let f : PointedExtension D ≃ ℝ := toReal
  let tr := fun V : Set ℝ ↦ f ⁻¹' (D ∩ V)
  refine .of_traces (D := (f ⁻¹' D)ᶜ) ((countable_countableBasis ℝ).image tr) ?_
  intro x U hu
  obtain ⟨_, V, hv, hs⟩ := mem_nhds_iff'.mp hu
  obtain ⟨W, hw, hx, hwv⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.mp hv
  refine ⟨_, mem_image_of_mem tr hw, fun _ h ↦ not_not.mpr h.1, ?_,
    fun _ h ↦ hs ⟨h.1, hwv h.2⟩, fun h ↦ ⟨not_not.mp h, hx⟩⟩
  exact mem_nhds_iff'.mpr ⟨mem_insert _ _, W, (isBasis_countableBasis ℝ).isOpen hw
    |>.mem_nhds hx, subset_insert _ _⟩

end PointedExtension

namespace RationalExtensionPlane

/-- Rational singletons, basic traces on rational points, and all other singletons. -/
theorem sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork RationalExtensionPlane := by
  let D := toPlane ⁻¹' rationalPoints
  let tr := fun V : Set (ℝ × ℝ) ↦ toPlane ⁻¹' (rationalPoints ∩ V)
  have hc : D.Countable := countable_rationalPoints.preimage toPlane.injective
  refine .of_traces (D := Dᶜ)
    (((countable_countableBasis (ℝ × ℝ)).image tr).union (hc.image fun x ↦ ({x} : Set _))) ?_
  intro x U hu
  by_cases hd : x ∈ D
  · refine ⟨{x}, Or.inr (mem_image_of_mem _ hd), singleton_subset_iff.mpr (not_not.mpr hd),
      ?_, singleton_subset_iff.mpr (mem_of_mem_nhds hu), fun _ ↦ rfl⟩
    rw [nhds_of_mem hd]
    exact mem_insert _ _
  obtain ⟨V, hv, hs⟩ := exists_subset_of_mem_nhds hd hu
  obtain ⟨W, hw, hx, hwv⟩ := (isBasis_countableBasis (ℝ × ℝ)).mem_nhds_iff.mp hv
  refine ⟨_, Or.inl (mem_image_of_mem tr hw), fun _ h ↦ not_not.mpr h.1, ?_,
    fun _ h ↦ hs ⟨h.1, hwv h.2⟩, fun h ↦ False.elim (h hd)⟩
  refine mem_of_superset ((isOpen_preimage_insert
    ((isBasis_countableBasis _).isOpen hw) hx).mem_nhds (by simp)) ?_
  rintro y (hy | hy)
  · exact Or.inl (toPlane.injective hy)
  · exact Or.inr hy

end RationalExtensionPlane

open WithOrigins in
/-- Punctured basic intervals work simultaneously in every sheet. -/
theorem LineWithOrigins.sigmaLocallyFiniteKNetwork {I : Type*} :
    SigmaLocallyFiniteKNetwork (LineWithOrigins I) := by
  let D := range (origin : I → LineWithOrigins I)
  let tr := fun V : Set ℝ ↦ (proj : LineWithOrigins I → ℝ) ⁻¹' (V \ {0})
  refine .of_traces (D := D) ((countable_countableBasis ℝ).image tr) ?_
  intro q U hu
  obtain ⟨x, i, rfl⟩ := exists_mk q
  rw [nhds_mk] at hu
  have hz : {t : ℝ | t = 0 → x = 0} ∈ 𝓝 x := by
    by_cases h : x = 0
    · exact Filter.Eventually.of_forall fun _ _ ↦ h
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds h) fun _ hn he ↦ (hn he).elim
  obtain ⟨V, hv, hx, hs⟩ :=
    (isBasis_countableBasis ℝ).mem_nhds_iff.mp (inter_mem (mem_map.mp hu) hz)
  refine ⟨_, mem_image_of_mem tr hv, ?_, ?_, ?_, ?_⟩
  · rintro _ h ⟨j, rfl⟩
    exact h.2 rfl
  · rw [nhds_mk, mem_map]
    refine mem_of_superset (((isBasis_countableBasis ℝ).isOpen hv).mem_nhds hx) fun y hy ↦ ?_
    by_cases h : y = 0
    · subst y
      have h0 := (hs hy).2 rfl
      subst x
      exact mem_insert _ _
    · exact Or.inr ⟨hy, h⟩
  · intro y hy
    obtain ⟨t, j, rfl⟩ := exists_mk y
    rw [mk_eq_mk_of_ne (show t ≠ 0 from hy.2) j i]
    exact (hs hy.1).1
  · exact fun h ↦ ⟨hx, fun he ↦ h ⟨i, by rw [show x = 0 from he]; rfl⟩⟩

/-- Countable pseudobases provide countable k-networks. -/
theorem CountableKNetwork.of_pseudobase {N : Set (Set X)} (hc : N.Countable)
    (h : ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
      ∃ A ∈ N, K ⊆ A ∧ A ⊆ U) : CountableKNetwork X := by
  refine ⟨⟨N, hc, fun K hk U ho hs ↦ ?_⟩⟩
  obtain ⟨A, ha, hka, hau⟩ := h K hk U ho hs
  exact ⟨_, singleton_subset_iff.mpr ha, finite_singleton A, by
    rw [sUnion_singleton]; exact ⟨hka, hau⟩⟩

/-- Taking all finite unions gives a countable pseudobase. -/
theorem CountableKNetwork.pseudobase [CountableKNetwork X] :
    ∃ N : Set (Set X), N.Countable ∧
      ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
        ∃ A ∈ N, K ⊆ A ∧ A ⊆ U := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  refine ⟨_, (countable_ofPred_finite_subset hc).image sUnion, fun K hk U ho hs ↦ ?_⟩
  obtain ⟨F, hf, hfin, h⟩ := hn K hk U ho hs
  exact ⟨_, mem_image_of_mem _ (show F.Finite ∧ F ⊆ N from ⟨hfin, hf⟩), h⟩

open scoped _root_.OnePoint

/-- In a KC one-point compactification, complements of pseudobase members handle infinity. -/
theorem CountableKNetwork.onePoint [CountableKNetwork X] [KCSpace (OnePoint X)] :
    CountableKNetwork (OnePoint X) := by
  obtain ⟨N, hc, hn⟩ := pseudobase (X := X)
  let f : X → OnePoint X := (↑)
  have hr (s : Set (OnePoint X)) (h : ∞ ∉ s) : f '' (f ⁻¹' s) = s := by
    apply image_preimage_eq_of_subset
    intro x hx
    by_contra hh
    exact h ((_root_.OnePoint.notMem_range_coe_iff.mp hh) ▸ hx)
  have hp (K : Set (OnePoint X)) (hk : IsCompact K) (h : ∞ ∉ K)
      (U : Set (OnePoint X)) (ho : IsOpen U) (hs : K ⊆ U) :
      ∃ A ∈ Set.image f '' N, K ⊆ A ∧ A ⊆ U := by
    have hkp : IsCompact (f ⁻¹' K) :=
      _root_.OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [hr K h])
    obtain ⟨A, ha, hka, hau⟩ := hn _ hkp _ (ho.preimage _root_.OnePoint.continuous_coe)
      (preimage_mono hs)
    exact ⟨_, mem_image_of_mem _ ha, hr K h ▸ image_mono hka, image_subset_iff.mpr hau⟩
  have hc' := hc.image (Set.image f)
  refine .of_pseudobase (hc'.union (hc'.image (·ᶜ))) ?_
  intro K hk U ho hs
  by_cases hi : ∞ ∈ K
  · obtain ⟨A, ha, hua, hak⟩ := hp _ ho.isClosed_compl.isCompact (not_not.mpr (hs hi)) _
      (KCSpace.isClosed_of_isCompact _ hk).isOpen_compl (compl_subset_compl.mpr hs)
    exact ⟨_, Or.inr (mem_image_of_mem _ ha), subset_compl_comm.mp hak, compl_subset_comm.mp hua⟩
  · obtain ⟨A, ha, h⟩ := hp _ hk hi U ho hs
    exact ⟨A, Or.inl ha, h⟩

/-- The one-point compactification of the rationals is KC and has a countable k-network. -/
theorem OpcRationals.countableKNetwork : CountableKNetwork (OnePoint ℚ) := by
  have : CountableKNetwork ℚ := .of_secondCountable
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  exact .onePoint

/-- Finite and cofinite sets suffice when the original countable space is anticompact. -/
theorem OpcArensFort.countableKNetwork : CountableKNetwork (OnePoint ArensFort) := by
  let f : ArensFort → OnePoint ArensFort := (↑)
  have hc := (Set.Countable.ofPred_finite (α := ArensFort)).image (Set.image f)
  refine .of_pseudobase (hc.union (hc.image (·ᶜ))) ?_
  intro K hk U ho hs
  have hr (s : Set (OnePoint ArensFort)) (h : ∞ ∉ s) : f '' (f ⁻¹' s) = s := by
    apply image_preimage_eq_of_subset
    intro x hx
    by_contra hh
    exact h ((_root_.OnePoint.notMem_range_coe_iff.mp hh) ▸ hx)
  by_cases hi : ∞ ∈ U
  · have he := hr Uᶜ (not_not.mpr hi)
    have hfin := ArensFort.finite_of_isCompact
      (((_root_.OnePoint.isOpen_iff_of_mem hi).mp ho).2)
    refine ⟨U, Or.inr ⟨Uᶜ, ⟨_, hfin, he⟩, compl_compl _⟩, hs, subset_rfl⟩
  · have he := hr K (fun h ↦ hi (hs h))
    have hp : IsCompact (f ⁻¹' K) :=
      _root_.OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [he])
    exact ⟨K, Or.inl ⟨_, ArensFort.finite_of_isCompact hp, he⟩, subset_rfl, hs⟩


/-- Countable compactness makes every locally finite layer finite. -/
theorem SigmaLocallyFiniteNetwork.countable_of_countablyCompact
    [SigmaLocallyFiniteNetwork X] [CountablyCompactSpace X] : CountableNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  refine ⟨⟨_, countable_iUnion fun n ↦ ?_, hn⟩⟩
  have hc := ((hf n).finite_nonempty_of_countablyCompactSpace.image Subtype.val).countable
  refine (hc.insert ∅).mono fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with rfl | h
  · exact mem_insert _ _
  · exact Or.inr ⟨⟨s, hs⟩, h, rfl⟩

namespace RealsCocountablePoint

/-- The real part of a compact set is compact in the real line. -/
theorem compact_preimage_ofReal {K : Set RealsCocountablePoint} (hk : IsCompact K) :
    IsCompact (ofReal ⁻¹' K) := by
  refine isCompact_iff_isSeqCompact.mpr fun x hx ↦ ?_
  obtain ⟨L, -, φ, hφ, hL⟩ :=
    (isCompact_Icc (a := -(Real.pi / 2)) (b := Real.pi / 2)).tendsto_subseq
      (x := Real.arctan ∘ x) fun n ↦ Ioo_subset_Icc_self (Real.arctan_mem_Ioo (x n))
  let C : Set ℝ := Real.arctan ⁻¹' insert L (range (Real.arctan ∘ x ∘ φ))
  have hCc : IsClosed C := hL.isCompact_insert_range.isClosed.preimage Real.continuous_arctan
  have hCn : C.Countable := ((countable_range _).insert L).preimage Real.arctan_injective
  have hck : IsCompact (C ∩ ofReal ⁻¹' K) := by
    apply isOpenEmbedding_ofReal.isEmbedding.isCompact_iff.mpr
    rw [image_inter_preimage]
    exact hk.inter_left (isClosed_image_of_countable hCc hCn)
  obtain ⟨y, hy, ψ, hψ, ht⟩ := hck.tendsto_subseq (x := x ∘ φ)
    fun n ↦ ⟨Or.inr ⟨n, rfl⟩, hx (φ n)⟩
  exact ⟨y, hy.2, φ ∘ ψ, hφ.comp hψ, ht⟩

/-- Adjoin the extra singleton to the finite unions of a real basis. -/
theorem countableKNetwork : CountableKNetwork RealsCocountablePoint := by
  have : CountableKNetwork ℝ := .of_secondCountable
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := ℝ)
  let f := Set.image ofReal
  refine .of_pseudobase ((hc.image f).union (hc.image (fun A ↦ insert infty (f A)))) ?_
  intro K hk U ho hs
  obtain ⟨A, ha, hka, hau⟩ := hn _ (compact_preimage_ofReal hk) _ (ho.preimage continuous_ofReal)
    (preimage_mono hs)
  have hfu : f A ⊆ U := image_subset_iff.mpr hau
  by_cases hi : infty ∈ U
  · refine ⟨_, Or.inr (mem_image_of_mem _ ha), ?_, insert_subset hi hfu⟩
    intro x hx
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · exact mem_insert _ _
    · exact Or.inr ⟨y, hka hx, rfl⟩
  · refine ⟨_, Or.inl (mem_image_of_mem _ ha), ?_, hfu⟩
    intro x hx
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · exact (hi (hs hx)).elim
    · exact ⟨y, hka hx, rfl⟩

end RealsCocountablePoint

namespace ArensSpace

/-- The convergent sequence of all column limits together with finitely many columns. -/
def stage (n : ℕ) : Set ArensSpace :=
  insert top (range lim) ∪ ⋃ m ∈ Finset.range n, insert (lim m) (range (pt m))

/-- These stages are finite unions of convergent sequences with their limits. -/
theorem compact_stage (n : ℕ) : IsCompact (stage n) :=
  (tendsto_lim_top Function.injective_id).isCompact_insert_range.union
    ((Finset.range n).isCompact_biUnion fun m _ ↦
      (tendsto_pt_lim m Function.injective_id).isCompact_insert_range)

/-- Compact sets meet the isolated part of only finitely many columns. -/
theorem subset_stage {K : Set ArensSpace} (hk : IsCompact K) : ∃ n, K ⊆ stage n := by
  let M := {m | ∃ n, pt m n ∈ K}
  choose g hg using fun m : M ↦ m.property
  let D := range fun m : M ↦ pt m (g m)
  have hd : IsClosed D := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun m _ ↦ ?_, fun _ ↦ ?_⟩)
    · refine mem_cofinite.mpr (Set.Subsingleton.finite ?_)
      intro i hi j hj
      simp only [mem_compl_iff, mem_ofPred_eq, not_not, D, mem_range, pt.injEq] at hi hj
      obtain ⟨k, hk, rfl⟩ := hi
      obtain ⟨l, hl, rfl⟩ := hj
      rw [Subtype.ext (hk.trans hl.symm)]
    · exact Eventually.of_forall fun _ ↦ by simp [D]
  have hdis : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨m, rfl⟩
    exact ⟨_, isOpen_singleton_pt _ _, inter_eq_left.mpr
      (singleton_subset_iff.mpr (mem_range_self m))⟩
  have hf := (hk.of_isClosed_subset hd (range_subset_iff.mpr hg)).finite hdis
  have := hf.to_subtype
  have hb : M.Finite := by
    have hi : Function.Injective (fun m : M ↦ pt m (g m)) :=
      fun _ _ h ↦ Subtype.ext (pt.inj h).1
    exact Set.finite_coe_iff.mp (Finite.of_injective (fun m : M ↦ (⟨pt m (g m),
      mem_range_self m⟩ : D)) (fun _ _ he ↦ hi (congrArg Subtype.val he)))
  obtain ⟨N, hn⟩ := hb.bddAbove
  refine ⟨N + 1, fun x hx ↦ ?_⟩
  cases x with
  | top => exact Or.inl (mem_insert _ _)
  | lim m => exact Or.inl (Or.inr (mem_range_self m))
  | pt m n =>
    exact Or.inr (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le
      (hn (show m ∈ M from ⟨n, hx⟩))), Or.inr (mem_range_self n)⟩)

/-- The compact stages give a countable k-network on Arens space. -/
theorem countableKNetwork : CountableKNetwork ArensSpace := by
  refine .of_stages stage (fun n ↦ ?_) fun _ ↦ subset_stage
  have : CompactSpace (stage n) := isCompact_iff_compactSpace.mp (compact_stage n)
  have := scatteredSpace
  exact secondCountableTopology_of_countable_of_locallyCompact_of_t2

end ArensSpace


namespace CountableBouquet

open Collapse

/-- Compact sets in the bouquet are covered by bounded intervals in the real line. -/
theorem bounded_lift {K : Set CountableBouquet} (hk : IsCompact K) :
    ∃ n : ℕ, K ⊆ mk integerPoints '' Icc (-(n : ℝ)) n := by
  by_contra! hn
  have hex (n : ℕ) : ∃ x : ℝ, mk integerPoints x ∈ K ∧ x ∉ integerPoints ∧ (n : ℝ) < |x| := by
    obtain ⟨q, hq, hbad⟩ := not_subset.mp (hn n)
    obtain ⟨x, rfl⟩ := surjective_mk q
    refine ⟨x, hq, fun hx ↦ hbad ⟨0, ⟨by simp, by simp⟩, mk_eq_mk_of_mem ?_ hx⟩, ?_⟩
    · exact ⟨0, Int.cast_zero⟩
    · exact lt_of_not_ge fun h ↦ hbad ⟨x, abs_le.mp h, rfl⟩
  choose x hx hd hb using hex
  have ht : Tendsto (fun n ↦ |x n|) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (hb n).le) tendsto_natCast_atTop_atTop
  have hc (n : ℕ) : IsClosed (x '' Ici n) := by
    rw [show x '' Ici n = range (fun i ↦ x (n + i)) by
      ext y
      exact ⟨fun ⟨i, hi, he⟩ ↦ ⟨i - n, by simpa only [Nat.add_sub_of_le hi] using he⟩,
        fun ⟨i, hi⟩ ↦ ⟨n + i, Nat.le_add_right _ _, hi⟩⟩]
    apply isClosed_range_of_not_tendsto
    intro l φ hφ hlim
    have htop := ht.comp (tendsto_atTop_mono (fun i ↦ Nat.le_add_left (φ i) n)
      hφ.tendsto_atTop)
    obtain ⟨i, hi, hi'⟩ := ((htop.eventually (eventually_gt_atTop (|l| + 1))).and
      (hlim.abs.eventually (gt_mem_nhds (show |l| < |l| + 1 by linarith)))).exists
    exact (lt_asymm hi hi')
  obtain ⟨q, _, hq⟩ := hk.isCountablyCompact.seq_clusterPt
    (x := mk integerPoints ∘ x) (Eventually.of_forall hx)
  obtain ⟨y, rfl⟩ := surjective_mk q
  obtain ⟨n, hn⟩ := exists_nat_gt |y|
  have hmem := mapClusterPt_atTop_iff_forall_mem_closure.mp hq n
  rw [image_comp, (isClosedMap_mk isClosed_integerPoints _ (hc n)).closure_eq] at hmem
  obtain ⟨_, ⟨i, hi, rfl⟩, he⟩ := hmem
  rw [← eq_of_mk_eq_mk_of_notMem he (hd i)] at hn
  exact (not_lt_of_ge (Nat.cast_le.mpr (show n ≤ i from hi))) (lt_trans (hb i) hn)

/-- The images of finite unions of real basic sets form a countable pseudobase. -/
theorem countableKNetwork : CountableKNetwork CountableBouquet := by
  have : CountableKNetwork ℝ := .of_secondCountable
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := ℝ)
  refine .of_pseudobase (hc.image (Set.image (mk integerPoints))) ?_
  intro K hk U ho hs
  obtain ⟨n, hb⟩ := bounded_lift hk
  have hk' := (isCompact_Icc (a := -(n : ℝ)) (b := n)).inter_right
    (hk.isClosed.preimage continuous_mk)
  obtain ⟨A, ha, hka, hau⟩ := hn _ hk' _ (ho.preimage continuous_mk)
    (inter_subset_right.trans (preimage_mono hs))
  refine ⟨_, mem_image_of_mem _ ha, ?_, image_subset_iff.mpr hau⟩
  intro x hx
  obtain ⟨y, hy, rfl⟩ := hb hx
  exact mem_image_of_mem _ (hka ⟨hy, hx⟩)

end CountableBouquet


/-- Only countably many members of a locally finite family meet a Lindelöf image. -/
theorem countable_meeting_image {Y : Type*} [TopologicalSpace Y] [LindelofSpace Y]
    {f : Y → X} (hf : Continuous f) {N : Set (Set X)}
    (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    {s ∈ N | (s ∩ range f).Nonempty}.Countable := by
  choose U hu hfin using h.preimage_continuous hf
  obtain ⟨D, hd, hc⟩ := countable_cover_nhds hu
  have hcount := hd.biUnion (fun x _ ↦ (hfin x).countable)
  refine (hcount.image Subtype.val).mono ?_
  rintro s ⟨hs, _, hx, x, rfl⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, U y)
  exact ⟨⟨s, hs⟩, mem_iUnion₂.mpr ⟨y, hy, ⟨x, hx, hxy⟩⟩, rfl⟩

/-- Distinguishable compact traces on a Lindelöf image must be countable in number. -/
theorem SigmaLocallyFiniteKNetwork.countable_traces [SigmaLocallyFiniteKNetwork X]
    {Y : Type*} [TopologicalSpace Y] [LindelofSpace Y]
    {f : Y → X} (hf : Continuous f) {I : Type*} (K U : I → Set X)
    (hk : ∀ i, IsCompact (K i)) (ho : ∀ i, IsOpen (U i)) (hs : ∀ i, K i ⊆ U i)
    (hd : ∀ i j, K i ∩ range f ⊆ U j → i = j) : Countable I := by
  obtain ⟨B, hn, hb⟩ := out (X := X)
  let N := ⋃ n, {s ∈ B n | (s ∩ range f).Nonempty}
  have hc : N.Countable := countable_iUnion fun n ↦ countable_meeting_image hf (hb n)
  have he : ∀ i, ∃ F : Set (Set X), (F.Finite ∧ F ⊆ N) ∧
      K i ∩ range f ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U i := by
    intro i
    obtain ⟨F, hF, hfin, hc, hu⟩ := hn _ (hk i) _ (ho i) (hs i)
    refine ⟨F ∩ N, ⟨hfin.inter_of_left _, inter_subset_right⟩, ?_,
      (sUnion_mono inter_subset_left).trans hu⟩
    rintro x ⟨hx, hy⟩
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hc hx)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hF hs)
    exact mem_sUnion.mpr ⟨s, ⟨hs, mem_iUnion.mpr ⟨n, hn, x, hxs, hy⟩⟩, hxs⟩
  choose F hF hh hu using he
  have := (countable_ofPred_finite_subset hc).to_subtype
  exact Function.Injective.countable
    (f := fun i ↦ (⟨F i, hF i⟩ : {s | s.Finite ∧ s ⊆ N})) fun i j h ↦
      hd i j ((hh i).trans (by rw [show F i = F j from congrArg Subtype.val h]; exact hu j))

namespace EverywhereDoubledLine

/-- The chart over the unit interval has one specified hole in its lower-line trace. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork EverywhereDoubledLine := by
  intro _
  let c := fun x : unitInterval ↦ chart (pt x true)
  have : Countable unitInterval := by
    refine SigmaLocallyFiniteKNetwork.countable_traces continuous_lower
      (fun x ↦ c x '' unitInterval) (fun x ↦ range (c x))
      (fun x ↦ isCompact_Icc.image (continuous_chart _))
      (fun x ↦ (isOpenEmbedding_chart _).isOpen_range)
      (fun _ ↦ image_subset_range _ _) fun x y hs ↦ ?_
    by_contra h
    have hne : y.val ≠ x.val := fun he ↦ h (Subtype.ext he.symm)
    have hy : c x y = lower y := chart_of_ne hne
    obtain ⟨t, ht⟩ := hs (show lower y ∈ c x '' unitInterval ∩ range lower from
      ⟨⟨_, y.property, hy⟩, mem_range_self _⟩)
    have he : t = y.val := by
      simpa only [c, coord_chart, lower, coord_pt] using congrArg coord ht
    subst t
    rw [show c y y = pt y true from chart_coord (pt y true)] at ht
    cases (pt_injective.mp ht).2
  have h := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

end EverywhereDoubledLine

namespace Niemytzki

/-- Each vertical segment over an axis point approaches its own point of tangency. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork Niemytzki := by
  intro _
  have : Countable ℝ := by
    refine SigmaLocallyFiniteKNetwork.countable_traces isOpenEmbedding_ofUpper.continuous
      (fun x ↦ (fun t ↦ ofPlane (x, t)) '' Icc (0 : ℝ) 1)
      (fun x ↦ insert (axisPt x) (disc x 1))
      (fun x ↦ isCompact_Icc.image (continuous_ofPlane_vertical x))
      (fun x ↦ isOpen_insert_disc x one_pos) ?_ ?_
    · rintro x _ ⟨t, ht, rfl⟩
      rcases ht.1.eq_or_lt with rfl | hp
      · exact mem_insert _ _
      · exact Or.inr (ofPlane_mem_disc hp (by linarith [ht.2]))
    · intro y x hs
      by_contra h
      have hp : 0 < |y - x| := abs_pos.mpr (sub_ne_zero.mpr h)
      let r := min (|y - x| / 4) (|y - x| ^ 2 / (16 * 1))
      have hr : 0 < r := by unfold r; positivity
      let t := min 1 r
      have ht : 0 < t := lt_min one_pos hr
      have hm : ofPlane (y, t) ∈ disc y r :=
        ofPlane_mem_disc ht ((min_le_right _ _).trans_lt (by linarith))
      have hx := hs (show ofPlane (y, t) ∈ _ from
        ⟨⟨t, ⟨ht.le, min_le_left _ _⟩, rfl⟩, ⟨⟨(y, t), ht⟩, rfl⟩⟩)
      rcases hx with he | hd
      · rw [show ofPlane (y, t) = axisPt x from he] at hm
        exact notMem_disc_of_mem_axis (show axisPt x ∈ axis from
          by simp [axis, toPlane_axisPt]) hm
      · exact notMem_disc_of_mem_disc one_pos h hm hd
  exact Cardinal.not_countable_real (countable_univ_iff.mpr this)

end Niemytzki

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PPointHomogeneity
section _Consolidated_010

/-!
# P-point homogeneity under CH

The Parovičenko homeomorphism can preserve any prescribed pair of P-points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhaustive matching clopen signatures reconstruct a homeomorphism
taking one point to another. -/
theorem SamePatterns.exists_homeomorph_pointed [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B)
    {p : X} {q : Y} (hpq : signature A p = signature B q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨e, he⟩ := h.exists_homeomorph_signature hA hB
  exact ⟨e, signature_injective hB ((he p).trans hpq)⟩

/-- Omega-one clopen enumerations give a homeomorphism preserving
any prescribed pair of P-points. -/
theorem exists_pointed_homeomorph_of_enumerations [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ e : X ≃ₜ Y, e p = q := by
  let : Nonempty X := ⟨p⟩
  let : Nonempty Y := ⟨q⟩
  let R := ⋃ a, (PointedBackAndForth.stages hSX hGX hSY hGY hp hq A B a).pairs
  have hr : Corresponds R := PointedBackAndForth.corresponds_union hSX hGX hSY hGY hp hq A B
  have hpoint : PreservesPoint R p q :=
    PointedBackAndForth.preservesPoint_union hSX hGX hSY hGY hp hq A B
  have hleft : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  have hright : Function.Surjective (fun i : R ↦ i.val.2) := by
    intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩
  exact hr.samePatterns.exists_homeomorph_pointed hleft hright hpoint.signature

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, the homeomorphism between Parovičenko spaces can carry a chosen P-point
onto any chosen P-point. -/
theorem exists_pointed_homeomorph_of_ch [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y] (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact exists_pointed_homeomorph_of_enumerations hSX hGX hSY hGY hp hq A B hA hB

end TopologyByExample.ClopenPatterns
namespace TopologyByExample.StoneCechRemainder

/-- Assuming CH, any two P-points of the canonical remainder are related by a homeomorphism. -/
theorem exists_homeomorph_pPoints (hCH : continuum.{0} = aleph 1)
    {p q : StoneCechRemainder} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : StoneCechRemainder ≃ₜ StoneCechRemainder, e p = q :=
  ClopenPatterns.exists_pointed_homeomorph_of_ch hCH
    countableSeparation infiniteGdeltaInterior countableSeparation infiniteGdeltaInterior
    weightAtMost_continuum weightAtMost_continuum hp hq

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ParaClosures
section _Consolidated_011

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

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PointStrategies
section _Consolidated_012

/-!
# Point targets of a Markov strategy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every inning has a point whose neighbourhoods contain all points guaranteed at that turn. -/
theorem pointTargets [Nonempty X] (h : Wins .point .one .current X) :
    ∃ a : ℕ → X, ⋃ n, nhdsKer {a n} = univ := by
  obtain ⟨F, hg, hw⟩ := h.out
  let s (n : ℕ) := {x : X | ∀ U, Legal .point U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have bound (n : ℕ) : ∃ a : X, s n ⊆ nhdsKer {a} := by
    by_contra! hn
    let U := {u : Set X | IsOpen u ∧ ¬ s n ⊆ u}
    have cover (a : X) : ∃ u ∈ U, {a} ⊆ u := by
      by_contra! he
      apply hn a
      intro x hx
      refine mem_nhdsKer_singleton.mpr (specializes_iff_forall_open.mpr fun u hu ha ↦ ?_)
      by_contra hxu
      exact he u ⟨hu, fun hs ↦ hxu (hs hx)⟩ (singleton_subset_iff.mpr ha)
    obtain ⟨v, hv, _⟩ := cover (Classical.arbitrary X)
    have hl : Legal .point U := by
      refine ⟨⟨_, hv⟩, fun _ hu ↦ hu.1, fun hne ↦ (hne rfl).elim, ?_⟩
      rintro _ ⟨a, rfl⟩
      exact cover a
    obtain ⟨hsub, u, he⟩ := (hw (fun _ ↦ U) fun _ ↦ hl).1 n
    refine (hsub (he.symm ▸ mem_singleton u)).2 fun x hx ↦ ?_
    simpa only [he, sUnion_singleton] using hx U hl
  choose a ha using bound
  refine ⟨a, eq_univ_of_forall fun x ↦ ?_⟩
  suffices ∃ n, x ∈ s n by
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, ha n hn⟩
  by_contra hx
  simp only [s, mem_ofPred_eq] at hx
  push Not at hx
  choose U hu hmiss using hx
  obtain ⟨u, hv, hxu⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have he := hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi
  exact hmiss n (mem_sUnion.mpr ⟨u, he ▸ hn, hxu (mem_singleton x)⟩)

/-- Each point target accounts for a compact set, even without separation. -/
theorem sigmaCompact_of_markovRothberger (h : Wins .point .one .current X) :
    SigmaCompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨isCompact_univ.isSigmaCompact⟩
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    exact ⟨_, fun _ ↦ isCompact_singleton.nhdsKer, ha⟩

/-- Enumerating finite sets of point targets handles the omega game. -/
theorem omega_of_markovRothberger (h : Wins .point .one .current X) :
    Wins .omega .one .sequence X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ ?_⟩
    obtain ⟨v, hv⟩ := (hu 0).1
    exact ((hu 0).2.2.1 (by intro hne; cases hne)
      ((eq_univ_of_forall (fun x ↦ isEmptyElim x) : v = _) ▸ hv)).elim
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ℕ)
    let K (n : ℕ) := a '' (f n : Set ℕ)
    choose! g hg hs using fun n U (hu : Legal .omega U) ↦
      hu.2.2.2 (K n) ((f n).finite_toSet.image a)
    refine ⟨fun U n ↦ {g n (U n)}, fun U V n heq ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
    · simp only [heq n trivial]
    · exact fun n ↦ ⟨singleton_subset_iff.mpr (hg n _ (hu n)), _, rfl⟩
    · intro s hfin
      obtain ⟨t, ht, hst⟩ := finite_subset_iUnion (t := fun i ↦ nhdsKer {a i}) hfin
        (by rw [ha]; exact subset_univ _)
      obtain ⟨n, hn⟩ := hf ht.toFinset
      refine ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ ?_⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hst hx)
      apply specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp hxi) _
        ((hu n).2.1 _ (hg n _ (hu n)))
      apply hs n _ (hu n)
      exact mem_image_of_mem _ (by rwa [hn, Finite.coe_toFinset])

end TopologyByExample.CoverGames

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PunctureTransfers
section _Consolidated_013

/-!
# Homeomorphisms and closed subspaces of punctures

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism restricts to the corresponding punctures. -/
def puncturedHomeomorph (e : X ≃ₜ Y) (p : X) : Punctured p ≃ₜ Punctured (e p) :=
  e.subtype fun _ ↦ e.injective.ne_iff.symm

/-- P-points are preserved by homeomorphisms. -/
theorem IsPPoint.homeomorph {p : X} (hp : IsPPoint p) (e : X ≃ₜ Y) : IsPPoint (e p) := by
  have h : IsPPoint (e.symm (e p)) := by simpa only [e.symm_apply_apply] using hp
  exact h.of_isInducing e.symm.isInducing

/-- Removing infinity from a one-point compactification recovers the original space. -/
def onePointPunctureHomeomorph (X : Type*) [TopologicalSpace X] :
    X ≃ₜ Punctured (∞ : OnePoint X) :=
  OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr OnePoint.compl_infty.symm)

/-- A punctured closed subspace is closed in the ambient puncture. -/
theorem isClosedEmbedding_punctured_inclusion {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) :
    IsClosedEmbedding (fun x : Punctured (⟨p, hp⟩ : K) ↦
      (⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩ : Punctured p)) := by
  let f : Punctured (⟨p, hp⟩ : K) → Punctured p :=
    fun x ↦ ⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩
  have hf : IsEmbedding f := by
    refine ⟨?_, ?_⟩
    · have hc : IsInducing ((Subtype.val : Punctured p → X) ∘ f) := by
        change IsInducing ((Subtype.val : K → X) ∘
          (Subtype.val : Punctured (⟨p, hp⟩ : K) → K))
        exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
      exact IsInducing.subtypeVal.of_comp_iff.mp hc
    · intro x y he
      exact Subtype.ext (Subtype.ext (congrArg (fun z : Punctured p ↦ z.val) he))
  refine ⟨hf, ?_⟩
  have he : range f = (Subtype.val : Punctured p → X) ⁻¹' K := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.val.property
    · intro hx
      exact ⟨⟨⟨x.val, hx⟩, fun he ↦ x.property (congrArg Subtype.val he)⟩, Subtype.ext rfl⟩
  rw [he]
  exact hK.preimage continuous_subtypeVal

/-- Normality of an ambient puncture would imply normality of every closed subspace puncture. -/
theorem normalSpace_closed_puncture {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) [NormalSpace (Punctured p)] :
    NormalSpace (Punctured (⟨p, hp⟩ : K)) :=
  (isClosedEmbedding_punctured_inclusion hK hp).normalSpace

end TopologyByExample.SpecialPoints

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ScaleCodes
section _Consolidated_014

/-!
# Coding increasing functions as infinite subsets

A strictly increasing natural function is recovered from the characteristic
function of its range. If its n-th value exceeds a cutoff, at most n true
coordinates occur before that cutoff. These facts connect the actual bounding
scale to the compact finite-support cores of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- The characteristic sequence of the range of a natural-valued function. -/
def rangeCode (f : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ range f)

/-- The support of the range code is exactly the original function range. -/
theorem support_rangeCode (f : ℕ → ℕ) : support (rangeCode f) = range f := by
  ext k
  simp only [support, rangeCode, mem_ofPred_eq, decide_eq_true_eq]

/-- Strictly increasing enumerations with the same range are equal. -/
theorem eq_of_strictMono_of_range_eq {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (he : range f = range g) : f = g := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    apply le_antisymm
    · obtain ⟨j, hj⟩ := he.symm ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hf.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hg hjn).ne ((ih j hjn).symm.trans hj))
    · obtain ⟨j, hj⟩ := he ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hg.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hf hjn).ne ((ih j hjn).trans hj))

/-- Range codes distinguish strictly increasing functions. -/
theorem rangeCode_injective_on_strictMono {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (h : rangeCode f = rangeCode g) : f = g := by
  apply eq_of_strictMono_of_range_eq hf hg
  rw [← support_rangeCode, ← support_rangeCode, h]

/-- An increasing function gives an infinite-support binary sequence. -/
theorem rangeCode_notMem_finiteSupport {f : ℕ → ℕ} (hf : StrictMono f) :
    rangeCode f ∉ finiteSupport := by
  change ¬(support (rangeCode f)).Finite
  rw [support_rangeCode]
  exact infinite_range_of_injective hf.injective

/-- A large n-th enumeration value forces a sparse prefix in its range code. -/
theorem rangeCode_sparse_prefix {f : ℕ → ℕ} (hf : StrictMono f) {n m : ℕ} (hm : m < f n) :
    ((Finset.range m).filter fun k ↦ rangeCode f k = true).card ≤ n := by
  classical
  have hs : (Finset.range m).filter (fun k ↦ rangeCode f k = true) ⊆
      (Finset.range n).image f := by
    intro k hk
    obtain ⟨hkm, hcode⟩ := Finset.mem_filter.mp hk
    have hkr : k ∈ range f := by simpa only [rangeCode, decide_eq_true_eq] using hcode
    obtain ⟨j, rfl⟩ := hkr
    have hjn : j < n := by
      by_contra! hnj
      exact (not_lt_of_ge (hf.monotone hnj)) ((Finset.mem_range.mp hkm).trans hm)
    exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hjn, rfl⟩
  exact (Finset.card_le_card hs).trans ((Finset.card_image_le).trans_eq (Finset.card_range n))

/-- Adjoin every finite-support point to a coded family of increasing functions. -/
def withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ rangeCode (f a))

/-- Every finite-support point belongs to the scale space. -/
theorem finiteSupport_subset_withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) :
    finiteSupport ⊆ withFiniteSupport f := subset_union_left

end TopologyByExample.ScaleSets

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ScaleTails
section _Consolidated_015

/-!
# Bounded continuous images on a common scale tail

An unbounded increasing scale exceeds the compact-core control function on
an infinite set of indices. Every tuple of later scale points and finite-support
points satisfies the sparse-prefix condition eventually along those indices.
For increasing output functions this gives an eventual bound on the image of
one common tail in every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Finite-support sequences satisfy the sparse-prefix condition eventually for any cutoffs. -/
theorem finiteSupport_sparse_eventually {x : ℕ → Bool} (hx : x ∈ finiteSupport)
    (g : ℕ → ℕ) :
    ∀ᶠ n in atTop, ((Finset.range (g n)).filter fun k ↦ x k = true).card ≤ n := by
  classical
  filter_upwards [eventually_ge_atTop hx.toFinset.card] with n hn
  apply (Finset.card_le_card ?_).trans hn
  intro k hk
  exact hx.mem_toFinset.mpr (Finset.mem_filter.mp hk).2

/-- A scale tail together with all finite-support points. -/
def tailPoints (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun b : Ici a ↦ rangeCode (f b.val))

/-- A tuple belongs to the common tail when each coordinate does. -/
def tailTuples {ι : Type*} (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    Set (ι → withFiniteSupport f) := {x | ∀ i, (x i).val ∈ tailPoints f a}

/-- All finite-power tail images of a continuous increasing-output map have a common bound. -/
theorem exists_bounded_tail_image {ι : Type*} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ)
    (hmono : ∀ x, Monotone (Ψ x)) :
    ∃ a : BoundingIndex, IsEventuallyBounded (Ψ '' tailTuples f a) := by
  classical
  obtain ⟨g, hg⟩ := exists_sparse_prefix_control (finiteSupport_subset_withFiniteSupport f) Ψ hΨ
  have hex : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hunbounded ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  obtain ⟨a, ha⟩ := hex
  let I : Set ℕ := {n | g n < f a n}
  have hI : I.Infinite := by
    apply Nat.frequently_atTop_iff_infinite.mp
    change ¬(∀ᶠ n in atTop, f a n ≤ g n) at ha
    simpa only [Filter.Frequently, not_lt] using ha
  refine ⟨a, isEventuallyBounded_of_monotone_of_bound_on_infinite hI ?_ g ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact hmono x
  · rintro _ ⟨x, hx, rfl⟩
    have hi (i : ι) : ∀ᶠ n in atTop, n ∈ I →
        ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n := by
      rcases hx i with hfin | ⟨b, hb⟩
      · exact (finiteSupport_sparse_eventually hfin g).mono fun _ hn _ ↦ hn
      · have he : ∀ᶠ n in atTop, f a n ≤ f b.val n := by
          have hba : a ≤ b.val := b.property
          rcases hba.eq_or_lt with he | he
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hinc a b.val he).mono fun _ hn ↦ hn.le
        filter_upwards [he] with n hn hI
        rw [← hb]
        exact rangeCode_sparse_prefix (hf b.val) (hI.trans_le hn)
    filter_upwards [eventually_all.mpr hi] with n hn hI
    exact hg x n (fun i ↦ hn i hI)

end TopologyByExample.ScaleSets

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ScaleFinitePowerImages
section _Consolidated_016

/-!
# Bounded images of every finite power of a scale space

A continuous map is bounded on one common scale tail. The remaining tuples
have a coordinate fixed at an earlier scale point, so their images are
bounded by induction on the number of coordinates. There are fewer than b
such slices, and the defining minimum of b combines their bounds. This proves
the full finite-power image theorem for the actual scale plus finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every continuous image of any finite power of the scale space is eventually bounded. -/
theorem finite_power_images_bounded_aux
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) (n : ℕ) :
    ∀ (ι : Type) [Fintype ι], Fintype.card ι = n →
      ∀ Ψ : (ι → withFiniteSupport f) → ℕ → ℕ, Continuous Ψ → IsEventuallyBounded (range Ψ) := by
  classical
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro ι _ hcard Ψ hΨ
    let A := withFiniteSupport f
    let Φ (x : ι → A) := increasingMajorant (Ψ x)
    have hΦ : Continuous Φ := continuous_increasingMajorant.comp hΨ
    obtain ⟨a, gtail, htail⟩ := exists_bounded_tail_image f hf hinc hunbounded Φ hΦ
      (fun x ↦ (strictMono_increasingMajorant (Ψ x)).monotone)
    let K := ι × Iio a
    let J (k : K) := {j : ι // j ≠ k.1}
    let p (k : K) : A := ⟨rangeCode (f k.2.val), Or.inr (mem_range_self _)⟩
    let q (k : K) (z : J k → A) : ι → A :=
      (Homeomorph.funSplitAt A k.1).symm (p k, z)
    have hq (k : K) : Continuous (q k) :=
      (Homeomorph.funSplitAt A k.1).symm.continuous.comp
        (continuous_const.prodMk continuous_id)
    have hs (k : K) : IsEventuallyBounded (range (Φ ∘ q k)) := by
      have hJ : Fintype.card (J k) < n := by
        rw [← hcard]
        exact Fintype.card_subtype_lt (x := k.1) (not_not_intro rfl)
      exact ih (Fintype.card (J k)) hJ (J k) rfl (Φ ∘ q k) (hΦ.comp (hq k))
    choose g hg using hs
    have hK : #K < boundingNumber := by
      change #(ι × Iio a) < boundingNumber
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le
        (Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (cardinal_initial_boundingIndex a)
    obtain ⟨gbad, hbad⟩ := isEventuallyBounded_of_cardinal_lt
      (Cardinal.mk_range_le.trans_lt hK : #(range g) < boundingNumber)
    apply isEventuallyBounded_range_of_majorant Ψ
    refine ⟨fun m ↦ max (gtail m) (gbad m), ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ tailTuples f a
    · exact (htail _ (mem_image_of_mem Φ hx)).mono fun m hm ↦ hm.trans (le_max_left _ _)
    · have hxi : ∃ i, (x i).val ∉ tailPoints f a := by
        simpa only [tailTuples, mem_ofPred_eq, not_forall] using hx
      obtain ⟨i, hi⟩ := hxi
      have hex : ∃ b : Iio a, (x i).val = rangeCode (f b.val) := by
        rcases (x i).property with hfin | ⟨b, hb⟩
        · exact False.elim (hi (Or.inl hfin))
        · have hba : b < a := by
            by_contra! hab
            exact hi (Or.inr ⟨⟨b, hab⟩, hb⟩)
          exact ⟨⟨b, hba⟩, hb.symm⟩
      obtain ⟨b, hb⟩ := hex
      let k : K := (i, b)
      let z : J k → A := fun j ↦ x j.val
      have hp : x i = p k := Subtype.ext hb
      have hqx : q k z = x := by
        have he : (Homeomorph.funSplitAt A i) x = (p k, z) := Prod.ext hp rfl
        exact (congrArg (Homeomorph.funSplitAt A i).symm he).symm.trans
          ((Homeomorph.funSplitAt A i).symm_apply_apply x)
      have hslice : Φ x ≤ᶠ[atTop] g k := by
        have hh := hg k (Φ (q k z)) (mem_range_self z)
        rwa [hqx] at hh
      exact (hslice.trans (hbad (g k) (mem_range_self k))).mono
        fun m hm ↦ hm.trans (le_max_right _ _)

/-- The finite-power image theorem without a chosen cardinality presentation of the index set. -/
theorem finite_power_images_bounded {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    IsEventuallyBounded (range Ψ) := by
  let : Fintype ι := Fintype.ofFinite ι
  exact finite_power_images_bounded_aux f hf hinc hunbounded (Fintype.card ι) ι rfl Ψ hΨ

end TopologyByExample.ScaleSets

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SeparatedSequenceClosure
section _Consolidated_017

/-!
# Closures of countable clopen-separated families

Countable clopen separation extends every subset of the discrete family to a
clopen of the ambient space. Its closure is therefore the full ultrafilter
compactification of the indexing set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X]

/-- Every subset of a countable clopen-separated family is cut out by an ambient clopen. -/
theorem exists_clopen_trace [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (S : Set ι) :
    ∃ C : Clopens X, f ⁻¹' (C : Set X) = S := by
  classical
  let L (i : ι) : Clopens X := if i ∈ S then U i else ⊥
  let R (i : ι) : Clopens X := if i ∈ S then ⊥ else U i
  have hd : Disjoint (⋃ i, (L i : Set X)) (⋃ j, (R j : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro i
    apply disjoint_iUnion_right.mpr
    intro j
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · simp [R, hj]
      · have hij : i ≠ j := fun he ↦ hj (he ▸ hi)
        simpa only [L, R, ite_eq_left hi, ite_eq_right hj] using hU hij
    · simp [L, hi]
  obtain ⟨C, hLC, hRC⟩ := hS.indexed L R hd
  refine ⟨C, ?_⟩
  ext i
  constructor
  · intro hiC
    by_contra hi
    have hiR : f i ∈ R i := by simpa only [R, ite_eq_right hi] using hf i
    exact hRC (mem_iUnion.mpr ⟨i, hiR⟩) hiC
  · intro hi
    have hiL : f i ∈ L i := by simpa only [L, ite_eq_left hi] using hf i
    exact hLC (mem_iUnion.mpr ⟨i, hiL⟩)

variable [CompactSpace X] [T2Space X]

/-- The extended value belongs to a clopen exactly when its inverse image
belongs to the ultrafilter. -/
theorem extend_mem_clopen_iff (f : ι → X) (u : Ultrafilter ι) (C : Clopens X) :
    Ultrafilter.extend f u ∈ C ↔ f ⁻¹' (C : Set X) ∈ u := by
  have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
    ultrafilter_extend_eq_iff.mp rfl
  exact ⟨fun h ↦ ht (C.isOpen.mem_nhds h), fun h ↦ C.isClosed.mem_of_tendsto ht h⟩

/-- The extension of a countable clopen-separated family is a closed embedding. -/
theorem isClosedEmbedding_extend [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    IsClosedEmbedding (Ultrafilter.extend f) := by
  apply (continuous_ultrafilter_extend f).isClosedEmbedding
  intro u v huv
  apply Ultrafilter.ext
  intro S
  obtain ⟨C, hC⟩ := exists_clopen_trace hS f U hf hU S
  rw [← hC, ← extend_mem_clopen_iff, ← extend_mem_clopen_iff, huv]

/-- The extension has exactly the closure of the original family's image as its range. -/
theorem range_extend_eq_closure (f : ι → X) : range (Ultrafilter.extend f) = closure (range f) := by
  apply Subset.antisymm
  · rintro _ ⟨u, rfl⟩
    have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
      ultrafilter_extend_eq_iff.mp rfl
    exact mem_closure_of_tendsto ht (Filter.Eventually.of_forall mem_range_self)
  · apply closure_minimal
    · rintro _ ⟨i, rfl⟩
      exact ⟨pure i, ultrafilter_extend_pure f i⟩
    · exact (isCompact_range (continuous_ultrafilter_extend f)).isClosed

/-- A countable clopen-separated family's closure is homeomorphic to its ultrafilter space. -/
def closureHomeomorph [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Ultrafilter ι ≃ₜ closure (range f) := by
  let g : Ultrafilter ι → closure (range f) := fun u ↦
    ⟨Ultrafilter.extend f u, (range_extend_eq_closure f) ▸ mem_range_self u⟩
  have hg : Continuous g := (continuous_ultrafilter_extend f).subtype_mk _
  have hi : Function.Injective g := fun u v h ↦
    (isClosedEmbedding_extend hS f U hf hU).injective (congrArg Subtype.val h)
  have hs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property
    obtain ⟨u, hu⟩ := hy
    exact ⟨u, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hi, hs⟩) hg

/-- The closure identification agrees with the original family on principal ultrafilters. -/
@[simp] theorem closureHomeomorph_pure [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (i : ι) :
    (closureHomeomorph hS f U hf hU (pure i)).val = f i := ultrafilter_extend_pure f i

end TopologyByExample.ClopenPatterns

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SeparatedSequenceRemainder
section _Consolidated_018

/-!
# Remainders of countable clopen-separated families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The remainder of a clopen-separated sequence is a copy of the canonical remainder. -/
def sequenceRemainderHomeomorph (hS : CountableSeparation X)
    (f : ℕ → X) (U : ℕ → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f) := by
  have hi := (isClosedEmbedding_extend hS f U hf hU).injective
  have hfree (u : StoneCechRemainder) : Ultrafilter.extend f u.val ∉ range f := by
    rintro ⟨n, hn⟩
    have he : Ultrafilter.extend f (pure n) = Ultrafilter.extend f u.val := by
      rw [ultrafilter_extend_pure]
      exact hn
    exact u.property ⟨n, hi he⟩
  let g : StoneCechRemainder → ↥(closure (range f) \ range f) := fun u ↦
    ⟨Ultrafilter.extend f u.val,
      ⟨(range_extend_eq_closure f) ▸ mem_range_self u.val, hfree u⟩⟩
  have hg : Continuous g :=
    ((continuous_ultrafilter_extend f).comp continuous_subtypeVal).subtype_mk _
  have hgi : Function.Injective g := fun u v h ↦ Subtype.ext (hi (congrArg Subtype.val h))
  have hgs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property.1
    obtain ⟨u, hu⟩ := hy
    have hup : u ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, rfl⟩
      exact y.property.2 ⟨n, (ultrafilter_extend_pure f n).symm.trans hu⟩
    exact ⟨⟨u, hup⟩, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hgi, hgs⟩) hg

/-- Any countably infinite clopen-separated family has a remainder homeomorphic to N*. -/
theorem exists_homeomorph_countable_remainder {ι : Type*} [Countable ι] [Infinite ι]
    (hS : CountableSeparation X) (f : ι → X) (U : ι → Clopens X)
    (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Nonempty (StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f)) := by
  let e : ℕ ≃ ι := Classical.choice inferInstance
  have hU' : Pairwise fun i j ↦ Disjoint (U (e i) : Set X) (U (e j) : Set X) :=
    fun _ _ h ↦ hU (e.injective.ne h)
  have he : range (f ∘ e) = range f := e.surjective.range_comp f
  have hs : closure (range (f ∘ e)) \ range (f ∘ e) = closure (range f) \ range f := by rw [he]
  exact ⟨(sequenceRemainderHomeomorph hS (f ∘ e) (U ∘ e) (fun i ↦ hf (e i)) hU').trans
    (Homeomorph.setCongr hs)⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.SeparatedFamilyRemainder
section _Consolidated_019

/-!
# Remainders of arbitrary clopen-separated families

The original family is open in its closure. Remainders of subfamilies lie
in the full remainder, and a neighborhood missing a tail sees only the
initial subfamily remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X] [T1Space X]
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))

include hf hU

omit [T1Space X] in
/-- Clopen separation makes the indexed family injective. -/
theorem separated_family_injective : Function.Injective f := by
  intro i j he
  by_contra hij
  exact disjoint_left.mp (hU hij) (hf i) (he.symm ▸ hf j)

/-- A clopen piece meets the closure of the family in just its own selected point. -/
theorem eq_of_mem_closure_range_of_mem_piece (i : ι) {x : X}
    (hx : x ∈ closure (range f)) (hxU : x ∈ U i) : x = f i := by
  have hs : range f ⊆ {f i} ∪ (U i : Set X)ᶜ := by
    rintro _ ⟨j, rfl⟩
    by_cases hji : j = i
    · exact Or.inl (hji ▸ rfl)
    · exact Or.inr fun h ↦ disjoint_left.mp (hU hji) (hf j) h
  have hc := closure_minimal hs (isClosed_singleton.union (U i).isClopen.compl.isClosed)
  rcases hc hx with h | h
  · exact h
  · exact (h hxU).elim

/-- The remainder of a clopen-separated family is the closed part outside all its pieces. -/
theorem separated_remainder_eq :
    closure (range f) \ range f = closure (range f) ∩ (⋃ i, (U i : Set X))ᶜ := by
  ext x
  constructor
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    intro hm
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    exact hxn ⟨i, (eq_of_mem_closure_range_of_mem_piece f U hf hU i hx hi).symm⟩
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    rintro ⟨i, rfl⟩
    exact hxn (mem_iUnion.mpr ⟨i, hf i⟩)

/-- The remainder of a clopen-separated family is closed in the ambient space. -/
theorem isClosed_separated_remainder : IsClosed (closure (range f) \ range f) := by
  rw [separated_remainder_eq f U hf hU]
  exact isClosed_closure.inter (isOpen_iUnion fun i ↦ (U i).isOpen).isClosed_compl

omit [T1Space X] in
/-- A family point in the closure of a subfamily must already belong to that subfamily. -/
theorem mem_index_of_mem_closure_image {J : Set ι} {i : ι}
    (hi : f i ∈ closure (f '' J)) : i ∈ J := by
  by_contra hn
  have hs : f '' J ⊆ (U i : Set X)ᶜ := by
    rintro _ ⟨j, hj, rfl⟩ hju
    have hji : j ≠ i := fun he ↦ hn (he ▸ hj)
    exact disjoint_left.mp (hU hji) (hf j) hju
  exact closure_minimal hs (U i).isClopen.compl.isClosed hi (hf i)

omit [T1Space X] in
/-- The remainder of any subfamily lies in the remainder of the full family. -/
theorem subfamily_remainder_subset (J : Set ι) :
    closure (f '' J) \ f '' J ⊆ closure (range f) \ range f := by
  rintro x ⟨hx, hxn⟩
  refine ⟨closure_mono (image_subset_range f J) hx, ?_⟩
  rintro ⟨i, rfl⟩
  exact hxn (mem_image_of_mem f (mem_index_of_mem_closure_image f U hf hU hx))

omit [T1Space X] in
/-- Outside a closed set containing the tail, the full and initial remainders agree. -/
theorem local_remainder_eq {J : Set ι} {C : Set X} (hC : IsClosed C)
    (htail : ∀ i ∉ J, f i ∈ C) :
    (closure (range f) \ range f) ∩ Cᶜ = (closure (f '' J) \ f '' J) ∩ Cᶜ := by
  ext x
  constructor
  · rintro ⟨⟨hx, hxn⟩, hxC⟩
    have hs : range f ⊆ closure (f '' J) ∪ C := by
      rintro _ ⟨i, rfl⟩
      by_cases hi : i ∈ J
      · exact Or.inl (subset_closure (mem_image_of_mem f hi))
      · exact Or.inr (htail i hi)
    have hc := closure_minimal hs (isClosed_closure.union hC)
    refine ⟨⟨(hc hx).resolve_right hxC, fun hm ↦ hxn (image_subset_range f J hm)⟩, hxC⟩
  · rintro ⟨hx, hxC⟩
    exact ⟨subfamily_remainder_subset f U hf hU J hx, hxC⟩

omit hf hU [TopologicalSpace X] [T1Space X] in
/-- The selected points of a subfamily are indexed by the corresponding subtype. -/
theorem range_subfamily (J : Set ι) : range (fun j : J ↦ f j.val) = f '' J := by
  ext x
  constructor
  · rintro ⟨j, rfl⟩
    exact mem_image_of_mem f j.property
  · rintro ⟨j, hj, rfl⟩
    exact ⟨⟨j, hj⟩, rfl⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.StrongZeroPairs
section _Consolidated_020

/-!
# Strong zero-dimensionality and separation

Door spaces have few real-valued functions on their nonisolated points.
In functionally Hausdorff spaces zero sets distinguish points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real-valued function on a door space is constant on the nonisolated points. -/
theorem DoorSpace.stronglyZeroDimensional [DoorSpace X] : StronglyZeroDimensionalSpace X := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  apply Set.Subsingleton.countable
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  by_contra hn
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hn
  exact DoorSpace.not_separated hx hy (hu.preimage hf) (hv.preimage hf) hxu hyv (hd.preimage f)

/-- In a functionally Hausdorff space, clopen separators of zero sets separate points. -/
theorem StronglyZeroDimensionalSpace.totallySeparated [FunctionallyHausdorffSpace X]
    [StronglyZeroDimensionalSpace X] : TotallySeparatedSpace X := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨f, hn⟩ := functionallyHausdorffSpace_iff_real.mp
    (inferInstance : FunctionallyHausdorffSpace X) x y hxy
  let F (t : ℝ) := (fun z ↦ f z - t) ⁻¹' {0}
  have hz (t : ℝ) : ZeroSets.IsZeroSet (F t) := ⟨_, f.continuous.sub continuous_const, rfl⟩
  have hd : Disjoint (F (f x)) (F (f y)) :=
    disjoint_left.mpr fun _ h h' ↦ hn ((sub_eq_zero.mp h).symm.trans (sub_eq_zero.mp h'))
  obtain ⟨U, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _ (hz _) (hz _) hd
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, ha (sub_self _), hb (sub_self _),
    fun z _ ↦ Classical.em (z ∈ U), disjoint_compl_right⟩

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.SupportEnumeration
section _Consolidated_021

/-!
# Continuous increasing enumeration of infinite supports

An infinite binary support has a unique increasing enumeration. Each value
of this enumeration is determined by a finite binary prefix, so enumeration
is continuous into Baire space. Range coding and enumeration are inverse on
strictly increasing functions. These interfaces are used for the Menger
example whose complement enumerations remain unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The binary sequences with infinite support. -/
def infiniteSupport : Set (ℕ → Bool) := finiteSupportᶜ

/-- Increasing enumeration of the true coordinates of an infinite-support sequence. -/
def supportEnum (x : infiniteSupport) : ℕ → ℕ := Nat.nth (fun k ↦ x.val k = true)

/-- The enumeration is strictly increasing. -/
theorem strictMono_supportEnum (x : infiniteSupport) : StrictMono (supportEnum x) :=
  Nat.nth_strictMono x.property

/-- Its range is the original support. -/
theorem range_supportEnum (x : infiniteSupport) : range (supportEnum x) = support x.val :=
  Nat.range_nth_of_infinite x.property

/-- Each enumerated coordinate belongs to the support. -/
theorem supportEnum_mem (x : infiniteSupport) (n : ℕ) : x.val (supportEnum x n) = true :=
  Nat.nth_mem_of_infinite x.property n

/-- The initial count before the n-th enumerated coordinate is exactly n. -/
theorem count_supportEnum (x : infiniteSupport) (n : ℕ) :
    Nat.count (fun k ↦ x.val k = true) (supportEnum x n) = n :=
  Nat.count_nth_of_infinite x.property n

/-- Coding an enumeration recovers its binary sequence. -/
theorem rangeCode_supportEnum (x : infiniteSupport) : rangeCode (supportEnum x) = x.val := by
  funext n
  have he : (rangeCode (supportEnum x) n = true) ↔ (x.val n = true) := by
    change n ∈ support (rangeCode (supportEnum x)) ↔ n ∈ support x.val
    rw [support_rangeCode, range_supportEnum]
  cases h₁ : rangeCode (supportEnum x) n <;> cases h₂ : x.val n <;> simp_all

/-- Enumerating the range code of an increasing function recovers the function. -/
theorem supportEnum_rangeCode {f : ℕ → ℕ} (hf : StrictMono f) :
    supportEnum ⟨rangeCode f, rangeCode_notMem_finiteSupport hf⟩ = f := by
  apply eq_of_strictMono_of_range_eq (strictMono_supportEnum _) hf
  rw [range_supportEnum, support_rangeCode]

/-- A prefix through the n-th true coordinate determines that enumeration value. -/
theorem supportEnum_eq_of_prefix {x y : infiniteSupport} (n : ℕ)
    (h : y.val ∈ PiNat.cylinder x.val (supportEnum x n + 1)) :
    supportEnum y n = supportEnum x n := by
  classical
  have htrue : y.val (supportEnum x n) = true :=
    (h _ (Nat.lt_succ_self _)).trans (supportEnum_mem x n)
  have he : (Finset.range (supportEnum x n)).filter (fun k ↦ y.val k = true) =
      (Finset.range (supportEnum x n)).filter (fun k ↦ x.val k = true) := by
    apply Finset.filter_congr
    intro k hk
    rw [h k ((Finset.mem_range.mp hk).trans (Nat.lt_succ_self _))]
  have hcount : Nat.count (fun k ↦ y.val k = true) (supportEnum x n) = n := by
    rw [Nat.count_eq_card_filter_range, he, ← Nat.count_eq_card_filter_range]
    exact count_supportEnum x n
  have hn := Nat.nth_count (p := fun k ↦ y.val k = true) htrue
  rw [hcount] at hn
  exact hn

/-- Increasing support enumeration is continuous into Baire space. -/
theorem continuous_supportEnum : Continuous supportEnum := by
  apply continuous_pi
  intro n
  apply continuous_discrete_rng.mpr
  intro k
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hV : Subtype.val ⁻¹' PiNat.cylinder x.val (supportEnum x n + 1) ∈ 𝓝 x :=
    IsOpen.mem_nhds
      ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x.val _).preimage continuous_subtypeVal)
      (fun _ _ ↦ rfl)
  filter_upwards [hV] with y hy
  exact (supportEnum_eq_of_prefix n hy).trans hx

end TopologyByExample.ScaleSets

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.ComplementEscape
section _Consolidated_022

/-!
# Complementary infinite supports escaping a prescribed bound

Alternating intervals with sufficiently rapidly increasing endpoints form
an infinite set with infinite complement. At the beginning of every omitted
interval, its increasing enumeration jumps beyond the prescribed bound.
The complementary intervals give the same conclusion for its complement.
This is the explicit splitting step for the Menger/non-Hurewicz example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- Coordinatewise complementation of a binary sequence. -/
def bitComplement (x : ℕ → Bool) (n : ℕ) : Bool := !(x n)

/-- Complementing a binary sequence complements its support. -/
theorem support_bitComplement (x : ℕ → Bool) : support (bitComplement x) = (support x)ᶜ := by
  ext n
  cases hx : x n <;> simp [support, bitComplement, hx]

/-- Coordinatewise complementation is continuous. -/
theorem continuous_bitComplement : Continuous bitComplement := by
  apply continuous_pi
  intro n
  exact continuous_of_discreteTopology.comp (continuous_apply n)

/-- Complementation is an involution. -/
theorem bitComplement_involutive : Function.Involutive bitComplement := by
  intro x
  funext n
  simp [bitComplement]

/-- Empty intervals in the support force jumps of the increasing enumeration. -/
theorem le_supportEnum_of_gap (x : infiniteSupport) {L R : ℕ}
    (hgap : ∀ k ∈ Ico L R, x.val k = false) : R ≤ supportEnum x L := by
  by_contra! h
  have hx := hgap _ ⟨(strictMono_supportEnum x).id_le L, h⟩
  rw [supportEnum_mem x L] at hx
  cases hx

namespace ComplementEscape

/-- Endpoints grow beyond both the previous endpoint and its prescribed bound. -/
def endpoint (s : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => max (endpoint s n + 1) (s (endpoint s n) + 1)

/-- The endpoints form a strictly increasing sequence. -/
theorem strictMono_endpoint (s : ℕ → ℕ) : StrictMono (endpoint s) :=
  strictMono_nat_of_lt_succ fun n ↦
    (Nat.lt_succ_self (endpoint s n)).trans_le (le_max_left _ _)

/-- Each next endpoint exceeds the prescribed bound at the current endpoint. -/
theorem bound_lt_endpoint (s : ℕ → ℕ) (n : ℕ) : s (endpoint s n) < endpoint s (n + 1) :=
  (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The union of the even numbered intervals. -/
def evenIntervals (s : ℕ → ℕ) : Set ℕ :=
  ⋃ n, Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))

/-- Its binary characteristic sequence. -/
def code (s : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ evenIntervals s)

/-- The characteristic sequence has exactly the chosen support. -/
theorem support_code (s : ℕ → ℕ) : support (code s) = evenIntervals s := by
  ext k
  simp [support, code]

/-- Every even interval lies in the selected support. -/
theorem mem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))) :
    k ∈ evenIntervals s := mem_iUnion.mpr ⟨n, hk⟩

/-- Every odd interval is disjoint from the selected support. -/
theorem notMem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n + 1)) (endpoint s (2 * n + 2))) :
    k ∉ evenIntervals s := by
  intro h
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  change endpoint s (2 * j) ≤ k ∧ k < endpoint s (2 * j + 1) at hj
  by_cases hjn : j ≤ n
  · have he := (strictMono_endpoint s).monotone (show 2 * j + 1 ≤ 2 * n + 1 by omega)
    exact (not_lt_of_ge (he.trans hk.1)) hj.2
  · have he := (strictMono_endpoint s).monotone (show 2 * n + 2 ≤ 2 * j by omega)
    exact (not_lt_of_ge (he.trans hj.1)) hk.2

/-- Infinitely many even interval starts belong to the selected support. -/
theorem infinite_evenIntervals (s : ℕ → ℕ) : (evenIntervals s).Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact mem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- Infinitely many odd interval starts belong to the complementary support. -/
theorem infinite_compl_evenIntervals (s : ℕ → ℕ) : (evenIntervals s)ᶜ.Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n + 1))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact notMem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- The selected binary sequence has infinite support. -/
theorem code_infiniteSupport (s : ℕ → ℕ) : code s ∈ infiniteSupport := by
  change (support (code s)).Infinite
  rw [support_code]
  exact infinite_evenIntervals s

/-- Its complement has infinite support too. -/
theorem complement_code_infiniteSupport (s : ℕ → ℕ) : bitComplement (code s) ∈ infiniteSupport := by
  change (support (bitComplement (code s))).Infinite
  rw [support_bitComplement, support_code]
  exact infinite_compl_evenIntervals s

/-- The increasing enumeration escapes s at the beginnings of the odd intervals. -/
theorem code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨code s, code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N + 1)
  have hNL : N ≤ L := (show N ≤ 2 * N + 1 by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 2)), code s k = false := by
    intro k hk
    simp only [code, decide_eq_false_iff_not]
    exact notMem_evenIntervals s N hk
  have hbound := le_supportEnum_of_gap ⟨code s, code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 2) := bound_lt_endpoint s (2 * N + 1)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

/-- The complementary enumeration escapes s at the beginnings of the even intervals. -/
theorem complement_code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N)
  have hNL : N ≤ L := (show N ≤ 2 * N by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 1)), bitComplement (code s) k = false := by
    intro k hk
    have hk' := mem_evenIntervals s N hk
    simp [bitComplement, code, hk']
  have hbound := le_supportEnum_of_gap
    ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 1) := bound_lt_endpoint s (2 * N)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

end ComplementEscape

/-- Every bound is escaped by the increasing enumerations of a set and its infinite complement. -/
theorem exists_complement_escape (s : ℕ → ℕ) :
    ∃ x : ℕ → Bool, ∃ hx : x ∈ infiniteSupport, ∃ hcx : bitComplement x ∈ infiniteSupport,
      (¬supportEnum ⟨x, hx⟩ ≤ᶠ[atTop] s) ∧
        ¬supportEnum ⟨bitComplement x, hcx⟩ ≤ᶠ[atTop] s :=
  ⟨ComplementEscape.code s, ComplementEscape.code_infiniteSupport s,
    ComplementEscape.complement_code_infiniteSupport s, ComplementEscape.code_not_eventually_le s,
    ComplementEscape.complement_code_not_eventually_le s⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.ThinFibreSurjection
section _Consolidated_023

/-!
# Surjections from the remainder with a nowhere dense fibre

Under CH a compact zero-dimensional space of weight at most continuum is an
image of the remainder. At a nonisolated P-point the surjection can be chosen
with nowhere dense fibre, by the additional requirements in the clopen recursion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhausting just the target clopens recovers a continuous surjection. -/
theorem SamePatterns.exists_surjection_signature [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [T1Space X]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      ∀ y, signature A (f y) = signature B y := by
  classical
  choose f hf using h.symm.exists_signature
  refine ⟨f, continuous_of_signature hA hf, ?_, hf⟩
  intro x
  obtain ⟨y, hy⟩ := h.exists_signature x
  exact ⟨y, signature_injective hA ((hf y).trans hy)⟩

/-- Exhaustive source coordinates and avoidance requirements give the desired surjection. -/
theorem exists_surjection_thin_fibre_of_enumerations
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  classical
  let R := ⋃ a, (AvoidingFibre.stages hS hG hp hni A B a).pairs
  have hR : Corresponds R := AvoidingFibre.corresponds_union hS hG hp hni A B
  have he : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (AvoidingFibre.stages_spec hS hG hp hni A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  obtain ⟨f, hf, hsur, hsig⟩ := hR.samePatterns.exists_surjection_signature he
  refine ⟨f, hf, hsur, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro y hy
  obtain ⟨O, hO, hyO, hOs⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hy
  obtain ⟨a, ha⟩ := hB ⟨O, hO⟩
  have hBnon : (B a : Set Y).Nonempty := by simpa only [ha] using ⟨y, hyO⟩
  obtain ⟨U, V, hUV, hpU, z, hzV, hzB⟩ :=
    (AvoidingFibre.stages_spec hS hG hp hni A B a).2.2 hBnon
  have hpz : f z = p := interior_subset (hOs (by simpa only [ha, Clopens.coe_mk] using hzB))
  have ht := congrFun (hsig z) ⟨(U, V), mem_iUnion.mpr ⟨a, hUV⟩⟩
  have ht' : f z ∈ U ↔ z ∈ V := by
    simpa only [signature, decide_eq_decide] using ht
  have hfz : f z ∈ U := ht'.mpr hzV
  exact hpU (hpz ▸ hfz)

end ClopenPatterns

namespace StoneCechRemainder
open ClopenPatterns

/-- CH provides a remainder surjection whose fibre over a nonisolated P-point is nowhere dense. -/
theorem exists_surjection_thin_fibre_of_ch {X : Type} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) :
    ∃ f : StoneCechRemainder → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH weightAtMost_continuum
  exact exists_surjection_thin_fibre_of_enumerations countableSeparation
    infiniteGdeltaInterior hp hni A B hA hB

end StoneCechRemainder
end TopologyByExample

end

end _Consolidated_023
