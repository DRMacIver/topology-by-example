/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.TwinPoints

/-!
# `TopologyByExample.Spaces.CocountableFibreProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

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
