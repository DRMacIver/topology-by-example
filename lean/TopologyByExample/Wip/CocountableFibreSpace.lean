/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LadderSystemSpace
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.OrderIntervals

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
