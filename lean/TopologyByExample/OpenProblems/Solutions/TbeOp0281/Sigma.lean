/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.WeakPPoints
import Mathlib.Topology.UrysohnsLemma

/-!
# A weak P-point in the remainder of a locally compact σ-compact space

Following the observation in J. van Mill, *Weak P-points in Čech–Stone compactifications*
(1982), p. 658 and Lemma 2.1, use Kunen's weak P-point of the natural-number remainder
on a closed discrete sequence. The compact exhaustion makes the separation of a countable
family of other remainder points possible by one application of Urysohn's lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0281

variable {Y : Type} [TopologicalSpace Y]

private lemma locallyFinite_off {ι : Type} (K : CompactExhaustion Y)
    {i : ι → ℕ} (hi : Injective i) {F : ι → Set Y}
    (hF : ∀ a, Disjoint (F a) (K (i a))) : LocallyFinite F := by
  intro x
  obtain ⟨n, hn⟩ := K.exists_mem_nhds x
  refine ⟨K n, hn, ((finite_Iio n).preimage hi.injOn).subset ?_⟩
  rintro a ⟨z, hz, hzn⟩
  exact show i a < n from lt_of_not_ge fun h ↦
    Set.disjoint_left.mp (hF a) hz (K.subset h hzn)

private lemma escaping_sequence [T1Space Y] (K : CompactExhaustion Y)
    (hn : ¬ CompactSpace Y) :
    ∃ d : ℕ → Y, Injective d ∧ ∀ A : Set ℕ, IsClosed (d '' A) := by
  classical
  have h (n : ℕ) : ∃ x, x ∉ K n := by
    by_contra! h
    exact hn (isCompact_univ_iff.mp ((eq_univ_of_forall h) ▸ K.isCompact n))
  choose x hx using h
  have hi : (range x).Infinite := by
    intro hfin
    obtain ⟨n, hn⟩ := K.exists_superset_of_isCompact hfin.isCompact
    exact hx n (hn (mem_range_self n))
  let e := hi.natEmbedding _
  let d := Subtype.val ∘ e
  refine ⟨d, Subtype.val_injective.comp e.injective, fun A ↦ ?_⟩
  let F (n : ℕ) := {x n} ∩ (d '' A)
  have hf : LocallyFinite F := locallyFinite_off K injective_id fun n ↦
    disjoint_singleton_left.mpr (hx n) |>.mono_left inter_subset_left
  have he : d '' A = ⋃ n, F n := by
    ext y
    constructor
    · intro hy
      obtain ⟨k, hka, hk⟩ := hy
      have hy : y ∈ d '' A := ⟨k, hka, hk⟩
      have hyr : y ∈ range x := hk ▸ (e k).property
      obtain ⟨n, rfl⟩ := hyr
      exact mem_iUnion.mpr ⟨n, rfl, hy⟩
    · exact fun hy ↦ (mem_iUnion.mp hy).elim fun _ h ↦ h.2
  rw [he]
  exact hf.isClosed_iUnion fun n ↦
    ((finite_singleton (x n)).subset inter_subset_left).isClosed

variable [T35Space Y] [SigmaCompactSpace Y]

private lemma separate_traces {A B : Set Y} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hf, hg, hr⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  let g (y : Y) : unitInterval := ⟨_, hr y⟩
  have cg : Continuous g := f.continuous.subtype_mk _
  let r := stoneCechExtend cg
  have cr : Continuous r := continuous_stoneCechExtend cg
  have h₀ : closure (stoneCechUnit '' A) ⊆ r ⁻¹' {0} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage cr)
    rintro _ ⟨y, hy, rfl⟩
    change r (stoneCechUnit y) = 0
    exact (stoneCechExtend_stoneCechUnit cg y).trans (Subtype.ext (hf hy))
  have h₁ : closure (stoneCechUnit '' B) ⊆ r ⁻¹' {1} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage cr)
    rintro _ ⟨y, hy, rfl⟩
    change r (stoneCechUnit y) = 1
    exact (stoneCechExtend_stoneCechUnit cg y).trans (Subtype.ext (hg hy))
  refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
  exact zero_ne_one ((show r x = 0 from h₀ hx).symm.trans (show r x = 1 from h₁ hy))

