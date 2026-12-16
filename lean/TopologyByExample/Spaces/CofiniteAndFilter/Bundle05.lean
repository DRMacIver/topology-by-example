/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle08
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Compactness.Bundle01
import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle05`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CocountableFibreSpace
section _Consolidated_001

/-!
# A scattered space with no countably metacompact refinement property

Attach one point for every natural-valued function on an uncountable discrete set,
along the cocountable filter restricted to an uncountable fibre of that function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.CocountableFibre

variable (B : Type*) [Uncountable B]

/-- Some fibre of every natural-valued function on an uncountable set is uncountable. -/
theorem exists_uncountable_fibre (f : B → ℕ) : ∃ n, ¬ ({b | f b = n} : Set B).Countable := by
  by_contra h
  push Not at h
  have hc := Set.countable_iUnion h
  have he : (⋃ n, {b | f b = n}) = (univ : Set B) := by ext b; simp
  rw [he] at hc
  exact Set.not_countable_univ hc

/-- A selected value with an uncountable fibre. -/
noncomputable def label (f : B → ℕ) : ℕ := (exists_uncountable_fibre B f).choose

/-- The attaching filter at a function is concentrated on its selected fibre. -/
noncomputable def attaching (f : B → ℕ) : Filter B :=
  cocountable ⊓ 𝓟 {b | f b = label B f}

/-- The selected fibre cannot be discarded by the cocountable filter. -/
theorem fibre_uncountable (f : B → ℕ) : ¬ ({b | f b = label B f} : Set B).Countable :=
  (exists_uncountable_fibre B f).choose_spec

/-- Each attaching filter is nontrivial. -/
instance attaching_neBot (f : B → ℕ) : (attaching B f).NeBot := by
  constructor
  intro h
  rw [attaching, Filter.inf_principal_eq_bot, Filter.mem_cocountable] at h
  exact fibre_uncountable B f (by simpa using h)

/-- A set whose lower trace belongs to an attaching filter accumulates at that upper point. -/
theorem upper_mem_closure (i : B → ℕ)
    {s : Set (FilterAttachment.Space (attaching B))}
    (hs : FilterAttachment.Space.lower ⁻¹' s ∈ attaching B i) :
    FilterAttachment.Space.upper i ∈ closure s := by
  apply mem_closure_iff.mpr
  intro V hV hi
  obtain ⟨b, hbV, hbs⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hV i hi) hs)
  exact ⟨FilterAttachment.Space.lower b, hbV, hbs⟩

/-- A constant function has its constant value as selected label. -/
theorem label_const (n : ℕ) : label B (fun _ ↦ n) = n := by
  by_contra h
  apply fibre_uncountable B (fun _ ↦ n)
  have he : {b : B | n = label B (fun _ ↦ n)} = ∅ := by
    ext b
    simp [Ne.symm h]
  rw [he]
  exact countable_empty

/-- The constant functions attach along the same cocountable filter. -/
theorem attaching_const (n : ℕ) : attaching B (fun _ ↦ n) = cocountable := by
  simp [attaching, label_const]

/-- Distinct constant-function points cannot have disjoint neighbourhoods. -/
theorem not_t2Space : ¬ T2Space (FilterAttachment.Space (attaching B)) := by
  intro h
  let := h
  have hne : (FilterAttachment.Space.upper (fun _ : B ↦ 0) :
      FilterAttachment.Space (attaching B)) ≠ FilterAttachment.Space.upper (fun _ ↦ 1) := by
    intro he
    have hf := FilterAttachment.Space.upper.inj he
    have := congrFun hf (Classical.choice (inferInstance : Nonempty B))
    omega
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation hne
  have hu' := hU _ hu
  have hv' := hV _ hv
  rw [attaching_const] at hu' hv'
  have hc := Filter.mem_cocountable.mp (Filter.inter_mem hu' hv')
  have he : (FilterAttachment.Space.lower ⁻¹' U ∩
      FilterAttachment.Space.lower ⁻¹' V : Set B) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro b hb
    exact Set.disjoint_left.mp hd hb.1 hb.2
  rw [he, compl_empty] at hc
  exact Set.not_countable_univ hc

/-- Every countable set is closed in the fibre attachment. -/
theorem isClosed_of_countable {s : Set (FilterAttachment.Space (attaching B))}
    (hs : s.Countable) : IsClosed s := by
  rw [← isOpen_compl_iff]
  intro i _
  apply Filter.mem_of_superset (Filter.mem_inf_of_left (Filter.mem_cocountable.mpr
    (show (((FilterAttachment.Space.lower ⁻¹' s)ᶜ)ᶜ).Countable from by
      rw [compl_compl]
      exact hs.preimage (fun _ _ h ↦ FilterAttachment.Space.lower.inj h))))
  intro b hb
  exact hb

/-- In particular, the fibre attachment is T₁. -/
instance t1Space : T1Space (FilterAttachment.Space (attaching B)) where
  t1 x := isClosed_of_countable B (countable_singleton x)

/-- Every compact subset is finite. -/
instance anticompactSpace : AnticompactSpace (FilterAttachment.Space (attaching B)) := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hinf
  obtain ⟨t, hts, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have hopen (x : t) : IsOpen ((t \ {(x : FilterAttachment.Space (attaching B))})ᶜ) :=
    (isClosed_of_countable B (htc.mono sdiff_subset)).isOpen_compl
  have hcover : s ⊆ ⋃ x : t, (t \ {(x : FilterAttachment.Space (attaching B))})ᶜ := by
    intro y _
    by_cases hy : y ∈ t
    · exact mem_iUnion.2 ⟨⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    · obtain ⟨x, hx⟩ := hti.nonempty
      exact mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ hy h.1⟩
  obtain ⟨F, hF⟩ := hs.elim_finite_subcover _ hopen hcover
  obtain ⟨y, hyt, hyF⟩ := (hti.sdiff (F.finite_toSet.image Subtype.val)).nonempty
  obtain ⟨x, hxF, hyx⟩ := mem_iUnion₂.1 (hF (hts hyt))
  refine hyF ⟨x, hxF, ?_⟩
  by_contra hne
  exact hyx ⟨hyt, Ne.symm hne⟩

/-- The two constant-function points cannot be separated by regular open neighbourhoods. -/
theorem not_semiregularSpace : ¬ SemiregularSpace (FilterAttachment.Space (attaching B)) := by
  apply not_semiregularSpace_of_closure_mem_nhds_of_ne
    (x := FilterAttachment.Space.upper (fun _ : B ↦ 0))
    (y := FilterAttachment.Space.upper (fun _ : B ↦ 1))
  · intro U hU
    obtain ⟨V, hVU, hVo, hv⟩ := mem_nhds_iff.mp hU
    have ht := hVo _ hv
    rw [attaching_const] at ht
    have ht1 : FilterAttachment.Space.lower ⁻¹' V ∈ attaching B (fun _ ↦ 1) := by
      rwa [attaching_const]
    apply mem_of_superset ((FilterAttachment.isOpen_basic _ _ ht1).mem_nhds (Or.inr rfl))
    rintro z (⟨b, hb, rfl⟩ | hz)
    · exact subset_closure (hVU hb)
    · have he : z = FilterAttachment.Space.upper (fun _ : B ↦ 1) := hz
      rw [he]
      exact closure_mono hVU (upper_mem_closure B _ ht1)
  · intro h
    have hf := FilterAttachment.Space.upper.inj h
    have := congrFun hf (Classical.choice (inferInstance : Nonempty B))
    omega

/-- Splitting the lower layer into two uncountable sets obstructs extremal disconnectedness. -/
theorem not_extremallyDisconnected_of_split (s : Set B)
    (hs : ¬ s.Countable) (hsc : ¬ sᶜ.Countable) :
    ¬ ExtremallyDisconnected (FilterAttachment.Space (attaching B)) := by
  intro h
  let A : Set (FilterAttachment.Space (attaching B)) := FilterAttachment.Space.lower '' s
  have hAo : IsOpen A := by
    intro i hi
    simp [A] at hi
  have hx : FilterAttachment.Space.upper (fun _ : B ↦ 0) ∈ closure A := by
    apply mem_closure_iff.mpr
    intro V hV hv
    have ht := hV _ hv
    rw [attaching_const, Filter.mem_cocountable] at ht
    by_contra hempty
    apply hs
    apply ht.mono
    intro b hb hbV
    exact hempty ⟨FilterAttachment.Space.lower b, hbV, ⟨b, hb, rfl⟩⟩
  have he : FilterAttachment.Space.lower ⁻¹' closure A = s := by
    ext b
    constructor
    · intro hb
      obtain ⟨x, hx, ha⟩ := mem_closure_iff.mp hb _
        (FilterAttachment.isOpen_singleton_lower _ b) rfl
      have hx' : x = FilterAttachment.Space.lower b := hx
      rw [hx'] at ha
      simpa [A] using ha
    · intro hb
      exact subset_closure ⟨b, hb, rfl⟩
  have ht := h.open_closure A hAo _ hx
  rw [attaching_const, he, Filter.mem_cocountable] at ht
  exact hsc ht

/-- The uncountably many isolated lower points violate the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set (FilterAttachment.Space (attaching B))),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  apply not_countableChainCondition_of_pairwise_disjoint
    (U := fun b : B ↦ {FilterAttachment.Space.lower b})
  · exact FilterAttachment.isOpen_singleton_lower _
  · intro b
    exact singleton_nonempty _
  · intro b c hbc
    simpa using hbc

/-- A compact neighbourhood would be finite and force every point to be isolated. -/
theorem not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace (FilterAttachment.Space (attaching B)) := by
  intro h
  let := h
  have hd : DiscreteTopology (FilterAttachment.Space (attaching B)) :=
    discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      obtain ⟨s, hs, hx⟩ := exists_compact_mem_nhds x
      exact isOpen_singleton_of_finite_mem_nhds x hx
        (AnticompactSpace.finite_of_isCompact s hs)
  exact not_t2Space B inferInstance

/-- The upper layer has uncountably many points. -/
theorem uncountable_functions : Uncountable (B → ℕ) := by
  classical
  let e : B → (B → ℕ) := fun b c ↦ if c = b then 1 else 0
  have he : Function.Injective e := by
    intro b c h
    have hh := congrFun h b
    by_contra hbc
    simp [e, hbc] at hh
  exact he.uncountable

/-- The open cover with one upper point per member has no countable subcover. -/
theorem not_lindelofSpace : ¬ LindelofSpace (FilterAttachment.Space (attaching B)) := by
  intro h
  let := h
  let := uncountable_functions B
  let U : (B → ℕ) → Set (FilterAttachment.Space (attaching B)) :=
    fun i ↦ FilterAttachment.basic (attaching B) i univ
  have ho (i : B → ℕ) : IsOpen (U i) := FilterAttachment.isOpen_basic _ _ Filter.univ_mem
  have hc : univ ⊆ ⋃ i, U i := by
    intro x _
    cases x with
    | lower b => exact mem_iUnion.mpr ⟨fun _ ↦ 0, Or.inl ⟨b, mem_univ _, rfl⟩⟩
    | upper i => exact mem_iUnion.mpr ⟨i, Or.inr rfl⟩
  obtain ⟨s, hs, hcover⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  have hall : s = univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hcover (mem_univ (FilterAttachment.Space.upper i)))
    have he : i = j := by simpa [U, FilterAttachment.basic] using hij
    exact he.symm ▸ hj
  rw [hall] at hs
  exact Set.not_countable_univ hs

/-- Extend a lower-layer function by zero on the upper layer. -/
def extendLower (f : B → ℝ) : FilterAttachment.Space (attaching B) → ℝ
  | .lower b => f b
  | .upper _ => 0

/-- A function supported on countably many isolated points extends continuously by zero. -/
theorem continuous_extendLower {f : B → ℝ} (hf : {b | f b ≠ 0}.Countable) :
    Continuous (extendLower B f) := by
  apply continuous_def.mpr
  intro V _ i hi
  have hzero : (0 : ℝ) ∈ V := hi
  apply Filter.mem_of_superset (Filter.mem_inf_of_left
    (Filter.mem_cocountable.mpr (show ({b | f b ≠ 0}ᶜ)ᶜ.Countable from by
      simpa using hf)))
  intro b hb
  have he : f b = 0 := by simpa using hb
  change f b ∈ V
  rwa [he]

/-- An unbounded function supported on a countable lower subset rules out pseudocompactness. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace (FilterAttachment.Space (attaching B)) := by
  classical
  intro h
  let := h
  let e : ℕ ↪ B := Infinite.natEmbedding B
  let f : B → ℝ := Function.extend e (fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ 0)
  have hf : {b | f b ≠ 0}.Countable := by
    apply (countable_range e).mono
    intro b hb
    by_contra he
    have hz : f b = 0 := Function.extend_apply' _ _ _ he
    exact hb hz
  let g : C(FilterAttachment.Space (attaching B), ℝ) :=
    ⟨extendLower B f, continuous_extendLower B hf⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range g).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hval : g (FilterAttachment.Space.lower (e n)) = (n : ℝ) :=
    by
      change Function.extend e (fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ 0) (e n) = (n : ℝ)
      exact e.injective.extend_apply _ _ n
  have hle := hM (mem_range_self (FilterAttachment.Space.lower (e n)))
  rw [hval] at hle
  exact (not_lt_of_ge hle) hn

/-- Diagonalizing against the lower-layer bound rules out countable metacompactness. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace (FilterAttachment.Space (attaching B)) := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := FilterAttachment.exists_eventual_domination (attaching B) (label B)
  have hh := hf f
  rw [attaching, Filter.mem_inf_principal, Filter.mem_cocountable] at hh
  apply fibre_uncountable B f
  apply hh.mono
  intro b hb
  simp only [mem_compl_iff, mem_ofPred_eq, not_imp]
  change f b = label B f at hb
  exact ⟨hb, by omega⟩

end TopologyByExample.CocountableFibre

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CocountableFibreProperties
section _Consolidated_002

/-!
# The cocountable-fibre attachment over two copies of the reals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample.CocountableFibre

/-- The concrete fibre attachment with a continuum-sized lower layer. -/
abbrev RealSpace := FilterAttachment.Space (attaching (ℝ ⊕ ℝ))

instance : Nonempty RealSpace := ⟨.lower (.inl 0)⟩

/-- Its isolated lower layer splits into two uncountable sets. -/
theorem real_not_extremallyDisconnected : ¬ ExtremallyDisconnected RealSpace := by
  apply not_extremallyDisconnected_of_split (ℝ ⊕ ℝ) (range Sum.inl)
  · intro h
    have hc := h.preimage (Sum.inl_injective : Function.Injective (Sum.inl : ℝ → ℝ ⊕ ℝ))
    have he : Sum.inl ⁻¹' (range (Sum.inl : ℝ → ℝ ⊕ ℝ)) = Set.univ := by ext x; simp
    rw [he] at hc
    exact Set.not_countable_univ hc
  · intro h
    have hc := h.preimage (Sum.inr_injective : Function.Injective (Sum.inr : ℝ → ℝ ⊕ ℝ))
    have he : Sum.inr ⁻¹' (range (Sum.inl : ℝ → ℝ ⊕ ℝ))ᶜ = Set.univ := by ext x; simp
    rw [he] at hc
    exact Set.not_countable_univ hc

/-- Forgetting the topology identifies the two layers with a disjoint sum. -/
def realEquivSum : RealSpace ≃ ((ℝ ⊕ ℝ) ⊕ ((ℝ ⊕ ℝ) → ℕ)) where
  toFun
    | .lower b => Sum.inl b
    | .upper f => Sum.inr f
  invFun
    | .inl b => .lower b
    | .inr f => .upper f
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

/-- The upper layer, and hence the whole space, has cardinality two to continuum. -/
theorem real_cardinal : #RealSpace = 2 ^ 𝔠 := by
  simp only [mk_congr realEquivSum, mk_sum, mk_arrow, mk_real, lift_id,
    continuum_add_self, mk_nat]
  rw [power_eq_two_power aleph0_le_continuum (show 2 ≤ ℵ₀ from natCast_le_aleph0)
    aleph0_le_continuum]
  exact add_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le

/-- The fibre attachment has cardinality at most two to continuum. -/
theorem real_cardinalityAtMostTwoToContinuum : #RealSpace ≤ 2 ^ 𝔠 := real_cardinal.le

/-- The fibre attachment is strictly larger than continuum. -/
theorem real_not_cardinalityContinuum : ¬ CardinalityContinuum RealSpace := by
  unfold CardinalityContinuum
  rw [real_cardinal]
  exact (cantor 𝔠).ne'

/-- The fibre attachment is not smaller than continuum. -/
theorem real_not_cardinalityLessThanContinuum : ¬ CardinalityLessThanContinuum RealSpace := by
  unfold CardinalityLessThanContinuum
  rw [real_cardinal]
  exact not_lt_of_ge (cantor 𝔠).le

end TopologyByExample.CocountableFibre

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedIntegerContinuum
section _Consolidated_003

/-!
# The continuum-sized deleted integer topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Cardinal
namespace TopologyByExample.DeletedIntegerContinuum

/-- The deleted integer product model, with real-sized indiscrete blocks. -/
abbrev Space := ℕ × WithTopology ℝ ⊤

/-- A bijection between the discrete integers and the discrete naturals is a homeomorphism. -/
def integerNatHomeomorph : ℤ ≃ₜ ℕ where
  toEquiv := Equiv.intEquivNat
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

/-- The deleted integer presentation is homeomorphic to the real-block product model. -/
noncomputable def presentationHomeomorph :
    WithTopology DeletedInteger.Carrier deletedIntegerTopology ≃ₜ Space :=
  nonempty_homeomorph_deletedIntegerTopology.some.trans
    (integerNatHomeomorph.prodCongr NestedIntervalContinuum.indiscreteIntervalHomeomorph)

/-- The deleted integer topology has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum Space := by
  unfold CardinalityContinuum Space
  rw [mk_prod, mk_nat, mk_congr (WithTopology.equiv ℝ ⊤), mk_real,
    lift_aleph0, lift_continuum, aleph0_mul_continuum]

/-- The deleted integer topology is uncountable. -/
theorem not_countable : ¬ Countable Space := by
  intro h
  have hc := mk_le_aleph0 (α := Space)
  rw [show #Space = 𝔠 from cardinality_continuum] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

end TopologyByExample.DeletedIntegerContinuum

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FranklinRajagopalanPower
section _Consolidated_004

/-!
# The countable power of the Franklin–Rajagopalan space

The countable power `ℕ → FranklinRajagopalan` of the Franklin–Rajagopalan space, with the product
topology. Hausdorffness, separability and sequential compactness pass from the factor to the
power, so the power is a separable, sequentially compact Hausdorff space. Since the factor is not
compact, the power is not weakly locally compact (and in particular not compact). Its first
countability is that of the factor, so it is independent of ZFC: the power is first countable
exactly when `𝔱 = ℵ₁`.

## Main statements

* `TopologyByExample.FranklinRajagopalanPower.not_compactSpace`;
* `TopologyByExample.FranklinRajagopalanPower.not_weaklyLocallyCompactSpace`;
* `TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq` and
  `TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne`: the
  power is first countable if `𝔱 = ℵ₁`, and not first countable otherwise.

`T2Space`, `TopologicalSpace.SeparableSpace`, `SeqCompactSpace` and `CountablyCompactSpace` are
found by instance search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Separation axioms

The power is Urysohn, regular and completely regular (by instance search, from the space), but
neither completely normal nor perfectly normal. Complete normality fails by Katětov's argument in
the product of the first two coordinates: the indices in the first, and a sequence of natural
numbers converging to an index in the second.

* `TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace`
* `TopologyByExample.FranklinRajagopalanPower.not_perfectlyNormalSpace`

## Tags

Franklin–Rajagopalan space, countable power, tower number
-/

@[expose] public section

open TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.FranklinRajagopalanPower

example : T2Space (ℕ → FranklinRajagopalan) := inferInstance

example : SeparableSpace (ℕ → FranklinRajagopalan) := inferInstance

example : SeqCompactSpace (ℕ → FranklinRajagopalan) := inferInstance

example : CountablyCompactSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is not compact, since the space is
not. -/
theorem not_compactSpace : ¬CompactSpace (ℕ → FranklinRajagopalan) :=
  compactSpace_pi_nat_iff.not.2 FranklinRajagopalan.not_compactSpace

/-- The countable power of the Franklin–Rajagopalan space is not weakly locally compact, since
the space is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → FranklinRajagopalan) :=
  weaklyLocallyCompactSpace_pi_nat_iff.not.2 FranklinRajagopalan.not_compactSpace

/-- If `𝔱 = ℵ₁`, the countable power of the Franklin–Rajagopalan space is first countable. -/
theorem firstCountableTopology_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) :
    FirstCountableTopology (ℕ → FranklinRajagopalan) :=
  firstCountableTopology_pi_nat_iff.2
    (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h)

/-- If `𝔱 ≠ ℵ₁`, the countable power of the Franklin–Rajagopalan space is not first countable. -/
theorem not_firstCountableTopology_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) :
    ¬FirstCountableTopology (ℕ → FranklinRajagopalan) :=
  firstCountableTopology_pi_nat_iff.not.2
    (FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne h)

/-! ### Separation axioms -/

open Set Filter Topology Order FranklinRajagopalan

open FranklinRajagopalan

/-- The countable power of the Franklin–Rajagopalan space is Urysohn. -/
example : T25Space (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is regular. -/
example : RegularSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is completely regular. -/
example : CompletelyRegularSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- **The countable power of the Franklin–Rajagopalan space is not completely normal**, by
Katětov's argument in the first two coordinates. Let `u n` be natural numbers converging to an
index `w`, and let `s` be the set of points whose first coordinate is a successor index and whose
second is `w`, and `t` the set of points whose first coordinate is an index that is not a
successor and whose second is not `w`. These are separated. If open sets `U ⊇ s` and `V ⊇ t`
were disjoint, then for each `n` the set `W n` of indices `β` with `(β, u m) ∈ U` for all `m ≥ n`
would be bounded (an increasing sequence in it converges to a non-successor `l`, and `(l, u n)`
lies in `V`); but every successor lies in some `W n`, and a successor above all the bounds does
not. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (ℕ → FranklinRajagopalan) := by
  intro hcn
  obtain ⟨i, φ, -, hu⟩ := exists_tendsto_nat (v := id) fun m ↦
    (finite_singleton m).preimage Function.injective_id.injOn
  set u : ℕ → FranklinRajagopalan := fun k ↦ nat (φ k)
  set w := index i
  have huw (n : ℕ) : u n ≠ w := nat_ne_index _ _
  let P : FranklinRajagopalan → FranklinRajagopalan → ℕ → FranklinRajagopalan :=
    fun β γ j ↦ if j = 1 then γ else β
  have hP₀ : ∀ β γ, P β γ 0 = β := fun _ _ ↦ ite_eq_right zero_ne_one
  have hP₁ : ∀ β γ, P β γ 1 = γ := fun _ _ ↦ ite_eq_left rfl
  have hPc₁ : ∀ γ, Continuous fun β ↦ P β γ := fun γ ↦ continuous_pi fun j ↦ by
    by_cases h : j = 1
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_id
  have hPc₂ : ∀ β, Continuous (P β) := fun β ↦ continuous_pi fun j ↦ by
    by_cases h : j = 1
    · simp only [P, h, ite_true]
      exact continuous_id
    · simp only [P, h, ite_false]
      exact continuous_const
  let s := {x : ℕ → FranklinRajagopalan | (∃ k, x 0 = index (succ k)) ∧ x 1 = w}
  let t := {x : ℕ → FranklinRajagopalan | (∃ j, x 0 = index j ∧ ∀ k, j ≠ succ k) ∧ x 1 ≠ w}
  have hst : Disjoint (closure s) t := by
    have : closure s ⊆ {x | x 1 = w} :=
      closure_minimal (fun x hx ↦ hx.2) (isClosed_eq (continuous_apply 1) continuous_const)
    exact disjoint_left.2 fun x hx hxt ↦ hxt.2 (this hx)
  have hts : Disjoint s (closure t) := by
    refine disjoint_left.2 fun x hx hxt ↦ ?_
    obtain ⟨⟨k, hk⟩, -⟩ := hx
    have ho : IsOpen ((fun y : ℕ → FranklinRajagopalan ↦ y 0) ⁻¹' basic k (succ k) ∅) :=
      (isOpen_basic _ _ _).preimage (continuous_apply 0)
    have hxo : x ∈ (fun y : ℕ → FranklinRajagopalan ↦ y 0) ⁻¹' basic k (succ k) ∅ := by
      rw [mem_preimage, hk]
      exact index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _
    obtain ⟨y, hy, ⟨j, hj, hjs⟩, -⟩ := mem_closure_iff_nhds.1 hxt _ (ho.mem_nhds hxo)
    rw [mem_preimage, hj] at hy
    exact hjs k (eq_succ_of_index_mem_basic hy)
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (hcn.completely_normal hst hts)
  let W : ℕ → Set Index := fun n ↦ {β | ∀ m ≥ n, P (index β) (u m) ∈ U}
  have hW (k : Index) : ∃ n, succ k ∈ W n :=
    eventually_atTop.1 <| ((hPc₂ (index (succ k))).tendsto w).comp hu |>.eventually <|
      hU.mem_nhds (hsU ⟨⟨k, by rw [hP₀]⟩, hP₁ _ w⟩)
  have hWb (n : ℕ) : ∃ b, ∀ β ∈ W n, β ≤ b := by
    by_contra hcon
    simp only [not_exists, not_forall, not_le, exists_prop] at hcon
    obtain ⟨c, hcW, l, hl, ht⟩ := exists_tendsto_of_forall_exists_gt (S := fun _ ↦ W n)
      fun _ ↦ hcon
    have hlV : P (index l) (u n) ∈ V := htV ⟨⟨l, by rw [hP₀], hl⟩, by rw [hP₁]; exact huw n⟩
    obtain ⟨m, hm⟩ := (ht.eventually ((hV.preimage (hPc₁ (u n))).mem_nhds hlV)).exists
    exact disjoint_left.1 hUV (hcW m n le_rfl) hm
  choose b hb using hWb
  obtain ⟨b', hb'⟩ := exists_forall_lt_of_countable_towerLength (countable_range b)
  obtain ⟨n, hn⟩ := hW b'
  exact (lt_succ b').not_ge ((hb n _ hn).trans (hb' _ (mem_range_self n)).le)

/-- The countable power of the Franklin–Rajagopalan space is not perfectly normal, since the space
is not. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (ℕ → FranklinRajagopalan) := fun _ ↦
  FranklinRajagopalan.not_perfectlyNormalSpace perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat

end TopologyByExample.FranklinRajagopalanPower

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.FranklinRajagopalanSums
section _Consolidated_005

/-!
# Sums of Franklin–Rajagopalan spaces: separation

The one-point compactification `K` of the rational sequence topology is compact Hausdorff, hence
normal, but not completely normal, since it contains the rational sequence topology, which is not
normal. So the sum `FR ⊕ K` of the Franklin–Rajagopalan space and `K` is normal (both summands
are) but neither completely nor perfectly normal; and the sum `FR^ℕ ⊕ K` of the countable power
with `K` is normal exactly when `FR^ℕ` is, and neither completely nor perfectly normal.

## Main statements

* `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_onePoint_rationalSequence`:
  `K` is not completely normal.
* `TopologyByExample.FranklinRajagopalan.instNormalSpaceSumOnePoint`,
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_sum_onePoint`,
  `TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace_sum_onePoint`.
