/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
import Mathlib.Topology.Order.Separable

/-!
# Complementary intervals from countably many traces

The interior of the set of points strictly realising a given cut of a set
is a convex open set missing its closure. Every point outside the closure
is covered by one of the cuts from a dense subset of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.WindowCone

variable {L : Type} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]

private theorem interior_convex {S : Set L} (h : OrdConnected S) :
    OrdConnected (interior S) := by
  refine ⟨fun x hx y hy z hz ↦ ?_⟩
  rcases hz.1.eq_or_lt with rfl | hxz
  · exact hx
  rcases hz.2.eq_or_lt with rfl | hzy
  · exact hy
  exact mem_interior.mpr ⟨Ioo x y, Ioo_subset_Icc_self.trans
    (h.out (interior_subset hx) (interior_subset hy)), isOpen_Ioo, hxz, hzy⟩

/-- If a dense subset has only countably many distinct lower traces on each
countable set, the complement of each such closure has a countable convex open cover. -/
theorem countableGaps_of_traces (D : Set L)
    (hd : ∀ {x y : L}, x < y → ∃ z ∈ D, x < z ∧ z < y)
    (ht : ∀ B : Set L, B.Countable → ((fun x ↦ B ∩ Iio x) '' D).Countable) :
    CountableGaps L := by
  intro B hb
  rcases subsingleton_or_nontrivial L with hs | hn
  · exact ⟨fun _ ↦ (closure B)ᶜ, fun _ ↦ isClosed_closure.isOpen_compl,
      fun _ ↦ ⟨fun x hx _ _ z _ ↦ (hs.elim x z) ▸ hx⟩, iUnion_const _⟩
  have hD : Dense D := dense_of_exists_between fun _ _ h ↦ hd h
  obtain ⟨T, hT⟩ := (ht B hb).exists_eq_range (hD.nonempty.image _)
  let cut (S : Set L) := {x : L | (∀ b ∈ S, b < x) ∧ ∀ b ∈ B \ S, x < b}
  refine ⟨fun n ↦ interior (cut (T n)), fun _ ↦ isOpen_interior, fun n ↦ ?_, ?_⟩
  · refine interior_convex ⟨fun x hx y hy z hz ↦ ?_⟩
    exact ⟨fun b hb ↦ (hx.1 b hb).trans_le hz.1, fun b hb ↦ hz.2.trans_lt (hy.2 b hb)⟩
  apply Subset.antisymm
  · rw [← interior_compl]
    refine iUnion_subset fun n ↦ interior_mono ?_
    intro x hx hxb
    by_cases hm : x ∈ T n
    · exact (hx.1 x hm).false
    exact (hx.2 x ⟨hxb, hm⟩).false
  intro x hx
  obtain ⟨U, ho, hc, hu, huB⟩ :=
    exists_isOpen_ordConnected_mem_subset isClosed_closure.isOpen_compl hx
  obtain ⟨d, hDd, hdU⟩ := hD.inter_nhds_nonempty (ho.mem_nhds hu)
  have hdT : B ∩ Iio d ∈ range T := hT ▸ mem_image_of_mem (fun t ↦ B ∩ Iio t) hDd
  obtain ⟨n, hn⟩ := hdT
  refine mem_iUnion.mpr ⟨n, mem_interior.mpr ⟨U, ?_, ho, hu⟩⟩
  rw [hn]
  intro y hy
  constructor
  · rintro b ⟨hb, hbd⟩
    exact lt_of_not_ge fun hyb ↦
      huB (hc.out hy hdU ⟨hyb, le_of_lt hbd⟩) (subset_closure hb)
  rintro b ⟨hb, hbn⟩
  have hdb : d ≤ b := le_of_not_gt fun hbd ↦ hbn ⟨hb, hbd⟩
  exact lt_of_not_ge fun hby ↦ huB (hc.out hdU hy ⟨hdb, hby⟩) (subset_closure hb)

end TopologyByExample.WindowCone
