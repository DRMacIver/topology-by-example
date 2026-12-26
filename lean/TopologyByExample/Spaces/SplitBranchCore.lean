/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchTopology
import TopologyByExample.Theorems.WayBelowUltrafilter

/-!
# Core-compactness of split branch spaces

A free ultrafilter on a small basic open either sees a branch, in which
case every upper point of that branch is a limit, or sees no branch, in
which case every point sufficiently high is a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] [Family X] {a b : ℝ} {B : Branch X}
  {s : Finset (Deletion X)} {F : Finset X}

/-- If the smaller open meets a branch infinitely, the larger one contains
an upper point of the branch. -/
theorem upper_mem_of_infinite (hba : b < a) (hB : B ∈ branches)
    (h : (B.support ∩ basic b s F).Infinite) : (B.upper ∩ basic a s F).Nonempty := by
  have hcut : B.cut ≤ b := by
    by_contra! he
    apply h
    apply (B.approach b he (B.cut + 1) (lt_add_of_pos_right _ zero_lt_one)).subset
    exact fun _ hx ↦ ⟨hx.1, fun hy ↦ hx.2.1.not_ge hy.1.le⟩
  have hne : ∀ d ∈ s, B ≠ d.branch := by
    rintro d hd rfl
    exact h (d.keep.finite_toSet.subset fun _ hx ↦ (hx.2.2.2 d hd hx.1).2)
  obtain ⟨x, hx, hx'⟩ := B.upper_infinite.exists_notMem_finite
    (finite_missed (F := F) hB (hcut.trans_lt hba) hne)
  exact ⟨x, hx, by_contra fun he ↦ hx' ⟨.inr hx, he⟩⟩

/-- A free ultrafilter on a set has a limit among any collection of points
that reaches its height bound and contains an upper point of each branch
met infinitely often by the set. -/
theorem free_limit {V U : Set X} (ht : ∃ x ∈ U, ∀ y ∈ V, height y ≤ height x)
    (hu : ∀ B ∈ branches, (B.support ∩ V).Infinite → (B.upper ∩ U).Nonempty)
    (p : Ultrafilter X) (hp : p.toFilter ≤ cofinite) (hm : V ∈ p) :
    ∃ x ∈ U, p.toFilter ≤ 𝓝 x := by
  by_cases h : ∃ B ∈ branches (X := X), B.support ∈ p
  · obtain ⟨B, hB, h⟩ := h
    have hi : (B.support ∩ V).Infinite := fun hf ↦
      (Ultrafilter.compl_mem_iff_notMem.mp (hp hf.compl_mem_cofinite)) (inter_mem h hm)
    obtain ⟨x, hx, hx'⟩ := hu B hB hi
    refine ⟨x, hx', fun S hS ↦ ?_⟩
    obtain ⟨U, hU, ho, hxu⟩ := mem_nhds_iff.mp hS
    have hu := (branch_tail hB ho hx hxu).compl_mem_cofinite
    filter_upwards [show _ ∈ p.toFilter from h, hp hu] with y hy hy'
    exact hU (by_contra fun he ↦ hy' ⟨hy, he⟩)
  obtain ⟨x, hx, hb⟩ := ht
  refine ⟨x, hx, fun S hS ↦ ?_⟩
  obtain ⟨_, ⟨c, t, G, rfl⟩, hxc, hsub⟩ := basis.mem_nhds_iff.mp hS
  have he : ∀ᶠ y in p.toFilter, ∀ d ∈ t, y ∉ d.branch.support := by
    refine (eventually_all_finset t).mpr fun d _ ↦ ?_
    exact Ultrafilter.compl_mem_iff_notMem.mpr fun hn ↦ h ⟨d.branch, d.mem, hn⟩
  filter_upwards [show _ ∈ p.toFilter from hm, hp G.finite_toSet.compl_mem_cofinite, he]
    with y hy hy' hy''
  exact hsub ⟨(hb y hy).trans_lt hxc.1, hy', fun d hd e ↦ (hy'' d hd e).elim⟩

/-- Lowering the height cutoff while keeping all deletions gives a way-below pair. -/
theorem wayBelowOpen_basic (hba : b < a) (s : Finset (Deletion X)) (F : Finset X) :
    WayBelowOpen (basic b s F) (basic a s F) := by
  refine .of_free_ultrafilter (fun _ h ↦ ⟨h.1.trans hba, h.2⟩) fun p hp hm ↦ ?_
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem (hm : _ ∈ p.toFilter)
  obtain ⟨x, hx, hb⟩ := fresh_basic ((height_nonneg z).trans hz.1.le) hba s F
  exact free_limit (V := basic b s F) ⟨x, hx, fun _ hy ↦ hy.1.le.trans hb.le⟩
    (fun _ hB ↦ upper_mem_of_infinite hba hB) p hp hm

/-- A maximum-height point and an upper witness on each branch met infinitely
often suffice to guarantee compactness. -/
theorem isCompact_of_upper {K : Set X} (ht : ∃ x ∈ K, ∀ y ∈ K, height y ≤ height x)
    (hu : ∀ B ∈ branches, (B.support ∩ K).Infinite → (B.upper ∩ K).Nonempty) :
    IsCompact K := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun p hp ↦ ?_
  rcases p.le_cofinite_or_eq_pure with h | ⟨x, hx⟩
  · exact free_limit ht hu p h hp
  rw [hx] at hp ⊢
  exact ⟨x, hp, pure_le_nhds x⟩

instance instCoreCompactSpace : CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨_, ⟨a, s, F, rfl⟩, h, hsub⟩ := basis.exists_subset_of_mem_open hx ho
    obtain ⟨b, hb, hba⟩ := exists_between h.1
    exact ⟨_, isOpen_basic b s F, ⟨hb, h.2⟩,
      WayBelowOpen.mono subset_rfl (wayBelowOpen_basic hba s F) hsub⟩

end TopologyByExample.SplitBranch