* `TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff`,
  `TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace_sum_onePoint`,
  `TopologyByExample.FranklinRajagopalanPower.not_perfectlyNormalSpace_sum_onePoint`.

The sum `FR₁ ⊕ ℕ` of the first `ω₁` levels of the Franklin–Rajagopalan space with the discrete
natural numbers is normal, first countable, separable, Hausdorff and weakly locally compact, but
neither Lindelöf nor countably compact nor perfectly normal, in ZFC; it is completely normal
exactly when `FR₁` is (`TopologyByExample.FranklinRajagopalanInitial.instNormalSpaceSumNat`, ...,
`TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_sum_nat`,
`TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff`).

## Tags

Franklin–Rajagopalan space, one-point compactification, disjoint sum, normal, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped TopologyByExample

namespace TopologyByExample.FranklinRajagopalanPower

open FranklinRajagopalan

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is completely regular. -/
example : CompletelyRegularSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is normal exactly when the countable power is, the compactification being compact
Hausdorff. -/
theorem normalSpace_sum_onePoint_iff :
    NormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) ↔
      NormalSpace (ℕ → FranklinRajagopalan) :=
  normalSpace_sum_iff.trans (and_iff_left inferInstance)

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not completely normal. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace (completelyNormalSpace_sum_iff.1 h).1

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalanPower

