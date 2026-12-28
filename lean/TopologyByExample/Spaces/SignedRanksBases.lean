/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SignedRanks
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase

/-!
# Local and global π-bases for finite signed labels

Recording forbidden labels on the negative side frees all later
extensions. The cones on each bounded level form a discrete family,
but no countable family supplies a local π-base at the empty point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SignedRanks

private theorem cone_inside {U : Set Space} (h : IsOpen U) (hu : U.Nonempty) :
    ∃ n x, x ∈ level n ∧ cone x n ⊆ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨n, E, he, hd, hs⟩ := h x hx
  let D := (fun r : ℝ ↦ (n + 1, r)) '' E
  have sep : Disjoint x.labels (Prod.snd '' (x.neg ∪ D)) := by
    rw [image_union]
    refine disjoint_union_right.mpr ⟨x.sep, hd.symm.mono_right ?_⟩
    rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
    exact hr
  let y : Space := ⟨x.pos, x.neg ∪ D, x.fp, x.fn.union (he.image _), sep⟩
  have hy : y ∈ cone x n := by
    refine ⟨subset_rfl, subset_union_left, fun _ h _ ↦ h, ?_⟩
    rintro _ (h | ⟨r, _, rfl⟩) hl
    · exact h
    · exact (Nat.not_succ_le_self n hl).elim
  obtain ⟨m, hm⟩ := bounded y
  refine ⟨max m n, y, fun a ha ↦ (hm _ ha).trans (le_max_left _ _), ?_⟩
  intro z hz
  refine hs ⟨cone_trans hy (cone_mono (le_max_right _ _) hz), z.sep.symm.mono_left ?_⟩
  exact fun r hr ↦ ⟨(n + 1, r), hz.2.1 (.inr (mem_image_of_mem _ hr)), rfl⟩

private theorem same_prefix {n : ℕ} {x y z : Space} (hx : x ∈ level n)
    (hy : y ∈ level n) (hxz : z ∈ cone x n) (hyz : z ∈ cone y n) : x = y :=
  Space.ext
    (Subset.antisymm
      (fun a h ↦ hyz.2.2.1 a (hxz.1 h) (hx _ (.inl h)))
      (fun a h ↦ hxz.2.2.1 a (hyz.1 h) (hy _ (.inl h))))
    (Subset.antisymm
      (fun a h ↦ hyz.2.2.2 a (hxz.2.1 h) (hx _ (.inr h)))
      (fun a h ↦ hxz.2.2.2 a (hyz.2.1 h) (hy _ (.inr h))))

private theorem locally_finite (n : ℕ) : LocallyFinite (fun y : level n ↦ cone y.val n) := by
  intro x
  refine ⟨_, (open_cone x n).mem_nhds (mem_cone _ _), Set.Subsingleton.finite ?_⟩
  rintro y ⟨z, hyz, hxz⟩ w ⟨p, hwp, hxp⟩
  have h : p ∈ cone y.val n := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact fun a ha ↦ hxp.1 (hxz.2.2.1 a (hyz.1 ha) (y.property _ (.inl ha)))
    · exact fun a ha ↦ hxp.2.1 (hxz.2.2.2 a (hyz.2.1 ha) (y.property _ (.inr ha)))
    · exact fun a ha hl ↦ hyz.2.2.1 a (hxz.1 (hxp.2.2.1 a ha hl)) hl
    · exact fun a ha hl ↦ hyz.2.2.2 a (hxz.2.1 (hxp.2.2.2 a ha hl)) hl
  exact Subtype.ext (same_prefix y.property w.property h hwp)

/-- The cones rooted at points with ranks bounded by n are locally
finite for fixed n and give a π-base together. -/
theorem sigmaLocallyFinitePiBase : SigmaLocallyFinitePiBase Space := by
  refine SigmaLocallyFinitePiBase.of_indexed (ι := fun n ↦ level n)
    (F := fun n y ↦ cone y.val n) (fun _ _ ↦ open_cone _ _) locally_finite ?_
  intro U h hu
  obtain ⟨n, x, hx, hs⟩ := cone_inside h hu
  exact ⟨n, ⟨x, hx⟩, ⟨x, mem_cone _ _⟩, hs⟩

private theorem add_positive (x : Space) (n : ℕ) {r : ℝ} (hr : r ∉ Prod.snd '' x.neg) :
    ∃ y ∈ cone x n, r ∈ y.labels := by
  have hs : Disjoint (Prod.snd '' insert (n + 1, r) x.pos) (Prod.snd '' x.neg) := by
    rw [image_insert_eq, disjoint_insert_left]
    exact ⟨hr, x.sep⟩
  refine ⟨⟨insert (n + 1, r) x.pos, x.neg, x.fp.insert _, x.fn, hs⟩, ?_,
    (n + 1, r), mem_insert _ _, rfl⟩
  refine ⟨subset_insert _ _, subset_rfl, ?_, fun _ h _ ↦ h⟩
  rintro _ (rfl | h) hl
  · exact (Nat.not_succ_le_self n hl).elim
  · exact h

/-- A fresh positive label can appear in some point of every member
of a proposed countable local π-base. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out root
  choose n x _ hs using fun U : B ↦ cone_inside (hb.1 U U.property).1 (hb.1 U U.property).2
  have := hc.to_subtype
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
    (show (⋃ U : B, Prod.snd '' (x U).neg) ≠ univ from fun he ↦
      not_countable_univ (he ▸ countable_iUnion fun U ↦ ((x U).fn.image _).countable))
  have hm : root ∈ basic root 0 {r} := ⟨mem_cone _ _, by simp [Space.labels, root]⟩
  obtain ⟨U, hu, hsub⟩ := hb.2 _ (open_basic _ _ (finite_singleton r)) hm
  let V : B := ⟨U, hu⟩
  obtain ⟨y, hy, hy'⟩ := add_positive (x V) (n V) (fun h ↦ hr (mem_iUnion.mpr ⟨V, h⟩))
  exact disjoint_left.mp (hsub (hs V hy)).2 (mem_singleton _) hy'

end TopologyByExample.SignedRanks
