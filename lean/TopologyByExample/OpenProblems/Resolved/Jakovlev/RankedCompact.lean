/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedAnswer
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A weakly first-countable compactum larger than the continuum

Adapt the one-point compactification argument for TBE-OP-0594 to the longer
recursion used for TBE-OP-2126. Closed sets of bounded rank remain compact:
their top layer is finite, since any infinite subset has an accumulation
point of strictly higher rank.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model) working
under the direction of Deklan Webster. This adaptation was written by
Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

open RankedSystem PearlTopologyProceedings1

/-- Only a subset of each infinite set needs to have been assigned to a point. -/
theorem compact_of_bounded_rank
    {I : Type} [LinearOrder I] [WellFoundedLT I] [TopologicalSpace I]
    {S : I → Set I} {N : I → (ℕ → Set I) × ℕ} (hN : ∀ x, Good S N x)
    (hs : ∀ A : Set I, A.Infinite → ∃ x, S x ⊆ A ∧ (S x).Infinite ∧ S x ⊆ Iio x)
    [(sys hN).Compatible] (n : ℕ) :
    ∀ F : Set I, IsClosed F → (∀ x ∈ F, (N x).2 < n) → IsCompact F := by
  induction n with
  | zero =>
    intro F _ hF
    rw [show F = ∅ from eq_empty_of_forall_notMem fun x hx ↦ Nat.not_lt_zero _ (hF x hx)]
    exact isCompact_empty
  | succ n ih =>
    intro F hFc hF
    have hE : {x ∈ F | (N x).2 = n}.Finite := by
      by_contra hi
      obtain ⟨x, hsub, hinf, hbefore⟩ := hs _ hi
      have hex : ∃ y, ∀ j, ((N y).1 j ∩ S x).Infinite := by
        rcases (hN x).acc hbefore hinf ⟨n, fun _ hy ↦ (hsub hy).2.le⟩ with ⟨y, hy⟩ | h
        exacts [⟨y, hy⟩, ⟨x, h⟩]
      obtain ⟨y, hy⟩ := hex
      have hyF : y ∈ F := by
        by_contra h
        obtain ⟨j, hj⟩ := (sys hN).isOpen_iff.mp hFc.isOpen_compl y h
        obtain ⟨z, hz, hzT⟩ := (hy j).nonempty
        exact hj hz (hsub hzT).1
      obtain ⟨z, hz, hne⟩ := (hy 0).exists_notMem_finite (finite_singleton y)
      have ht := ((hN y).lt hz.1 hne).2
      rw [(hsub hz.2).2] at ht
      exact (hF y hyF).not_ge ht
    have hU : IsOpen (⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0) :=
      isOpen_biUnion fun x _ ↦ (sys hN).isOpen 0 x
    have hK := hE.isCompact_biUnion fun x _ ↦ isCompact_nbhd hN x
    refine (hK.union (ih (F \ ⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0) (hFc.sdiff hU)
      fun x hx ↦ ?_)).of_isClosed_subset hFc fun x hx ↦ ?_
    · exact lt_of_le_of_ne (Nat.le_of_lt_succ (hF x hx.1)) fun h ↦
        hx.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, h⟩, (hN x).self 0⟩)
    · by_cases h : x ∈ ⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0
      exacts [.inl h, .inr ⟨hx, h⟩]

/-- CH supplies the compact space of TBE-OP-3794. -/
theorem op3794_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlC51WeaklyFirstCountableCompactCardGtCZfc := by
  obtain ⟨S, hr, hs⟩ := schedule hCH
  obtain ⟨N, hN, -⟩ := exists_data S hr
  let _ : TopologicalSpace Stage := (sys hN).topology
  have : (sys hN).Compatible := ⟨rfl⟩
  have := t2Space hN
  have : WeaklyLocallyCompactSpace Stage := ⟨fun x ↦
    ⟨_, isCompact_nbhd hN x, (sys hN).mem_nhds 0 x⟩⟩
  let A (n : ℕ) : Set Stage := {x | (N x).2 ≤ n}
  let B (p : OnePoint Stage) (n : ℕ) : Set (OnePoint Stage) :=
    p.elim ((↑) '' A n)ᶜ (fun x ↦ (↑) '' (N x).1 n)
  refine ⟨OnePoint Stage, inferInstance, inferInstance, inferInstance, ⟨B, fun p n ↦ ?_,
    fun U ↦ ?_⟩, ?_⟩
  · induction p using OnePoint.rec with
    | infty =>
      refine ⟨?_, compl_subset_compl.mpr (image_mono ?_)⟩
      · rintro ⟨x, -, hx⟩
        exact OnePoint.coe_ne_infty x hx
      · exact fun _ hx ↦ Nat.le_succ_of_le hx
    | coe x =>
      exact ⟨⟨x, (hN x).self n, rfl⟩, image_mono ((hN x).anti (Nat.le_succ _))⟩
  · rw [OnePoint.isOpen_def, (sys hN).isOpen_iff]
    constructor
    · rintro ⟨h1, h2⟩ p hp
      induction p using OnePoint.rec with
      | infty =>
        obtain ⟨k, hk⟩ := exists_rank_le hN (h1 hp)
        refine ⟨k, fun q hq ↦ ?_⟩
        induction q using OnePoint.rec with
        | infty => exact hp
        | coe x =>
          by_contra hx
          exact hq ⟨x, hk x hx, rfl⟩
      | coe x =>
        obtain ⟨m, hm⟩ := h2 x hp
        exact ⟨m, image_subset_iff.mpr hm⟩
    · intro h
      have h2 : ∀ x ∈ ((↑) ⁻¹' U : Set Stage), ∃ m, (sys hN).g m x ⊆ (↑) ⁻¹' U := by
        intro x hx
        obtain ⟨m, hm⟩ := h x hx
        exact ⟨m, image_subset_iff.mp hm⟩
      refine ⟨fun hU ↦ ?_, h2⟩
      obtain ⟨k, hk⟩ := h _ hU
      refine compact_of_bounded_rank hN hs (k + 1) _
        ((sys hN).isOpen_iff.mpr h2).isClosed_compl fun x hx ↦ ?_
      by_contra hxk
      refine hx (hk ?_)
      rintro ⟨y, hy, hyx⟩
      exact hxk (Nat.lt_succ_of_le (OnePoint.coe_injective hyx ▸ hy))
  · exact ((hCH.trans_lt (Order.lt_succ _)).trans_eq mk_stage.symm).trans_le
      (mk_le_of_injective OnePoint.coe_injective)

end TopologyByExample.OpenProblems.Resolved.LongRanked
