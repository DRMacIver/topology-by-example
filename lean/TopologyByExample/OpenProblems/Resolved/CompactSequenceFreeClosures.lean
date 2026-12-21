/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.FortSpaces

/-!
# Extracting sequence-free subspaces of completely normal compacta

If an injective convergent sequence lies in the closure of the range of a
sequence, complete normality allows us to choose disjoint open sets around
its terms whose union has no extra accumulation outside the individual
closures except at the limit. Compactness then forces a subsequence of
the original sequence to converge to this limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CompactSequenceFreeClosures

open CompactHausdorff CompactProfiles

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CompletelyNormalSpace X]

omit [CompletelyNormalSpace X] in
private theorem disjoint_opens {g : ℕ → X} {y : X} (hg : Injective g)
    (ht : Tendsto g atTop (𝓝 y)) (hne : ∀ n, g n ≠ y) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, g n ∈ U n) ∧
      Pairwise fun m n ↦ Disjoint (U m) (U n) := by
  have aux (i : ℕ) : ∃ V : Set X, IsOpen V ∧ g i ∈ V ∧ ∀ j > i, g j ∉ closure V := by
    let v : ℕ → X := fun n ↦ g (n + (i + 1))
    have hv : Tendsto v atTop (𝓝 y) := ht.comp (tendsto_add_atTop_nat _)
    have ha : g i ∉ insert y (range v) := by
      rintro (h | ⟨n, h⟩)
      · exact hne i h
      · have := hg (show g (n + (i + 1)) = g i from h)
        omega
    obtain ⟨F, hF, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset
      (hv.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds ha)
    refine ⟨interior F, isOpen_interior, mem_interior_iff_mem_nhds.mpr hF, ?_⟩
    intro j hj hjF
    apply hsub (closure_minimal interior_subset hcl hjF)
    exact Or.inr ⟨j - (i + 1), congrArg g (by omega : j - (i + 1) + (i + 1) = j)⟩
  choose V hVo hV htail using aux
  let U (i : ℕ) := V i \ ⋃ j < i, closure (V j)
  refine ⟨U, fun i ↦ (hVo i).sdiff ((finite_lt_nat i).isClosed_biUnion
    fun _ _ ↦ isClosed_closure), fun i ↦ ⟨hV i, ?_⟩, ?_⟩
  · intro h
    obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp h
    exact htail j i hji hj
  · intro i j hij
    refine disjoint_left.mpr fun z hi hj ↦ ?_
    rcases hij.lt_or_gt with h | h
    · exact hj.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hi.1⟩)
    · exact hi.2 (mem_iUnion₂.mpr ⟨j, h, subset_closure hj.1⟩)

