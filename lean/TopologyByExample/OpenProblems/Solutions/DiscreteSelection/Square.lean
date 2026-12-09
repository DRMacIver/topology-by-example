/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.DiscreteSelection.Blocks
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Converse
public import Mathlib.Topology.Perfect

/-!
# Finding blocks in a compact space that maps onto the square

Pass to a minimal closed set that still maps onto the unit square. Every relatively
open patch of this closed set contains the full inverse image of a nonempty open
rectangle. Inside each basic rectangle choose two vertical pieces on unused lines.
The second coordinate allows us to shrink a piece past any finite list of points.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

private abbrev I := unitInterval

/-- Choose distinct representatives from a sequence of infinite sets. -/
private theorem exists_distinct_representatives {Y : Type*} (u : ℕ → Set Y)
    (hu : ∀ n, (u n).Infinite) : ∃ t : ℕ → Y, Injective t ∧ ∀ n, t n ∈ u n := by
  classical
  have hp (n : ℕ) (g : (m : ℕ) → m < n → Y) :
      ∃ y ∈ u n, y ∉ range (fun j : Fin n ↦ g j.val j.isLt) :=
    (hu n).exists_notMem_finite (finite_range _)
  let pick (n : ℕ) (g : (m : ℕ) → m < n → Y) := (hp n g).choose
  let t (n : ℕ) : Y := Nat.strongRecOn n pick
  have ht (n : ℕ) : t n ∈ u n ∧ t n ∉ range (fun j : Fin n ↦ t j.val) := by
    rw [show t n = pick n (fun m _ ↦ t m) from Nat.strongRecOn_eq pick n]
    exact (hp n (fun m _ ↦ t m)).choose_spec
  refine ⟨t, fun i j hij ↦ ?_, fun n ↦ (ht n).1⟩
  rcases lt_trichotomy i j with h | h | h
  · exact ((ht j).2 ⟨⟨i, h⟩, hij⟩).elim
  · exact h
  · exact ((ht i).2 ⟨⟨j, h⟩, hij.symm⟩).elim

/-- Every nonempty open subset of the interval contains a closed set with nonempty interior. -/
private theorem closed_piece {U : Set I} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ C : Set I, IsClosed C ∧ (interior C).Nonempty ∧ C ⊆ U := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨C, hC, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hp)
  exact ⟨C, hc, ⟨p, mem_interior_iff_mem_nhds.mpr hC⟩, hsub⟩

