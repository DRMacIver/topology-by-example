/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Barrier

/-!
# A finite reduction below an ancestor

After adding the necessary blocking intervals to the common part below an
ancestor, every further extension supported below that ancestor is compatible
with the original condition. This is the combinatorial step used to reflect
generic requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club.Cut

open TransitiveModel

variable {κ T S p δ d c w s : ZFSet.{u}} (H : Cut κ T S p δ d c)

include H

private theorem allows_down (hw : Cond κ T S w) (hs : w ⊆ ZFSet.prod d d)
    (hc : c ∪ intervals κ T S p d ⊆ w) : Allows T S p w := by
  intro x y z hxy hz
  have hzd := (ZFSet.pair_mem_prod.mp (hs hz)).1
  have hx := H.ord.mem (H.cond.coords hxy).1
  have hδ := H.ordδ
  have hall (hxδ : x ∈ δ) (hyδ : y ∈ δ) : Permits T S x y z :=
    hw.permits (hc (ZFSet.mem_union.mpr (.inl (H.mem_base.mpr ⟨hxy, hxδ, hyδ⟩)))) hz
  constructor
  · intro h h'
    have hxδ := hδ.isTransitive _ H.below.1 (H.ordd.isTransitive _ hzd h')
    have hyδ := (H.cond.permits hxy H.hit).1 h hxδ
    exact (hall hxδ hyδ).1 h h'
  intro hyx i hi n hn hny hm hiz
  by_cases h : x ∈ δ
  · exact (hall h (hδ.isTransitive _ h hyx)).2 hyx i hi n hn hny hm hiz
  have hdx : d ∈ x := by
    rcases hx.mem_trichotomous hδ with h' | rfl | h'
    · exact (h h').elim
    · exact H.below.1
    · exact hx.isTransitive _ h' H.below.1
  obtain ⟨a, ha⟩ := ((H.cond.admits hxy).2 hyx).2.first hx hi
  have hia := (mem_intervals H.ord H.cond (i := i) (a := a) (d := d)).mpr
    ⟨H.ordd.isTransitive _ hzd hiz, x, y, hxy, hyx, hdx, ha, n, hn, hny, hm⟩
  have haz := (hw.permits (hc (ZFSet.mem_union.mpr (.inr hia))) hz).1 (H.asc hia) hiz
  exact ⟨a, ha.1, ha.2.1.1, ha.2.1.2.1, ha.2.1.2.2, haz⟩

private theorem allows_up (hw : Cond κ T S w) (hs : w ⊆ ZFSet.prod d d)
    (hc : c ∪ intervals κ T S p d ⊆ w) : Allows T S w p := by
  intro x y z hxy hz
  have ho := H.ord.mem (H.cond.coords hz).1
  rcases ho.mem_trichotomous H.ordδ with h | h | h
  · exact hw.permits hxy (hc (ZFSet.mem_union.mpr (.inl (H.mem_base.mpr ⟨hz, h, h⟩))))
  · exact permits_higher ho (h.symm ▸ H.ordδ.isTransitive _ H.below.1
      (ZFSet.pair_mem_prod.mp (hs hxy)).1)
      (h.symm ▸ H.ordδ.isTransitive _ H.below.1 (ZFSet.pair_mem_prod.mp (hs hxy)).2)
      (hw.admits hxy)
  · have hdz := ho.isTransitive _ h H.below.1
    exact permits_higher ho (ho.isTransitive _ hdz (ZFSet.pair_mem_prod.mp (hs hxy)).1)
      (ho.isTransitive _ hdz (ZFSet.pair_mem_prod.mp (hs hxy)).2) (hw.admits hxy)

/-- A reduction of `p` below the cut compatible with the chosen condition `s`. -/
theorem reduction (ht : Labels κ T) (hs : Cond κ T S s) (he : part s d = c) :
    ∃ v, Cond κ T S v ∧ v ⊆ ZFSet.prod d d ∧ Cond κ T S (s ∪ v) ∧
      ∀ w, Cond κ T S w → w ⊆ ZFSet.prod d d → v ⊆ w → Cond κ T S (p ∪ w) := by
  have hc : c ⊆ s := fun _ h ↦ (ZFSet.mem_inter.mp (he.symm ▸ h)).1
  have hc' : Cond κ T S c := hs.mono hc
  have hv := H.add_intervals ht hc' fun _ h _ ↦ h
  have hss := H.add_intervals ht hs fun _ h hz ↦ he ▸ mem_part.mpr ⟨h, hz, hz⟩
  refine ⟨_, hv, H.support, hss.mono ?_, fun w hw hw' hvw ↦
    H.cond.union hw (H.allows_down hw hw' hvw) (H.allows_up hw hw' hvw)⟩
  intro z hz
  rcases ZFSet.mem_union.mp hz with h | h
  · exact ZFSet.mem_union.mpr (.inl h)
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp_left (hc ·))

end TopologyByExample.Forcing.MarkedTree.Club.Cut
