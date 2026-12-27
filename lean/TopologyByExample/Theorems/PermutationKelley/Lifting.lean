/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PermutationKelley.Intervals
public import Mathlib.Data.Set.Card
public import TopologyByExample.Theorems.Connectedness

/-!
# Lifting interval hulls after the marked points stabilize

The number of marked points in the projections of a continuum decreases only
finitely often. Once it stabilizes, a suitable hull lifts to a hull at the next
stage or to an interval avoiding the marks. The resulting map between intervals
is onto in both cases. This is the interval argument of Beane, Theorem 4.20.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PermutationKelley

/-- The intervals `J` used to approximate a projected continuum `K` through `x`.
If `J` meets the marked set `C`, it is the minimal hull and has no extra marks. -/
structure Good (C K : Set I) (x : I) (J : Set I) : Prop where
  /-- Closed intervals suffice. -/
  closed : IsClosed J
  /-- The approximation is connected. -/
  preconnected : IsPreconnected J
  /-- The approximation contains the specified point. -/
  mem : x ∈ J
  /-- Every mark is already in the projection, and the interval is minimal in this case. -/
  marked : ∀ z ∈ J, z ∈ C → z ∈ K ∧ J = hull K x

variable {K K' C J : Set I} {x x' : I}

/-- In a neighborhood of `K` the minimal hulls are good and remain in the prescribed
open set. This is where finiteness of the partition is needed topologically. -/
theorem exists_good_neighborhood (hc : C.Finite) (hk : IsCompact K) (hp : IsConnected K)
    {U : Set I} (hu : IsOpen U) (h : K ⊆ U) :
    ∃ V, IsOpen V ∧ K ⊆ V ∧ ∀ y ∈ V, Good C K y (hull K y) ∧ hull K y ⊆ U := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hsub : K ⊆ U \ (C \ K) := fun a ha ↦ ⟨h ha, fun hn ↦ hn.2 ha⟩
  obtain ⟨W, hw, hkw, hwU⟩ := hk.exists_isOpen_closure_subset
    ((hu.sdiff (hc.sdiff.isClosed)).mem_nhdsSet.mpr hsub)
  obtain ⟨t, ht⟩ := hp.nonempty
  let V := connectedComponentIn W t
  have hkv : K ⊆ V := hp.isPreconnected.subset_connectedComponentIn ht hkw
  refine ⟨V, hw.connectedComponentIn, hkv, fun y hy ↦ ?_⟩
  have h₁ : hull K y ⊆ closure V :=
    hull_minimal isClosed_closure isPreconnected_connectedComponentIn.closure
      (hkv.trans subset_closure) (subset_closure hy)
  have h₂ := h₁.trans ((closure_mono (connectedComponentIn_subset W t)).trans hwU)
  refine ⟨⟨isClosed_hull .., isPreconnected_hull _ _, mem_hull _ _, ?_⟩,
    h₂.trans sdiff_subset⟩
  intro z hz hzc
  exact ⟨Classical.byContradiction fun hzk ↦ (h₂ hz).2 ⟨hzc, hzk⟩, rfl⟩

/-- Lift a good interval one step while retaining surjectivity on the restrictions. -/
theorem Good.lift {f : I → I} (hg : Good C K (f x') J)
    (hm : MarkedMap C f) (hf : Continuous f) (hc : IsClosed K') (hp : IsPreconnected K')
    (hk : f '' K' = K) (he : f '' (K' ∩ C) = K ∩ C) :
    ∃ J', Good C K' x' J' ∧ f '' J' = J := by
  obtain ⟨L, hlc, hlp, hx, hlj, hs⟩ :=
    hm.lift_interval hf hg.closed hg.preconnected hg.mem
  by_cases hd : Disjoint L C
  · exact ⟨L, ⟨hlc, hlp, hx, fun _ hz hz' ↦ (Set.disjoint_left.mp hd hz hz').elim⟩, hs hd⟩
  have hmark (z : I) (hz : z ∈ L) (hz' : z ∈ C) : z ∈ K' ∧ J = hull K (f x') := by
    obtain ⟨h₁, h₂⟩ := hg.marked _ (hlj (mem_image_of_mem f hz)) (hm.bijOn.mapsTo hz')
    have hmem : f z ∈ f '' (K' ∩ C) := he.symm ▸ ⟨h₁, hm.bijOn.mapsTo hz'⟩
    obtain ⟨a, ha, haz⟩ := hmem
    exact ⟨hm.bijOn.injOn ha.2 hz' haz ▸ ha.1, h₂⟩
  obtain ⟨z, hz, hz'⟩ := Set.not_disjoint_iff.mp hd
  obtain ⟨hzK, hj⟩ := hmark z hz hz'
  have hh : hull K' x' ⊆ L ∪ K' :=
    hull_minimal (hlc.union hc) (IsPreconnected.union z hz hzK hlp hp)
      subset_union_right (Or.inl hx)
  refine ⟨hull K' x', ⟨isClosed_hull .., isPreconnected_hull _ _, mem_hull _ _, ?_⟩, ?_⟩
  · intro a ha haC
    exact ⟨(hh ha).elim (fun h ↦ (hmark a h haC).1) id, rfl⟩
  · apply Subset.antisymm
    · apply (image_mono hh).trans
      rw [image_union, hk]
      exact union_subset hlj (hj.symm ▸ subset_hull K (f x'))
    · rw [hj]
      refine hull_minimal ((isClosed_hull K' x').isCompact.image hf).isClosed
        ((isPreconnected_hull _ _).image _ hf.continuousOn) ?_ (mem_image_of_mem f (mem_hull _ _))
      rw [← hk]
      exact image_mono (subset_hull _ _)

/-- The images of the marked parts of compatible sets eventually equal the marked
parts of their images. The argument only requires injectivity on the finite marks. -/
theorem stabilize (hc : C.Finite) {f : ℕ → I → I} (hm : ∀ n, MarkedMap C (f n))
    (P : ℕ → Set I) (hp : ∀ n, f n '' P (n + 1) = P n) :
    ∃ m, ∀ n ≥ m, f n '' (P (n + 1) ∩ C) = P n ∩ C := by
  let a := fun n ↦ (P n ∩ C).ncard
  have hsub (n : ℕ) : f n '' (P (n + 1) ∩ C) ⊆ P n ∩ C := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨(hp n).subset (mem_image_of_mem _ hz.1), (hm n).bijOn.mapsTo hz.2⟩
  have he (n : ℕ) : (f n '' (P (n + 1) ∩ C)).ncard = a (n + 1) :=
    ((hm n).bijOn.injOn.mono inter_subset_right).ncard_image
  have ha : Antitone a := antitone_nat_of_succ_le fun n ↦ by
    rw [← he n]
    exact ncard_le_ncard (hsub n) (hc.subset inter_subset_right)
  obtain ⟨m, hm₀⟩ := Nat.sInf_mem (range_nonempty a)
  refine ⟨m, fun n hn ↦ eq_of_subset_of_ncard_le (hsub n) ?_ (hc.subset inter_subset_right)⟩
  rw [he n]
  exact (ha hn).trans (hm₀.le.trans (Nat.sInf_le (mem_range_self (n + 1))))

end TopologyByExample.PermutationKelley
