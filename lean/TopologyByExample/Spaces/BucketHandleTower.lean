/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BucketHandleRefinements
import TopologyByExample.Spaces.SharpBouquetModels
import TopologyByExample.Theorems.CompleteBiconnectedPart02
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.TorontoStudyFibres

/-!
# A widely connected refinement that is not countably metacompact

Let `C` be a Cantor set in the bucket-handle continuum. We choose an uncountable subset `B` of `C`
and, for each sequence with range in `C` and uncountable closure and each number `k`, a point of
the closure, such that all these points are distinct and outside `B`. If the range of the sequence
is in `B`, then we choose an ultrafilter that contains the range and converges to the point.

The topology is refined by a maximal codense ideal, except that at the chosen points only the
members of the ideal outside the ultrafilter are used. The points with number at least `n` form a
closed set `F n`. If open sets `G n` contain the sets `F n`, then the sets `G n` have a common
point: otherwise `B \ G n` is uncountable for some `n`, and the point with number `n` that belongs
to a dense sequence in this set is not in `G n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

open IdealRefinement (Codense mem_mono union_mem empty_mem)

/-- A compact totally disconnected subset of a connected Hausdorff space with two points has empty
interior. -/
theorem isNowhereDense_of_isCompact_of_isTotallyDisconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [PreconnectedSpace X] [Nontrivial X] {C : Set X} (hC : IsCompact C)
    (ht : IsTotallyDisconnected C) : IsNowhereDense C := by
  rw [hC.isClosed.isNowhereDense_iff]
  refine not_nonempty_iff_eq_empty.1 fun ⟨x, hx⟩ ↦ ?_
  have := isCompact_iff_compactSpace.1 hC
  have := totallyDisconnectedSpace_subtype_iff.2 ht
  obtain ⟨V, hV, hxV, hVC⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.preimage (continuous_subtypeVal (p := (· ∈ C))))
    (show (⟨x, interior_subset hx⟩ : C) ∈ Subtype.val ⁻¹' interior C from hx)
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hV.isOpen
  have h1 : Subtype.val '' V = O ∩ interior C := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨(hOV ▸ hz : z ∈ Subtype.val ⁻¹' O), hVC hz⟩
    · rintro ⟨hyO, hy⟩
      exact ⟨⟨y, interior_subset hy⟩, hOV ▸ (show _ ∈ Subtype.val ⁻¹' O from hyO), rfl⟩
  have h2 : IsClopen (Subtype.val '' V : Set X) :=
    ⟨(hV.isClosed.isCompact.image continuous_subtypeVal).isClosed,
      h1 ▸ hO.inter isOpen_interior⟩
  have h3 := h2.eq_univ ⟨x, _, hxV, rfl⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  exact hab (ht univ (h3 ▸ (image_subset_iff.2 fun y _ ↦ y.property)) isPreconnected_univ
    trivial trivial)

namespace BucketHandle.Tower

/-! ### The choice of the points -/

/-- Sequences in a set whose range has an uncountable closure. -/
def Seqs (C : Set Space) : Type :=
  {s : ℕ → Space // range s ⊆ C ∧ ¬(closure (range s)).Countable}

/-- The chosen points. -/
theorem exists_points : ∃ C : Set Space, IsCompact C ∧ IsTotallyDisconnected C ∧
    ∃ (t : Seqs C × ℕ → Space) (B : Set Space), Function.Injective t ∧
      (∀ i, t i ∈ closure (range i.1.val)) ∧ B ⊆ C ∧ (∀ i, t i ∉ B) ∧ ¬B.Countable := by
  have hu : ¬(univ : Set Space).Countable := fun h ↦ by
    have := le_aleph0_iff_set_countable.2 h
    rw [mk_univ, mk_space] at this
    exact absurd this (not_le.2 aleph0_lt_continuum)
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Space
  obtain ⟨c, -, hc, hci⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hce : IsClosedEmbedding c := hc.isClosedEmbedding hci
  have hbool : #(ℕ → Bool) = 𝔠 := by simp
  refine ⟨range c, isCompact_range hc, hce.isEmbedding.isTotallyDisconnected_range.2 inferInstance,
    ?_⟩
  have hs : #(ℕ → Space) = 𝔠 := by
    rw [← power_def, mk_space, mk_nat, continuum_power_aleph0]
  have hI : #((Seqs (range c) × ℕ) ⊕ (ℕ → Bool)) ≤ 𝔠 := by
    rw [mk_sum, mk_prod, lift_id, lift_id, lift_id, lift_id, hbool, mk_nat]
    refine add_le_of_le aleph0_le_continuum ?_ le_rfl
    exact (mul_le_mul' ((mk_subtype_le _).trans hs.le) aleph0_le_continuum).trans
      (mul_eq_self aleph0_le_continuum).le
  let F : (Seqs (range c) × ℕ) ⊕ (ℕ → Bool) → Set Space :=
    Sum.elim (fun i ↦ closure (range i.1.val)) fun _ ↦ range c
  have hF : ∀ i, 𝔠 ≤ #(F i) := by
    rintro (i | z)
    · obtain ⟨f, hf, -, hfi⟩ :=
        isClosed_closure.exists_nat_bool_injection_of_not_countable i.1.property.2
      rw [← hbool]
      exact mk_le_of_injective (f := fun z ↦ (⟨f z, hf (mem_range_self z)⟩ : F (.inl i)))
        fun y z h ↦ hfi (congrArg Subtype.val h)
    · rw [← hbool]
      exact (mk_range_eq c hci).ge
  obtain ⟨δ, hδ, hmem⟩ := TorontoStudy.distinct_choices F fun i ↦ hI.trans (hF i)
  refine ⟨fun i ↦ δ (.inl i), range fun z ↦ δ (.inr z), hδ.comp Sum.inl_injective,
    fun i ↦ hmem (.inl i), range_subset_iff.2 fun z ↦ hmem (.inr z), ?_, fun h ↦ ?_⟩
  · rintro i ⟨z, hz⟩
    exact Sum.inr_ne_inl (hδ hz)
  · have := le_aleph0_iff_set_countable.2 h
    rw [mk_range_eq (fun z ↦ δ (.inr z)) (hδ.comp Sum.inr_injective), hbool] at this
    exact absurd this (not_le.2 aleph0_lt_continuum)

/-- The Cantor set. -/
noncomputable def cantorPart : Set Space := exists_points.choose

/-- The Cantor set is compact. -/
theorem isCompact_cantorPart : IsCompact cantorPart := exists_points.choose_spec.1

/-- The Cantor set is totally disconnected. -/
theorem isTotallyDisconnected_cantorPart : IsTotallyDisconnected cantorPart :=
  exists_points.choose_spec.2.1

/-- The chosen point for a sequence and a number. -/
noncomputable def point : Seqs cantorPart × ℕ → Space := exists_points.choose_spec.2.2.choose

/-- The uncountable set. -/
noncomputable def ground : Set Space := exists_points.choose_spec.2.2.choose_spec.choose

/-- The chosen points are distinct. -/
theorem injective_point : Function.Injective point :=
  exists_points.choose_spec.2.2.choose_spec.choose_spec.1

/-- The chosen point is in the closure of the range of its sequence. -/
theorem point_mem_closure (i : Seqs cantorPart × ℕ) : point i ∈ closure (range i.1.val) :=
  exists_points.choose_spec.2.2.choose_spec.choose_spec.2.1 i

/-- The uncountable set is a subset of the Cantor set. -/
theorem ground_subset : ground ⊆ cantorPart :=
  exists_points.choose_spec.2.2.choose_spec.choose_spec.2.2.1

/-- The chosen points are outside the uncountable set. -/
theorem point_notMem_ground (i : Seqs cantorPart × ℕ) : point i ∉ ground :=
  exists_points.choose_spec.2.2.choose_spec.choose_spec.2.2.2.1 i

/-- The uncountable set is uncountable. -/
theorem not_countable_ground : ¬ground.Countable :=
  exists_points.choose_spec.2.2.choose_spec.choose_spec.2.2.2.2

/-- The chosen points are in the Cantor set. -/
theorem point_mem_cantorPart (i : Seqs cantorPart × ℕ) : point i ∈ cantorPart :=
  isCompact_cantorPart.isClosed.closure_subset_iff.2 i.1.property.1 (point_mem_closure i)

/-- The indices whose sequence is in the uncountable set. -/
def Limits : Type := {i : Seqs cantorPart × ℕ // range i.1.val ⊆ ground}

/-- The limit point with a given index. -/
noncomputable def limit (i : Limits) : Space := point i.val

/-- The limit points are distinct. -/
theorem injective_limit : Function.Injective limit := fun _ _ h ↦
  Subtype.ext (injective_point h)

/-- Some ultrafilter contains the range of the sequence and converges to the limit point. -/
theorem exists_ultrafilter (i : Limits) : ∃ 𝒰 : Ultrafilter Space, ↑𝒰 ≤ 𝓝 (limit i) ∧
    range i.val.1.val ∈ 𝒰 := by
  have : (𝓝[range i.val.1.val] limit i).NeBot := mem_closure_iff_nhdsWithin_neBot.1
    (point_mem_closure i.val)
  obtain ⟨𝒰, h𝒰⟩ := Ultrafilter.exists_le (𝓝[range i.val.1.val] limit i)
  exact ⟨𝒰, h𝒰.trans nhdsWithin_le_nhds, h𝒰 self_mem_nhdsWithin⟩

/-- An ultrafilter that contains the range of the sequence and converges to the limit point. -/
noncomputable def trace (i : Limits) : Ultrafilter Space := (exists_ultrafilter i).choose

/-- The ultrafilter converges to the limit point. -/
theorem trace_le (i : Limits) : ↑(trace i) ≤ 𝓝 (limit i) := (exists_ultrafilter i).choose_spec.1

/-- The ultrafilter contains the range of the sequence. -/
theorem range_mem_trace (i : Limits) : range i.val.1.val ∈ trace i :=
  (exists_ultrafilter i).choose_spec.2

/-- The ultrafilter contains the uncountable set. -/
theorem ground_mem_trace (i : Limits) : ground ∈ trace i :=
  mem_of_superset (range_mem_trace i) i.property

/-- The ultrafilter contains no finite set. -/
theorem finite_notMem_trace (i : Limits) {S : Set Space} (hS : S.Finite) : S ∉ trace i := by
  intro h
  obtain ⟨x, hx, hxS⟩ := (Ultrafilter.eq_pure_of_finite_mem hS h)
  have h1 : limit i = x := by
    have := trace_le i
    rw [hxS] at this
    exact (pure_le_nhds_iff.1 this).symm
  have h2 := ground_mem_trace i
  rw [hxS, Ultrafilter.mem_pure, ← h1] at h2
  exact point_notMem_ground i.val h2

/-! ### The refinement -/

/-- The members of the ideal that are not in the ultrafilter. -/
noncomputable def traceIdeal (i : Limits) : Order.Ideal (Set Space) where
  carrier := {E | E ∈ separableIdeal Space ∧ E ∉ trace i}
  lower' _ _ h hE := ⟨mem_mono hE.1 h, fun hh ↦ hE.2 (mem_of_superset hh h)⟩
  nonempty' := ⟨∅, empty_mem, Ultrafilter.empty_notMem⟩
  directed' E hE F hF := ⟨E ∪ F, ⟨union_mem hE.1 hF.1, fun h ↦
    (Ultrafilter.union_mem_iff.1 h).elim hE.2 hF.2⟩, subset_union_left, subset_union_right⟩

open Classical in
/-- At the limit points only the members of the ideal outside the ultrafilter are used. -/
noncomputable def towerIdeal (x : Space) : Order.Ideal (Set Space) :=
  if h : ∃ i, limit i = x then traceIdeal h.choose else separableIdeal Space

/-- The ideal at a limit point. -/
theorem towerIdeal_limit (i : Limits) : towerIdeal (limit i) = traceIdeal i := by
  have h : ∃ j, limit j = limit i := ⟨i, rfl⟩
  rw [towerIdeal, dite_eq_left h, injective_limit h.choose_spec]

/-- The ideal at the other points. -/
theorem towerIdeal_of_notMem {x : Space} (h : x ∉ range limit) :
    towerIdeal x = separableIdeal Space := dite_eq_right h

/-- Members of the maximal ideal outside all the ultrafilters are members of all the
ideals. -/
theorem mem_towerIdeal {E : Set Space} (hE : E ∈ separableIdeal Space)
    (h : ∀ i, E ∉ trace i) (x : Space) : E ∈ towerIdeal x := by
  by_cases hx : x ∈ range limit
  · obtain ⟨i, rfl⟩ := hx
    exact towerIdeal_limit i ▸ ⟨hE, h i⟩
  · exact towerIdeal_of_notMem hx ▸ hE

/-- The bucket-handle continuum, refined by a maximal codense ideal in such a way that the chosen
points stay limits of the uncountable set. -/
abbrev TowerRefinement : Type := LocalRefinement towerIdeal

namespace TowerRefinement

open LocalRefinement

/-- The standing assumptions hold with the Cantor set as the exceptional set. -/
theorem isLocal : IsLocal towerIdeal (separableIdeal Space) cantorPart where
  max := (separableIdeal_spec Space).1
  le x := by
    by_cases hx : x ∈ range limit
    · obtain ⟨i, rfl⟩ := hx
      exact towerIdeal_limit i ▸ fun E hE ↦ hE.1
    · exact (towerIdeal_of_notMem hx).le
  eq x hx := towerIdeal_of_notMem fun ⟨i, hi⟩ ↦ hx (hi ▸ point_mem_cantorPart i.val)
  isClosed := isCompact_cantorPart.isClosed
  mem := (separableIdeal_spec Space).1.mem_of_isNowhereDense
    (isNowhereDense_of_isCompact_of_isTotallyDisconnected isCompact_cantorPart
      isTotallyDisconnected_cantorPart)

/-- The space is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace TowerRefinement :=
  isLocal.biconnectedSpace ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_cantorPart

/-- The space has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint TowerRefinement :=
  isLocal.not_hasDispersionPoint ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_cantorPart

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet TowerRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  exact isLocal.hasCountableDispersionSet ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_cantorPart hD hDM

/-- The space is separable. -/
theorem separableSpace : SeparableSpace TowerRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  exact isLocal.separableSpace hD hDM

/-- The space is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace TowerRefinement := isLocal.pseudocompactSpace

/-- The space is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace TowerRefinement :=
  IsLocal.functionallyHausdorffSpace

/-- The space is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace TowerRefinement :=
  IsLocal.not_stronglyConnectedSpace not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set TowerRefinement) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  obtain ⟨E, hE, -, hc⟩ := (separableIdeal_spec Space).1.exists_cover _ hD hDM
  exact isLocal.isMeagre_univ hE hc

/-- The space is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace TowerRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  obtain ⟨q, hq, hqD, hqd⟩ := hasEscapingDenseSequences_space D hD
  exact isLocal.not_semiregularSpace (mem_mono hDM (range_subset_iff.2 hqD))
    ((hqd 0).mono (image_subset_range _ _))

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace TowerRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  refine LocalRefinement.not_lindelofSpace (E := Dᶜ \ cantorPart)
    (mem_towerIdeal (mem_mono hDM sdiff_subset) fun i h ↦ ?_) fun hc ↦ ?_
  · exact Ultrafilter.empty_notMem (mem_of_superset (inter_mem h (ground_mem_trace i))
      fun x hx ↦ hx.1.2 (ground_subset hx.2))
  · obtain ⟨x, -, hx⟩ := isLocal.max.codense _ isLocal.mem univ isOpen_univ univ_nonempty
    have h1 := continuum_le_mk_of_isOpen isLocal.isClosed.isOpen_compl ⟨x, hx⟩
    refine absurd (h1.trans (le_aleph0_iff_set_countable.2 ((hc.union hD).mono fun y hy ↦ ?_)))
      (not_le.2 aleph0_lt_continuum)
    by_cases hyD : y ∈ D
    · exact .inr hyD
    · exact .inl ⟨hyD, hy⟩

/-- Compact subsets are finite. -/
theorem anticompactSpace : AnticompactSpace TowerRefinement := by
  refine LocalRefinement.anticompactSpace fun S hS ↦ ?_
  obtain ⟨N, hNS, hN, hnd⟩ := exists_infinite_isNowhereDense hS
  have hNM := (separableIdeal_spec Space).1.mem_of_isNowhereDense hnd
  let := TopologicalSpace.metrizableSpaceMetric Space
  obtain ⟨y, -, hy⟩ := hN.exists_accPt_of_subset_isCompact isCompact_univ (subset_univ N)
  obtain ⟨s, hs, hsN, hsy⟩ : ∃ s : ℕ → Space, Function.Injective s ∧ (∀ n, s n ∈ N) ∧
      Tendsto s atTop (𝓝 y) := by
    obtain ⟨s, hs, hsN, hsy⟩ := Conj5CantorHomeomorph.exists_injective_sequence_tendsto
      (accPt_principal_iff_clusterPt.1 hy |> mem_closure_iff_clusterPt.2) (fun h ↦ h.2 rfl)
    exact ⟨s, hs, fun n ↦ (hsN n).1, hsy⟩
  have key : ∀ P : Set ℕ, ∀ i, s '' P ∈ trace i → limit i = y := by
    intro P i hi
    by_contra hne
    obtain ⟨V, W, hV, hW, hiV, hyW, hd⟩ := t2_separation hne
    have h1 : {n | s n ∉ W}.Finite := by
      have := hsy (hW.mem_nhds hyW)
      rwa [mem_map, ← Nat.cofinite_eq_atTop, mem_cofinite] at this
    refine finite_notMem_trace i (h1.image s) (mem_of_superset
      (inter_mem hi (trace_le i (hV.mem_nhds hiV))) ?_)
    rintro _ ⟨⟨n, -, rfl⟩, hn⟩
    exact ⟨n, fun h ↦ disjoint_left.1 hd hn h, rfl⟩
  have hsub : ∀ P : Set ℕ, s '' P ⊆ N := fun P ↦ image_subset_iff.2 fun n _ ↦ hsN n
  by_cases h : ∃ i, s '' {n | Even n} ∈ trace i
  · obtain ⟨i, hi⟩ := h
    refine ⟨s '' {n | Even n}ᶜ, (hsub _).trans hNS, Infinite.image hs.injOn ?_,
      mem_towerIdeal (mem_mono hNM (hsub _)) fun j hj ↦ ?_⟩
    · exact infinite_of_injective_forall_mem (f := fun n ↦ 2 * n + 1) (fun a b h ↦ by lia)
        fun n h ↦ by simp at h
    · obtain rfl := injective_limit ((key _ i hi).trans (key _ j hj).symm)
      refine Ultrafilter.empty_notMem (mem_of_superset (inter_mem hi hj) ?_)
      exact ((disjoint_image_iff hs).2 disjoint_compl_right).le_bot
  · push Not at h
    refine ⟨s '' {n | Even n}, (hsub _).trans hNS, Infinite.image hs.injOn ?_,
      mem_towerIdeal (mem_mono hNM (hsub _)) h⟩
    exact infinite_of_injective_forall_mem (f := fun n ↦ 2 * n) (fun a b h ↦ by lia)
      fun n ↦ even_two_mul n

/-- The space is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace TowerRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec Space).2
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.2 hxA, countable_singleton x, subset_closure rfl⟩
  by_cases hU : ∃ i, limit i = toBase x ∧ toBase '' A ∈ trace i
  · obtain ⟨i, hi, hA⟩ := hU
    refine ⟨A ∩ toBase ⁻¹' range i.val.1.val, inter_subset_left,
      ((countable_range _).preimage toBase.injective).mono inter_subset_right,
      mem_closure_iff.2 fun W hW hxW ↦ ?_⟩
    obtain ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 hW x hxW
    rw [← hi, towerIdeal_limit] at hE
    obtain ⟨y, ⟨⟨hyU, hyE⟩, a, ha, rfl⟩, hyr⟩ := (trace i).nonempty_of_mem (inter_mem (inter_mem
      (inter_mem (trace_le i (hU.mem_nhds (hi ▸ hxU))) (Ultrafilter.compl_mem_iff_notMem.2 hE.2))
      hA) (range_mem_trace i))
    exact ⟨a, hUE ⟨hyU, hyE⟩, ha, hyr⟩
  -- the part of `A` outside the countable dense set does not accumulate at `x`
  refine ⟨A ∩ toBase ⁻¹' D, inter_subset_left,
    (hD.preimage toBase.injective).mono inter_subset_right, ?_⟩
  rw [← inter_union_compl A (toBase ⁻¹' D), closure_union] at hx
  refine hx.resolve_right fun h ↦ ?_
  have hEM : toBase '' (A ∩ (toBase ⁻¹' D)ᶜ) ∈ separableIdeal Space :=
    mem_mono hDM (image_subset_iff.2 fun y hy ↦ hy.2)
  let E : Set Space := toBase '' (A ∩ (toBase ⁻¹' D)ᶜ) ∪ (range limit \ {toBase x})
  have hrM : range limit \ {toBase x} ∈ separableIdeal Space := mem_mono isLocal.mem
    (by rintro _ ⟨⟨i, rfl⟩, -⟩; exact point_mem_cantorPart i.val)
  have hEx : E ∈ towerIdeal (toBase x) := by
    by_cases hxr : toBase x ∈ range limit
    · obtain ⟨i, hi⟩ := hxr
      rw [← hi, towerIdeal_limit]
      refine ⟨union_mem hEM hrM, fun hh ↦ ?_⟩
      rcases Ultrafilter.union_mem_iff.1 hh with hh | hh
      · exact hU ⟨i, hi, mem_of_superset hh (image_mono inter_subset_left)⟩
      · refine Ultrafilter.empty_notMem (mem_of_superset (inter_mem hh (ground_mem_trace i)) ?_)
        rintro _ ⟨⟨⟨j, rfl⟩, -⟩, hj⟩
        exact point_notMem_ground j.val hj
    · exact towerIdeal_of_notMem hxr ▸ union_mem hEM hrM
  have hc : IsOpen (toBase ⁻¹' Eᶜ : Set TowerRefinement) := isOpen_iff.2 fun y hy ↦ by
    refine ⟨univ, isOpen_univ, trivial, E, ?_, fun z hz ↦ hz.2⟩
    by_cases hyx : toBase y = toBase x
    · exact hyx ▸ hEx
    · rw [towerIdeal_of_notMem fun hh ↦ hy (.inr ⟨hh, hyx⟩)]
      exact union_mem hEM hrM
  have hxE : x ∈ (toBase ⁻¹' Eᶜ : Set TowerRefinement) := by
    rintro (⟨y, hy, hyx⟩ | hh)
    · exact hxA (toBase.injective hyx ▸ hy.1)
    · exact hh.2 rfl
  obtain ⟨y, hy, hyA⟩ := mem_closure_iff.1 h _ hc hxE
  exact hy (.inl (mem_image_of_mem _ hyA))

/-- The space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace TowerRefinement := by
  intro hm
  let F : ℕ → Set Space := fun n ↦ limit '' {i | n ≤ i.val.2}
  have hF : ∀ n, IsClosed (toBase ⁻¹' F n : Set TowerRefinement) := fun n ↦
    isClosed_of_mem fun x _ ↦ by
      refine mem_towerIdeal (mem_mono isLocal.mem ?_) (fun i h ↦ ?_) x
      · rintro _ ⟨i, -, rfl⟩
        exact point_mem_cantorPart i.val
      · refine Ultrafilter.empty_notMem (mem_of_superset (inter_mem h (ground_mem_trace i)) ?_)
        rintro _ ⟨⟨j, -, rfl⟩, hj⟩
        exact point_notMem_ground j.val hj
  obtain ⟨G, hG, hFG, hGe⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ (toBase ⁻¹' F n : Set TowerRefinement)) hF
    (fun m n hmn ↦ preimage_mono (image_mono fun i hi ↦ hmn.trans hi)) (by
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨i, -, hi⟩ := mem_iInter.1 hx 0
      obtain ⟨j, hj, hji⟩ := mem_iInter.1 hx (i.val.2 + 1)
      obtain rfl := injective_limit (hji.trans hi.symm)
      exact Nat.not_succ_le_self _ hj)
  obtain ⟨n, hn⟩ : ∃ n, ¬(ground \ toBase '' G n).Countable := by
    by_contra! h
    refine not_countable_ground ((countable_iUnion h).mono fun x hx ↦ ?_)
    by_contra hh
    refine eq_empty_iff_forall_notMem.1 hGe (toBase.symm x) (mem_iInter.2 fun n ↦ ?_)
    by_contra hxn
    exact hh (mem_iUnion.2 ⟨n, hx, fun ⟨y, hy, hyx⟩ ↦ hxn (hyx ▸ hy)⟩)
  let := TopologicalSpace.metrizableSpaceMetric Space
  obtain ⟨Q, hQs, hQ, hQd⟩ :=
    (IsSeparable.of_separableSpace (ground \ toBase '' G n)).exists_countable_dense_subset
  have hQne : Q.Nonempty := by
    by_contra hh
    rw [not_nonempty_iff_eq_empty] at hh
    rw [hh, closure_empty] at hQd
    exact hn (countable_empty.mono hQd)
  obtain ⟨s, rfl⟩ := hQ.exists_eq_range hQne
  let i : Limits := ⟨(⟨s, (hQs.trans sdiff_subset).trans ground_subset,
    fun h ↦ hn (h.mono hQd)⟩, n), hQs.trans sdiff_subset⟩
  have hi : toBase.symm (limit i) ∈ G n := hFG n ⟨i, le_refl n, rfl⟩
  obtain ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 (hG n) _ hi
  have hE' : E ∈ traceIdeal i := towerIdeal_limit i ▸ hE
  obtain ⟨y, ⟨hyU, hyE⟩, hy⟩ := (trace i).nonempty_of_mem (inter_mem (inter_mem
    (trace_le i (hU.mem_nhds hxU)) (Ultrafilter.compl_mem_iff_notMem.2 hE'.2)) (range_mem_trace i))
  exact (hQs hy).2 ⟨toBase.symm y, hUE ⟨hyU, hyE⟩, rfl⟩

/-- The space has the power of the continuum. -/
theorem mk_eq : #TowerRefinement = 𝔠 := (mk_congr toBase).trans mk_space

end TowerRefinement

end BucketHandle.Tower

end TopologyByExample