private lemma countable_separation (K : CompactExhaustion Y)
    {A : Set Y} (ha : IsClosed A) {E : Set (StoneCech Y)} (he : E.Countable)
    (he' : ∀ y ∈ E, y ∉ range stoneCechUnit)
    (h : ∀ y ∈ E, y ∉ closure (stoneCechUnit '' A)) :
    Disjoint (closure (stoneCechUnit '' A)) (closure E) := by
  let : Countable E := he.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat E
  have hn (y : E) : (closure (stoneCechUnit '' A) ∪ stoneCechUnit '' K (i y))ᶜ ∈ 𝓝 y.val := by
    have hc := ((K.isCompact (i y)).image continuous_stoneCechUnit).isClosed
    refine (isClosed_closure.union hc).isOpen_compl.mem_nhds ?_
    exact fun hy ↦ hy.elim (h y.val y.property)
      (fun hm ↦ he' y.val y.property (image_subset_range _ _ hm))
  choose V hv hc hs using fun y ↦ exists_mem_nhds_isClosed_subset (hn y)
  let F (y : E) := stoneCechUnit ⁻¹' V y
  have hlf : LocallyFinite F := by
    apply locallyFinite_off K hi
    intro y
    exact Set.disjoint_left.mpr fun z hz hk ↦ hs y hz (Or.inr ⟨z, hk, rfl⟩)
  have hclosed := hlf.isClosed_iUnion fun y ↦ (hc y).preimage continuous_stoneCechUnit
  have hd : Disjoint A (⋃ y, F y) := by
    refine Set.disjoint_left.mpr fun z hz hzu ↦ ?_
    obtain ⟨y, hy⟩ := mem_iUnion.mp hzu
    exact hs y hy (Or.inl (subset_closure ⟨z, hz, rfl⟩))
  refine (separate_traces ha hclosed hd).mono_right (closure_minimal ?_ isClosed_closure)
  intro y hy
  apply mem_closure_iff_nhds.mpr
  intro U hu
  have hr : y ∈ closure (range (stoneCechUnit : Y → _)) := denseRange_stoneCechUnit y
  obtain ⟨_, hz, z, rfl⟩ := mem_closure_iff_nhds.mp hr _ (inter_mem hu (hv ⟨y, hy⟩))
  exact ⟨stoneCechUnit z, hz.1, z, mem_iUnion.mpr ⟨⟨_, hy⟩, hz.2⟩, rfl⟩

private def liftSeq (d : ℕ → Y) := Ultrafilter.extend (stoneCechUnit ∘ d)

omit [T35Space Y] [SigmaCompactSpace Y] in
private lemma liftSeq_mem (d : ℕ → Y) (q : Ultrafilter ℕ) {A : Set ℕ} (ha : A ∈ q) :
    liftSeq d q ∈ closure (stoneCechUnit '' (d '' A)) := by
  have ht : Tendsto (stoneCechUnit ∘ d) (q : Filter ℕ) (𝓝 (liftSeq d q)) :=
    ultrafilter_extend_eq_iff.mp rfl
  exact mem_closure_of_tendsto ht (mem_of_superset ha fun n hn ↦ ⟨d n, ⟨n, hn, rfl⟩, rfl⟩)

private lemma liftSeq_injective (d : ℕ → Y) (hd : Injective d)
    (hc : ∀ A : Set ℕ, IsClosed (d '' A)) : Injective (liftSeq d) := by
  intro p q he
  apply Ultrafilter.eq_of_le
  intro A ha
  by_contra hn
  have hp := liftSeq_mem d p (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  have hq := liftSeq_mem d q ha
  exact Set.disjoint_left.mp (separate_traces (hc Aᶜ) (hc A)
    (disjoint_image_of_injective hd disjoint_compl_left)) hp (he.symm ▸ hq)

omit [SigmaCompactSpace Y] in
private lemma liftSeq_free (d : ℕ → Y) (hi : Injective (liftSeq d))
    (hc : ∀ A : Set ℕ, IsClosed (d '' A)) (q : StoneCechRemainder) :
    liftSeq d q.val ∉ range stoneCechUnit := by
  rintro ⟨y, hy⟩
  have hm := liftSeq_mem d q.val (show univ ∈ q.val from univ_mem)
  rw [← hy] at hm
  have hmem : y ∈ closure (d '' univ) := by
    rw [isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image]
    exact hm
  rw [(hc _).closure_eq] at hmem
  obtain ⟨n, _, rfl⟩ := hmem
  exact q.property ⟨n, hi ((ultrafilter_extend_pure (stoneCechUnit ∘ d) n).trans hy)⟩

private lemma liftSeq_weak (d : ℕ → Y) (hi : Injective (liftSeq d))
    (hc : ∀ A : Set ℕ, IsClosed (d '' A)) (K : CompactExhaustion Y)
    (p : StoneCechRemainder) (hp : SpecialPoints.IsWeakPPoint p)
    (E : Set (StoneCech Y)) (he : E.Countable)
    (he' : ∀ y ∈ E, y ∉ range stoneCechUnit) (hne : liftSeq d p.val ∉ E) :
    liftSeq d p.val ∉ closure E := by
  let T := {q : StoneCechRemainder | liftSeq d q.val ∈ E}
  have ht : T.Countable := he.preimage (hi.comp Subtype.val_injective)
  obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp
    (isClosed_closure.isOpen_compl.mem_nhds (hp T ht hne))
  let C := {q : Ultrafilter ℕ | A ∈ q}
  have hcl : IsClosed (liftSeq d '' C) :=
    ((ultrafilter_isClosed_basic A).isCompact.image
      (continuous_ultrafilter_extend (stoneCechUnit ∘ d))).isClosed
  have hsub : closure (stoneCechUnit '' (d '' A)) ⊆ liftSeq d '' C := by
    refine closure_minimal ?_ hcl
    rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩
    exact ⟨pure n, show A ∈ (pure n : Ultrafilter ℕ) from hn, ultrafilter_extend_pure _ _⟩
  have havoid : ∀ y ∈ E, y ∉ closure (stoneCechUnit '' (d '' A)) := by
    intro y hy hmem
    obtain ⟨q, hq, rfl⟩ := hsub hmem
    have hfree : q ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, rfl⟩
      exact he' _ hy ⟨d n, (ultrafilter_extend_pure (stoneCechUnit ∘ d) n).symm⟩
    exact hs (show (⟨q, hfree⟩ : StoneCechRemainder) ∈ StoneCechRemainder.basicSet A from hq)
      (subset_closure hy)
  exact Set.disjoint_left.mp (countable_separation K (hc A) he he' havoid)
    (liftSeq_mem d p.val ha)

/-- A locally compact σ-compact noncompact space has a weak P-point in its remainder. -/
theorem sigma_proved : LocallyCompactSigmaCompactRemainderHasWeakPPoint := by
  intro X _ h hl hs hn
  let K := CompactExhaustion.choice X
  obtain ⟨d, hd, hc⟩ := escaping_sequence K hn
  have hi := liftSeq_injective d hd hc
  let p := SpecialPoints.weakNonPPoint
  refine ⟨⟨_, liftSeq_free d hi hc p⟩, ?_⟩
  intro E he hne hcl
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hcl
  refine liftSeq_weak d hi hc K p SpecialPoints.weakNonPPoint_isWeakPPoint _
    (he.image Subtype.val) ?_ ?_ hcl
  · rintro _ ⟨q, _, rfl⟩
    exact q.property
  · rintro ⟨q, hq, heq⟩
    have heqq : q = ⟨_, liftSeq_free d hi hc p⟩ := Subtype.ext heq
    exact hne (heqq ▸ hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp0281
