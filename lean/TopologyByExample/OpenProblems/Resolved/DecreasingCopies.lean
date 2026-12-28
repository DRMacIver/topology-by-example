/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.TinyBundle023
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# A decreasing chain of copies of βℕ under CH

Countably many decreasing infinite closed subsets of βℕ have infinite
intersection. This allows us to decide all subsets of ℕ in a recursion
of length ω₁ under CH, taking a proper copy of βℕ at every stage. The
intersection is then a singleton. A fixed embedding takes the chain
into the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DecreasingCopies

open StoneCechNaturals

private abbrev B := Ultrafilter ℕ

private theorem big : 𝔠 ≤ #B :=
  mk_range_branchUltrafilter ▸ mk_set_le (range branchUltrafilter)

private theorem infinite_inter {J : Type} [LinearOrder J] [Countable J] (K : J → Set B)
    (ha : Antitone K) (hi : ∀ j, (K j).Infinite) (hc : ∀ j, IsClosed (K j)) :
    (⋂ j, K j).Infinite := by
  have : Infinite B := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans big)
  cases isEmpty_or_nonempty J with
  | inl _ => simpa using (infinite_univ : (univ : Set B).Infinite)
  | inr _ =>
    obtain ⟨e, -, he⟩ := exists_seq_monotone_tendsto_atTop_atTop J
    choose S hs hf hn using fun n ↦ (hi (e n)).exists_subset_ncard_eq n
    let A := ⋃ n, S n
    have hinf : A.Infinite := by
      intro h
      have hle (n) := ncard_le_ncard (subset_iUnion S n) h
      exact (Nat.not_succ_le_self A.ncard) ((hn _).symm.le.trans (hle _))
    have hsub : closure A ⊆ A ∪ ⋂ j, K j := by
      intro x hx
      apply or_iff_not_imp_left.mpr
      intro h
      refine mem_iInter.mpr fun j ↦ ?_
      obtain ⟨N, hN⟩ := eventually_atTop.1 (he.eventually (eventually_ge_atTop j))
      let P := ⋃ n ∈ Iio N, S n
      have hp : P.Finite := (finite_Iio N).biUnion fun n _ ↦ hf n
      have hle : A ⊆ P ∪ K j := by
        refine iUnion_subset fun n ↦ ?_
        rcases lt_or_ge n N with h | h
        · exact fun x hx ↦ Or.inl (mem_iUnion₂.mpr ⟨n, h, hx⟩)
        exact fun x hx ↦ Or.inr (ha (hN n h) (hs n hx))
      refine (closure_minimal hle (hp.isClosed.union (hc j)) hx).resolve_left ?_
      intro hxP
      obtain ⟨n, -, hxn⟩ := mem_iUnion₂.mp hxP
      exact h (mem_iUnion.mpr ⟨n, hxn⟩)
    intro hfin
    obtain ⟨f, hf'⟩ := exists_closedEmbedding_of_infinite_isClosed
      (hinf.mono subset_closure) isClosed_closure
    have hcount : (closure A).Countable :=
      ((countable_iUnion fun n ↦ (hf n).countable).union hfin.countable).mono hsub
    exact aleph0_lt_continuum.not_ge
      ((big.trans (mk_le_of_injective hf'.injective)).trans
        (le_aleph0_iff_set_countable.mpr hcount))

private theorem proper {K : Set B} (hi : K.Infinite) (hc : IsClosed K) :
    ∃ L ⊂ K, L.Infinite ∧ IsClosed L := by
  obtain ⟨x, hx, y, hy, hne⟩ := hi.nontrivial
  obtain ⟨U, V, hu, hv, hxU, hyV, hd⟩ := t2_separation hne
  have hs : K ⊆ (K \ U) ∪ (K \ V) := by
    intro z hz
    by_cases h : z ∈ U
    · exact Or.inr ⟨hz, hd.notMem_of_mem_left h⟩
    exact Or.inl ⟨hz, h⟩
  rcases infinite_union.mp (hi.mono hs) with h | h
  · exact ⟨_, ⟨sdiff_subset, fun e ↦ (e hx).2 hxU⟩, h, hc.sdiff hu⟩
  exact ⟨_, ⟨sdiff_subset, fun e ↦ (e hy).2 hyV⟩, h, hc.sdiff hv⟩

private def Copy (K : Set B) : Prop := Nonempty (↥K ≃ₜ B)

private theorem Copy.infinite {K : Set B} (h : Copy K) : K.Infinite := by
  obtain ⟨e⟩ := h
  exact aleph0_le_mk_set.mp (aleph0_le_continuum.trans
    (big.trans (mk_le_of_injective e.symm.injective)))

private theorem Copy.closed {K : Set B} (h : Copy K) : IsClosed K := by
  obtain ⟨e⟩ := h
  exact (isCompact_iff_compactSpace.mpr (e.symm.compactSpace)).isClosed

private def decides (K : Set B) (A : Set ℕ) : Prop :=
  ∀ p ∈ K, ∀ q ∈ K, A ∈ p ↔ A ∈ q

private theorem refine_copy (K : Set B) (A : Set ℕ) (hi : K.Infinite) (hc : IsClosed K) :
    ∃ L ⊂ K, Copy L ∧ decides L A := by
  obtain ⟨W, hw, hwi, hwc⟩ := proper hi hc
  let V := {p : B | A ∈ p}
  have h : ∃ T ⊆ W, T.Infinite ∧ IsClosed T ∧ decides T A := by
    have hu : W ⊆ (W ∩ V) ∪ (W \ V) :=
      fun _ hx ↦ (em _).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
    rcases infinite_union.mp (hwi.mono hu) with h | h
    · exact ⟨_, inter_subset_left, h, hwc.inter (ultrafilter_isClosed_basic A),
        fun _ hp _ hq ↦ iff_of_true hp.2 hq.2⟩
    exact ⟨_, sdiff_subset, h, hwc.sdiff (ultrafilter_isOpen_basic A),
      fun _ hp _ hq ↦ iff_of_false hp.2 hq.2⟩
  obtain ⟨T, ht, hti, htc, hd⟩ := h
  obtain ⟨f, hf⟩ := exists_closedEmbedding_of_infinite_isClosed hti htc
  let g := (Subtype.val : T → B) ∘ f
  have he : IsEmbedding g := IsEmbedding.subtypeVal.comp hf.isEmbedding
  have hr : range g ⊆ T := range_subset_iff.mpr fun p ↦ (f p).property
  exact ⟨_, Set.ssubset_of_subset_of_ssubset (hr.trans ht) hw, ⟨he.toHomeomorph.symm⟩,
    fun p hp q hq ↦ hd p (hr hp) q (hr hq)⟩

private abbrev O := OrdinalCombinatorics.OmegaOne

private theorem recursion (A : O → Set ℕ) :
    ∃ K : O → Set B, ∀ i, Copy (K i) ∧ decides (K i) (A i) ∧ ∀ j < i, K i ⊂ K j := by
  classical
  let next (i : O) (p : ∀ j < i, Set B) :=
    let S := ⋂ j : Iio i, p j.val j.property
    if h : S.Infinite ∧ IsClosed S then (refine_copy S (A i) h.1 h.2).choose else ∅
  let K : O → Set B := WellFoundedLT.fix next
  refine ⟨K, fun i ↦ ?_⟩
  induction i using (wellFounded_lt (α := O)).induction with
  | _ i ih =>
    have : Countable (Iio i) := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp (by
      simp))
    let P (j : Iio i) := K j.val
    have ha : Antitone P := by
      intro j k hjk
      rcases lt_or_eq_of_le hjk with h | h
      · exact ((ih k.val k.property).2.2 _ h).1
      exact h ▸ Subset.rfl
    have hc (j : Iio i) : IsClosed (P j) := (ih j.val j.property).1.closed
    have hs := infinite_inter P ha (fun j ↦ (ih j.val j.property).1.infinite) hc
    let S := ⋂ j, P j
    have h : S.Infinite ∧ IsClosed S := ⟨hs, isClosed_iInter hc⟩
    have he : K i = (refine_copy S (A i) h.1 h.2).choose := by
      conv_lhs => unfold K; rw [WellFoundedLT.fix_eq]
      exact dite_eq_left h
    rw [he]
    have hr := (refine_copy S (A i) h.1 h.2).choose_spec
    exact ⟨hr.2.1, hr.2.2, fun j hj ↦
      Set.ssubset_of_ssubset_of_subset hr.1 (iInter_subset P ⟨j, hj⟩)⟩

/-- Under CH a strictly decreasing ω₁-chain of copies of βℕ in ℕ* can meet
in a single point. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.DecreasingOmega1ChainBetaNatOnePointIntersection := by
  classical
  have hO : #O = ℵ₁ := by simp
  obtain ⟨e⟩ : Nonempty (O ≃ Set ℕ) := by
    apply Cardinal.eq.mp
    rw [hO, mk_set, mk_nat, two_power_aleph0, hch]
  have : Nonempty O := ⟨e.symm ∅⟩
  obtain ⟨K, hk⟩ := recursion e
  have hd : Directed (· ⊇ ·) K := by
    intro i j
    rcases lt_or_ge i j with h | h
    · exact ⟨j, ((hk j).2.2 i h).1, Subset.rfl⟩
    rcases lt_or_eq_of_le h with h | h
    · exact ⟨i, Subset.rfl, ((hk i).2.2 j h).1⟩
    exact ⟨i, Subset.rfl, h ▸ Subset.rfl⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd
    (fun i ↦ (hk i).1.infinite.nonempty) (fun i ↦ (hk i).1.closed.isCompact)
    (fun i ↦ (hk i).1.closed)
  have heq : ⋂ i, K i = {p} := by
    refine Subset.antisymm (fun q hq ↦ Ultrafilter.ext fun A ↦ ?_) (singleton_subset_iff.mpr hp)
    obtain ⟨i, rfl⟩ := e.surjective A
    exact (hk i).2.1 q (mem_iInter.mp hq i) p (mem_iInter.mp hp i)
  let f := Solutions.TbeOp2653.remainderHomeomorph.symm ∘ StoneCechRemainder.betaEmbedding
  have hf : IsEmbedding f := Solutions.TbeOp2653.remainderHomeomorph.symm.isEmbedding.comp
    StoneCechRemainder.isClosedEmbedding_betaEmbedding.isEmbedding
  refine ⟨fun i ↦ f '' K i, ?_, ?_, f p, ?_⟩
  · intro i
    obtain ⟨g⟩ := (hk i).1
    exact ⟨(hf.homeomorphImage _).symm.trans g⟩
  · intro i j hij
    have h := (hk j).2.2 i hij
    exact ⟨image_mono h.1, fun h' ↦ h.2 ((image_subset_image_iff hf.injective).mp h')⟩
  rw [← hf.injective.injOn.image_iInter_eq, heq, image_singleton]

end TopologyByExample.OpenProblems.Resolved.DecreasingCopies
