/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Separation.Regular

/-!
# Countable compactness in extremally disconnected Hausdorff spaces

An infinite countably compact subset contains a discrete set of size continuum in the
closure of a sequence. A diagonal argument excludes such a set under complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalCompactness

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- Separate successively chosen points of a countably compact set in the ambient space. -/
theorem disjoint_opens [T2Space X] (hk : IsCountablyCompact K) (hi : K.Infinite) :
    ∃ (x : ℕ → X) (U : ℕ → Set X), (∀ n, x n ∈ K) ∧ (∀ n, IsOpen (U n)) ∧
      (∀ n, x n ∈ U n) ∧ Pairwise (fun m n ↦ Disjoint (U m) (U n)) := by
  obtain ⟨p, _, hp⟩ := hk.exists_accPt_of_infinite Subset.rfl hi
  let P := fun U : Set X ↦ (U ∩ K).Nonempty ∧ IsOpen U ∧ Uᶜ ∈ 𝓝 p
  have step (S : Finset (Set X)) (hS : ∀ U ∈ S, P U) :
      ∃ V, P V ∧ ∀ U ∈ S, Disjoint U V := by
    let W := ⋂ U ∈ S, interior Uᶜ
    have hw : W ∈ 𝓝 p := (biInter_finset_mem _).2 fun U hu ↦
      interior_mem_nhds.mpr (hS U hu).2.2
    obtain ⟨y, ⟨hy, hyk⟩, hne⟩ := accPt_iff_nhds.mp hp W hw
    obtain ⟨V, Z, hv, hz, hyv, hpz, hd⟩ := t2_separation hne
    refine ⟨V ∩ W, ⟨⟨y, ⟨hyv, hy⟩, hyk⟩, hv.inter ?_, ?_⟩, fun U hu ↦ ?_⟩
    · exact isOpen_biInter_finset fun _ _ ↦ isOpen_interior
    · exact mem_of_superset (hz.mem_nhds hpz) fun _ ha hb ↦ disjoint_left.mp hd hb.1 ha
    · exact disjoint_left.mpr fun _ ha hb ↦ interior_subset (mem_iInter₂.mp hb.2 U hu) ha
  have : Std.Symm (α := Set X) Disjoint := ⟨fun _ _ h ↦ h.symm⟩
  obtain ⟨U, hU, hd⟩ := exists_seq_of_forall_finset_exists' P Disjoint step
  choose x hx using fun n ↦ (hU n).1
  exact ⟨x, U, fun n ↦ (hx n).2, fun n ↦ (hU n).2.1, fun n ↦ (hx n).1, hd⟩

private theorem branches :
    ∃ r : Set ℕ → ℕ → ℕ, ∀ s t, s ≠ t → ∀ᶠ n in atTop, ∀ m, r s n ≠ r t m := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (ℕ × Finset ℕ)
  let a (s : Set ℕ) (n : ℕ) := (Finset.range n).filter (· ∈ s)
  refine ⟨fun s n ↦ f (n, a s n), fun s t h ↦ ?_⟩
  obtain ⟨k, hk⟩ := not_forall.mp (mt Set.ext h)
  filter_upwards [eventually_gt_atTop k] with n hn m he
  obtain ⟨rfl, ha⟩ := Prod.mk.inj (hf he)
  have : k ∈ a s n ↔ k ∈ a t n := by rw [ha]
  exact hk (by simpa only [a, Finset.mem_filter, Finset.mem_range, hn, true_and] using this)