namespace TopologyByExample.FranklinRajagopalan

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The one-point compactification of the rational sequence topology is normal, being compact
Hausdorff. -/
example : NormalSpace (OnePoint RationalSequence) := inferInstance

/-- The one-point compactification of the rational sequence topology is not completely normal: it
contains the rational sequence topology, which is not normal. -/
theorem not_completelyNormalSpace_onePoint_rationalSequence :
    ¬CompletelyNormalSpace (OnePoint RationalSequence) :=
  TopologyByExample.not_completelyNormalSpace_onePoint RationalSequence.not_normalSpace

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is normal. -/
instance instNormalSpaceSumOnePoint :
    NormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is completely regular. -/
example : CompletelyRegularSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not completely normal, since the compactification is not. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace_onePoint_rationalSequence (completelyNormalSpace_sum_iff.1 h).2

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalan

namespace TopologyByExample.FranklinRajagopalanInitial

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

/-! ### The sum with the discrete natural numbers -/

/-- The sum with the discrete natural numbers is normal. -/
instance instNormalSpaceSumNat : NormalSpace (FranklinRajagopalanInitial ⊕ ℕ) := inferInstance

/-- The sum with the discrete natural numbers is first countable. -/
instance instFirstCountableTopologySumNat :
    FirstCountableTopology (FranklinRajagopalanInitial ⊕ ℕ) := inferInstance

/-- The sum with the discrete natural numbers is separable. -/
instance instSeparableSpaceSumNat : SeparableSpace (FranklinRajagopalanInitial ⊕ ℕ) :=
  inferInstance

/-- The sum with the discrete natural numbers is Hausdorff. -/
instance instT2SpaceSumNat : T2Space (FranklinRajagopalanInitial ⊕ ℕ) := inferInstance

/-- The sum with the discrete natural numbers is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_sum_nat :
    WeaklyLocallyCompactSpace (FranklinRajagopalanInitial ⊕ ℕ) :=
  weaklyLocallyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

/-- The sum with the discrete natural numbers is not Lindelöf. -/
theorem not_lindelofSpace_sum_nat : ¬LindelofSpace (FranklinRajagopalanInitial ⊕ ℕ) := fun h ↦
  not_lindelofSpace (lindelofSpace_sum_iff.1 h).1

