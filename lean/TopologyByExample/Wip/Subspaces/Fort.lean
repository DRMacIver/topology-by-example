/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortPlank
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.DiscreteFamilyExpansions
public import TopologyByExample.Theorems.SeparationMore

/-!
# Two edges of the deleted Fort plank

Open neighbourhoods of the points of the countable edge contain a whole column
of grid points. Its limit lies on the other edge. This obstructs pseudonormality,
collectionwise Hausdorffness and countable paracompactness simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample.SubspaceExperiment.DeletedFort

private abbrev D := WithDiscreteTopology ℝ

/-- Remove the corner of the product of the convergent sequence and the uncountable Fort space. -/
abbrev plank : Set (OnePoint ℕ × OnePoint (WithDiscreteTopology ℝ)) := {(∞, ∞)}ᶜ

/-- The inclusion is proper, open and dense. -/
theorem inclusion : plank ≠ univ ∧ IsOpen plank ∧ Dense plank := by
  refine ⟨(ne_univ_iff_exists_notMem _).mpr ⟨(∞, ∞), fun h ↦ h rfl⟩,
    isClosed_singleton.isOpen_compl, dense_compl_singleton_iff_not_open.mpr ?_⟩
  intro h
  apply FortSpaces.not_isOpen_singleton_infty (X := ℕ)
  convert h.preimage (continuous_id.prodMk (continuous_const (y := (∞ : OnePoint D)))) using 1
  ext x
  exact ⟨fun hx ↦ Prod.ext hx rfl, fun hx ↦ congrArg Prod.fst hx⟩

private def row (n : ℕ) (y : OnePoint D) : plank :=
  ⟨(n, y), fun h ↦ coe_ne_infty n (congrArg Prod.fst h)⟩

private def col (a : D) (x : OnePoint ℕ) : plank :=
  ⟨(x, a), fun h ↦ coe_ne_infty a (congrArg Prod.snd h)⟩

private def left (n : ℕ) : plank := row n ∞
private def right (a : D) : plank := col a ∞

private theorem left_closed : IsClosedEmbedding left := by
  refine ⟨.of_comp continuous_of_discreteTopology
    (continuous_fst.comp continuous_subtypeVal) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range left = {x : plank | x.val.2 = ∞} := by
    ext ⟨⟨n, a⟩, hx⟩
    constructor
    · rintro ⟨m, h⟩
      exact congrArg (fun p : plank ↦ p.val.2) h.symm
    · rintro (h : a = ∞)
      subst a
      cases n with
      | infty => exact (hx rfl).elim
      | coe m => exact ⟨m, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

private theorem right_closed : IsClosedEmbedding right := by
  refine ⟨.of_comp continuous_of_discreteTopology
    (continuous_snd.comp continuous_subtypeVal) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range right = {x : plank | x.val.1 = ∞} := by
    ext ⟨⟨n, a⟩, hx⟩
    constructor
    · rintro ⟨b, h⟩
      exact congrArg (fun p : plank ↦ p.val.1) h.symm
    · rintro (h : n = ∞)
      subst n
      cases a with
      | infty => exact (hx rfl).elim
      | coe b => exact ⟨b, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)

private theorem edges_ne (n : ℕ) (a : D) : left n ≠ right a :=
  fun h ↦ coe_ne_infty n (congrArg (fun x : plank ↦ x.val.1) h)

private theorem column {U : ℕ → Set plank} (hU : ∀ n, IsOpen (U n) ∧ left n ∈ U n) :
    ∃ a : D, ∀ V ∈ 𝓝 (right a), ∀ᶠ n in atTop, (U n ∩ V).Nonempty := by
  let bad (n : ℕ) := {a : D | row n a ∉ U n}
  have hbad (n : ℕ) : (bad n).Countable := by
    have hr : Continuous (row n) := (continuous_const.prodMk continuous_id).subtype_mk _
    have ht := (OnePoint.continuous_iff_from_discrete _).mp hr
    exact (eventually_cofinite.mp (ht.eventually
      ((hU n).1.mem_nhds (hU n).2))).countable
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, bad n := by
    by_contra! hall
    exact DiscreteReals.not_countable
      (countable_univ_iff.mp ((countable_iUnion hbad).mono fun b _ ↦ hall b))
  have hc : Continuous (col a) := (continuous_id.prodMk continuous_const).subtype_mk _
  refine ⟨a, fun V hv ↦ ((OnePoint.continuous_iff_from_nat _).mp hc).eventually hv |>.mono ?_⟩
  exact fun n hn ↦ ⟨row n a, Classical.byContradiction fun h ↦ ha (mem_iUnion.mpr ⟨n, h⟩), hn⟩

