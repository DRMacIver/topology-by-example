/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Game
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Markov strategies and the number of ladders

For Fréchet–Urysohn compactified ladder spaces, a Markov strategy
for convergence of the set of replies exists exactly when there are
countably many tips. Requiring convergence of the reply sequence
also bounds the number of isolated nodes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems.Data

open Space Alpha.Choice

variable {I N : Type} (A : Data I N)

private theorem countable_compact {K : Set A.Space} (h : IsCompact K) : K.Countable := by
  obtain ⟨F, hf⟩ := ((A.isCompact_iff K).mp h).2
  apply Countable.mono hf
  refine F.finite_toSet.countable.biUnion fun p _ ↦ ?_
  cases p with
  | tip i => exact A.countable_basic i 0
  | node u => exact countable_singleton _

/-- Countably many ladders suffice to test convergence on the entire
compactification, however many other nodes are present. -/
theorem rangeMarkov_of_countable [Countable I] : RangeMarkov (∞ : OnePoint A.Space) := by
  let B (i : I) : Set (OnePoint A.Space) := (↑) '' A.basic i 0
  obtain ⟨V, hv⟩ := ((countable_range B).insert ∅).exists_eq_range (insert_nonempty _ _)
  refine rangeMarkov_iff.mpr ⟨V, fun S _ ↦ ⟨fun h n ↦ ?_, fun h U hu ↦ ?_⟩⟩
  · have he : V n ∈ insert ∅ (range B) := hv.symm ▸ mem_range_self n
    rcases he with hn | ⟨i, hi⟩
    · rw [hn, inter_empty]
      exact finite_empty
    rw [← hi]
    have hk := A.isCompact_basic i 0
    have : T2Space A.Space := A.t2
    have hm : (B i)ᶜ ∈ 𝓝 ∞ :=
      (isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩).mem_nhds infty_notMem_image_coe
    exact (h _ hm).subset fun _ hz ↦ ⟨hz.1, fun e ↦ e hz.2⟩
  obtain ⟨K, hk, he⟩ := hasBasis_nhds_infty.mem_iff.mp hu
  rw [← compl_image_coe] at he
  obtain ⟨F, hf⟩ := ((A.isCompact_iff K).mp hk.2).2
  have hC (p : A.Space) : (S ∩ ((↑) '' A.cell 0 p)).Finite := by
    cases p with
    | tip i =>
      obtain ⟨n, hn⟩ := hv.subset (.inr (mem_range_self i))
      change (S ∩ B i).Finite
      exact hn ▸ h n
    | node u => exact (finite_singleton (node u : A.Space)).image _ |>.subset inter_subset_right
  refine (F.finite_toSet.biUnion (fun p _ ↦ hC p)).subset ?_
  rintro s ⟨hs, hn⟩
  obtain ⟨p, hp, rfl⟩ := not_not.mp (mt (@he s) hn)
  obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.mp (hf hp)
  exact mem_iUnion₂.mpr ⟨q, hq, hs, mem_image_of_mem _ hpq⟩

variable [FrechetUrysohnSpace (OnePoint A.Space)]

/-- If a response neighbourhood misses all but finitely many rungs
of a ladder, the compact set it avoids must contain that tip. -/
theorem rangeMarkov_iff_countable : RangeMarkov (∞ : OnePoint A.Space) ↔ Countable I := by
  refine ⟨fun h ↦ ?_, fun _ ↦ A.rangeMarkov_of_countable⟩
  obtain ⟨V, hv, he⟩ := h.near
  choose K hk hn using fun n ↦ hasBasis_nhds_infty.mem_iff.mp (hv n).mem_nhds
  have ht (i : I) : (tip i : A.Space) ∈ ⋃ n, K n := by
    have : T2Space A.Space := A.t2
    have hc := A.isCompact_basic i 0
    obtain ⟨n, hf⟩ := he _ ((isOpen_compl_image_coe.mpr
      ⟨hc.isClosed, hc⟩).mem_nhds infty_notMem_image_coe)
    refine mem_iUnion.mpr ⟨n, (hk n).1.mem_of_tendsto (A.tendsto i) ?_⟩
    let f := fun j ↦ (↑(node (A.s i j) : A.Space) : OnePoint A.Space)
    have hi : Injective f := fun _ _ e ↦ A.inj i (node.inj (coe_injective e))
    obtain ⟨m, hm⟩ := (hf.preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop m] with j hj
    by_contra h'
    exact hj.not_ge (hm ⟨hn n (.inl ⟨_, h', rfl⟩), fun e ↦
      e (mem_image_of_mem _ (node_mem_basic.mpr ⟨j, Nat.zero_le _, rfl⟩))⟩)
  have hc := countable_iUnion fun n ↦ A.countable_compact (hk n).2
  exact countable_univ_iff.mp ((hc.preimage (show Injective (tip : I → A.Space) from
    fun _ _ he ↦ tip.inj he)).mono fun i _ ↦ ht i)

/-- Sequence convergence also imposes countability of all the nodes. -/
theorem markov_iff_countable :
    Markov (∞ : OnePoint A.Space) ↔ Countable I ∧ Countable N := by
  constructor
  · intro h
    refine ⟨A.rangeMarkov_iff_countable.mp h.rangeMarkov, ?_⟩
    obtain ⟨V, hv, he⟩ := markov_iff.mp h
    choose K hk hn using fun n ↦ hasBasis_nhds_infty.mem_iff.mp (hv n).mem_nhds
    have ht (u : N) : (node u : A.Space) ∈ ⋃ n, K n := by
      obtain ⟨n, hs⟩ := he _ ((isOpen_compl_image_coe.mpr
        ⟨isClosed_singleton (x := (node u : A.Space)), isCompact_singleton⟩).mem_nhds
        infty_notMem_image_coe)
      refine mem_iUnion.mpr ⟨n, by_contra fun h' ↦ ?_⟩
      exact hs (hn n (.inl ⟨_, h', rfl⟩)) (mem_image_of_mem _ rfl)
    have hc := countable_iUnion fun n ↦ A.countable_compact (hk n).2
    exact countable_univ_iff.mp ((hc.preimage (show Injective (node : N → A.Space) from
      fun _ _ he ↦ node.inj he)).mono fun u _ ↦ ht u)
  rintro ⟨hI, hN⟩
  have : Countable A.Space := by
    apply Surjective.countable (f := (Sum.elim tip node : I ⊕ N → A.Space))
    rintro (i | u)
    · exact ⟨.inl i, rfl⟩
    exact ⟨.inr u, rfl⟩
  have : Countable (OnePoint A.Space) := inferInstanceAs (Countable (Option A.Space))
  exact markov_countable.mpr A.rangeMarkov_of_countable.tested

end TopologyByExample.LadderSystems.Data
