/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Map
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Amalgamation and the chain condition

The continuations on both sides agree on the common columns. When an old pair
has to agree at a new column, it has the same initial segment at the cut and
therefore uses the same continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q d f g x y i j b : ZFSet.{u}}

private theorem swap_union (A B : ZFSet.{u}) : A ∪ B = B ∪ A := by
  ext x
  rw [mem_union, mem_union, or_comm]

/-- The columns from p, extended to both sets of rows. -/
def slab (p q d f : ZFSet.{u}) :=
  ZFSet.pairSep (Side p q d f) (labels p ∪ labels q) (bits (labels p))

theorem slab_mem (hp : p ∈ M) (hq : q ∈ M) (hd : d ∈ M) (hf : f ∈ M) :
    slab p q d f ∈ M :=
  pairSep_mem (by unfold Side initial row line labels mat bits left right; zfdef)
    (union_mem (labels_mem hp) (labels_mem hq)) (bits_mem (labels_mem hp))

/-- The composite matrix. -/
def glue (p q d f g : ZFSet.{u}) := slab p q d f ∪ slab q p d g

theorem glue_sub : glue p q d f g ⊆ prod (labels p ∪ labels q) (bits (labels p ∪ labels q)) := by
  intro z hz
  rcases mem_union.mp hz with hz | hz
  · obtain ⟨x, hx, i, hi, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨hx, bits_mono (fun _ h ↦ mem_union.mpr (.inl h)) hi⟩
  obtain ⟨x, hx, i, hi, rfl, _⟩ := mem_pairSep.mp hz
  rw [swap_union] at hx
  exact pair_mem_prod.mpr ⟨hx, bits_mono (fun _ h ↦ mem_union.mpr (.inr h)) hi⟩

theorem glue_comm : glue p q d f g = glue q p d g f := swap_union _ _

theorem Match.glue_iff (h : Match M p q d) (hf : Select M p q d f) (hg : Select M q p d g)
    (hx : x ∈ labels p ∪ labels q) (hi : i ∈ bits (labels p)) :
    i ∈ line (glue p q d f g) x ↔ Side p q d f x i := by
  rw [mem_line, glue, mem_union, slab, slab, pair_mem_pairSep, pair_mem_pairSep]
  exact ⟨fun hh ↦ hh.elim (fun e ↦ e.2.2)
    fun e ↦ (h.side_eq hf hg hx hi e.2.1).mpr e.2.2, fun e ↦ .inl ⟨hx, hi, e⟩⟩

theorem Match.link (h : Match M p q d) (hf : Select M p q d f) (hg : Select M q p d g) :
    Link M p (labels p ∪ labels q) (glue p q d f g) := by
  refine ⟨fun _ hx _ hi ↦ (h.glue_iff hf hg (mem_union.mpr (.inl hx)) hi).trans (side_old hx),
    fun x hx hn ↦ ⟨_, (hf.2 _ ((mem_union.mp hx).resolve_left hn) hn).1, fun _ hi ↦ ?_⟩⟩
  exact (h.glue_iff hf hg hx hi).trans (side_new hn)

theorem Match.glue_mem (h : Match M p q d) (hf : Select M p q d f) (hg : Select M q p d g) :
    pack (labels p ∪ labels q) (glue p q d f g) (promises p ∪ promises q) ∈ pool M := by
  have hp := obj h.hp
  have hq := obj h.hq
  have hd := trans (km M) h.hd
  have ha := union_mem (labels_mem hp) (labels_mem hq)
  have hb := union_mem (promises_mem hp) (promises_mem hq)
  have hs : labels p ∪ labels q ⊆ K M :=
    fun _ hi ↦ (mem_union.mp hi).elim (sub h.hp ·) (sub h.hq ·)
  have hl := h.link hf hg
  have hr := h.symm.link hg hf
  rw [glue_comm, swap_union] at hr
  refine pack_mem ha (union_mem (slab_mem hp hq hd hf.1) (slab_mem hq hp hd hg.1)) hb
    ⟨mem_union.mpr (.inl (zero_mem h.hp)), hs,
      isCountableIn_union (labels_mem hp) (labels_mem hq) (small h.hp) (small h.hq),
      isCountableIn_union (promises_mem hp) (promises_mem hq) (count h.hp) (count h.hq),
      glue_sub, ?_, ?_⟩
  · intro x hx j hj
    exact (mem_union.mp hj).elim (hl.diag h.hp hx) (hr.diag h.hq hx)
  intro C hc
  rcases mem_union.mp hc with hc | hc
  · exact ⟨(supported h.hp hc).trans
      (tests_mono (labels_mem hp) ha (fun _ he ↦ mem_union.mpr (.inl he))),
      fun _ hx ↦ hl.sound h.hp ha hs hc hx⟩
  exact ⟨(supported h.hq hc).trans
    (tests_mono (labels_mem hq) ha (fun _ he ↦ mem_union.mpr (.inr he))),
    fun _ hx ↦ hr.sound h.hq ha hs hc hx⟩