/-- The two closed edges cannot be separated even though one is countable. -/
theorem not_pseudonormal : ¬PseudonormalSpace plank := by
  intro h
  have hd : Disjoint (range left) (range right) := by
    apply Set.disjoint_left.mpr
    rintro x ⟨n, rfl⟩ ⟨a, he⟩
    exact edges_ne n a he.symm
  obtain ⟨U, V, hu, hv, hlu, hrv, huv⟩ := h.out (countable_range left)
    left_closed.isClosed_range right_closed.isClosed_range hd
  obtain ⟨a, ha⟩ := column (U := fun _ ↦ U) fun n ↦ ⟨hu, hlu (mem_range_self n)⟩
  obtain ⟨_, x, hx, hx'⟩ := (ha V (hv.mem_nhds (hrv (mem_range_self a)))).exists
  exact Set.disjoint_left.mp huv hx hx'

/-- Even the points of the closed discrete union of the two edges cannot be separated. -/
theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace plank := by
  intro h
  let E := range left ∪ range right
  have hl := left_closed.isClosed_range
  have hr := right_closed.isClosed_range
  obtain ⟨U, ho, hm, hp⟩ := h.expand E (hl.union hr)
    (left_closed.isInducing.isDiscrete_range.union right_closed.isInducing.isDiscrete_range hl hr)
  let i (n : ℕ) : E := ⟨left n, Or.inl (mem_range_self n)⟩
  obtain ⟨a, ha⟩ := column (U := fun n ↦ U (i n)) fun n ↦ ⟨ho _, hm _⟩
  let j : E := ⟨right a, Or.inr (mem_range_self a)⟩
  obtain ⟨n, x, hx, hx'⟩ := (ha (U j) ((ho j).mem_nhds (hm j))).exists
  exact Set.disjoint_left.mp (hp (show i n ≠ j from fun he ↦
    edges_ne n a (congrArg Subtype.val he))) hx hx'

/-- Any open expansion of the countable edge fails to be locally finite. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace plank := by
  intro h
  obtain ⟨U, hU, hf⟩ := exists_locallyFinite_expansion left_closed.injective fun _ hs ↦
    isClosed_of_subset_discrete_closed hs left_closed.isInducing.isDiscrete_range
      left_closed.isClosed_range
  obtain ⟨a, ha⟩ := column hU
  obtain ⟨V, hv, hfin⟩ := hf (right a)
  exact (ha V hv).frequently (by
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.eventually_cofinite_notMem)

private theorem open_window {A : Type} [TopologicalSpace A] [DiscreteTopology A] (x : OnePoint A) :
    IsOpen {y : OnePoint A | x = ∞ ∨ x = y} := by
  cases x with
  | infty =>
    convert isOpen_univ (X := OnePoint A) using 1
    exact eq_univ_of_forall fun _ ↦ Or.inl rfl
  | coe a =>
    convert FortSpaces.isOpen_singleton_coe a using 1
    ext y
    exact ⟨fun h ↦ (h.resolve_left (coe_ne_infty a)).symm, fun h ↦ Or.inr (Eq.symm h)⟩

/-- Fixing the finite coordinates of each point gives a point-finite neighbourhood assignment. -/
theorem metacompact : MetacompactSpace plank := by
  let O (x : plank) : Set plank := {y | (x.val.1 = ∞ ∨ x.val.1 = y.val.1) ∧
    (x.val.2 = ∞ ∨ x.val.2 = y.val.2)}
  refine metacompactSpace_of_pointFinite_nhds (O := O) (fun x ↦ ⟨?_, Or.inr rfl, Or.inr rfl⟩)
    fun y ↦ ?_
  · exact ((open_window x.val.1).preimage (continuous_fst.comp continuous_subtypeVal)).inter
      ((open_window x.val.2).preimage (continuous_snd.comp continuous_subtypeVal))
  · exact (((finite_singleton y.val.1).insert ∞).prod
      ((finite_singleton y.val.2).insert ∞)).preimage Subtype.val_injective.injOn

/-- The uncountable edge is a closed discrete set of size continuum. -/
theorem closed_discrete_continuum :
    ∃ s : Set plank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨_, right_closed.isClosed_range, right_closed.isInducing.isDiscrete_range, ?_⟩
  rw [Cardinal.mk_range_eq _ right_closed.injective,
    Cardinal.mk_congr (WithTopology.equiv ℝ ⊥), Cardinal.mk_real]

/-- The deleted plank also fails to be realcompact. -/
theorem not_realcompact : ¬RealcompactSpace plank :=
  let : Uncountable D := ⟨DiscreteReals.not_countable⟩
  FortPlank.not_realcompact

end TopologyByExample.SubspaceExperiment.DeletedFort
