/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualCovers
public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.RelativeGroupable

/-!
# Groupable ω-subcovers from eventual compact selections

At round n a finite part of an ω-cover catches all sets of at most n
points in a neighbourhood of a prescribed compact set. Apply eventual
selection to such neighbourhoods. By first discarding longer initial
segments of the cover we can thin the blocks to pairwise disjoint ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.CoverGames

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Finite selections eventually catching each compact set also give finite
selections eventually catching each finite set from sequences of ω-covers. -/
theorem EventualCompactSelection.omega_selection (h : EventualCompactSelection X)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ B : ℕ → Set (Set X), (∀ n, B n ⊆ U n ∧ (B n).Finite) ∧
      ∀ s : Finset X, ∀ᶠ n in atTop, ∃ u ∈ B n, (s : Set X) ⊆ u := by
  classical
  let V (n : ℕ) := {W | Good n (U n) W}
  have hc (n : ℕ) (K : Set X) (hk : IsCompact K) : ∃ W ∈ V n, K ⊆ W := by
    apply finite_piece _ (hu n) n
    exact fun A ho hx ↦ hk.elim_finite_subcover A ho fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  obtain ⟨A, ha, he⟩ := h.select V (fun _ _ hw ↦ hw.1) hc
  choose! F hf hfin hcatch using fun n W (hw : W ∈ A n) ↦ ((ha n).1 hw).2
  refine ⟨fun n ↦ ⋃ W ∈ A n, F n W, fun n ↦ ⟨iUnion₂_subset (hf n),
    (ha n).2.biUnion (hfin n)⟩, fun s ↦ ?_⟩
  filter_upwards [he _ s.finite_toSet.isCompact, eventually_ge_atTop s.card] with n hn hsn
  obtain ⟨W, hw, hs⟩ := hn
  obtain ⟨u, hm, hsu⟩ := hcatch n W hw s hsn hs
  exact ⟨u, mem_iUnion₂.mpr ⟨W, hw, hm⟩, subset_union_right.trans hsu⟩

/-- Eventual finite selections for compact sets give groupable ω-subcovers. -/
theorem EventualCompactSelection.groupable (h : EventualCompactSelection X) :
    OmegaChooseGroupable X := by
  classical
  intro U hu
  have : CountableSubcover .compact X := h.kMenger.countable
  have hl : CountableSubcover .omega X := omega_of_kLindelof
  have hw : Legal .omega U := by
    simpa only [sdiff_empty] using OmegaChooseGroupable.unused hu finite_empty
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U hw
  have hw' : V ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset (fun v hm ↦ hu.1.isOpen v (hv hm))
      (fun he ↦ hu.1.not_univ (hv he)) (fun s ↦ hcov s s.finite_toSet)
  obtain ⟨u, he⟩ := hc.exists_eq_range hw'.1.nonempty
  obtain ⟨B, hb, hcatch⟩ := h.omega_selection _ fun n ↦
    OmegaChooseGroupable.unused hw' ((finite_Iio n).image u)
  have step (n : ℕ) : ∀ᶠ m in atTop, n < m ∧ Disjoint (B n) (B m) := by
    refine (eventually_gt_atTop n).and ?_
    simp only [Set.disjoint_left]
    refine ((hb n).2.eventually_all).mpr fun v hv ↦ ?_
    obtain ⟨i, rfl⟩ := he.subset ((hb n).1 hv).1
    exact (eventually_gt_atTop i).mono fun m hm hmem ↦
      ((hb m).1 hmem).2 (mem_image_of_mem u hm)
  choose f hf using fun n ↦ eventually_atTop.mp (step n)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hcatch ∅)
  let k : ℕ → ℕ := Nat.rec N fun _ n ↦ f n
  have hk : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ (hf (k n) _ le_rfl).1
  have hd {i j : ℕ} (hij : i < j) : Disjoint (B (k i)) (B (k j)) :=
    (hf (k i) _ (hk.monotone hij)).2
  refine omegaGroupable_of_blocks hu (fun n ↦ B (k n))
    (fun n ↦ ⟨(hb _).2, ?_, fun _ hm ↦ hv ((hb _).1 hm).1⟩)
    (fun _ _ hne ↦ (lt_or_gt_of_ne hne).elim hd (fun e ↦ (hd e).symm))
    (fun s ↦ hk.tendsto_atTop.eventually (hcatch s))
  obtain ⟨v, hm, -⟩ := hN (k n) (hk.monotone (Nat.zero_le n))
  exact ⟨v, hm⟩

end TopologyByExample.CoverGames
