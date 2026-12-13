/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UnitInterval

import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Interval.Set.Infinite

/-!
# Two sequences of open supports on the interval

At each stage each support stays away from the previous frontiers of its color.
The two supports still cover the interval and each misses a point in a
prescribed gap. Given distinct points `x` and `y`, some support has a relatively
clopen piece containing `x` whose closure misses `y`.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- The two unions of frontiers after finitely many stages. -/
private structure Walls where
  wall : Bool → Set unitInterval
  closed : ∀ b, IsClosed (wall b)
  dense : ∀ b, Dense (wall b)ᶜ
  sep : Disjoint (wall false) (wall true)

private theorem pick_two (s : Walls) {J : Set unitInterval} (ho : IsOpen J) (hne : J.Nonempty) :
    ∃ t ∈ J, ∃ u ∈ J, Disjoint (insert t (s.wall false)) (insert u (s.wall true)) := by
  obtain ⟨t, ht, ht'⟩ := (s.dense true).inter_open_nonempty J ho hne
  have hinf : J.Infinite := by
    have : Infinite unitInterval := Icc.infinite (zero_lt_one : (0 : ℝ) < 1)
    intro h
    have he : J = univ := IsClopen.eq_univ ⟨h.isClosed, ho⟩ hne
    exact infinite_univ (he ▸ h)
  obtain ⟨x, hx⟩ := hinf.exists_notMem_finite (finite_singleton t)
  obtain ⟨u, hu, hu'⟩ := (s.dense false).inter_open_nonempty (J \ {t})
    (ho.sdiff isClosed_singleton) ⟨x, hx⟩
  exact ⟨t, ht, u, hu.1, disjoint_insert_right.mpr
    ⟨fun h ↦ (mem_insert_iff.mp h).elim (fun e ↦ hu.2 e) hu',
      disjoint_insert_left.mpr ⟨ht', s.sep⟩⟩⟩