theorem Match.glue_ext (h : Match M p q d) (hf : Select M p q d f) (hg : Select M q p d g) :
    Extends (pack (labels p ∪ labels q) (glue p q d f g) (promises p ∪ promises q)) p := by
  refine (h.link hf hg).extends (h.glue_mem hf hg)
    (fun _ hi ↦ mem_union.mpr (.inl hi)) (fun _ hi ↦ mem_union.mpr (.inl hi)) ?_
  intro x hx y hy b hb he j hj hjp hjb n hn
  by_cases hxy : x = y
  · exact hxy ▸ Iff.rfl
  have hjq := (mem_union.mp hj).resolve_left hjp
  have hdb := (h.symm.out hjq hjp).trans (((ord M).mem (sub h.hp hb)).subset_of_mem hjb)
  have hie : initial p d x = initial p d y := by
    ext i
    simp only [initial, mem_inter]
    exact and_congr_left fun hi ↦ he _ (bits_mono hdb hi)
  have hxn : x ∉ labels q := by
    intro h'
    obtain ⟨k, hk, hky⟩ := (diag h.hp hy hx).mpr (Ne.symm hxy)
    have hv := he _ (pair_mem_bits.mpr ⟨hdb (h.common (mem_inter.mpr ⟨hx, h'⟩)), hk⟩)
    exact (diag h.hp hx hx).mp ⟨_, hk, hv.mpr hky⟩ rfl
  have hyn : y ∉ labels q := by
    intro h'
    obtain ⟨k, hk, hkx⟩ := (diag h.hp hx hy).mpr hxy
    have hv := he _ (pair_mem_bits.mpr ⟨hdb (h.common (mem_inter.mpr ⟨hy, h'⟩)), hk⟩)
    exact (diag h.hp hy hy).mp ⟨_, hk, hv.mp hkx⟩ rfl
  have hi := pair_mem_bits.mpr ⟨hjq, hn⟩
  rw [glue_comm, h.symm.glue_iff hg hf (mem_union.mpr (.inr hx)) hi,
    h.symm.glue_iff hg hf (mem_union.mpr (.inr hy)) hi, side_new hxn, side_new hyn, hie]

theorem Match.compat (h : Match M p q d) : (poset M).Compat p q := by
  obtain ⟨f, hf⟩ := h.select
  obtain ⟨g, hg⟩ := h.symm.select
  have hr := h.symm.glue_ext hg hf
  rw [glue_comm, swap_union, swap_union (promises q)] at hr
  have hm := h.glue_mem hf hg
  exact ⟨_, hm, le_iff.mpr ⟨hm, h.hp, h.glue_ext hf hg⟩, le_iff.mpr ⟨hm, h.hq, hr⟩⟩

theorem chain_condition (hg : GCHIn M) : HasKappaCC M (poset M) (K M) := by
  intro T ht hanti
  let c := prm M
  refine ⟨_, c.wk, ?_⟩
  by_contra hn
  obtain ⟨F, hf, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn ht c.wm hn
  have hc (i) (hi' : i ∈ K M) : apply F i ∈ pool M :=
    hanti.1 (apply_mem_codomain hi.1 hi')
  obtain ⟨δ, hd, i, hii, d, hd', hs, he⟩ := twins hg hf hc
  have hi' := (ord M).subset_of_mem hd hii
  have h : Match M (apply F i) (apply F δ) d := ⟨hc _ hi', hc _ hd, hd', hs, he⟩
  exact hanti.2 _ (apply_mem_codomain hi.1 hi') _ (apply_mem_codomain hi.1 hd)
    (fun e ↦ mem_irrefl _ ((hi.apply_inj hi' hd e) ▸ hii)) h.compat

end TopologyByExample.Forcing.CoverRows