/-- Every infinite countably compact subset contains a continuum of points isolated from
one another by clopens, all in the closure of one countable subset. -/
theorem discrete_family [T2Space X] [ExtremallyDisconnected X]
    (hk : IsCountablyCompact K) (hi : K.Infinite) :
    ∃ (x : ℕ → X) (p : Set ℕ → X) (V : Set ℕ → Set X),
      (∀ n, x n ∈ K) ∧ (∀ s, p s ∈ K ∩ closure (range x)) ∧
      (∀ s, IsClopen (V s)) ∧ (∀ s t, p t ∈ V s ↔ s = t) := by
  obtain ⟨x, U, hx, ho, hu, hd⟩ := disjoint_opens hk hi
  obtain ⟨r, hr⟩ := branches
  choose p hp hc using fun s ↦
    hk.seq_clusterPt (fun n ↦ x (r s n)) (Eventually.of_forall fun _ ↦ hx _)
  let W (s : Set ℕ) := ⋃ n, U (r s n)
  have hv (s : Set ℕ) : IsClopen (closure (W s)) :=
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (isOpen_iUnion fun _ ↦ ho _)⟩
  refine ⟨x, p, fun s ↦ closure (W s), hx, fun s ↦ ⟨hp s, ?_⟩, hv, fun s t ↦ ⟨?_, ?_⟩⟩
  · exact isClosed_closure.mem_of_mapClusterPt (hc s)
      (Eventually.of_forall fun _ ↦ subset_closure (mem_range_self _))
  · intro ht
    by_contra h
    refine (hv s).2.isClosed_compl.mem_of_mapClusterPt (hc t) ?_ ht
    filter_upwards [hr t s (Ne.symm h)] with n hn
    intro hcl
    obtain ⟨y, hy, hyw⟩ := mem_closure_iff.mp hcl _ (ho _) (hu _)
    obtain ⟨m, hym⟩ := mem_iUnion.mp hyw
    exact disjoint_left.mp (hd (hn m)) hy hym
  · rintro rfl
    exact (hv s).1.mem_of_mapClusterPt (hc s)
      (Eventually.of_forall fun n ↦ subset_closure (mem_iUnion.mpr ⟨n, hu _⟩))

/-- In a completely normal space the closure of an indexed family cannot contain a
discrete family indexed by the power set of the original index type. -/
theorem no_discrete_powerset [CompletelyNormalSpace X] {ι : Type*}
    (x : ι → X) (p : Set ι → X) (V : Set ι → Set X) (hp : ∀ s, p s ∈ closure (range x))
    (ho : ∀ s, IsOpen (V s)) (hv : ∀ s t, p t ∈ V s ↔ s = t) : False := by
  have trace (B : Set (Set ι)) (s : Set ι) (hs : p s ∈ closure (p '' B)) : s ∈ B := by
    obtain ⟨_, hu, t, ht, rfl⟩ := mem_closure_iff.mp hs _ (ho s) ((hv s s).mpr rfl)
    exact (hv s t).mp hu ▸ ht
  let B := {s : Set ι | p s ∉ closure (x '' s)}
  have hsep : SeparatedNhds (p '' B) (p '' Bᶜ) := by
    apply separatedNhds_iff_disjoint.mpr
    apply completely_normal
    · apply disjoint_left.mpr
      rintro _ h ⟨s, hs, rfl⟩
      exact hs (trace B s h)
    · apply disjoint_left.mpr
      rintro _ ⟨s, hs, rfl⟩ h
      exact trace Bᶜ s h hs
  obtain ⟨U, W, hu, hw, hau, hbw, hd⟩ := hsep
  let s := x ⁻¹' U
  have hs : s ∉ B := by
    intro h
    apply h
    rw [image_preimage_eq_inter_range]
    exact hu.inter_closure ⟨hau (mem_image_of_mem p h), hp s⟩
  apply hs
  intro h
  obtain ⟨_, hw', i, hi, rfl⟩ := mem_closure_iff.mp h _ hw
    (hbw (mem_image_of_mem p (show s ∈ Bᶜ from hs)))
  exact disjoint_left.mp hd hi hw'

/-- Complete normality and extremal disconnectedness force countably compact subsets
of a Hausdorff space to be finite. -/
theorem finite_of_completelyNormal [T2Space X] [ExtremallyDisconnected X]
    [CompletelyNormalSpace X] (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨x, p, V, _, hp, ho, hv⟩ := discrete_family hk hi
  exact no_discrete_powerset x p V (fun s ↦ (hp s).2) (fun s ↦ (ho s).2) hv

end TopologyByExample.ExtremalCompactness