/-- **The sum with the discrete natural numbers is not countably compact, in ZFC.** -/
theorem not_countablyCompactSpace_sum_nat :
    ¬CountablyCompactSpace (FranklinRajagopalanInitial ⊕ ℕ) := fun h ↦
  DiscreteNat.not_countablyCompactSpace (countablyCompactSpace_sum_iff.1 h).2

/-- The sum with the discrete natural numbers is not sequentially compact. -/
theorem not_seqCompactSpace_sum_nat : ¬SeqCompactSpace (FranklinRajagopalanInitial ⊕ ℕ) :=
  fun _ ↦ not_countablyCompactSpace_sum_nat inferInstance

/-- The sum with the discrete natural numbers is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_nat :
    ¬PerfectlyNormalSpace (FranklinRajagopalanInitial ⊕ ℕ) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

/-- The sum with the discrete natural numbers is completely normal exactly when the space is. -/
theorem completelyNormalSpace_sum_nat_iff :
    CompletelyNormalSpace (FranklinRajagopalanInitial ⊕ ℕ) ↔
      CompletelyNormalSpace FranklinRajagopalanInitial :=
  completelyNormalSpace_sum_iff.trans (and_iff_left inferInstance)

/-- If `𝔠 < 2 ^ ℵ₁`, the sum with the discrete natural numbers is not completely normal. -/
theorem not_completelyNormalSpace_sum_nat_of_continuum_lt (h : 𝔠 < 2 ^ (ℵ₁ : Cardinal.{0})) :
    ¬CompletelyNormalSpace (FranklinRajagopalanInitial ⊕ ℕ) := fun hcn ↦
  not_completelyNormalSpace_of_continuum_lt h (completelyNormalSpace_sum_nat_iff.1 hcn)

end TopologyByExample.FranklinRajagopalanInitial

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
section _Consolidated_006

/-!
# Normality of the countable power of the Franklin–Rajagopalan space

The countable power `ℕ → FranklinRajagopalan` of the Franklin–Rajagopalan space is normal, in ZFC,
and hence so is its sum with the one-point compactification of the rational sequence topology.

Write `X` for the space and `αX` for its one-point compactification, which is compact Hausdorff.
Two disjoint closed sets `A` and `B` of `X^ℕ` have disjoint closures in the compact Hausdorff
space `(αX)^ℕ`; disjoint neighbourhoods of these closures then restrict to disjoint neighbourhoods
of `A` and `B`. Let `p` lie in both closures, and for an index `δ` let `fill p (index δ)` be `p`
with each coordinate `∞` replaced by `δ`. Each `fill p (index δ)` misses `A` or misses `B`, so,
since the indices form an uncountable regular cardinal, it misses one of them, say `A`, for
stationary many `δ`. For each such `δ` a basic neighbourhood of `fill p (index δ)` misses `A`.
Its shape is described by finitely many coordinates `j < N` and, at each, a lower bound below the
coordinate and a finite set of natural numbers. Let `ρ` bound the countably many indices among
the coordinates of `p`. After restricting to `δ > ρ`, every lower bound is below `δ`, so is
regressive, and by Fodor's lemma (pressing down one coordinate at a time) the shape is the same
for stationary many `δ`, a set `E`. Raising the lower bounds to one index `γ` and enlarging the
finite sets to one finite set `F`, the key lemma gives a compact set `K` such that every point
whose coordinates `j < N` with `p j = ∞` avoid `K` has all those coordinates in `basic γ δ F` for
one `δ ∈ E`. So a point of `X^ℕ` whose coordinates `j < N` avoid `K` where `p j = ∞`, and lie in
the fixed basic neighbourhoods of `p j` at the other `j < N`, lies in the neighbourhood of
`fill p (index δ)` chosen for that `δ`, which misses `A`. These two conditions describe a
neighbourhood of `p` in `(αX)^ℕ`, so `p` is not in the closure of the image of `A`.

The key lemma is combinatorial: for a cofinal set `E` of indices, an index `γ` and finite sets `F`
and `T` of natural numbers, there is a compact set `K` such that every point whose coordinates in
`T` avoid `K` has all of them in `basic γ δ F` for some `δ ∈ E`. Otherwise there is a sequence of
counterexamples whose sets of natural values on `T` are pairwise disjoint. The tower property
selects an infinite set of these counterexamples on which, at each coordinate of `T`, the natural
values lie in one `cotower d`, and the countable boundedness of the indices then produces a
`δ ∈ E` that works for all but finitely many members of this infinite set.

## Main statements

* `TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic`: the key
  lemma.
* `TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary`: a point of the
  power of the one-point compactification outside the closure of a closed set.
* `TopologyByExample.FranklinRajagopalanPower.instNormalSpace`: the countable power is normal.
* `TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint`: its sum with the
  one-point compactification of the rational sequence topology is normal.

## Implementation notes

The neighbourhoods of all points are described uniformly by `nbhdSet x (g, F)`, so that the
shape of a basic neighbourhood of a point of the power is a natural number `N` and a function
`ℕ → WithBot Index × Finset ℕ`. Fodor's lemma is
`exists_isStationary_preimage_singleton`, for the instance
`TopologyByExample.FranklinRajagopalan.instIsRegularCardinalOrderIndex`.

## Tags

Franklin–Rajagopalan space, countable power, normal, stationary set, pressing down, Fodor

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public noncomputable section

open Set Filter Topology Order Cardinal Function
open scoped TopologyByExample OnePoint

namespace TopologyByExample.FranklinRajagopalan

/-! ### Stationary sets of indices -/

/-- The indices form a regular cardinal: the order type of `towerLength.ToType` is the initial
ordinal of its cofinality. -/
instance instIsRegularCardinalOrderIndex : IsRegularCardinalOrder Index where
  type_lt_le_ord_cof := by
    rw [Ordinal.type_toType, Ordinal.cof_toType, ord_cof_towerLength]

/-- The cofinality of the indices is uncountable. -/
theorem aleph0_lt_cof_index : ℵ₀ < Order.cof Index := by
  rw [Ordinal.cof_toType, ← towerNumber_eq_cof]
  exact aleph0_lt_towerNumber