/-- A convergent sequence of distinct points in the closure of the range of a
sequence in a completely normal compactum yields a convergent subsequence. -/
public theorem subsequence_of_closure {f g : ℕ → X} {y : X}
    (hf : ∀ n, g n ∈ closure (range f)) (hg : Injective g)
    (ht : Tendsto g atTop (𝓝 y)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (f ∘ φ) atTop (𝓝 y) := by
  have havoid : ∀ᶠ n in atTop, g n ≠ y := by
    rw [← Nat.cofinite_eq_atTop]
    exact hg.tendsto_cofinite.eventually (finite_singleton y).compl_mem_cofinite
  obtain ⟨N, hN⟩ := eventually_atTop.mp havoid
  let v : ℕ → X := fun n ↦ g (n + N)
  have hv : Tendsto v atTop (𝓝 y) := ht.comp (tendsto_add_atTop_nat _)
  obtain ⟨U, ho, hU, hd⟩ := disjoint_opens
    (show Injective v from fun i j h ↦ Nat.add_right_cancel (hg h)) hv
    (fun n ↦ hN _ (Nat.le_add_left _ _))
  let F := (⋃ n, U n)ᶜ \ {y}
  have hdis : Disjoint (closure (range v)) F := by
    refine disjoint_left.mpr fun z hz hF ↦ ?_
    rcases closure_minimal (subset_insert y (range v)) hv.isCompact_insert_range.isClosed hz
      with rfl | ⟨n, rfl⟩
    · exact hF.2 rfl
    · exact hF.1 (mem_iUnion.mpr ⟨n, hU n⟩)
  have hdis' : Disjoint (range v) (closure F) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨n, rfl⟩ h
    exact closure_minimal sdiff_subset (isOpen_iUnion ho).isClosed_compl h
      (mem_iUnion.mpr ⟨n, hU n⟩)
  obtain ⟨G, hG, H, hH, hGH⟩ :=
    Filter.disjoint_iff.mp (CompletelyNormalSpace.completely_normal hdis hdis')
  have pick (n : ℕ) : ∃ k, f k ∈ G ∩ U n := by
    obtain ⟨_, ha, k, rfl⟩ := mem_closure_iff_nhds.mp (hf (n + N)) (G ∩ U n)
      (inter_mem (mem_nhdsSet_iff_forall.mp hG (v n) (mem_range_self _))
        ((ho n).mem_nhds (hU n)))
    exact ⟨k, ha⟩
  choose d hdG hdU using pick
  have hinj : Injective d := by
    intro m n hmn
    by_contra h
    exact disjoint_left.mp (hd h) (hdU m) (hmn.symm ▸ hdU n)
  have htend : Tendsto (f ∘ d) atTop (𝓝 y) := by
    refine tendsto_nhds.mpr fun W hW hy ↦ ?_
    have hcov : closure G \ W ⊆ ⋃ n, U n := by
      rintro z ⟨hz, hzw⟩
      by_contra h
      have hzF : z ∈ F := ⟨h, fun hz' ↦ hzw ((show z = y from hz').symm ▸ hy)⟩
      obtain ⟨_, ha, hb⟩ := mem_closure_iff_nhds.mp hz H
        (mem_nhdsSet_iff_forall.mp hH z hzF)
      exact disjoint_left.mp hGH hb ha
    obtain ⟨s, hs⟩ := (isClosed_closure.sdiff hW).isCompact.elim_finite_subcover U ho hcov
    obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
    filter_upwards [eventually_gt_atTop b] with i hi
    by_contra h
    obtain ⟨j, hj, hjU⟩ := mem_iUnion₂.mp (hs ⟨subset_closure (hdG i), h⟩)
    exact disjoint_left.mp (hd (ne_of_lt ((hb hj).trans_lt hi))) hjU (hdU i)
  obtain ⟨ψ, hψ, hmono⟩ := strictMono_subseq_of_tendsto_atTop hinj.nat_tendsto_atTop
  exact ⟨d ∘ ψ, hmono, htend.comp hψ.tendsto_atTop⟩

/-- A completely normal compactum which fails sequential compactness has a closed
subspace which still fails sequential compactness and has no nontrivial sequence. -/
public theorem closed_sequence_free (hn : ¬ SeqCompactSpace X) :
    ∃ C : Set X, IsClosed C ∧ ¬ SeqCompactSpace C ∧ ¬ HasNontrivialConvergentSequence C := by
  by_contra! h
  apply hn
  rw [seqCompactSpace_iff]
  intro f _
  let C := closure (range f)
  by_cases hc : SeqCompactSpace C
  · obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq
      (fun i ↦ (⟨f i, subset_closure (mem_range_self i)⟩ : C))
    exact ⟨y.val, mem_univ _, φ, hφ, (continuous_subtypeVal.tendsto y).comp hy⟩
  obtain ⟨g, y, hg, ht⟩ := (h C isClosed_closure hc).out
  obtain ⟨φ, hφ, hy⟩ := subsequence_of_closure (f := f) (g := Subtype.val ∘ g)
    (fun n ↦ (g n).property) (Subtype.val_injective.comp hg)
    ((continuous_subtypeVal.tendsto y).comp ht)
  exact ⟨y.val, mem_univ _, φ, hφ, hy⟩

private theorem fort_seq : HasNontrivialConvergentSequence (OnePoint ℕ) :=
  have : SeqCompactSpace (OnePoint ℕ) := FortSpaces.seqCompactSpace
  seqCompact_infinite_hasNontrivialConvergentSequence FortSpaces.not_finite

