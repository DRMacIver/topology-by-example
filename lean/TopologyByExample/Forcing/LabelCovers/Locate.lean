/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Attachments

/-!
# Finding a compatible earlier condition

Split a condition at a countable ordinal. Apply the projection bound to its lower part and
ask that the petal supplied by the projection avoid its upper part. The petal lies below the
cut, so there are no possible edges in the reverse direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H n J f p t s j α δ : ZFSet.{u}}

/-- The condition at a matching term can be used together with the given condition. -/
theorem Attached.compat {hR : R ∈ V} (ha : Attached V R p (t ∩ δ) j s)
    (ht : t ∈ (poset hR).P) (hδ : δ ∈ aleph1In V)
    (hs : s ⊆ δ) (hm : Misses R s (t \ δ)) :
    (poset hR).Compat t (apply p j) := by
  have hc : t ∩ δ ∪ s ∈ (poset hR).P := ha.1
  have hcom : (poset hR).Compat (t ∩ δ ∪ s) t := by
    refine compat_of_misses hc ht (fun x hx ht' ↦ ?_) (fun y hy hq ↦ ?_) hm
      fun y hy x hx hyx ↦ ?_
    · exact (ZFSet.mem_union.mp hx).resolve_left fun h ↦ ht' (ZFSet.mem_inter.mp h).1
    · exact ZFSet.mem_sdiff.mpr ⟨hy, fun hd ↦ hq
        (ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hy, hd⟩)))⟩
    · exact ((ZFSet.mem_sdiff.mp hy).2 (mem_aleph1In_trans hδ hyx (hs hx))).elim
  obtain ⟨q, hq, hle, hqt⟩ := hcom
  exact ⟨q, hq, hqt, hle.trans (le_iff.mpr ⟨hc, subset_mem_poset hc ha.2, ha.2⟩)⟩

/-- A countable cut such that approximation using high attachments to the lower part of a
condition yields an actual matching term below the cut compatible with that condition. -/
theorem Dense.locate (h : Dense V B H n) (hR : R ∈ V) (ht : Blocks V R)
    (hB : B ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hf : f ∈ V) (hp : p ∈ V) (hα : α ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, α ∈ δ ∧ ∀ b ∈ funsIn V n B, ∃ ξ ∈ aleph1In V, δ ∈ ξ ∧
      ∀ t ∈ (poset hR).P,
        (∃ k ∈ ZFSet.omega, ∀ η ∈ δ,
          Approx V H n f (high V J k (Attached V R p (t ∩ δ)) η) b) →
        ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
          ∃ j ∈ J, j ∈ δ ∧ Agree H n D b (apply f j) ∧ (poset hR).Compat t (apply p j) := by
  obtain ⟨δ, hδ, hαδ, he⟩ := h.attachment_bound hR ht hB hH hn hJ hs hf hp hα
  refine ⟨δ, hδ, hαδ, fun b hb ↦ ?_⟩
  obtain ⟨ξ, hξ, hδξ, hw⟩ :=
    attachment_cutoff hR hH hn hJ hf hp hδ (trans (funsIn_mem hn hB) hb)
  refine ⟨ξ, hξ, hδξ, fun t ht hh D hD hd ↦ ?_⟩
  have htf := (mem_poset.mp ht).1
  have hr : t ∩ δ ∈ finSubsetsIn V (aleph1In V) :=
    mem_finSubsetsIn_of_subset aleph1In_mem htf fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  have hrs : t ∩ δ ⊆ δ := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  have hF : t \ δ ∈ finSubsetsIn V (aleph1In V) :=
    mem_finSubsetsIn_of_subset aleph1In_mem htf fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  obtain ⟨k, hk, hh⟩ := hh
  obtain ⟨η, hη, ha⟩ := he _ hr hrs k hk
  have hc := (ha b hb (hh η hη)).mono hδ hη
  obtain ⟨j, hj, hjδ, hm, s, -, hs, ha, hx⟩ := hw _ hr hrs hc _ hF D hD hd
  exact ⟨j, hj, hjδ, hm, ha.compat ht hδ hs hx⟩

end TopologyByExample.Forcing.LabelCovers