private theorem step (s : Walls) {J : Set unitInterval} (ho : IsOpen J) (hne : J.Nonempty) :
    ∃ (s' : Walls) (U : Bool → Set unitInterval),
      (∀ b, IsOpen (U b) ∧ Disjoint (s.wall b) (closure (U b)) ∧
        s.wall b ⊆ s'.wall b ∧ frontier (U b) ⊆ s'.wall b ∧ ∃ t ∈ J, t ∉ U b) ∧
      ∀ x, ∃ b, x ∈ U b := by
  obtain ⟨t, ht, u, hu, hsep⟩ := pick_two s ho hne
  have ht' : IsClosed (insert t (s.wall false)) := isClosed_singleton.union (s.closed false)
  have hu' : IsClosed (insert u (s.wall true)) := isClosed_singleton.union (s.closed true)
  obtain ⟨V, hv, hav, hvb⟩ := normal_exists_closure_subset ht' hu'.isOpen_compl
    (subset_compl_iff_disjoint_right.mpr hsep)
  obtain ⟨W, hw, hbw, hwv⟩ := normal_exists_closure_subset hu' isClosed_closure.isOpen_compl
    (subset_compl_comm.mp hvb)
  let C (b : Bool) := if b then closure W else closure V
  have hd : Disjoint (C false) (C true) := (subset_compl_iff_disjoint_right.mp hwv).symm
  have hc (b : Bool) : IsClosed (C b) := by cases b <;> exact isClosed_closure
  have ha (b : Bool) : s.wall b ⊆ interior (C b) := by
    cases b
    · exact (subset_insert t _).trans (hav.trans (interior_maximal subset_closure hv))
    · exact (subset_insert u _).trans (hbw.trans (interior_maximal subset_closure hw))
  have hj (b : Bool) : ∃ p ∈ J, p ∈ C b := by
    cases b
    · exact ⟨t, ht, subset_closure (hav (mem_insert _ _))⟩
    · exact ⟨u, hu, subset_closure (hbw (mem_insert _ _))⟩
  let F (b : Bool) := s.wall b ∪ frontier (C b)
  have hF (b : Bool) : F b ⊆ C b :=
    union_subset ((ha b).trans interior_subset)
      (frontier_subset_closure.trans (hc b).closure_subset)
  have hfd (b : Bool) : Dense (F b)ᶜ := by
    have hd' : Dense (frontier (C b))ᶜ := by
      rw [dense_iff_closure_eq, closure_compl, interior_frontier (hc b), compl_empty]
    unfold F
    rw [compl_union]
    exact (s.dense b).inter_of_isOpen_left hd' (s.closed b).isOpen_compl
  refine ⟨⟨F, fun b ↦ (s.closed b).union isClosed_frontier, hfd,
    hd.mono (hF false) (hF true)⟩, fun b ↦ (C b)ᶜ, fun b ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨p, hp, hp'⟩ := hj b
    refine ⟨(hc b).isOpen_compl, ?_, subset_union_left, ?_, p, hp, fun h ↦ h hp'⟩
    · rw [closure_compl]
      exact disjoint_compl_right_iff_subset.mpr (ha b)
    · rw [frontier_compl]
      exact subset_union_right
  · by_cases h : x ∈ C false
    · exact ⟨true, disjoint_left.mp hd h⟩
    · exact ⟨false, h⟩

private theorem supports (J : ℕ → Set unitInterval) (ho : ∀ n, IsOpen (J n))
    (hne : ∀ n, (J n).Nonempty) :
    ∃ U : Bool → ℕ → Set unitInterval, (∀ b n, IsOpen (U b n)) ∧
      (∀ b i j, i < j → Disjoint (frontier (U b i)) (closure (U b j))) ∧
      (∀ n x, ∃ b, x ∈ U b n) ∧ ∀ b n, ∃ t ∈ J n, t ∉ U b n := by
  choose nextState V hV hc using fun n (s : Walls) ↦ step s (ho n) (hne n)
  let s₀ : Walls :=
    ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ ↦ by simp, disjoint_empty _⟩
  let s : ℕ → Walls := Nat.rec s₀ nextState
  have hm (b : Bool) : Monotone fun n ↦ (s n).wall b :=
    monotone_nat_of_le_succ fun n ↦ (hV n (s n) b).2.2.1
  refine ⟨fun b n ↦ V n (s n) b, fun b n ↦ (hV n (s n) b).1, ?_, fun n ↦ hc n (s n),
    fun b n ↦ (hV n (s n) b).2.2.2.2⟩
  intro b i j hij
  have hsub : frontier (V i (s i) b) ⊆ (s (i + 1)).wall b := (hV i (s i) b).2.2.2.1
  exact (hV j (s j) b).2.1.mono_left (hsub.trans (hm b hij))

private theorem union_cut {U : Set unitInterval} {t : unitInterval} (ht : t ∉ U) :
    U ∩ Iio t ∪ U ∩ Ioi t = U := by
  refine Subset.antisymm (union_subset inter_subset_left inter_subset_left) fun x hx ↦ ?_
  rcases lt_or_gt_of_ne (show x ≠ t from fun h ↦ ht (h ▸ hx)) with h | h
  · exact Or.inl ⟨hx, h⟩
  · exact Or.inr ⟨hx, h⟩

/-- Two colors of open supports suffice to separate every ordered pair in the
interval by a relative clopen cut. Within a color, each closure misses all
earlier frontiers. -/
theorem exists_interval_system :
    ∃ U : Bool → ℕ → Set unitInterval, (∀ b n, IsOpen (U b n)) ∧
      (∀ b i j, i < j → Disjoint (frontier (U b i)) (closure (U b j))) ∧
      ∀ x y : unitInterval, x ≠ y → ∃ (b : Bool) (n : ℕ) (V W : Set unitInterval),
        IsOpen V ∧ IsOpen W ∧ Disjoint V W ∧ V ∪ W = U b n ∧ x ∈ V ∧ y ∉ closure V := by
  have hb := isBasis_countableBasis unitInterval
  have hne : (countableBasis unitInterval).Nonempty := by
    obtain ⟨J, hJ, -, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : unitInterval)) isOpen_univ
    exact ⟨J, hJ⟩
  obtain ⟨J, hJ⟩ := (countable_countableBasis unitInterval).exists_eq_range hne
  have hm (n : ℕ) : J n ∈ countableBasis unitInterval := hJ.symm ▸ mem_range_self n
  obtain ⟨U, ho, hs, hc, ht⟩ :=
    supports J (fun n ↦ hb.isOpen (hm n)) (fun n ↦ nonempty_of_mem_countableBasis (hm n))
  have gap (a b : unitInterval) (h : a < b) : ∃ n, J n ⊆ Ioo a b := by
    obtain ⟨z, hz⟩ := nonempty_Ioo.mpr h
    obtain ⟨V, hv, -, hv'⟩ := hb.exists_subset_of_mem_open hz isOpen_Ioo
    obtain ⟨n, rfl⟩ := mem_range.mp (hJ ▸ hv)
    exact ⟨n, hv'⟩
  refine ⟨U, ho, hs, fun x y hxy ↦ ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · obtain ⟨n, hn⟩ := gap x y h
    obtain ⟨b, hx⟩ := hc n x
    obtain ⟨t, htn, htu⟩ := ht b n
    refine ⟨b, n, U b n ∩ Iio t, U b n ∩ Ioi t, (ho b n).inter isOpen_Iio,
      (ho b n).inter isOpen_Ioi, disjoint_left.mpr (fun z hz hw ↦ (lt_asymm hz.2 hw.2).elim),
      union_cut htu, ⟨hx, (hn htn).1⟩, ?_⟩
    intro hy
    have hyt : y ∈ Iic t :=
      closure_minimal (inter_subset_right.trans Iio_subset_Iic_self) isClosed_Iic hy
    exact (hn htn).2.not_ge hyt
  · obtain ⟨n, hn⟩ := gap y x h
    obtain ⟨b, hx⟩ := hc n x
    obtain ⟨t, htn, htu⟩ := ht b n
    refine ⟨b, n, U b n ∩ Ioi t, U b n ∩ Iio t, (ho b n).inter isOpen_Ioi,
      (ho b n).inter isOpen_Iio, disjoint_left.mpr (fun z hz hw ↦ (lt_asymm hz.2 hw.2).elim),
      (union_comm _ _).trans (union_cut htu), ⟨hx, (hn htn).2⟩, ?_⟩
    intro hy
    have hty : y ∈ Ici t :=
      closure_minimal (inter_subset_right.trans Ioi_subset_Ici_self) isClosed_Ici hy
    exact (hn htn).1.not_ge hty

end TopologyByExample.OpenProblems.DimensionGap