/-- A countable list of nonempty open rectangles refines every nonempty open set in the square. -/
private theorem rectangle_list : ∃ u v : ℕ → Set I,
    (∀ n, IsOpen (u n) ∧ (u n).Nonempty ∧ IsOpen (v n) ∧ (v n).Nonempty) ∧
    ∀ H : Set (I × I), IsOpen H → H.Nonempty → ∃ n, u n ×ˢ v n ⊆ H := by
  let S := I × I
  obtain ⟨b, hb, hpb, _⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open
    (mem_univ (0, 0)) isOpen_univ
  obtain ⟨A, hA⟩ := (countable_countableBasis S).exists_eq_range ⟨b, hb⟩
  have hA' (n : ℕ) : A n ∈ countableBasis S := hA ▸ mem_range_self n
  have hrec (n : ℕ) : ∃ u v : Set I,
      (IsOpen u ∧ u.Nonempty ∧ IsOpen v ∧ v.Nonempty) ∧ u ×ˢ v ⊆ A n := by
    obtain ⟨⟨x, y⟩, hxy⟩ := nonempty_of_mem_countableBasis (hA' n)
    obtain ⟨u, v, hu, hv, hx, hy, hsub⟩ :=
      isOpen_prod_iff.mp (isOpen_of_mem_countableBasis (hA' n)) x y hxy
    exact ⟨u, v, ⟨hu, ⟨x, hx⟩, hv, ⟨y, hy⟩⟩, hsub⟩
  choose u v huv hsub using hrec
  refine ⟨u, v, huv, fun H hH ⟨p, hp⟩ ↦ ?_⟩
  obtain ⟨c, hc, _, hcH⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open hp hH
  obtain ⟨n, rfl⟩ := (hA ▸ hc : c ∈ range A)
  exact ⟨n, (hsub n).trans hcH⟩

/-- A continuous surjection onto the unit square suffices for the picker to win. -/
theorem selective_of_square {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X → unitInterval × unitInterval) (hp : Continuous p) (hps : Surjective p) :
    QagtPartQ3.IsDiscretelyGSelective (QagtPartQ3.CpUnitInterval X) := by
  classical
  obtain ⟨L, hL, hLs, hmin⟩ := Sapirovskii.exists_minimal_isClosed_image_eq_univ hp hps
  have hlift (y : I × I) : ∃ x ∈ L, p x = y :=
    (show y ∈ p '' L by rw [hLs]; trivial)
  obtain ⟨u, v, huv, hbasis⟩ := rectangle_list
  have hu (n : ℕ) : (u (n / 2)).Infinite := by
    obtain ⟨x, hx⟩ := (huv (n / 2)).2.1
    exact infinite_of_mem_nhds x ((huv _).1.mem_nhds hx)
  obtain ⟨t, ht, htu⟩ := exists_distinct_representatives (fun n ↦ u (n / 2)) hu
  choose J hJ hjne hjsub using fun n ↦ closed_piece (huv n).2.2.1 (huv n).2.2.2
  let block (i : ℕ) (C : Set I) : Set X := L ∩ p ⁻¹' ({t i} ×ˢ C)
  let E (i : ℕ) := block i (J (i / 2))
  let B (i : ℕ) : Set (Set X) :=
    {A | ∃ C : Set I, IsClosed C ∧ (interior C).Nonempty ∧ C ⊆ J (i / 2) ∧ A = block i C}
  have mono (i : ℕ) {C D : Set I} (h : C ⊆ D) : block i C ⊆ block i D :=
    fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩
  refine selective_of_blocks E B (fun i ↦ ⟨E i, J _, hJ _, hjne _, Subset.rfl, rfl⟩) ?_ ?_ ?_ ?_
  · rintro i _ ⟨C, hC, hci, hsub, rfl⟩
    obtain ⟨y, hy⟩ := hci
    obtain ⟨x, hx, hpx⟩ := hlift (t i, y)
    have hpx' : p x ∈ {t i} ×ˢ C := by
      rw [hpx]
      exact ⟨rfl, interior_subset hy⟩
    exact ⟨⟨x, hx, hpx'⟩, hL.inter ((isClosed_singleton.prod hC).preimage hp), mono i hsub⟩
  · rintro i _ ⟨C, hC, hci, hsub, rfl⟩ Q hQ
    let S := (fun x ↦ (p x).2) '' Q
    have hs : S.Finite := hQ.image _
    obtain ⟨y, hy⟩ := hci
    have hi := infinite_of_mem_nhds y (isOpen_interior.mem_nhds hy)
    obtain ⟨z, hz, hzs⟩ := hi.exists_notMem_finite hs
    obtain ⟨D, hD, hdne, hd⟩ := closed_piece (isOpen_interior.sdiff hs.isClosed) ⟨z, hz, hzs⟩
    have hdc : D ⊆ C := fun x hx ↦ interior_subset (hd hx).1
    refine ⟨block i D, ⟨D, hD, hdne, hdc.trans hsub, rfl⟩, mono i hdc, disjoint_left.mpr ?_⟩
    exact fun x hx h ↦ (hd h.2.2).2 (mem_image_of_mem _ hx)
  · intro i j hij
    exact disjoint_left.mpr fun x hx hy ↦
      hij (ht ((show (p x).1 = t i from hx.2.1).symm.trans hy.2.1))
  · intro f
    obtain ⟨z, hz, _⟩ := hlift (0, 0)
    let U := {x | dist (f.val x : ℝ) (f.val z) < 1 / 4}
    have hU : IsOpen U := Metric.isOpen_ball.preimage (continuous_subtypeVal.comp f.property)
    have hzU : z ∈ U := by simp [U]
    let H := (p '' (L \ U))ᶜ
    have hH : IsOpen H := ((hL.sdiff hU).isCompact.image hp).isClosed.isOpen_compl
    have hHne : H.Nonempty := by
      by_contra! he
      have heq : p '' (L \ U) = univ := eq_univ_iff_forall.mpr fun y ↦ by
        by_contra hy
        exact (show y ∉ H by rw [he]; exact notMem_empty _) hy
      exact ((hmin _ (hL.sdiff hU) sdiff_subset heq).symm ▸ hz : z ∈ L \ U).2 hzU
    obtain ⟨n, hn⟩ := hbasis H hH hHne
    have near (i : ℕ) (hi : i / 2 = n) (x : X) (hx : x ∈ E i) : x ∈ U := by
      have hxu := (show (p x).1 = t i from hx.2.1) ▸ htu i
      have hy := hjsub _ hx.2.2
      rw [hi] at hxu hy
      exact by_contra fun h ↦ hn ⟨hxu, hy⟩ ⟨x, ⟨hx.1, h⟩, rfl⟩
    refine ⟨n, fun a ha b hb ↦ ?_⟩
    have hfa := near (2 * n) (by omega) a ha
    have hfb := near (2 * n + 1) (by omega) b hb
    change dist (f.val a : ℝ) (f.val z) < _ at hfa
    change dist (f.val b : ℝ) (f.val z) < _ at hfb
    rw [Real.dist_eq, abs_lt] at hfa hfb
    rw [abs_lt]
    constructor <;> linarith [hfa.1, hfa.2, hfb.1, hfb.2]

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection
