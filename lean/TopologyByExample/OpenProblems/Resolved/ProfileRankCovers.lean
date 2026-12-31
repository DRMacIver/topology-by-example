/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRankSpace
import TopologyByExample.OpenProblems.Resolved.FilteredBase.PerfectBase
import TopologyByExample.Theorems.TinyBundle009
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Tactic

/-!
# Open covers obtained from a two-step presentation

The first image of a metric space has a σ-point-finite base. On the second step each open
tail has an increasing sequence of open sets eventually containing each fibre over it, and
at each stage these sets are point-finite as the tail varies. By compactness of fibres and
category, one stage of this approximation must cover whole fibres densely on the same
patch for infinitely many distinct tails.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.MobiRanks

open Opit1MobiOrderedCpMauldin

variable {M Y : Type} [TopologicalSpace M] [TopologicalSpace Y]

private theorem image_basis (p : M → Y) (hp : IsOpenBicompactMap p) [MetrizableSpace M] :
    ∃ B : ℕ → Set (Set Y), IsTopologicalBasis (⋃ n, B n) ∧
      ∀ n y, {U ∈ B n | y ∈ U}.Finite := by
  have : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_metrizableSpace
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := M)
  refine ⟨fun n ↦ Set.image p '' B n, ?_, ?_⟩
  · rw [← image_iUnion]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hu, rfl⟩
      exact hp.2.1 _ (hb.isOpen hu)
    intro y V hy hv
    obtain ⟨x, rfl⟩ := hp.2.2.1 y
    obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open hy (hv.preimage hp.1)
    exact ⟨_, mem_image_of_mem _ hu, mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩
  intro n y
  have h := (hf n).finite_nonempty_inter_compact (hp.2.2.2 y).1
  refine (h.image fun b ↦ p '' b.val).subset ?_
  rintro _ ⟨⟨U, hu, rfl⟩, x, hx, he⟩
  exact ⟨⟨U, hu⟩, ⟨x, hx, he⟩, rfl⟩

variable {B : ℕ → Set (Set Y)} {q : Y → Line}

private theorem stages (hq : IsOpenBicompactMap q) (hb : IsTopologicalBasis (⋃ n, B n))
    (hf : ∀ n y, {U ∈ B n | y ∈ U}.Finite) :
    ∃ P : ℕ → OmegaOne → Set Y, (∀ n α, IsOpen (P n α)) ∧
      (∀ n y, {α | y ∈ P n α}.Finite) ∧
      ∀ α, tail α ⊆ ⋃ n, {x | q ⁻¹' {x} ⊆ P n α} := by
  classical
  have tag_exists (U : Set Y) : ∃ e : ℕ → OmegaOne,
      ∀ α, U.Nonempty → U ⊆ q ⁻¹' tail α → α ∈ range e := by
    rcases U.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
    · exact ⟨fun _ ↦ ⊥, fun _ h ↦ (not_nonempty_empty h).elim⟩
    obtain ⟨e, he⟩ := (OmegaOne.countable_Iio (level (q y))).exists_eq_range
      ⟨⊥, positive _⟩
    exact ⟨e, fun α _ h ↦ he ▸ (show α ∈ Iio (level (q y)) from h hy)⟩
  choose e he using tag_exists
  let L (n : ℕ) := ⋃ k ∈ Finset.range (n + 1), B k
  let P (n : ℕ) (α : OmegaOne) :=
    {y | ∃ U ∈ L n, y ∈ U ∧ α ∈ e U '' (Finset.range (n + 1) : Set ℕ)}
  have ho (n α) : IsOpen (P n α) := by
    rw [isOpen_iff_forall_mem_open]
    rintro y ⟨U, hu, hy, h⟩
    obtain ⟨k, _, hm⟩ := mem_iUnion₂.mp hu
    exact ⟨U, fun _ hx ↦ ⟨U, hu, hx, h⟩, hb.isOpen (mem_iUnion.mpr ⟨k, hm⟩), hy⟩
  have hmon (α) {n m : ℕ} (h : n ≤ m) : P n α ⊆ P m α := by
    rintro y ⟨U, hu, hy, i, hi, he⟩
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hu
    have hs := Finset.range_mono (Nat.succ_le_succ h)
    exact ⟨U, mem_iUnion₂.mpr ⟨k, hs hk, hm⟩, hy, i, hs hi, he⟩
  refine ⟨P, ho, ?_, ?_⟩
  · intro n y
    let R := ⋃ k ∈ Finset.range (n + 1), {U ∈ B k | y ∈ U}
    have hr : R.Finite := (Finset.finite_toSet _).biUnion fun _ _ ↦ hf _ y
    refine (hr.biUnion (t := fun U ↦ e U '' (Finset.range (n + 1) : Set ℕ))
      fun U _ ↦ (Finset.finite_toSet _).image _).subset ?_
    rintro α ⟨U, hu, hy, ha⟩
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hu
    exact mem_iUnion₂.mpr ⟨U, mem_iUnion₂.mpr ⟨k, hk, hm, hy⟩, ha⟩
  intro α x hx
  apply mem_iUnion.mpr
  refine (hq.2.2.2 x).1.elim_directed_cover (fun n ↦ P n α) (fun n ↦ ho n α) ?_
    fun i j ↦ ⟨max i j, hmon α (le_max_left _ _), hmon α (le_max_right _ _)⟩
  intro y hy
  have hm : q y ∈ tail α := (show q y = x from hy).symm ▸ hx
  obtain ⟨U, hu, hyu, hs⟩ := hb.exists_subset_of_mem_open hm ((open_tail α).preimage hq.1)
  obtain ⟨k, hk⟩ := mem_iUnion.mp hu
  obtain ⟨i, rfl⟩ := he U α ⟨y, hyu⟩ hs
  exact mem_iUnion.mpr ⟨max k i, U,
    mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_left _ _)), hk⟩, hyu,
    i, Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right _ _)), rfl⟩

