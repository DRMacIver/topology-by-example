/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MaximalIdealRefinement
public import TopologyByExample.Theorems.TinyBundle043
import TopologyByExample.Operators.TraceIdeals
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.TorontoStudyFibres

/-!
# Two widely connected refinements

Let `X` be a connected space in which every connected subset is dense or nowhere dense. This
holds in an indecomposable continuum, and it passes to extensions in which the space is open and
dense. We study two refinements of `X` by a maximal codense ideal.

For the *separable refinement* the ideal contains the complement of a countable dense set. For the
*metacompact refinement* it contains the complements of the members of a point-finite family with
one set for each point of `X`. Such a family arises from a function that labels the points by
finite sets of points and has dense fibres.

## Main statements

* `TopologyByExample.ConnectedDichotomySpace`: connected subsets are dense or nowhere dense.
* `TopologyByExample.SeparableRefinement`, `TopologyByExample.MetacompactRefinement`.
* `TopologyByExample.MetacompactRefinement.metacompactSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

open IdealRefinement (Codense mem_mono union_mem empty_mem)

/-! ### Spaces whose connected subsets are dense or nowhere dense -/

/-- Every connected subset is dense or nowhere dense. -/
class ConnectedDichotomySpace (X : Type u) [TopologicalSpace X] : Prop where
  /-- A connected subset is nowhere dense or dense. -/
  isNowhereDense_or_dense : ∀ A : Set X, IsPreconnected A → IsNowhereDense A ∨ Dense A

section Dichotomy

variable {X : Type u} [TopologicalSpace X]

/-- Indecomposable continua satisfy the dichotomy. -/
theorem IndecomposableSpace.connectedDichotomySpace [CompactSpace X] [T2Space X]
    [PreconnectedSpace X] (h : IndecomposableSpace X) : ConnectedDichotomySpace X := by
  refine ⟨fun A hA ↦ or_iff_not_imp_right.2 fun hd ↦ ?_⟩
  exact (h.isNowhereDense isClosed_closure.isCompact hA.closure
    fun hc ↦ hd (dense_iff_closure_eq.2 hc)).mono subset_closure

/-- Widely connected `T₁` spaces without isolated points satisfy the dichotomy. -/
theorem WidelyConnectedSpace.connectedDichotomySpace [T1Space X] [PerfectSpace X]
    [WidelyConnectedSpace X] : ConnectedDichotomySpace X := by
  refine ⟨fun A hA ↦ ?_⟩
  by_cases hs : A.Subsingleton
  · have : DiscreteTopology A := by
      have := hs.coe_sort
      infer_instance
    exact .inl isNowhereDense_of_discreteTopology
  · exact .inr (WidelyConnectedSpace.dense_of_preconnected A hA hs)

/-- The dichotomy passes from `K` to a space `Y` that maps to `K`, if an open dense subset `H`
of `Y` is a full preimage and is embedded in `K` as an open set. -/
theorem ConnectedDichotomySpace.of_continuous {K Y : Type*} [TopologicalSpace K]
    [TopologicalSpace Y] [ConnectedDichotomySpace K] {q : Y → K} (hq : Continuous q) {H : Set Y}
    (hHd : Dense H) (hopen : ∀ U : Set Y, IsOpen U → U ⊆ H → IsOpen (q '' U))
    (hinj : ∀ x ∈ H, ∀ y, q y = q x → y = x) (hH : IsOpen H) : ConnectedDichotomySpace Y := by
  refine ⟨fun A hA ↦ ?_⟩
  rcases ConnectedDichotomySpace.isNowhereDense_or_dense _ (hA.image q hq.continuousOn) with h | h
  · refine .inl (not_nonempty_iff_eq_empty.1 fun hne ↦ ?_)
    have hne' := hHd.inter_open_nonempty _ isOpen_interior hne
    have ho := hopen (interior (closure A) ∩ H) (isOpen_interior.inter hH) inter_subset_right
    have hs : q '' (interior (closure A) ∩ H) ⊆ closure (q '' A) := by
      rintro _ ⟨x, hx, rfl⟩
      exact image_closure_subset_closure_image hq (mem_image_of_mem _ (interior_subset hx.1))
    exact ((hne'.image q).mono (interior_maximal hs ho)).ne_empty h
  · refine .inr (dense_iff_inter_open.2 fun U hU hne ↦ ?_)
    obtain ⟨x, hx, hxH⟩ := hHd.inter_open_nonempty U hU hne
    obtain ⟨_, ⟨z, hz, hzx⟩, a, ha, haz⟩ := h.inter_open_nonempty _
      (hopen _ (hU.inter hH) inter_subset_right) ⟨q x, x, ⟨hx, hxH⟩, rfl⟩
    exact ⟨a, hinj z hz.2 a (haz.trans hzx.symm) ▸ hz.1, ha⟩

/-- The dichotomy is a topological property. -/
theorem ConnectedDichotomySpace.of_isOpen [ConnectedDichotomySpace X] {H : Set X}
    (hH : IsOpen H) : ConnectedDichotomySpace H :=
  .of_continuous continuous_subtypeVal dense_univ
    (fun U hU _ ↦ hH.isOpenMap_subtypeVal U hU) (fun _ _ _ ↦ Subtype.ext) isOpen_univ

end Dichotomy

/-! ### Size of open sets -/

/-- Nonempty open sets of a connected Tychonoff space with two points have at least the power of
the continuum. -/
theorem continuum_le_mk_of_isOpen {X : Type u} [TopologicalSpace X] [T35Space X]
    [PreconnectedSpace X] [Nontrivial X] {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    𝔠 ≤ #U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨z, hz⟩ := exists_ne x
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x (U \ {z})ᶜ
    (hU.sdiff isClosed_singleton).isClosed_compl (fun h ↦ h ⟨hx, fun h ↦ hz h.symm⟩)
  have hz1 : f z = 1 := h1 fun h ↦ h.2 rfl
  have hsub : Iio (1 : unitInterval) ⊆ f '' U := by
    intro t ht
    obtain ⟨y, -, rfl⟩ := isPreconnected_univ.intermediate_value (mem_univ x) (mem_univ z)
      hf.continuousOn (show t ∈ Icc (f x) (f z) by
        rw [h0, hz1]; exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩)
    refine ⟨y, by_contra fun hy ↦ ne_of_lt (mem_Iio.1 ht) ?_, rfl⟩
    exact h1 fun h ↦ hy h.1
  have h2 : 𝔠 ≤ #(Iio (1 : unitInterval)) := by
    rw [← mk_Ico_real (zero_lt_one' ℝ)]
    exact mk_le_of_injective
      (f := fun t ↦ ⟨⟨t.val, t.property.1, t.property.2.le⟩, t.property.2⟩) fun s t h ↦
      Subtype.ext (congrArg (fun u : Iio (1 : unitInterval) ↦ (u : ℝ)) h)
  have h3 := (lift_le.{u}.2 (h2.trans (mk_le_mk_of_subset hsub))).trans (mk_image_le_lift (s := U))
  simpa using h3

/-! ### The separable refinement -/

section Separable

variable (X : Type u) [TopologicalSpace X]

/-- A maximal codense ideal that contains the complement of a countable set, if there is one. -/
noncomputable def separableIdeal : Order.Ideal (Set X) :=
  open Classical in
  if h : ∃ M : Order.Ideal (Set X), IsMaxCodense M ∧ ∃ D : Set X, D.Countable ∧ Dᶜ ∈ M
  then h.choose else ⊥

variable {X}

/-- The complement of a dense set is in some maximal codense ideal. -/
theorem exists_isMaxCodense_compl_mem {D : Set X} (hD : Dense D) :
    ∃ M : Order.Ideal (Set X), IsMaxCodense M ∧ Dᶜ ∈ M := by
  obtain ⟨M, hM, h⟩ := exists_isMaxCodense (I := .principal Dᶜ) fun E hE U hU hne ↦ by
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty U hU hne
    exact ⟨x, hx, fun h ↦ hE h hxD⟩
  exact ⟨M, h, hM Order.Ideal.mem_principal_self⟩

variable (X)

/-- In a separable space the ideal exists. -/
theorem separableIdeal_spec [SeparableSpace X] : IsMaxCodense (separableIdeal X) ∧
    ∃ D : Set X, D.Countable ∧ Dᶜ ∈ separableIdeal X := by
  have h : ∃ M : Order.Ideal (Set X), IsMaxCodense M ∧ ∃ D : Set X, D.Countable ∧ Dᶜ ∈ M := by
    obtain ⟨D, hD, hd⟩ := exists_countable_dense X
    obtain ⟨M, hM, h⟩ := exists_isMaxCodense_compl_mem hd
    exact ⟨M, hM, D, hD, h⟩
  rw [separableIdeal, dite_eq_left h]
  exact h.choose_spec

/-- The refinement of `X` by a maximal codense ideal that contains the complement of a countable
set. -/
abbrev SeparableRefinement : Type u := LocalRefinement fun _ : X ↦ separableIdeal X

end Separable

/-! ### The metacompact refinement -/

section Metacompact

variable (X : Type u) [TopologicalSpace X]

/-- A maximal codense ideal with the complements of a point-finite family indexed by the points,
if there is one. -/
noncomputable def labelIdeal : Order.Ideal (Set X) :=
  open Classical in
  if h : ∃ M : Order.Ideal (Set X), IsMaxCodense M ∧
      ∃ f : X → Finset X, ∀ x, {y | x ∉ f y} ∈ M
  then h.choose else ⊥

/-- Some labelling of the points by finite sets of points has dense fibres. -/
theorem exists_dense_labelling [T35Space X] [SecondCountableTopology X] [PreconnectedSpace X]
    [Nontrivial X] : ∃ f : X → Finset X, ∀ s, Dense (f ⁻¹' {s}) := by
  let B := {U : countableBasis X // U.val.Nonempty}
  have h1 : #(B × Finset X) ≤ 𝔠 := by
    have hB : #B ≤ ℵ₀ := mk_le_aleph0
    have hi : Infinite X := by
      have := continuum_le_mk_of_isOpen (X := X) isOpen_univ univ_nonempty
      rw [mk_univ] at this
      exact infinite_iff.2 (aleph0_le_continuum.trans this)
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' (hB.trans aleph0_le_continuum)
      cardinal_mk_le_continuum_of_secondCountable_t0).trans (mul_eq_self aleph0_le_continuum).le
  obtain ⟨δ, hδ, hmem⟩ := TorontoStudy.distinct_choices (fun p : B × Finset X ↦ p.1.val.val) fun p ↦
    h1.trans (continuum_le_mk_of_isOpen (isOpen_of_mem_countableBasis p.1.val.property)
      p.1.property)
  refine ⟨fun y ↦ open Classical in if h : ∃ p, δ p = y then h.choose.2 else ∅, fun s ↦ ?_⟩
  refine (isBasis_countableBasis X).dense_iff.2 fun U hU hne ↦ ?_
  let p : B × Finset X := (⟨⟨U, hU⟩, hne⟩, s)
  refine ⟨δ p, hmem p, ?_⟩
  have h : ∃ p', δ p' = δ p := ⟨p, rfl⟩
  simp only [mem_preimage, dite_eq_left h, mem_singleton_iff]
  rw [hδ h.choose_spec]

/-- In a connected separable metrizable space with two points the ideal exists. -/
theorem labelIdeal_spec [T35Space X] [SecondCountableTopology X] [PreconnectedSpace X]
    [Nontrivial X] : IsMaxCodense (labelIdeal X) ∧
      ∃ f : X → Finset X, ∀ x, {y | x ∉ f y} ∈ labelIdeal X := by
  have h : ∃ M : Order.Ideal (Set X), IsMaxCodense M ∧
      ∃ f : X → Finset X, ∀ x, {y | x ∉ f y} ∈ M := by
    classical
    obtain ⟨f, hf⟩ := exists_dense_labelling X
    let I : Order.Ideal (Set X) :=
      { carrier := {E | ∃ s : Finset X, E ⊆ {y | ¬s ⊆ f y}}
        lower' := fun A B h ⟨s, hs⟩ ↦ ⟨s, h.trans hs⟩
        nonempty' := ⟨∅, ∅, empty_subset _⟩
        directed' := by
          rintro A ⟨s, hs⟩ B ⟨t, ht⟩
          exact ⟨A ∪ B, ⟨s ∪ t, union_subset
            (fun y hy h ↦ hs hy (Finset.union_subset_left h))
            fun y hy h ↦ ht hy (Finset.union_subset_right h)⟩,
            subset_union_left, subset_union_right⟩ }
    obtain ⟨M, hIM, hM⟩ := exists_isMaxCodense (I := I) (by
      rintro E ⟨s, hs⟩ U hU hne
      obtain ⟨x, hx, hxs⟩ := (hf s).inter_open_nonempty U hU hne
      exact ⟨x, hx, fun h ↦ hs h (mem_singleton_iff.1 hxs).ge⟩)
    exact ⟨M, hM, f, fun x ↦ hIM ⟨{x}, fun y hy h ↦ hy (h (Finset.mem_singleton_self x))⟩⟩
  rw [labelIdeal, dite_eq_left h]
  exact h.choose_spec

/-- The refinement of `X` by a maximal codense ideal that contains the complements of the members
of a point-finite family indexed by the points of `X`. -/
abbrev MetacompactRefinement : Type u := LocalRefinement fun _ : X ↦ labelIdeal X

end Metacompact

/-! ### Properties of the separable refinement -/

namespace SeparableRefinement

open LocalRefinement

variable (X : Type u) [TopologicalSpace X]

/-- The standing assumptions hold without exceptional points. -/
theorem isLocal [SeparableSpace X] :
    IsLocal (fun _ : X ↦ separableIdeal X) (separableIdeal X) ∅ :=
  .const (separableIdeal_spec X).1

/-- The separable refinement is separable. -/
theorem separableSpace [SeparableSpace X] : SeparableSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  exact (isLocal X).separableSpace hD hDM

/-- The separable refinement of a Hausdorff space without isolated points is anticompact. -/
theorem anticompactSpace [T2Space X] [PerfectSpace X] [SeparableSpace X] :
    AnticompactSpace (SeparableRefinement X) :=
  LocalRefinement.anticompactSpace fun S hS ↦ by
    obtain ⟨N, hNS, hN, hnd⟩ := exists_infinite_isNowhereDense hS
    exact ⟨N, hNS, hN, fun _ ↦ (separableIdeal_spec X).1.mem_of_isNowhereDense hnd⟩

/-- The separable refinement is countably tight. -/
theorem countablyTightSpace [SeparableSpace X] : CountablyTightSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.2 hxA, countable_singleton x, subset_closure rfl⟩
  refine ⟨A ∩ toBase ⁻¹' D, inter_subset_left,
    (hD.preimage toBase.injective).mono inter_subset_right, ?_⟩
  rw [← inter_union_compl A (toBase ⁻¹' D), closure_union] at hx
  refine hx.resolve_right fun h ↦ hxA ?_
  have : IsClosed (A ∩ (toBase ⁻¹' D)ᶜ) := by
    have := isClosed_of_mem (J := fun _ : X ↦ separableIdeal X)
      (E := toBase (J := fun _ : X ↦ separableIdeal X) '' (A ∩ (toBase ⁻¹' D)ᶜ))
      fun _ _ ↦ mem_mono hDM (image_subset_iff.2 fun y hy ↦ hy.2)
    rwa [toBase.injective.preimage_image] at this
  exact (this.closure_eq ▸ h).1

/-- A countable set with complement in the maximal ideal gives increasing members of the ideal that
cover the space. -/
theorem _root_.TopologyByExample.IsMaxCodense.exists_cover [T1Space X] [PerfectSpace X]
    {M : Order.Ideal (Set X)} (hM : IsMaxCodense M) {D : Set X} (hD : D.Countable) (hDM : Dᶜ ∈ M) :
    ∃ E : ℕ → Set X, (∀ n, E n ∈ M) ∧ Monotone E ∧ ⋃ n, E n = univ := by
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.1 hD
  have hs : ∀ S : Set X, S.Finite → S ∈ M := fun S hS ↦ by
    have := hS.to_subtype
    have : DiscreteTopology S := inferInstance
    exact hM.mem_of_isNowhereDense isNowhereDense_of_discreteTopology
  refine ⟨fun n ↦ Dᶜ ∪ (D ∩ e ⁻¹' Iio n), fun n ↦ union_mem hDM (hs _ ?_), fun m n hmn ↦ ?_, ?_⟩
  · exact Finite.of_finite_image ((finite_Iio n).subset (image_subset_iff.2 fun x hx ↦ hx.2))
      (he.mono inter_subset_left)
  · exact union_subset_union_right _ fun x hx ↦ ⟨hx.1, hx.2.trans_le hmn⟩
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨e x + 1, ?_⟩
    by_cases hx : x ∈ D
    · exact .inr ⟨hx, Nat.lt_succ_self _⟩
    · exact .inl hx

/-- The separable refinement of a `T₁` space without isolated points is countably metacompact. -/
theorem countablyMetacompactSpace [T1Space X] [PerfectSpace X] [SeparableSpace X] :
    CountablyMetacompactSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  obtain ⟨E, hE, hm, hc⟩ := (separableIdeal_spec X).1.exists_cover X hD hDM
  exact (isLocal X).countablyMetacompactSpace hE hm hc (by simp)

/-- The separable refinement of a `T₁` space without isolated points is meagre in itself. -/
theorem isMeagre_univ [T1Space X] [PerfectSpace X] [SeparableSpace X] :
    IsMeagre (univ : Set (SeparableRefinement X)) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  obtain ⟨E, hE, hm, hc⟩ := (separableIdeal_spec X).1.exists_cover X hD hDM
  exact (isLocal X).isMeagre_univ hE hc

variable [ConnectedDichotomySpace X] [SeparableSpace X]

/-- The separable refinement is biconnected. -/
theorem biconnectedSpace [T1Space X] [PreconnectedSpace X] :
    BiconnectedSpace (SeparableRefinement X) :=
  (isLocal X).biconnectedSpace ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_empty

/-- The separable refinement has no dispersion point. -/
theorem not_hasDispersionPoint [T1Space X] [PreconnectedSpace X] [Nontrivial X] :
    ¬HasDispersionPoint (SeparableRefinement X) :=
  (isLocal X).not_hasDispersionPoint ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_empty

/-- The separable refinement has a countable dispersion set. -/
theorem hasCountableDispersionSet [T1Space X] :
    HasCountableDispersionSet (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  exact (isLocal X).hasCountableDispersionSet ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_empty hD hDM

end SeparableRefinement

/-- Outside every countable set there is an injective sequence all of whose tails are dense. -/
def HasEscapingDenseSequences (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, D.Countable → ∃ q : ℕ → X, Function.Injective q ∧ (∀ n, q n ∉ D) ∧
    ∀ n, Dense (q '' Ici n)

/-- In a second countable `T₁` space whose nonempty open sets are uncountable, dense sequences
escape from every countable set. -/
theorem hasEscapingDenseSequences {X : Type u} [TopologicalSpace X] [T1Space X]
    [SecondCountableTopology X] [Nonempty X] (hu : ∀ U : Set X, IsOpen U → U.Nonempty →
      ¬U.Countable) : HasEscapingDenseSequences X := by
  intro D hD
  have hd : ∀ C : Set X, C.Countable → Dense Cᶜ := fun C hC ↦ dense_iff_inter_open.2
    fun U hU hne ↦ by
      by_contra hn
      rw [not_nonempty_iff_eq_empty, ← sdiff_eq, sdiff_eq_empty] at hn
      exact hu U hU hne (hC.mono hn)
  have : Nonempty (Dᶜ : Set X) := (hd D hD).nonempty.to_subtype
  have : PerfectSpace (Dᶜ : Set X) := by
    refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
    rw [← mem_closure_iff_nhdsWithin_neBot]
    refine mem_closure_iff.2 fun O hO hxO ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hO
    have hne : (W \ {x.val}).Nonempty := by
      by_contra hn
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
      exact hu W hW ⟨x, hxO⟩ ((countable_singleton _).mono hn)
    obtain ⟨y, hy, hyD⟩ := (hd D hD).inter_open_nonempty _ (hW.sdiff isClosed_singleton) hne
    exact ⟨⟨y, hyD⟩, hy.1, fun h ↦ hy.2 (congrArg Subtype.val h)⟩
  obtain ⟨q, hq, hqd⟩ := exists_seq_dense_tails (Dᶜ : Set X)
  refine ⟨fun n ↦ q n, Subtype.val_injective.comp hq, fun n ↦ (q n).property, fun n ↦ ?_⟩
  have := (hd D hD).denseRange_subtypeVal.dense_image continuous_subtypeVal (hqd n)
  rwa [image_image] at this

/-- The property passes to a space in which the given space is densely embedded. -/
theorem HasEscapingDenseSequences.of_dense {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : HasEscapingDenseSequences X) {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (hd : DenseRange f) : HasEscapingDenseSequences Y := by
  intro D hD
  obtain ⟨q, hq, hqD, hqd⟩ := h _ (hD.preimage hi)
  refine ⟨f ∘ q, hi.comp hq, hqD, fun n ↦ ?_⟩
  rw [image_comp]
  exact hd.dense_image hf (hqd n)

namespace SeparableRefinement

open LocalRefinement

variable {X : Type u} [TopologicalSpace X] [SeparableSpace X]

/-- The separable refinement is not countably paracompact. -/
theorem not_countablyParacompactSpace [Nonempty X] (h : HasEscapingDenseSequences X) :
    ¬CountablyParacompactSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  obtain ⟨q, hq, hqD, hqd⟩ := h D hD
  exact (isLocal X).not_countablyParacompactSpace hq
    (fun _ ↦ mem_mono hDM (range_subset_iff.2 hqD)) hqd

/-- The separable refinement is not semiregular. -/
theorem not_semiregularSpace [Nonempty X] (h : HasEscapingDenseSequences X) :
    ¬SemiregularSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  obtain ⟨q, hq, hqD, hqd⟩ := h D hD
  exact (isLocal X).not_semiregularSpace (mem_mono hDM (range_subset_iff.2 hqD))
    ((hqd 0).mono (image_subset_range _ _))

/-- The separable refinement of an uncountable space is not Lindelöf. -/
theorem not_lindelofSpace [Uncountable X] : ¬LindelofSpace (SeparableRefinement X) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec X).2
  refine LocalRefinement.not_lindelofSpace (fun _ ↦ hDM) fun hc ↦ not_countable_univ (α := X) ?_
  rw [← union_compl_self D]
  exact hD.union hc

end SeparableRefinement

/-! ### Properties of the metacompact refinement -/

namespace MetacompactRefinement

open LocalRefinement

variable (X : Type u) [TopologicalSpace X] [T35Space X] [SecondCountableTopology X]
  [PreconnectedSpace X] [Nontrivial X]

/-- The standing assumptions hold without exceptional points. -/
theorem isLocal : IsLocal (fun _ : X ↦ labelIdeal X) (labelIdeal X) ∅ :=
  .const (labelIdeal_spec X).1

/-- The countable sets are members of the ideal. -/
theorem mem_labelIdeal_of_countable {C : Set X} (hC : C.Countable) : C ∈ labelIdeal X := by
  obtain ⟨f, hf⟩ := (labelIdeal_spec X).2
  have h1 : (⋃ y ∈ C, (f y : Set X)).Countable := hC.biUnion fun y _ ↦ (f y).countable_toSet
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ y ∈ C, (f y : Set X) := by
    by_contra! hh
    have h2 := continuum_le_mk_of_isOpen (X := X) isOpen_univ univ_nonempty
    exact absurd ((le_aleph0_iff_set_countable.2 h1).trans_lt aleph0_lt_continuum)
      (not_lt.2 (h2.trans (mk_le_mk_of_subset fun x _ ↦ hh x)))
  exact mem_mono (hf x) fun y hy hxy ↦ hx (mem_iUnion₂.2 ⟨y, hy, hxy⟩)

/-- The metacompact refinement is metacompact. -/
theorem metacompactSpace : MetacompactSpace (MetacompactRefinement X) := by
  obtain ⟨f, hf⟩ := (labelIdeal_spec X).2
  refine ⟨fun 𝒰 hU hc ↦ ?_⟩
  choose W hW hxW using fun x : MetacompactRefinement X ↦
    mem_sUnion.1 (hc ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  let V : MetacompactRefinement X → Set (MetacompactRefinement X) := fun x ↦
    W x ∩ toBase ⁻¹' (univ \ {y | toBase x ∉ f y ∧ y ≠ toBase x})
  have hxV : ∀ x, x ∈ V x := fun x ↦ ⟨hxW x, trivial, fun h ↦ h.2 rfl⟩
  refine ⟨range V, forall_mem_range.2 fun x ↦ (hU _ (hW x)).inter ((isLocal X).isOpen_diff
    isOpen_univ (disjoint_empty _) (mem_mono (hf (toBase x)) fun y hy ↦ hy.1)),
    eq_univ_of_forall fun x ↦ ⟨V x, mem_range_self x, hxV x⟩, fun y ↦ ?_,
    forall_mem_range.2 fun x ↦ ⟨W x, hW x, inter_subset_left⟩⟩
  have hfin : (V '' (toBase ⁻¹' ((f (toBase y) : Set X) ∪ {toBase y}))).Finite :=
    (((f (toBase y)).finite_toSet.union (finite_singleton _)).preimage
      toBase.injective.injOn).image V
  refine Finite.of_finite_image (f := Subtype.val) (hfin.subset ?_) Subtype.val_injective.injOn
  rintro _ ⟨⟨_, x, rfl⟩, hy, rfl⟩
  refine ⟨x, ?_, rfl⟩
  by_contra hn
  exact hy.2.2 ⟨fun h ↦ hn (.inl h), fun h ↦ hn (.inr h.symm)⟩

/-- The metacompact refinement is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set (MetacompactRefinement X)) := by
  obtain ⟨f, hf⟩ := (labelIdeal_spec X).2
  refine (isLocal X).isMeagre_univ (E := fun n ↦ {y | (f y).card ≤ n}) (fun n ↦ ?_)
    (eq_univ_of_forall fun y ↦ mem_iUnion.2 ⟨(f y).card, le_refl (f y).card⟩)
  have hi : Infinite X := by
    have := continuum_le_mk_of_isOpen (X := X) isOpen_univ univ_nonempty
    rw [mk_univ] at this
    exact infinite_iff.2 (aleph0_le_continuum.trans this)
  obtain ⟨s, hs⟩ := Infinite.exists_subset_card_eq X (n + 1)
  have h1 : ∀ t : Finset X, (⋃ x ∈ t, {y | x ∉ f y}) ∈ labelIdeal X := fun t ↦ by
    classical
    induction t using Finset.induction_on with
    | empty => simpa using empty_mem
    | insert a t _ ih =>
      rw [Finset.set_biUnion_insert]
      exact union_mem (hf a) ih
  refine mem_mono (h1 s) fun y hy ↦ ?_
  by_contra hn
  have : s ⊆ f y := fun x hx ↦ by_contra fun hxy ↦ hn (mem_iUnion₂.2 ⟨x, hx, hxy⟩)
  have := Finset.card_le_card this
  rw [hs] at this
  exact absurd (this.trans hy) (by lia)

/-- The metacompact refinement is anticompact. -/
theorem anticompactSpace : AnticompactSpace (MetacompactRefinement X) :=
  LocalRefinement.anticompactSpace fun S hS ↦ by
    obtain ⟨N, hNS, hN⟩ := hS.exists_subset_countable_infinite
    exact ⟨N, hNS, hN.2, fun _ ↦ mem_labelIdeal_of_countable X hN.1⟩

/-- The metacompact refinement is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (MetacompactRefinement X) := by
  intro h
  let x : MetacompactRefinement X := Classical.arbitrary _
  have hcl : ∀ C : Set (MetacompactRefinement X), C.Countable → IsClosed C := fun C hC ↦ by
    have := isClosed_of_mem (J := fun _ : X ↦ labelIdeal X) (E := toBase '' C)
      fun _ _ ↦ mem_labelIdeal_of_countable X (hC.image _)
    rwa [toBase.injective.preimage_image] at this
  obtain ⟨C, hCx, hC, hx⟩ := h.out {x}ᶜ x (mem_closure_iff.2 fun W hW hxW ↦ by
    obtain ⟨U, hU, hxU, E, hE, hUE⟩ := (isLocal X).exists_diff_subset hW hxW
    obtain ⟨y, hy, hyE⟩ := (labelIdeal_spec X).1.codense _ (union_mem hE
      (mem_labelIdeal_of_countable X (countable_singleton (toBase x)))) U hU ⟨_, hxU⟩
    exact ⟨toBase.symm y, hUE ⟨hy, fun hh ↦ hyE (.inl hh)⟩, fun hh ↦ hyE (.inr (by
      rw [mem_singleton_iff] at hh ⊢
      rw [← hh, Equiv.apply_symm_apply]))⟩)
  rw [(hcl C hC).closure_eq] at hx
  exact hCx hx rfl

/-- The metacompact refinement is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace (MetacompactRefinement X) := by
  obtain ⟨f, hf⟩ := (labelIdeal_spec X).2
  by_contra hL
  have hc : ∀ x : X, {y | x ∉ f y}.Countable := fun x ↦ by_contra fun hu ↦
    LocalRefinement.not_lindelofSpace (fun _ ↦ hf x) hu hL
  obtain ⟨x, hx⟩ : ∃ x : ℕ → X, Function.Injective x := by
    have := continuum_le_mk_of_isOpen (X := X) isOpen_univ univ_nonempty
    rw [mk_univ] at this
    have := infinite_iff.2 (aleph0_le_continuum.trans this)
    exact ⟨_, (Infinite.natEmbedding X).injective⟩
  have h1 : (⋃ n, {y | x n ∉ f y}).Countable := countable_iUnion fun n ↦ hc _
  have h2 : (univ : Set X) ⊆ ⋃ n, {y | x n ∉ f y} := fun y _ ↦ by
    by_contra hn
    exact infinite_univ (((f y).finite_toSet.preimage hx.injOn).subset fun n _ ↦
      by_contra fun h ↦ hn (mem_iUnion.2 ⟨n, h⟩))
  have h3 := continuum_le_mk_of_isOpen (X := X) isOpen_univ univ_nonempty
  exact absurd ((le_aleph0_iff_set_countable.2 (h1.mono h2)).trans_lt aleph0_lt_continuum)
    (not_lt.2 h3)

/-- The metacompact refinement is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace (MetacompactRefinement X) := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  exact (isLocal X).not_semiregularSpace (mem_labelIdeal_of_countable X hD) hd

/-- If the complements of countable sets are connected, then the metacompact refinement has no
countable dispersion set. -/
theorem not_hasCountableDispersionSet
    (h : ∀ D : Set X, D.Countable → IsPreconnected Dᶜ) :
    ¬HasCountableDispersionSet (MetacompactRefinement X) := by
  refine (isLocal X).not_hasCountableDispersionSet fun D hD ↦
    ⟨mem_labelIdeal_of_countable X hD, h D hD, fun hs ↦ ?_⟩
  have h1 : (univ : Set X).Countable := by
    rw [← union_compl_self D]
    exact hD.union hs.countable
  exact absurd ((le_aleph0_iff_set_countable.2 h1).trans_lt aleph0_lt_continuum)
    (not_lt.2 (continuum_le_mk_of_isOpen isOpen_univ univ_nonempty))

/-- The metacompact refinement satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (MetacompactRefinement X)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  (isLocal X).countableChainCondition fun _ hS hd ↦
    hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

variable [ConnectedDichotomySpace X]

/-- The metacompact refinement is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (MetacompactRefinement X) :=
  (isLocal X).biconnectedSpace ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_empty

/-- The metacompact refinement has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (MetacompactRefinement X) :=
  (isLocal X).not_hasDispersionPoint ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_empty

end MetacompactRefinement

end TopologyByExample
