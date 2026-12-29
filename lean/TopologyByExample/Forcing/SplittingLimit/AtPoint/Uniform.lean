/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Loci
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# From local attainment to availability

Take plates approaching a common adherence point with the lower limit property.
The points of the forcing family witnessing attainment have a convergent
subsequence. At its limit every test for some fibre is attainable. The set of
such limits escapes each small family of boxes, so has a countable sample. A
common upper bound on the ranks in the sample gives one fibre for all the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel PPointLimit PointProduct PointProduct.Single

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {H J K θ p x B O : ZFSet.{u}} {A : Diagram Q} {E : ZFSet.{u} → ZFSet.{u} → Prop}

theorem exists_nearFibre (hs : System V H J) (hr : Rich V H J)
    (hm : (window A p).moves ∈ V) (he : Definable2 V E) (hx : x ∈ branches V H)
    (hO : O ∈ A.J) (hn : NearFamily V H (loci A H J p E O) x) :
    ∃ y ∈ pts V {∅} A.τ, ¬ InSome V {∅} y O ∧
      ∃ a ∈ aleph1In V, NearFibre A H p x E a y := by
  obtain ⟨a, ha, f, hf, hff, hreach⟩ := hr.reaches hs (loci_mem hs hm he hO)
    ZFSet.sep_subset hx hn
  have ho := trans A.single.ideal.mem hO
  have hbox := definable_inSome A.single.fams.index_mem
  have hnear := nearPlate_definable hm he hs.mem
  obtain ⟨g, hg, hgf, hv⟩ := exists_selector_of_definable omega_mem A.single.fams.pts_mem
    (P := fun n y ↦ ¬ InSome V {∅} y O ∧ NearPlate A H p E (apply f n) y)
    (by zfdef [hbox, hnear]) fun _ hi ↦ (ZFSet.mem_sep.mp (apply_mem_codomain hff hi)).2
  have hX := A.single.fams.index_mem
  obtain ⟨b, -, hb, -, y, hy, hconv⟩ := A.single.fams.exists_conv hg hgf omega_mem
    isInfinite_omega hX (fun _ h ↦ h) A.single.countable
  have hc : ConvOn g b y {∅} := hconv
  refine ⟨y, hy, ?_, a, ha, nearFibre_of_reaches hreach (fun i hi ↦ (hv i hi).2) hc hb⟩
  rintro ⟨B, hB, hyB⟩
  have hB' := ((mem_fms hX).mp (A.single.ideal.sub hO)).2.1 hB
  obtain ⟨k, hk, hl⟩ := hc.inBox hb.1 hX hX hB' (fun _ hi _ _ _ ↦ hi) hyB
  obtain ⟨n, hnb, hkn⟩ := hb.2 k hk
  exact (hv n (hb.1 hnb)).1 ⟨B, hB, hl n hnb hkn⟩

theorem uniform_rank (hs : System V H J) (hr : Rich V H J)
    (hm : (window A p).moves ∈ V) (he : Definable2 V E) (hx : x ∈ branches V H)
    (hn : ∀ O ∈ A.J, NearFamily V H (loci A H J p E O) x) :
    ∃ a ∈ aleph1In V, ∀ C ∈ finSubsetsIn V (basic V (aleph1In V)),
      (∀ U ∈ C, ∃ z ∈ fibre V H a (x ∩ a), Hits z U) → (window A p).Available (E C) := by
  let R (t a : ZFSet.{u}) := ∃ y ∈ pts V {∅} A.τ, Picks y ∅ t ∧ NearFibre A H p x E a y
  have hd : Definable2 V R := by
    have hpts := A.single.fams.pts_mem
    have hν := natPairs_mem (V := V)
    have hh := nearFibre_definable hm he hs.mem (trans (branches_mem hs.mem) hx)
    unfold R Picks
    zfdef [hh]
  let S := ZFSet.sep (fun t ↦ ∃ a ∈ aleph1In V, R t a) A.points
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hd]) A.single.points_mem
  obtain ⟨D, hD, -, hc, hds, hmiss⟩ := A.single.exists_sample_of_large hS fun O hO ↦ by
    obtain ⟨y, hy, hy', a, ha, ha'⟩ := exists_nearFibre hs hr hm he hx hO (hn O hO)
    obtain ⟨t, ht, ht'⟩ := A.single.fams.exists_pick hy A.single.mem
    exact ⟨y, hy, hy', t, ht, ZFSet.mem_sep.mpr ⟨ht, a, ha, y, hy, ht', ha'⟩, ht'⟩
  obtain ⟨a, ha, hh⟩ := exists_countable_bound hD hc hd fun _ ht ↦ (ZFSet.mem_sep.mp (hds ht)).2
  refine ⟨a, ha, fun C hC hC' ↦ ⟨_, hmiss, fun b hb hbn ↦ ?_⟩⟩
  have hsome : ∃ t ∈ D, Inside V ∅ t b := by
    by_contra! h
    exact hbn (ZFSet.mem_sep.mpr ⟨hb, h⟩)
  obtain ⟨t, ht, hi⟩ := hsome
  obtain ⟨d, hd, y, -, hpick, hscope⟩ := hh t ht
  refine hscope C hC (fun U hu ↦ ?_) b hb ((A.single.boxes_iff hpick).mpr hi)
  obtain ⟨z, hz, hzu⟩ := hC' U hu
  obtain ⟨hz, hza⟩ := mem_fibre.mp hz
  have hda := (isOrdinal_aleph1In.mem ha).isTransitive d hd
  exact ⟨z, mem_fibre.mpr ⟨hz, (cut_eq hza hda).trans (cut_cut hda)⟩, hzu⟩

theorem Local.uniform (hl : Local A H J K p B E)
    (hs : System V H J) (hr : Rich V H J) (hk : Model V θ K)
    (hm : (window A p).moves ∈ V) (he : Definable2 V E) (hb : B ∈ basic V (aleph1In V)) :
    ∃ j ∈ J, Meets V H j B ∧ ∀ C ∈ finSubsetsIn V (basic V (aleph1In V)),
      (∀ U ∈ C, Meets V H j U) → (window A p).Available (E C) := by
  obtain ⟨x, hx, hxb, hn⟩ := hl.common hs hk hm he hb
  obtain ⟨a, ha, hall⟩ := uniform_rank hs hr hm he hx hn
  obtain ⟨d, hd, had, hbd⟩ := exists_basic_level hb ha
  obtain ⟨j, hj, hj'⟩ := hs.plate_in_fibre hd (branch_at hx hd)
  refine ⟨j, hj, ?_, fun C hC hC' ↦ hall C hC fun U hu ↦ ?_⟩
  · obtain ⟨z, hz⟩ := (hs.perfect_plate hj).2.1
    have he := (mem_fibre.mp (hj' hz)).2
    have hb := inter_hits (basic_support (trans aleph1In_mem hd) hbd) (x := z)
    rw [he] at hb
    exact ⟨z, hz, hb.mp ((inter_hits (basic_support (trans aleph1In_mem hd) hbd)).mpr hxb)⟩
  obtain ⟨z, hz, hzu⟩ := hC' U hu
  obtain ⟨hz, hzd⟩ := mem_fibre.mp (hj' hz)
  exact ⟨z, mem_fibre.mpr ⟨hz, (cut_eq hzd had).trans (cut_cut had)⟩, hzu⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
