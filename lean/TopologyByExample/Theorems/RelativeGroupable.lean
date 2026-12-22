/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverPairs

/-!
# Groupings from relative compactness

At stage n, discard the finitely many sets already chosen and take a finite
block catching all sets of at most n points from the first n pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples.OmegaChooseGroupable

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem unused {U : Set (Set X)} (hu : U ∈ omegaCovers X)
    {A : Set (Set X)} (ha : A.Finite) : Legal .omega (U \ A) := by
  obtain ⟨u, hm, -⟩ := hu.2.finite_subset_avoid ∅ ha
  refine ⟨⟨u, hm⟩, fun v hv ↦ hu.1.isOpen v hv.1, fun _ h ↦ hu.1.not_univ h.1, ?_⟩
  intro s hs
  change s.Finite at hs
  simpa only [hs.coe_toFinset] using hu.2.finite_subset_avoid hs.toFinset ha

/-- An exhaustion by relatively compact sets gives a groupable ω-subcover
of any open ω-cover. -/
theorem of_sigmaRelative [h : SigmaRelative X] : OmegaChooseGroupable X := by
  classical
  intro U hu
  obtain ⟨s, he, hs⟩ := h.out
  let K n := ⋃ i ∈ Finset.range n, s i
  have block (n : ℕ) (A : Set (Set X)) (ha : A.Finite) :
      ∃ B ⊆ U \ A, B.Finite ∧ Catches n ∅ (K n) B :=
    capture (pick_piece hs (Finset.range n)) n _ (unused hu ha)
  choose! F hsub hf hc using block
  let A : ℕ → Set (Set X) := Nat.rec ∅ fun n a ↦ a ∪ F n a
  let B n := F n (A n)
  have ha (n) : (A n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact ih.union (hf n _ ih)
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  have fresh {i j} (hij : i < j) : Disjoint (B i) (B j) := by
    have hi : B i ⊆ A (i + 1) := subset_union_right
    exact Set.disjoint_left.mpr fun _ hui huj ↦
      (hsub j _ (ha j) huj).2 (hmono hij (hi hui))
  refine omegaGroupable_of_blocks hu B (fun n ↦ ⟨hf n _ (ha n), ?_,
    fun _ hm ↦ (hsub n _ (ha n) hm).1⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim fresh (fun e ↦ (fresh e).symm)) ?_
  · obtain ⟨v, hv, -⟩ := hc n _ (ha n) ∅ (by simp) (by simp)
    exact ⟨v, hv⟩
  intro t
  have ht : ∀ᶠ n in atTop, ∀ x ∈ t, x ∈ K n := by
    refine (eventually_all_finset t).mpr fun x _ ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he x
    filter_upwards [eventually_gt_atTop i] with n hn
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hn, hi⟩
  filter_upwards [ht, eventually_ge_atTop t.card] with n hn ht'
  obtain ⟨u, hm, htu⟩ := hc n _ (ha n) t ht' (fun x hx ↦ hn x hx)
  exact ⟨u, hm, subset_union_right.trans htu⟩

end TopologyByExample.SelectionPrinciples.OmegaChooseGroupable