/-- A stationary set of indices remains stationary above any index. -/
theorem isStationary_inter_Ioi {S : Set Index} (hS : IsStationary S) (a : Index) :
    IsStationary (S ∩ Ioi a) := by
  intro t ht
  obtain ⟨x, hxS, hx⟩ := hS (IsClub.inter aleph0_lt_cof_index.ne' (isClub_Ioi a) ht)
  exact ⟨x, ⟨hxS, hx.1⟩, hx.2⟩

/-- A function from a stationary set of indices to a countable type is constant on a stationary
subset. -/
theorem exists_isStationary_inter_preimage_singleton_of_countable {β : Type*} [Countable β]
    {S : Set Index} (hS : IsStationary S) (f : Index → β) :
    ∃ b, IsStationary (S ∩ f ⁻¹' {b}) := by
  have hU : S = ⋃ b, S ∩ f ⁻¹' {b} := by
    ext x
    simp
  rw [hU] at hS
  exact (isStationary_iUnion_iff_of_countable aleph0_lt_cof_index.ne').1 hS

/-- **Fodor's lemma for lower bounds**: a regressive function from a stationary set of indices to
`WithBot Index` is constant on a stationary subset. -/
theorem exists_isStationary_inter_preimage_singleton_withBot {S : Set Index}
    (hS : IsStationary S) {f : Index → WithBot Index} (hf : ∀ δ ∈ S, f δ < δ) :
    ∃ a, IsStationary (S ∩ f ⁻¹' {a}) := by
  have hU : S = (S ∩ f ⁻¹' {⊥}) ∪ (S ∩ {δ | f δ ≠ ⊥}) := by
    ext x
    by_cases h : f x = ⊥ <;> simp [h]
  rw [hU, isStationary_union_iff aleph0_lt_cof_index.ne'] at hS
  rcases hS with h | h
  · exact ⟨⊥, h⟩
  · let g : Index → Index := fun δ ↦ (f δ).unbotD δ
    have hg {δ : Index} (hδ : f δ ≠ ⊥) : (g δ : WithBot Index) = f δ := by
      obtain ⟨a, ha⟩ := WithBot.ne_bot_iff_exists.1 hδ
      simp [g, ← ha]
    obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton (f := g) aleph0_lt_cof_index.ne' h
      fun δ hδ ↦ by
        rw [← WithBot.coe_lt_coe, hg hδ.2]
        exact hf δ hδ.1
    refine ⟨a, ha.mono ?_⟩
    rintro δ ⟨⟨hδS, hδ⟩, hδa⟩
    refine ⟨hδS, ?_⟩
    simp only [mem_preimage, mem_singleton_iff] at hδa ⊢
    rw [← hg hδ, hδa]

/-- A function from a stationary set of indices to pairs of a regressive lower bound and a
finite set of natural numbers is constant on a stationary subset. -/
theorem exists_isStationary_inter_preimage_singleton_prod {S : Set Index}
    (hS : IsStationary S) {f : Index → WithBot Index × Finset ℕ} (hf : ∀ δ ∈ S, (f δ).1 < δ) :
    ∃ a, IsStationary (S ∩ f ⁻¹' {a}) := by
  obtain ⟨g, hg⟩ := exists_isStationary_inter_preimage_singleton_withBot hS
    (f := fun δ ↦ (f δ).1) hf
  obtain ⟨F, hF⟩ := exists_isStationary_inter_preimage_singleton_of_countable hg
    fun δ ↦ (f δ).2
  refine ⟨(g, F), hF.mono ?_⟩
  rintro δ ⟨⟨hδS, h₁⟩, h₂⟩
  exact ⟨hδS, Prod.ext h₁ h₂⟩

/-- **Iterated pressing down**: finitely many coordinates, each a regressive lower bound and a
finite set of natural numbers, are simultaneously constant on a stationary subset. -/
theorem exists_isStationary_forall_lt_eq {S : Set Index} (hS : IsStationary S)
    (c : Index → ℕ → WithBot Index × Finset ℕ) (N : ℕ)
    (hc : ∀ δ ∈ S, ∀ j < N, (c δ j).1 < δ) :
    ∃ c₀ : ℕ → WithBot Index × Finset ℕ, ∃ E ⊆ S, IsStationary E ∧
      ∀ δ ∈ E, ∀ j < N, c δ j = c₀ j := by
  induction N with
  | zero => exact ⟨fun _ ↦ (⊥, ∅), S, subset_rfl, hS, by simp⟩
  | succ N ih =>
    obtain ⟨c₀, E, hES, hE, hEc⟩ := ih fun δ hδ j hj ↦ hc δ hδ j (by omega)
    obtain ⟨a, ha⟩ := exists_isStationary_inter_preimage_singleton_prod hE
      (f := fun δ ↦ c δ N) fun δ hδ ↦ hc δ (hES hδ) N (by omega)
    refine ⟨Function.update c₀ N a, E ∩ (fun δ ↦ c δ N) ⁻¹' {a}, fun δ hδ ↦ hES hδ.1, ha,
      fun δ hδ j hj ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
    · rw [Function.update_of_ne hj.ne]
      exact hEc δ hδ.1 j hj
    · rw [Function.update_self]
      exact hδ.2

/-! ### A uniform neighbourhood basis -/

/-- A uniform family of basic neighbourhoods of the points of the space, indexed by a lower bound
and a finite set of natural numbers: `{nat n}` at a natural number, and `basic g i F` at an
index `i`. -/
def nbhdSet : FranklinRajagopalan → WithBot Index × Finset ℕ → Set FranklinRajagopalan
  | Sum.inl n, _ => {nat n}
  | Sum.inr i, p => basic p.1 i p.2

/-- The admissible parameters of `nbhdSet`: only `(⊥, ∅)` at a natural number, and a lower bound
below the index at an index. -/
def nbhdPred : FranklinRajagopalan → WithBot Index × Finset ℕ → Prop
  | Sum.inl _, p => p = (⊥, ∅)
  | Sum.inr i, p => p.1 < i

/-- The basic neighbourhoods of a natural number are its singleton. -/
@[simp]
theorem nbhdSet_nat (n : ℕ) (p : WithBot Index × Finset ℕ) : nbhdSet (nat n) p = {nat n} :=
  rfl

/-- The basic neighbourhoods of an index are the sets `basic`. -/
@[simp]
theorem nbhdSet_index (i : Index) (p : WithBot Index × Finset ℕ) :
    nbhdSet (index i) p = basic p.1 i p.2 :=
  rfl

/-- The only admissible parameter at a natural number is `(⊥, ∅)`. -/
@[simp]
theorem nbhdPred_nat (n : ℕ) (p : WithBot Index × Finset ℕ) :
    nbhdPred (nat n) p ↔ p = (⊥, ∅) :=
  Iff.rfl

/-- A parameter is admissible at an index when its lower bound is below the index. -/
@[simp]
theorem nbhdPred_index (i : Index) (p : WithBot Index × Finset ℕ) :
    nbhdPred (index i) p ↔ p.1 < i :=
  Iff.rfl

/-- The sets `nbhdSet x p` with `nbhdPred x p` form a neighbourhood basis at `x`. -/
theorem hasBasis_nhds_nbhdSet (x : FranklinRajagopalan) :
    (𝓝 x).HasBasis (nbhdPred x) (nbhdSet x) := by
  cases x with
  | nat n =>
    rw [nhds_nat]
    exact ⟨fun t ↦ by simp⟩
  | index i => exact hasBasis_nhds_index i

/-- `(⊥, ∅)` is an admissible parameter at every point. -/
theorem nbhdPred_bot_empty (x : FranklinRajagopalan) : nbhdPred x (⊥, ∅) := by
  cases x with
  | nat n => simp
  | index i => simp

/-- A point lies in its basic neighbourhoods. -/
theorem mem_nbhdSet_self {x : FranklinRajagopalan} {p : WithBot Index × Finset ℕ}
    (hp : nbhdPred x p) : x ∈ nbhdSet x p :=
  mem_of_mem_nhds ((hasBasis_nhds_nbhdSet x).mem_of_mem hp)

/-- The basic neighbourhoods are open. -/
theorem isOpen_nbhdSet (x : FranklinRajagopalan) (p : WithBot Index × Finset ℕ) :
    IsOpen (nbhdSet x p) := by
  cases x with
  | nat n => exact isOpen_singleton_nat n
  | index i => exact isOpen_basic _ _ _

/-- Raising the lower bound of a basic set to an index `γ`, and removing finitely many more
natural numbers, gives a smaller basic set, at every index. -/
theorem basic_subset_basic {g : WithBot Index} {γ : Index} (hg : g ≤ γ) {F F' : Finset ℕ}
    (hF : F ⊆ F') (hF' : lowCotower g \ cotower γ ⊆ F') (i : Index) :
    basic γ i F' ⊆ basic g i F := by
  intro x hx
  cases x with
  | nat n =>
    simp only [nat_mem_basic, lowCotower_coe] at hx ⊢
    refine ⟨hx.1, fun hn ↦ hx.2.2 (hF' ⟨hn, hx.2.1⟩), fun hn ↦ hx.2.2 (hF hn)⟩
  | index j =>
    simp only [index_mem_basic] at hx ⊢
    exact ⟨hg.trans_lt hx.1, hx.2⟩

/-- A point outside `downSet γ` and outside the natural numbers in `F` lies in `basic γ δ F` if,
when it is a natural number, it lies in `cotower δ` and, when it is an index, it is at most `δ`. -/
theorem mem_basic_of_notMem_downSet {x : FranklinRajagopalan} {γ δ : Index} {F : Finset ℕ}
    (hγ : x ∉ downSet γ) (hF : x ∉ nat '' ↑F) (hnat : ∀ n, x = nat n → n ∈ cotower δ)
    (hindex : ∀ i, x = index i → i ≤ δ) : x ∈ basic γ δ F := by
  cases x with
  | nat n =>
    simp only [nat_mem_downSet] at hγ
    simp only [nat_mem_basic, lowCotower_coe]
    exact ⟨hnat n rfl, hγ, fun hnF ↦ hF ⟨n, hnF, rfl⟩⟩
  | index i =>
    simp only [index_mem_downSet, not_le] at hγ
    exact index_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hγ, hindex i rfl⟩

/-! ### The key lemma -/

/-- The natural number that a point is, as a finite set: `{n}` at `nat n`, empty at an index. -/
def natFinset : FranklinRajagopalan → Finset ℕ
  | Sum.inl n => {n}
  | Sum.inr _ => ∅

/-- `natFinset x` contains `n` exactly when `x = nat n`. -/
@[simp]
theorem mem_natFinset {x : FranklinRajagopalan} {n : ℕ} : n ∈ natFinset x ↔ x = nat n := by
  cases x with
  | nat m => simp [natFinset, eq_comm]
  | index i => simp [natFinset]

/-- If the sets `P i` are pairwise disjoint, only finitely many of them meet a finite set. -/
theorem finite_setOf_exists_mem_of_pairwise_disjoint {ι α : Type*} {P : ι → Set α}
    (hP : Pairwise (Disjoint on P)) {Z : Set α} (hZ : Z.Finite) :
    {i | ∃ a ∈ Z, a ∈ P i}.Finite := by
  refine (hZ.biUnion fun n _ ↦ (?_ : Set.Subsingleton {k | n ∈ P k}).finite).subset ?_
  · intro k hk l hl
    by_contra h
    exact Set.disjoint_left.1 (hP h) hk hl
  · rintro k ⟨n, hn, hk⟩
    exact mem_biUnion hn hk

/-- Given pairwise disjoint sets `R k` of at most one natural number each, every infinite set of
`k` has an infinite subset on which all `R k` lie in one `cotower d`. -/
theorem exists_infinite_subset_cotower {R : ℕ → Set ℕ} (hR : ∀ k, (R k).Subsingleton)
    (hRd : Pairwise (Disjoint on R)) {K : Set ℕ} (hK : K.Infinite) :
    ∃ K' ⊆ K, K'.Infinite ∧ ∃ d, ∀ k ∈ K', R k ⊆ cotower d := by
  by_cases hU : (⋃ k ∈ K, R k).Finite
  · have hfin := finite_setOf_exists_mem_of_pairwise_disjoint hRd hU
    refine ⟨K \ {k | ∃ n ∈ ⋃ k ∈ K, R k, n ∈ R k}, sdiff_subset, hK.sdiff hfin,
      Classical.arbitrary _, fun k hk n hn ↦ ?_⟩
    exact absurd ⟨n, mem_biUnion hk.1 hn, hn⟩ hk.2
  · obtain ⟨d, hd⟩ := exists_infinite_inter_cotower hU
    refine ⟨{k ∈ K | (R k ∩ cotower d).Nonempty}, sep_subset _ _, fun hfin ↦ ?_, d, ?_⟩
    · refine hd ((hfin.biUnion fun k _ ↦ (hR k).finite).subset ?_)
      rintro n ⟨hn, hnd⟩
      obtain ⟨k, hk, hnk⟩ := mem_iUnion₂.1 hn
      exact mem_biUnion ⟨hk, n, hnk, hnd⟩ hnk
    · rintro k ⟨-, m, hm, hmd⟩ n hn
      rwa [hR k hn hm]

/-- The finitely many coordinate version of `exists_infinite_subset_cotower`. -/
theorem exists_infinite_forall_subset_cotower {ι : Type*} (T : Finset ι) {R : ι → ℕ → Set ℕ}
    (hR : ∀ j ∈ T, ∀ k, (R j k).Subsingleton) (hRd : ∀ j ∈ T, Pairwise (Disjoint on R j))
    {K : Set ℕ} (hK : K.Infinite) :
    ∃ K' ⊆ K, K'.Infinite ∧ ∀ j ∈ T, ∃ d, ∀ k ∈ K', R j k ⊆ cotower d := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨K, subset_rfl, hK, by simp⟩
  | insert a T ha ih =>
    obtain ⟨K₁, hK₁, hK₁i, h₁⟩ := ih (fun j hj ↦ hR j (Finset.mem_insert_of_mem hj))
      fun j hj ↦ hRd j (Finset.mem_insert_of_mem hj)
    obtain ⟨K₂, hK₂, hK₂i, d, hd⟩ := exists_infinite_subset_cotower
      (hR a (Finset.mem_insert_self a T)) (hRd a (Finset.mem_insert_self a T)) hK₁i
    refine ⟨K₂, hK₂.trans hK₁, hK₂i, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact ⟨d, hd⟩
    · obtain ⟨d', hd'⟩ := h₁ j hj
      exact ⟨d', fun k hk ↦ hd' k (hK₂ hk)⟩

/-- If `v s` is disjoint from `s` for every finite set `s`, some sequence of finite sets `M k` has
the sets `v (M k)` pairwise disjoint: take `M (k + 1) = M k ∪ v (M k)`. -/
private theorem exists_pairwise_disjoint_of_disjoint_self {α : Type*}
    (v : Finset α → Finset α) (hv : ∀ s, Disjoint (v s) s) :
    ∃ M : ℕ → Finset α, Pairwise (Disjoint on fun k ↦ (v (M k) : Set α)) := by
  classical
  let M : ℕ → Finset α := fun k ↦ Nat.rec ∅ (fun _ s ↦ s ∪ v s) k
  have hMsucc (k : ℕ) : M (k + 1) = M k ∪ v (M k) := rfl
  have hMmono : Monotone M := monotone_nat_of_le_succ fun k ↦ by
    rw [hMsucc]
    exact Finset.subset_union_left
  have key {k l : ℕ} (h : k < l) : Disjoint (v (M k) : Set α) (v (M l)) := by
    rw [Finset.disjoint_coe]
    refine Disjoint.mono_left ?_ (hv (M l)).symm
    calc v (M k) ⊆ M (k + 1) := by
          rw [hMsucc]
          exact Finset.subset_union_right
      _ ⊆ M l := hMmono h
  refine ⟨M, fun k l hkl ↦ ?_⟩
  rcases lt_or_gt_of_ne hkl with h | h
  · exact key h
  · exact (key h).symm

/-- **The key lemma**, combinatorial form. Let `E` be a cofinal set of indices, `γ` an index and
`F`, `T` finite sets of natural numbers. There is a finite set `M` of natural numbers such that
every `x : ℕ → FranklinRajagopalan` whose coordinates in `T` avoid `downSet γ` and the natural
numbers in `F ∪ M` has, for some `δ ∈ E`, all its coordinates in `T` in `basic γ δ F`.

Otherwise there is a sequence of counterexamples whose sets of natural values on `T` are pairwise
disjoint. Their index values are bounded by some `ρ`; an infinite set `K'` of terms can be selected
on which, at each coordinate in `T`, the natural values lie in one `cotower d`; and for `δ ∈ E`
above `ρ` and these `d`, all but finitely many members of `K'` have their natural values on `T`
in `cotower δ`, so are not counterexamples for `δ`. -/
theorem exists_finset_forall_exists_mem_basic {E : Set Index} (hE : IsCofinal E) (γ : Index)
    (F T : Finset ℕ) :
    ∃ M : Finset ℕ, ∀ x : ℕ → FranklinRajagopalan,
      (∀ j ∈ T, x j ∉ downSet γ ∧ x j ∉ nat '' ↑(F ∪ M)) →
        ∃ δ ∈ E, ∀ j ∈ T, x j ∈ basic γ δ F := by
  classical
  by_contra! hcon
  choose f hf hbad using hcon
  let natvals : (ℕ → FranklinRajagopalan) → Finset ℕ := fun x ↦ T.biUnion fun j ↦ natFinset (x j)
  have hmem {x : ℕ → FranklinRajagopalan} {n : ℕ} : n ∈ natvals x ↔ ∃ j ∈ T, x j = nat n := by
    simp [natvals]
  -- counterexamples `f (M k)` with pairwise disjoint natural values on `T`
  obtain ⟨M, hpair⟩ := exists_pairwise_disjoint_of_disjoint_self (fun s ↦ natvals (f s))
    fun s ↦ Finset.disjoint_left.2 fun n hn hns ↦ by
      obtain ⟨j, hj, hjn⟩ := hmem.1 hn
      exact (hf s j hj).2 ⟨n, Finset.mem_union_right _ hns, hjn.symm⟩
  obtain ⟨ρ, hρ⟩ := exists_forall_lt_of_countable_towerLength
    (s := ⋃ k, ⋃ j, {i | f (M k) j = index i})
    (countable_iUnion fun k ↦ countable_iUnion fun j ↦
      Set.Subsingleton.countable fun a ha b hb ↦ index_injective (ha.symm.trans hb))
  obtain ⟨K', -, hK'i, hK'⟩ := exists_infinite_forall_subset_cotower T
    (R := fun j k ↦ {n | f (M k) j = nat n})
    (fun j _ k a ha b hb ↦ nat_injective (ha.symm.trans hb))
    (fun j hj k l hkl ↦ Disjoint.mono (fun n hn ↦ hmem.2 ⟨j, hj, hn⟩)
      (fun n hn ↦ hmem.2 ⟨j, hj, hn⟩) (hpair hkl))
    infinite_univ
  choose! d hd using hK'
  obtain ⟨β, hβ⟩ := exists_forall_lt_of_countable_towerLength (s := insert ρ (d '' T))
    ((T.finite_toSet.image d).insert ρ).countable
  obtain ⟨δ, hδE, hβδ⟩ := hE β
  set Z := ⋃ j ∈ T, (cotower (d j) \ cotower δ) with hZ
  have hZf : Z.Finite := T.finite_toSet.biUnion fun j hj ↦
    cotower_almostSubset ((hβ _ (mem_insert_of_mem _ (mem_image_of_mem d hj))).le.trans hβδ)
  have hexc := finite_setOf_exists_mem_of_pairwise_disjoint hpair hZf
  -- a member of `K'` outside the finitely many exceptions is not a counterexample for `δ`
  obtain ⟨k, hkK', hkexc⟩ := (hK'i.sdiff hexc).nonempty
  obtain ⟨j, hj, hjb⟩ := hbad (M k) δ hδE
  obtain ⟨hdown, hnat⟩ := hf (M k) j hj
  refine hjb (mem_basic_of_notMem_downSet hdown
    (fun ⟨n, hn, h⟩ ↦ hnat ⟨n, Finset.mem_union_left _ hn, h⟩) (fun n h ↦ ?_) fun i h ↦ ?_)
  · by_contra hnδ
    exact hkexc ⟨n, mem_biUnion hj ⟨hd j hj k hkK' h, hnδ⟩, hmem.2 ⟨j, hj, h⟩⟩
  · exact ((hρ i (mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨j, h⟩⟩)).trans
      (hβ ρ (mem_insert _ _))).le.trans hβδ

/-- **The key lemma.** Let `E` be a cofinal set of indices, `γ` an index and `F`, `T` finite sets
of natural numbers. There is a compact set `K` such that every `x : ℕ → FranklinRajagopalan` whose
coordinates in `T` avoid `K` has, for some `δ ∈ E`, all its coordinates in `T` in
`basic γ δ F`. -/
theorem exists_isCompact_forall_exists_mem_basic {E : Set Index} (hE : IsCofinal E) (γ : Index)
    (F T : Finset ℕ) :
    ∃ K : Set FranklinRajagopalan, IsCompact K ∧ ∀ x : ℕ → FranklinRajagopalan,
      (∀ j ∈ T, x j ∉ K) → ∃ δ ∈ E, ∀ j ∈ T, x j ∈ basic γ δ F := by
  obtain ⟨M, hM⟩ := exists_finset_forall_exists_mem_basic hE γ F T
  exact ⟨downSet γ ∪ nat '' ↑(F ∪ M),
    (isCompact_downSet γ).union ((Finset.finite_toSet _).image nat).isCompact,
    fun x hx ↦ hM x fun j hj ↦ not_or.1 (hx j hj)⟩

/-! ### Closures in the power of the one-point compactification -/

/-- The point of the countable power obtained from `p : ℕ → OnePoint FranklinRajagopalan` by
replacing each coordinate `∞` with `x`. -/
def fill (p : ℕ → OnePoint FranklinRajagopalan) (x : FranklinRajagopalan) (j : ℕ) :
    FranklinRajagopalan :=
  (p j).elim x id

/-- `fill p x` is `x` at the coordinates where `p` is `∞`. -/
theorem fill_of_eq_infty {p : ℕ → OnePoint FranklinRajagopalan} {x : FranklinRajagopalan}
    {j : ℕ} (h : p j = ∞) : fill p x j = x := by
  simp [fill, h]

/-- `fill p x` agrees with `p` at the other coordinates. -/
theorem fill_of_eq_coe {p : ℕ → OnePoint FranklinRajagopalan} {x y : FranklinRajagopalan}
    {j : ℕ} (h : p j = y) : fill p x j = y := by
  simp [fill, h]

/-- A bound for the index coordinates of a point of the power of the one-point compactification. -/
theorem exists_forall_eq_index_lt (p : ℕ → OnePoint FranklinRajagopalan) :
    ∃ ρ : Index, ∀ j β, p j = ↑(index β) → β < ρ := by
  obtain ⟨ρ, hρ⟩ := exists_forall_lt_of_countable_towerLength
    (s := ⋃ j, {β | p j = ↑(index β)})
    (countable_iUnion fun j ↦ Set.Subsingleton.countable fun a ha b hb ↦
      index_injective (OnePoint.coe_injective (ha.symm.trans hb)))
  exact ⟨ρ, fun j β h ↦ hρ β (mem_iUnion.2 ⟨j, h⟩)⟩

/-- Above a bound `ρ` for the index coordinates of `p`, the lower bound of an admissible
parameter at a coordinate of `fill p (index δ)` is below `δ`. -/
theorem fst_lt_of_nbhdPred_fill {p : ℕ → OnePoint FranklinRajagopalan} {ρ δ : Index}
    (hρ : ∀ j β, p j = ↑(index β) → β < ρ) (hρδ : ρ < δ) {j : ℕ}
    {q : WithBot Index × Finset ℕ} (hq : nbhdPred (fill p (index δ) j) q) : q.1 < δ := by
  cases hpj : p j with
  | infty =>
    rw [fill_of_eq_infty hpj] at hq
    exact hq
  | coe y =>
    rw [fill_of_eq_coe hpj] at hq
    cases y with
    | nat n =>
      rw [nbhdPred_nat] at hq
      rw [hq]
      exact WithBot.bot_lt_coe δ
    | index β => exact hq.trans (WithBot.coe_lt_coe.2 ((hρ j β hpj).trans hρδ))

/-- A neighbourhood of a point `y` of the countable power contains the basic neighbourhood given by
a length `N` and admissible parameters `c j`: the points whose coordinates `j < N` lie in
`nbhdSet (y j) (c j)`. -/
theorem exists_nbhdSet_subset_of_mem_nhds {y : ℕ → FranklinRajagopalan}
    {U : Set (ℕ → FranklinRajagopalan)} (hU : U ∈ 𝓝 y) :
    ∃ N : ℕ, ∃ c : ℕ → WithBot Index × Finset ℕ, (∀ j, nbhdPred (y j) (c j)) ∧
      {x | ∀ j < N, x j ∈ nbhdSet (y j) (c j)} ⊆ U := by
  classical
  rw [nhds_pi] at hU
  obtain ⟨⟨T, c⟩, ⟨hT, hc⟩, hTc⟩ :=
    (hasBasis_pi fun j ↦ hasBasis_nhds_nbhdSet (y j)).mem_iff.1 hU
  obtain ⟨N, hN⟩ := hT.bddAbove
  refine ⟨N + 1, fun j ↦ if j ∈ T then c j else (⊥, ∅), fun j ↦ ?_,
    fun x hx ↦ hTc fun j hj ↦ ?_⟩
  · dsimp only
    split_ifs with h
    exacts [hc j h, nbhdPred_bot_empty _]
  · simpa [hj] using hx j (Nat.lt_succ_of_le (hN hj))

/-- **Pressing down on shapes.** Let `N δ` and `c δ` describe a basic neighbourhood for each index
`δ`, and suppose that for `δ` in a stationary set `S` above an index `ρ` every lower bound
`(c δ j).1` is below `δ`. Then one shape `N₀`, `c₀` is taken on a stationary subset `E` of `S`. -/
theorem exists_isStationary_subset_forall_eq {S : Set Index} (hS : IsStationary S) (ρ : Index)
    (N : Index → ℕ) (c : Index → ℕ → WithBot Index × Finset ℕ)
    (hc : ∀ δ ∈ S, ρ < δ → ∀ j, (c δ j).1 < δ) :
    ∃ N₀ : ℕ, ∃ c₀ : ℕ → WithBot Index × Finset ℕ, ∃ E ⊆ S, IsStationary E ∧
      (∀ δ ∈ E, N δ = N₀) ∧ ∀ δ ∈ E, ∀ j < N₀, c δ j = c₀ j := by
  obtain ⟨N₀, hN₀⟩ :=
    exists_isStationary_inter_preimage_singleton_of_countable (isStationary_inter_Ioi hS ρ) N
  obtain ⟨c₀, E, hES, hE, hEc⟩ := exists_isStationary_forall_lt_eq hN₀ c N₀
    fun δ hδ j _ ↦ hc δ hδ.1.1 hδ.1.2 j
  exact ⟨N₀, c₀, E, fun δ hδ ↦ (hES hδ).1.1, hE, fun δ hδ ↦ (hES hδ).2, hEc⟩

/-- Finitely many basic sets shrink uniformly: for parameters `c₀ j`, `j < N`, there are one index
`γ` and one finite set `F` with `basic γ δ F ⊆ basic (c₀ j).1 δ (c₀ j).2` for every `j < N` and
every index `δ`. -/
theorem exists_forall_lt_basic_subset_basic (c₀ : ℕ → WithBot Index × Finset ℕ) (N : ℕ) :
    ∃ γ : Index, ∃ F : Finset ℕ, ∀ j < N, ∀ δ, basic γ δ F ⊆ basic (c₀ j).1 δ (c₀ j).2 := by
  obtain ⟨γ, hγ⟩ := exists_forall_lt_of_countable_towerLength
    (s := ⋃ j ∈ Iio N, {g : Index | (c₀ j).1 = g})
    ((finite_Iio N).countable.biUnion fun j _ ↦ Set.Subsingleton.countable fun a ha b hb ↦
      WithBot.coe_injective (ha.symm.trans hb))
  have hgγ (j : ℕ) (hj : j < N) : (c₀ j).1 ≤ γ := by
    cases h : (c₀ j).1 with
    | bot => exact bot_le
    | coe g => exact WithBot.coe_le_coe.2 (hγ g (mem_biUnion hj h)).le
  have hFfin : (⋃ j ∈ Iio N, (↑(c₀ j).2 ∪ (lowCotower (c₀ j).1 \ cotower γ))).Finite :=
    (finite_Iio N).biUnion fun j hj ↦ (Finset.finite_toSet _).union (by
      have := lowCotower_almostSubset (hgγ j hj)
      rwa [almostSubset_iff, lowCotower_coe] at this)
  have hF (j : ℕ) (hj : j < N) :
      ↑(c₀ j).2 ∪ (lowCotower (c₀ j).1 \ cotower γ) ⊆ (hFfin.toFinset : Set ℕ) := fun n hn ↦ by
    rw [Set.Finite.coe_toFinset]
    exact mem_biUnion hj hn
  exact ⟨γ, hFfin.toFinset, fun j hj δ ↦ basic_subset_basic (hgγ j hj)
    (fun n hn ↦ hF j hj (Or.inl hn)) (fun n hn ↦ hF j hj (Or.inr hn)) δ⟩

/-- **The main lemma.** Let `A` be a closed set of the countable power and
`p : ℕ → OnePoint FranklinRajagopalan`. If, for stationary many indices `δ`, the point
`fill p (index δ)` (each coordinate `∞` of `p` replaced by `δ`) lies outside `A`, then `p` is not
in the closure of `A` in the power of the one-point compactification.

For each such `δ` a basic neighbourhood of `fill p (index δ)` misses `A`. Above a bound `ρ` for
the index coordinates of `p` its lower bounds are regressive, so pressing down, it may be taken of
the same shape for stationary many `δ`, with one lower bound `γ` and one finite set `F`; the key
lemma, at the coordinates where `p` is `∞`, then gives a neighbourhood of `p` missing `A`. -/
theorem notMem_closure_image_of_isStationary {A : Set (ℕ → FranklinRajagopalan)}
    (hA : IsClosed A) (p : ℕ → OnePoint FranklinRajagopalan) {S : Set Index}
    (hS : IsStationary S) (hSA : ∀ δ ∈ S, fill p (index δ) ∉ A) :
    p ∉ closure ((fun x j ↦ (x j : OnePoint FranklinRajagopalan)) '' A) := by
  classical
  obtain ⟨ρ, hρ⟩ := exists_forall_eq_index_lt p
  -- for `δ ∈ S`, a basic neighbourhood of `fill p (index δ)` missing `A`
  have hnb (δ : Index) : ∃ N : ℕ, ∃ c : ℕ → WithBot Index × Finset ℕ,
      (∀ j, nbhdPred (fill p (index δ) j) (c j)) ∧
      (δ ∈ S → {x | ∀ j < N, x j ∈ nbhdSet (fill p (index δ) j) (c j)} ⊆ Aᶜ) := by
    by_cases hδ : δ ∈ S
    · obtain ⟨N, c, hc, hcA⟩ :=
        exists_nbhdSet_subset_of_mem_nhds (hA.isOpen_compl.mem_nhds (hSA δ hδ))
      exact ⟨N, c, hc, fun _ ↦ hcA⟩
    · exact ⟨0, fun _ ↦ (⊥, ∅), fun _ ↦ nbhdPred_bot_empty _, fun h ↦ absurd h hδ⟩
  choose N c hc hcA using hnb
  -- pressing down: one shape `N₀`, `c₀` on a stationary set `E ⊆ S`
  obtain ⟨N₀, c₀, E, hES, hE, hEN, hEc⟩ := exists_isStationary_subset_forall_eq hS ρ N c
    fun δ _ hρδ j ↦ fst_lt_of_nbhdPred_fill hρ hρδ (hc δ j)
  obtain ⟨δ₀, hδ₀⟩ := hE.nonempty
  -- one lower bound `γ` and one finite set `F` for the coordinates `j < N₀`
  obtain ⟨γ, F, hbasic⟩ := exists_forall_lt_basic_subset_basic c₀ N₀
  -- the key lemma, at the coordinates `j < N₀` where `p` is `∞`
  obtain ⟨K, hK, hKx⟩ := exists_isCompact_forall_exists_mem_basic hE.isCofinal γ F
    ((Finset.range N₀).filter fun j ↦ p j = ∞)
  -- a neighbourhood of `p` missing `A`
  let O : ℕ → Set (OnePoint FranklinRajagopalan) := fun j ↦
    (p j).elim ((↑) '' K)ᶜ fun y ↦ (↑) '' nbhdSet y (c₀ j)
  have hOo (j : ℕ) : IsOpen (O j) := by
    cases hpj : p j with
    | infty =>
      simp only [O, hpj, OnePoint.elim_infty]
      exact OnePoint.isOpen_compl_image_coe.2 ⟨hK.isClosed, hK⟩
    | coe y =>
      simp only [O, hpj, OnePoint.elim_some]
      exact OnePoint.isOpen_image_coe.2 (isOpen_nbhdSet _ _)
  have hpW : p ∈ (Iio N₀).pi O := fun j hj ↦ by
    cases hpj : p j with
    | infty =>
      simp only [O, hpj, OnePoint.elim_infty]
      exact OnePoint.infty_notMem_image_coe
    | coe y =>
      simp only [O, hpj, OnePoint.elim_some]
      refine mem_image_of_mem _ (mem_nbhdSet_self ?_)
      have h := hc δ₀ j
      rwa [fill_of_eq_coe hpj, hEc δ₀ hδ₀ j hj] at h
  intro hp
  obtain ⟨_, hzW, a, haA, rfl⟩ :=
    mem_closure_iff.1 hp _ (isOpen_set_pi (finite_Iio N₀) fun j _ ↦ hOo j) hpW
  obtain ⟨δ, hδE, hδ⟩ := hKx a fun j hj ↦ by
    obtain ⟨hjN, hpj⟩ := Finset.mem_filter.1 hj
    have := hzW j (Finset.mem_range.1 hjN)
    simp only [O, hpj, OnePoint.elim_infty] at this
    exact fun haK ↦ this (mem_image_of_mem _ haK)
  refine hcA δ (hES hδE) (fun j hj ↦ ?_) haA
  rw [hEN δ hδE] at hj
  rw [hEc δ hδE j hj]
  have hzj := hzW j hj
  cases hpj : p j with
  | infty =>
    rw [fill_of_eq_infty hpj, nbhdSet_index]
    exact hbasic j hj δ (hδ j (Finset.mem_filter.2 ⟨Finset.mem_range.2 hj, hpj⟩))
  | coe y =>
    rw [fill_of_eq_coe hpj]
    simp only [O, hpj, OnePoint.elim_some] at hzj
    exact OnePoint.coe_injective.mem_set_image.1 hzj

end TopologyByExample.FranklinRajagopalan

namespace TopologyByExample.FranklinRajagopalanPower

open FranklinRajagopalan

/-- **The countable power of the Franklin–Rajagopalan space is normal.** Two disjoint closed sets
`A` and `B` have disjoint closures in the compact Hausdorff power of the one-point
compactification: at a point `p` of both, for each index `δ` the point `fill p (index δ)` misses
`A` or misses `B`, so it misses one of them for stationary many `δ`, and then `p` is not in the
closure of that one. Disjoint neighbourhoods of the closures there restrict to disjoint
neighbourhoods of `A` and `B`. -/
instance instNormalSpace : NormalSpace (ℕ → FranklinRajagopalan) :=
  Continuous.normalSpace_of_disjoint_closure_image
    (f := fun x j ↦ (x j : OnePoint FranklinRajagopalan))
    (continuous_pi fun j ↦ OnePoint.continuous_coe.comp (continuous_apply j))
    fun A B hA hB hAB ↦ Set.disjoint_left.2 fun p hpA hpB ↦ by
      have huniv : IsStationary (univ : Set Index) := IsStationary.univ
      have hU : (univ : Set Index) =
          {δ | fill p (index δ) ∉ A} ∪ {δ | fill p (index δ) ∉ B} := by
        ext δ
        simp only [mem_univ, mem_union, mem_ofPred_eq, true_iff]
        by_contra h
        push Not at h
        exact Set.disjoint_left.1 hAB h.1 h.2
      rw [hU, isStationary_union_iff aleph0_lt_cof_index.ne'] at huniv
      rcases huniv with h | h
      · exact notMem_closure_image_of_isStationary hA p h (fun δ hδ ↦ hδ) hpA
      · exact notMem_closure_image_of_isStationary hB p h (fun δ hδ ↦ hδ) hpB

/-- **The sum of the countable power of the Franklin–Rajagopalan space with the one-point
compactification of the rational sequence topology is normal.** -/
theorem normalSpace_sum_onePoint :
    NormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) :=
  inferInstance

end TopologyByExample.FranklinRajagopalanPower

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.InjectiveMADCompact
section _Consolidated_007

/-!
# A countably tight nonsequential compact KC space

The injective labelling gives a countable test for compactness of closures.
Hence the compactification has countable tightness even at infinity. No
sequence of old points converges to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.InjectiveMAD

/-- The one-point compactification of the injectively labelled space. -/
abbrev Compactification := OnePoint Space

theorem compactSpace : CompactSpace Compactification := inferInstance

theorem kcSpace : KCSpace Compactification :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

theorem not_t2Space : ¬T2Space Compactification :=
  fun _ ↦ not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

theorem countablyTightSpace : CountablyTightSpace Compactification := by
  have : CountablyTightSpace Space := CompactHausdorff.sequential_countablyTight
  exact countablyTightSpace_onePoint_iff.mpr compact_closure_of_countable

theorem not_sequentialSpace : ¬SequentialSpace Compactification :=
  not_sequentialSpace_onePoint_of_seqCompactSpace not_compactSpace

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Compactification := by
  intro h
  have : SequentiallyDiscreteSpace Space := by
    refine ⟨fun u x hu ↦ ?_⟩
    exact (h.eventually_eq_of_tendsto _ _
      ((OnePoint.continuous_coe.tendsto x).comp hu)).mono
      fun _ he ↦ OnePoint.coe_injective he
  have : Finite Space := SequentiallyDiscreteSpace.finite
  exact not_compactSpace inferInstance

end TopologyByExample.InjectiveMAD

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.NovakCofiniteExtension
section _Consolidated_008

/-!
# TBE-OP-4939: a countably compact T₁ space whose square fails countable metacompactness

We disprove `FrontierMined.TransferProductCountablyMetacompact`. Adjoin an uncountable cofinite
space to Novák's countably compact space so that each nonempty open set has cofinite trace on
the added points. The result is T₁ (not Hausdorff) and countably compact, hence countably
metacompact. Its square contains Novák's square, which is not countably compact, as a closed
subspace, and every nonempty open set in the square has cofinite trace on the added diagonal;
for such a space countable metacompactness forces countable compactness (via open supersets with
empty intersection of a decreasing sequence of closed sets), a contradiction. The Hausdorff
version of the question is not settled here.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/
public section

open Set Filter Topology

namespace TopologyByExample.Spaces.NovakCofiniteExtension

/-- Uncountable cofinite space of cardinality `𝔠` adjoined to the base space. -/
public abbrev A := _root_.CofiniteTopology ℝ

/-- Cofinite-trace extension of a space `X` by an uncountable cofinite space. -/
@[expose] public def Extension (X : Type) := X ⊕ A

public instance (X : Type) : Nonempty (Extension X) :=
  inferInstanceAs (Nonempty (X ⊕ A))

variable {X : Type} [TopologicalSpace X]

/-- Inclusion of the base space into its cofinite extension. -/
public def base : X → Extension X := Sum.inl

/-- Inclusion of the cofinite points into the extension. -/
public def extra : A → Extension X := Sum.inr

public instance : TopologicalSpace (Extension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (U.Nonempty → (extra ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun ⟨x, hxs, hxt⟩ ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hs.2 ⟨x, hxs⟩).union (ht.2 ⟨x, hxt⟩)
  isOpen_sUnion T hT := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun s hs ↦ (hT s hs).1
    · rintro ⟨x, s, hs, hxs⟩
      exact ((hT s hs).2 ⟨x, hxs⟩).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hs)))

private theorem continuous_base : Continuous (base (X := X)) :=
  continuous_def.mpr fun _ h ↦ h.1

private theorem continuous_extra : Continuous (extra (X := X)) :=
  continuous_def.mpr fun _ h ↦ _root_.CofiniteTopology.isOpen_iff.mpr
    fun ⟨a, ha⟩ ↦ h.2 ⟨extra a, ha⟩

private theorem closedEmbedding_base : IsClosedEmbedding (base (X := X)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base
    Sum.inl_injective fun s hs ↦ ?_
  rw [← isOpen_compl_iff]
  constructor
  · have hinj : Function.Injective (base (X := X)) := Sum.inl_injective
    rw [preimage_compl, preimage_image_eq _ hinj]
    exact hs.isOpen_compl
  · intro _
    change (Sum.inr ⁻¹' ((Sum.inl : X → X ⊕ A) '' s)ᶜ)ᶜ.Finite
    rw [preimage_compl, compl_compl, preimage_inr_image_inl]
    exact finite_empty

public instance [T1Space X] : T1Space (Extension X) where
  t1 z := by
    rw [← isOpen_compl_iff]
    constructor
    · rw [preimage_compl]
      exact ((subsingleton_singleton (a := z)).preimage Sum.inl_injective).isClosed.isOpen_compl
    · rw [preimage_compl, compl_compl]
      exact fun _ ↦ ((subsingleton_singleton (a := z)).preimage Sum.inr_injective).finite

public instance [CountablyCompactSpace X] : CountablyCompactSpace (Extension X) := by
  have hcover : range (base (X := X)) ∪ range extra = univ := range_inl_union_range_inr
  rw [← isCountablyCompact_univ_iff, ← hcover, ← image_univ, ← image_univ]
  exact (CountablyCompactSpace.isCountablyCompact_univ.image continuous_base).union
    (isCompact_univ.image continuous_extra).isCountablyCompact

private theorem finite_compl_diagonal {U : Set (Extension X × Extension X)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ((fun a ↦ (extra a, extra a)) ⁻¹' U)ᶜ.Finite := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hne
  obtain ⟨V, W, hV, hW, hx, hy, hVW⟩ := isOpen_prod_iff.mp hU x y hxy
  refine ((hV.2 ⟨x, hx⟩).union (hW.2 ⟨y, hy⟩)).subset ?_
  intro a ha
  simp only [mem_union, mem_compl_iff, mem_preimage] at *
  by_contra! h
  exact ha (hVW ⟨h.1, h.2⟩)

private theorem countablyCompact_of_cofinite_traces {Y : Type} [TopologicalSpace Y]
    [CountablyMetacompactSpace Y] (d : A → Y)
    (hd : ∀ U : Set Y, IsOpen U → U.Nonempty → (d ⁻¹' U)ᶜ.Finite) :
    CountablyCompactSpace Y := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  by_contra! h
  let F (n : ℕ) := closure (u '' Ici n)
  have hempty : ⋂ n, F n = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
    h y (mem_univ y) (mapClusterPt_atTop_iff_forall_mem_closure.mpr (mem_iInter.mp hy))
  have hanti : Antitone F := fun _ _ hij ↦ closure_mono (image_mono (Ici_subset_Ici.mpr hij))
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun _ ↦ isClosed_closure) hanti hempty
  have hfin (n : ℕ) : (d ⁻¹' G n)ᶜ.Finite :=
    hd _ (hGo n) ⟨u n, hFG n (subset_closure (mem_image_of_mem _ (self_mem_Ici (a := n))))⟩
  have : Uncountable A := _root_.CofiniteTopology.of.injective.uncountable
  apply not_countable_univ (α := A)
  apply (countable_iUnion (fun n ↦ (hfin n).countable)).mono
  intro a _
  by_contra ha
  have haG : d a ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
    by_contra fun hn ↦ ha (mem_iUnion.mpr ⟨n, hn⟩)
  exact (hG ▸ haG : d a ∈ (∅ : Set Y))

/-- The cofinite-trace extension of Novák's space. -/
public abbrev Space : Type := Extension NovakSpace.Carrier

/-- `Space` is `T₁`. -/
public theorem t1Space : T1Space Space := inferInstance

/-- `Space` is countably compact. -/
public theorem countablyCompactSpace : CountablyCompactSpace Space := inferInstance

/-- The square of `Space` is not countably metacompact. -/
public theorem not_countablyMetacompactSpace_square :
    ¬ CountablyMetacompactSpace (Space × Space) := by
  intro h
  have : CountablyCompactSpace (Space × Space) :=
    countablyCompact_of_cofinite_traces (fun a ↦ (extra a, extra a))
      fun _ ↦ finite_compl_diagonal
  exact NovakSpace.not_countablyCompactSpace_square
    (closedEmbedding_base.prodMap closedEmbedding_base).countablyCompactSpace

/-- A countably compact T₁ space can have a square that fails countable metacompactness. -/
public theorem exists_t1_counterexample :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T1Space Y ∧ CountablyCompactSpace Y ∧
      ¬ CountablyMetacompactSpace (Y × Y) :=
  ⟨Space, inferInstance, t1Space, countablyCompactSpace, not_countablyMetacompactSpace_square⟩

end TopologyByExample.Spaces.NovakCofiniteExtension

end

end _Consolidated_008