/-- In the small zero-dimensional hereditarily separable case the existence
questions TBE-OP-5941 and TBE-OP-5935 are equivalent. -/
public theorem op5941_iff_op5935 :
    CompactProfile0011011000100100011010000000 ↔
      CompactProfile0011011000100000011010000000 := by
  constructor
  · rintro ⟨Y, t, hc, ht, hm, hn, -, hcn, hh, hz⟩
    obtain ⟨C, hC, hq, hs⟩ := closed_sequence_free hn
    refine ⟨C, inferInstance, isCompact_iff_compactSpace.mp hC.isCompact, inferInstance,
      (mk_le_of_injective Subtype.val_injective).trans hm, hq, hs, inferInstance,
      ⟨fun s ↦ ?_⟩, zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing⟩
    exact (Homeomorph.separableSpace_iff (IsEmbedding.subtypeVal.homeomorphImage s)).mpr
      (hh.out _)
  · rintro ⟨Y, t, hc, ht, hm, hn, -, hcn, hh, hz⟩
    have : Countable (OnePoint ℕ) := FortSpaces.countable
    exact ⟨Y ⊕ OnePoint ℕ, inferInstance, inferInstance, inferInstance,
      cardinalityAtMostContinuum_sum_iff.mpr ⟨hm, mk_le_aleph0.trans aleph0_le_continuum⟩,
      fun h ↦ hn (seqCompactSpace_sum_iff.mp h).1,
      hasNontrivialConvergentSequence_sum_iff.mpr (.inr fort_seq),
      completelyNormalSpace_sum_iff.mpr ⟨hcn, completelyNormalSpace_onePoint⟩,
      hereditarilySeparableSpace_sum_iff.mpr ⟨hh, countable_hereditarilySeparable⟩,
      zeroDimensionalSpace_sum_iff.mpr ⟨hz, inferInstance⟩⟩

/-- In the small zero-dimensional non-ccc case of countable tightness, duplicating
the closed subspace restores the failure of the countable chain condition. -/
public theorem op5870_iff_op5867 :
    CompactProfile0011000000100100010010000000 ↔
      CompactProfile0011000000100000010010000000 := by
  constructor
  · rintro ⟨Y, t, hc, ht, hm, -, hct, hn, -, hcn, hz⟩
    obtain ⟨C, hC, hq, hs⟩ := closed_sequence_free hn
    have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
    have : CountablyTightSpace C := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
    have : ZeroDimensionalSpace C :=
      zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
    have hunc : ¬ Countable C := fun _ ↦ hq seqCompactSpace_of_compactSpace_of_countable
    have : Uncountable C := not_countable_iff.mp hunc
    obtain ⟨p, q, hpq⟩ := exists_pair_ne C
    refine ⟨StalkDuplicate C univ C p, inferInstance, StalkDuplicate.compactSpace,
      StalkDuplicate.t2Space, ?_, StalkDuplicate.not_ccc
        (fun h ↦ hunc (countable_univ_iff.mp h)) hpq.symm, StalkDuplicate.countablyTightSpace,
      StalkDuplicate.not_hasNontrivialConvergentSequence hs hs,
      StalkDuplicate.completelyNormalSpace, StalkDuplicate.zeroDimensionalSpace⟩
    have hsmall : #C ≤ 𝔠 := (mk_le_of_injective Subtype.val_injective).trans hm
    unfold StalkDuplicate
    exact cardinalityAtMostContinuum_sum_iff.mpr ⟨hsmall, cardinalityAtMostContinuum_prod
      ((mk_le_of_injective Subtype.val_injective).trans hsmall)
      ((mk_le_of_injective Subtype.val_injective).trans hsmall)⟩
  · rintro ⟨Y, t, hc, ht, hm, hcc, hct, hs, hcn, hz⟩
    have : Countable (OnePoint ℕ) := FortSpaces.countable
    have hn : ¬ SeqCompactSpace Y := by
      intro h
      have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hs
      exact hcc fun s _ _ ↦ s.toFinite.countable
    exact ⟨Y ⊕ OnePoint ℕ, inferInstance, inferInstance, inferInstance,
      cardinalityAtMostContinuum_sum_iff.mpr ⟨hm, mk_le_aleph0.trans aleph0_le_continuum⟩,
      fun h ↦ hcc (ccc_sum_iff.mp h).1, countablyTightSpace_sum_iff.mpr
        ⟨hct, hereditarilySeparable_countablyTight (h := countable_hereditarilySeparable)⟩,
      fun h ↦ hn (seqCompactSpace_sum_iff.mp h).1,
      hasNontrivialConvergentSequence_sum_iff.mpr (.inr fort_seq),
      completelyNormalSpace_sum_iff.mpr ⟨hcn, completelyNormalSpace_onePoint⟩,
      zeroDimensionalSpace_sum_iff.mpr ⟨hz, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.CompactSequenceFreeClosures