private theorem choose_patch {α : OmegaOne} {S : ℕ → Set Line}
    (hs : tail α ⊆ ⋃ n, S n) :
    ∃ n m γ, (intervals m).Nonempty ∧ patch (intervals m) γ ⊆ closure (S n) := by
  have h : ∃ n, (interior (closure (S n))).Nonempty := by
    by_contra! hn
    have hm : IsMeagre (⋃ n, S n) := isMeagre_iUnion fun n ↦
      (show IsNowhereDense (S n) from hn n).isMeagre
    obtain ⟨t, ht⟩ := patch_ne isOpen_univ univ_nonempty α
    exact not_isMeagre_of_isOpen (open_tail α) ⟨t, ht.2⟩ (hm.mono hs)
  obtain ⟨n, t, ht⟩ := h
  obtain ⟨m, γ, h₁, h₂⟩ := refine_patch isOpen_interior ht
  exact ⟨n, m, γ, ⟨_, h₁.1⟩, h₂.trans interior_subset⟩

private theorem repeated (e : OmegaOne → ℕ × ℕ) :
    ∃ k, (e ⁻¹' {k}).Infinite := by
  by_contra! h
  exact not_countable_univ (α := OmegaOne)
    ((countable_iUnion fun k ↦ (h k).countable).mono fun x _ ↦ mem_iUnion.mpr ⟨e x, rfl⟩)


/-- One patch on which a sequence of open sets covers entire fibres densely,
although no point in the middle space belongs to every set in the sequence. -/
public theorem data [T1Space Y] [MetrizableSpace M] {p : M → Y} (hp : IsOpenBicompactMap p)
    (hq : IsOpenBicompactMap q) :
    ∃ (D : Set (Set Y)) (P : ℕ → Set Y) (I : Set ℝ) (γ : OmegaOne),
      IsTopologicalBasis D ∧ (∀ x, {U ∈ D | x ∈ q '' U}.Countable) ∧
      (∀ j, IsOpen (P j)) ∧ (∀ y, ¬ ∀ j, y ∈ P j) ∧
      IsOpen I ∧ I.Nonempty ∧ ∀ j, patch I γ ⊆ closure {x | q ⁻¹' {x} ⊆ P j} := by
  obtain ⟨B, hb, hf⟩ := image_basis p hp
  obtain ⟨P, ho, hfin, hs⟩ := stages hq hb hf
  choose n m δ hn hm using fun α ↦ choose_patch (hs α)
  let e (α : OmegaOne) := (n α, m α)
  obtain ⟨⟨i, k⟩, h⟩ := repeated e
  let α (j : ℕ) := (h.natEmbedding _ j).val
  have hi : Injective α := fun _ _ h' ↦ (h.natEmbedding _).injective (Subtype.ext h')
  have he (j : ℕ) : e (α j) = (i, k) := (h.natEmbedding _ j).property
  obtain ⟨γ, hg⟩ := OmegaOne.bddAbove_of_countable (countable_range (δ ∘ α))
  refine ⟨⋃ n, B n, fun j ↦ P i (α j), intervals k, γ, hb, ?_, fun _ ↦ ho _ _, ?_,
    interval_open _, ?_, ?_⟩
  · intro x
    have hc (y : Y) : {U ∈ ⋃ n, B n | y ∈ U}.Countable := by
      refine (countable_iUnion fun n ↦ (hf n y).countable).mono ?_
      rintro U ⟨hu, hy⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact mem_iUnion.mpr ⟨n, hn, hy⟩
    refine (ProfilePerfectBase.countable_meeting hb hc (hq.2.2.2 x).1).mono ?_
    rintro U ⟨hu, y, hy, hxy⟩
    exact ⟨hu, y, hxy, hy⟩
  · intro y hy
    refine infinite_range_of_injective hi ((hfin i y).subset ?_)
    rintro _ ⟨j, rfl⟩
    exact hy j
  · rw [← show m (α 0) = k from (Prod.mk.inj (he 0)).2]
    exact hn _
  intro j
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj (he j)
  have hj := hm (α j)
  rw [h₁, h₂] at hj
  exact fun x hx ↦ hj ⟨hx.1, (hg (mem_range_self j)).trans_lt hx.2⟩

end TopologyByExample.OpenProblems.Resolved.MobiRanks
