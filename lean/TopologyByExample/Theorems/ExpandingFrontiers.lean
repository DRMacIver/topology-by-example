/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Trapping regions inside an expanding frontier

Consider an open continuous map for which a compact set is its own
preimage. Suppose the map strictly increases distances between distinct
points in some neighbourhood of each frontier point. Every compact
subset of the interior then lies inside a compact region mapped
strictly into its own interior.

The key is to compare a point with a nearby preimage of a frontier
point. Compactness gives a common scale for making this comparison.
No common expansion factor is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {K A : Set X} {f : X → X}

/-- A small distance from an image to an invariant compact set can be
lifted to a strictly smaller distance, unless the point is already in
that set. The source of the image ranges over a compact set. -/
theorem exists_small_distance_lift (hf : Continuous f) (ho : IsOpenMap f)
    (hk : IsCompact K) (ha : IsCompact A) (hi : f ⁻¹' A ⊆ A)
    (he : ∀ x ∈ A, ∃ U, IsOpen U ∧ x ∈ U ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → dist u v < dist (f u) (f v)) :
    ∃ r > 0, ∀ x ∈ K, ∀ y ∈ A, dist (f x) y < r →
      ∃ z ∈ A, f z = y ∧ (x = z ∨ dist x z < dist (f x) y) := by
  let W : Set (X × X) := {p | ∃ z, f z = p.2 ∧
    (p.1 = z ∨ dist p.1 z < dist (f p.1) p.2)}
  have hw (x : X) (hx : x ∈ A) : (x, f x) ∈ interior W := by
    obtain ⟨U, hu, hxu, h⟩ := he x hx
    refine interior_maximal (t := U ×ˢ (f '' U)) ?_ (hu.prod (ho U hu))
      ⟨hxu, mem_image_of_mem f hxu⟩
    rintro ⟨u, v⟩ ⟨hu', z, hz, rfl⟩
    exact ⟨z, rfl, or_iff_not_imp_left.mpr (h u hu' z hz)⟩
  have hpos : ∀ p ∈ (K ×ˢ A) \ interior W, 0 < dist (f p.1) p.2 := by
    rintro ⟨x, y⟩ ⟨⟨-, hy⟩, hn⟩
    apply dist_pos.mpr
    change f x ≠ y
    rintro rfl
    exact hn (hw x (hi hy))
  obtain ⟨r, hr, h⟩ := ((hk.prod ha).diff isOpen_interior).exists_forall_le'
    (((hf.comp continuous_fst).dist continuous_snd).continuousOn) hpos
  refine ⟨r, hr, fun x hx y hy hxy ↦ ?_⟩
  have hm : (x, y) ∈ interior W := by
    by_contra hn
    exact hxy.not_ge (h (x, y) ⟨⟨hx, hy⟩, hn⟩)
  obtain ⟨z, hz, hlt⟩ := interior_subset hm
  exact ⟨z, hi (show f z ∈ A by rwa [hz]), hz, hlt⟩

/-- Every compact part of the interior can be enclosed in a compact
trapping region if the frontier is locally expanding. -/
theorem exists_compact_trap_of_expanding_frontier (hf : Continuous f) (ho : IsOpenMap f)
    (hk : IsCompact K) (hi : f ⁻¹' K = K)
    (he : ∀ x ∈ frontier K, ∃ U, IsOpen U ∧ x ∈ U ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → dist u v < dist (f u) (f v))
    (ha : IsCompact A) (hs : A ⊆ interior K) :
    ∃ S, IsCompact S ∧ A ⊆ interior S ∧ S ⊆ interior K ∧ MapsTo f S (interior S) := by
  have hj := hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset
  have hfi : f ⁻¹' frontier K ⊆ frontier K := by
    rw [ho.preimage_frontier_eq_frontier_preimage hf, hi]
  obtain ⟨r, hr, h⟩ := exists_small_distance_lift hf ho hk hj hfi he
  have hpos : ∀ p ∈ A ×ˢ frontier K, 0 < dist p.1 p.2 :=
    fun _ hp ↦ dist_pos.mpr fun e ↦ hp.2.2 (e ▸ hs hp.1)
  obtain ⟨s, hsp, hs'⟩ := (ha.prod hj).exists_forall_le'
    (continuous_fst.dist continuous_snd).continuousOn hpos
  obtain ⟨δ, hδ, hmin⟩ := exists_between (lt_min hr hsp)
  let S := K ∩ {x | ∀ y ∈ frontier K, δ ≤ dist x y}
  have hmem (x : X) (hx : x ∈ K) (hd : ∀ y ∈ frontier K, δ ≤ dist x y) :
      x ∈ interior K := by
    by_contra hn
    exact (hd x ⟨subset_closure hx, hn⟩).not_gt (by simpa using hδ)
  have hstrict (x : X) (hx : x ∈ K) (hd : ∀ y ∈ frontier K, δ < dist x y) :
      x ∈ interior S := by
    have h0 := hmem x hx fun y hy ↦ (hd y hy).le
    obtain ⟨U, V, hu, -, hxu, hv, huv⟩ := generalized_tube_lemma
      (isCompact_singleton (x := x)) hj
      (isOpen_lt (continuous_const (y := δ)) (continuous_fst.dist continuous_snd))
      (by rintro ⟨a, b⟩ ⟨ha', hb⟩; obtain rfl : a = x := ha'; exact hd b hb)
    refine interior_maximal (t := interior K ∩ U) ?_ (isOpen_interior.inter hu)
      ⟨h0, hxu rfl⟩
    exact fun a h' ↦ ⟨interior_subset h'.1, fun b hb ↦
      (show δ < dist a b from huv (a := (a, b)) ⟨h'.2, hv hb⟩).le⟩
  refine ⟨S, hk.inter_right ?_, fun x hx ↦ hstrict x (interior_subset (hs hx))
    fun y hy ↦ (lt_min_iff.mp hmin).2.trans_le (hs' (x, y) ⟨hx, hy⟩),
    fun x hx ↦ hmem x hx.1 hx.2, ?_⟩
  · simp only [ofPred_forall]
    exact isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦
      isClosed_le continuous_const (continuous_id.dist continuous_const)
  · intro x hx
    have hfx : f x ∈ K := show x ∈ f ⁻¹' K by rw [hi]; exact hx.1
    refine hstrict (f x) hfx fun y hy ↦ ?_
    by_contra! hle
    obtain ⟨z, hz, -, heq | hlt⟩ := h x hx.1 y hy
      (hle.trans_lt (lt_min_iff.mp hmin).1)
    · exact (hx.2 z hz).not_gt (by rw [heq, dist_self]; exact hδ)
    · exact (hx.2 z hz).not_gt (hlt.trans_le hle)

end TopologyByExample
