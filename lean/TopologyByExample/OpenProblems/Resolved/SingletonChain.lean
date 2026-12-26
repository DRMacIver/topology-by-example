/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.OpenProblems.Resolved.Towers

/-!
# Decreasing families of closed sets with a one-point intersection, under CH

An infinite compact Hausdorff space contains the closure `K` of a countable infinite set, and each
point of `K` has a neighbourhood base in `K` of at most `𝔠` closed sets. Under CH the
intersections of the initial segments of such a base at a non-isolated point form a decreasing
family of length `ω₁` or `ω` with intersection one point. This is the positive half of
TBE-OP-3789.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SingletonChain

/-- **TBE-OP-3789**, the positive half: it holds under CH. -/
theorem op3789_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlTopologyProceedings1.PearlC20InfiniteCompactSingletonChainClosedLeW1 := by
  classical
  intro X _ _ _ _
  let f : ℕ → X := Infinite.natEmbedding X
  have hf : (range f).Infinite := infinite_range_of_injective (Infinite.natEmbedding X).injective
  let K := closure (range f)
  obtain ⟨p, hpK, hp⟩ := hf.exists_accPt_of_subset_isCompact isClosed_closure.isCompact
    (subset_closure (s := range f))
  let I := {S : Set ℕ // closure (f '' S) ∈ 𝓝[K] p}
  let V : I → Set X := fun S => closure (f '' S.val)
  have hVn : ∀ i, V i ∈ 𝓝[K] p := fun i => i.property
  have hpV : ∀ i, p ∈ V i := fun i => mem_of_mem_nhdsWithin hpK (hVn i)
  have hbase : ∀ W, IsOpen W → p ∈ W → ∃ i, V i ⊆ W := by
    intro W hW hpW
    obtain ⟨C, hC, hCc, hCW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hpW)
    refine ⟨⟨{n | f n ∈ interior C}, ?_⟩, ?_⟩
    · refine mem_nhdsWithin.2 ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.2 hC, ?_⟩
      refine (isOpen_interior.inter_closure).trans (closure_mono ?_)
      rintro _ ⟨hy, n, rfl⟩
      exact ⟨n, hy, rfl⟩
    · refine (closure_minimal ?_ hCc).trans hCW
      rintro _ ⟨n, hn, rfl⟩
      exact interior_subset hn
  have hbig : ∀ G ∈ 𝓝[K] p, ¬ (K ∩ G).Subsingleton := by
    intro G hG hs
    obtain ⟨O, hO, hpO, hOG⟩ := mem_nhdsWithin.1 hG
    obtain ⟨y, ⟨hyO, hy⟩, hne⟩ := accPt_iff_nhds.1 hp O (hO.mem_nhds hpO)
    have hyK : y ∈ K := subset_closure hy
    exact hne (hs ⟨hyK, hOG ⟨hyO, hyK⟩⟩ ⟨hpK, hOG ⟨hpO, hpK⟩⟩)
  have : Nonempty I := ⟨⟨univ, by simpa using self_mem_nhdsWithin⟩⟩
  have hIc : #I ≤ 𝔠 := (mk_subtype_le _).trans (by simp)
  obtain ⟨e, he⟩ := Towers.exists_enumeration hCH hIc
  let F : OmegaOne → Set X := fun α => K ∩ ⋂ β ∈ Iio α, V (e β)
  have hFc : ∀ α, IsClosed (F α) := fun α =>
    isClosed_closure.inter (isClosed_biInter fun _ _ => isClosed_closure)
  have hpF : ∀ α, p ∈ F α := fun α => ⟨hpK, mem_iInter₂.2 fun _ _ => hpV _⟩
  by_cases hall : ∀ α, ¬ (F α).Subsingleton
  · refine ⟨OmegaOne, inferInstance, F, ⟨⟨?_⟩, ?_, fun α => ⟨hFc α, hall α⟩, ?_, p,
      mem_iInter.2 hpF, fun y hy => ?_⟩⟩
    · exact Classical.choice (Cardinal.mk_ne_zero_iff.1 (by
        rw [OrdinalCardinalities.omegaOne]
        exact (aleph_pos 1).ne'))
    · exact OrdinalCardinalities.omegaOne.le
    · intro α β hαβ
      exact inter_subset_inter_right _ (biInter_subset_biInter_left (Iio_subset_Iio hαβ))
    · by_contra hne
      obtain ⟨i, hi⟩ := hbase {y}ᶜ isOpen_compl_singleton fun h => hne h.symm
      obtain ⟨β, rfl⟩ := he i
      obtain ⟨α, hα⟩ := exists_gt β
      exact hi (mem_iInter₂.1 (mem_iInter.1 hy α).2 β hα) rfl
  · push Not at hall
    obtain ⟨α, hα⟩ := hall
    have hFp : ∀ y ∈ F α, y = p := fun y hy => hα hy (hpF α)
    have hcount : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    obtain ⟨g, hg⟩ : ∃ g : ℕ → I, ∀ y ∈ K, (∀ n, y ∈ V (g n)) → y = p := by
      rcases isEmpty_or_nonempty (Iio α) with hE | hN
      · refine ⟨fun _ => Classical.arbitrary I, fun y hy _ => hFp y ⟨hy, ?_⟩⟩
        exact mem_iInter₂.2 fun β hβ => (hE.false ⟨β, hβ⟩).elim
      · obtain ⟨s, hs⟩ := exists_surjective_nat (Iio α)
        refine ⟨fun n => e (s n).val, fun y hy h => hFp y ⟨hy, mem_iInter₂.2 fun β hβ => ?_⟩⟩
        obtain ⟨n, hn⟩ := hs ⟨β, hβ⟩
        have h1 : y ∈ V (e (s n).val) := h n
        rw [hn] at h1
        exact h1
    refine ⟨ℕ, inferInstance, fun n => K ∩ ⋂ k ∈ Finset.range (n + 1), V (g k), inferInstance,
      ?_, fun n => ⟨?_, hbig _ ?_⟩, ?_, p, ?_, fun y hy => ?_⟩
    · exact mk_le_aleph0.trans (aleph0_le_aleph 1)
    · exact isClosed_closure.inter (isClosed_biInter fun _ _ => isClosed_closure)
    · exact (biInter_finset_mem _).2 fun k _ => hVn (g k)
    · intro m n hmn
      refine inter_subset_inter_right _ (biInter_subset_biInter_left fun k hk => ?_)
      exact Finset.mem_range.2 ((Finset.mem_range.1 hk).trans_le (by omega))
    · exact mem_iInter.2 fun n => ⟨hpK, mem_iInter₂.2 fun _ _ => hpV _⟩
    · refine hg y (mem_iInter.1 hy 0).1 fun n => ?_
      exact mem_iInter₂.1 (mem_iInter.1 hy n).2 n (Finset.mem_range.2 (Nat.lt_succ_self n))

end TopologyByExample.OpenProblems.Resolved.SingletonChain
