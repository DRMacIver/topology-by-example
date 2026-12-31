/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Exception.Rows
import TopologyByExample.Forcing.Tracked.Segments
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed exceptions and countable separation

The initial segment of a row up to a given countable level is closed,
by continuity of the row. At the upper end the row tends to its parent.
That parent is in the exception. When a countable set misses another
exception, only bounded parts of rows disjoint from the second exception
are needed to cover the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H D J K Y d p i x : ZFSet.{u}}

private theorem meets_row (h : Splits V H (aleph1In V))
    (hY : Y ∈ finSubsetsIn V (marks V)) (hs : D ⊆ exception V Y)
    (hx : x ∈ paths V) (h0 : x = ∅ → x ∉ D) (ht : (space V H).Adh D x) :
    ∃ k ∈ rowKeys V Y, ∀ B ∈ base V H (aleph1In V), x ∈ B →
      ∃ y ∈ D, y ∈ B ∧ Segment k.1 (aleph1In V) k.2 y := by
  by_contra! hn
  have hf {s : Set (ZFSet.{u} × ZFSet.{u})} (hs' : s ⊆ rowKeys V Y) (hf : s.Finite) :
      ∃ B ∈ base V H (aleph1In V), x ∈ B ∧ ∀ y ∈ D, y ∈ B →
        ∀ k ∈ s, ¬Segment k.1 (aleph1In V) k.2 y := by
    induction s, hf using Set.Finite.induction_on with
    | empty => exact ⟨_, base_top h.mem aleph1In_mem, hx, fun _ _ _ _ hk ↦ hk.elim⟩
    | @insert k s _ _ ih =>
      obtain ⟨A, hA, hxa, ha⟩ := hn k (hs' (.inl rfl))
      obtain ⟨B, hB, hxb, hb⟩ := ih fun _ hk ↦ hs' (.inr hk)
      refine ⟨_, base_inter h.mem aleph1In_mem hA hB, ZFSet.mem_inter.mpr ⟨hxa, hxb⟩, ?_⟩
      rintro y hy hm _ (rfl | hk)
      · exact ha _ hy (ZFSet.mem_inter.mp hm).1
      exact hb _ hy (ZFSet.mem_inter.mp hm).2 _ hk
  obtain ⟨B, hB, hxb, hb⟩ := hf Set.Subset.rfl (finite_rowKeys hY)
  have hu : ∃ A ∈ base V H (aleph1In V), x ∈ A ∧ ∀ y ∈ D, y ∈ A → y ≠ ∅ := by
    by_cases he : ∅ ∈ D
    · have he' := mem_paths.mpr (mem_branches.mp (ZFSet.mem_sep.mp (hs he)).1).1
      obtain ⟨A, hA, hxa, ha⟩ := h.separate_paths hx he' (fun e ↦ h0 e (e.symm ▸ he))
      exact ⟨A, hA, hxa, fun _ _ hm e ↦ ha (e ▸ hm)⟩
    exact ⟨_, base_top h.mem aleph1In_mem, hx, fun _ hy _ e ↦ he (e ▸ hy)⟩
  obtain ⟨A, hA, hxa, ha⟩ := hu
  obtain ⟨y, hy, hm⟩ := ht _ (base_inter h.mem aleph1In_mem hA hB)
    (ZFSet.mem_inter.mpr ⟨hxa, hxb⟩)
  have hy' := hs hy
  obtain ⟨k, hk, he⟩ := ((mem_exception_iff (ZFSet.mem_sep.mp hy').1).mp hy').resolve_left
    (ha y hy (ZFSet.mem_inter.mp hm).1)
  exact hb _ hy (ZFSet.mem_inter.mp hm).2 _ hk he

private theorem row_of_bounded (h : Splits V H (aleph1In V))
    (hl : Lines V H (aleph1In V)) (hx : x ∈ paths V) (hp : p ∈ branches V)
    (hi : i ∈ ZFSet.omega) (hn : i ≠ ∅) (hd : d ∈ aleph1In V)
    (ht : ∀ B ∈ base V H (aleph1In V), x ∈ B → ∃ y, Segment p d i y ∧ y ∈ B) :
    Segment p (aleph1In V) i x := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨_, ⟨c, hc, hpc, -⟩, -⟩ := ht _ (base_top h.mem aleph1In_mem) hx
  have hpd : dom p ⊆ d := fun _ hz ↦ (ho.mem hd).mem_trans (hpc hz) hc
  by_cases he : x = mark p d i
  · exact ⟨d, hd, hpd, he⟩
  obtain ⟨b, hb, hxb⟩ := (mem_paths.mp hx).bounded
  obtain ⟨a, ha, hda, hba⟩ := exists_mem_aleph1In_above hd hb
  have hoa := ho.mem ha
  have hx' := (mem_paths.mp hx).full (fun _ hz ↦ hoa.mem_trans (hxb hz) hba)
  have hB := base_mono h.mem (trans aleph1In_mem ha) aleph1In_mem (ho.subset_of_mem ha)
  have hl' : Lines V H a := fun _ hc hne _ hp _ hi hn _ hA ↦
    hl _ hc hne _ hp _ hi hn _ (hB hA)
  have he' : restrict (mark p d i) a ≠ restrict x a := by
    rw [hx', mark_full (mem_nodes.mpr ⟨hp, hpd⟩) hda hoa]
    exact Ne.symm he
  have hh := segment_closed ha (h.sub (ho.subset_of_mem ha)) hl' hx hp hi hn hd
    (hoa.subset_of_mem hda) he' fun _ hA ↦ ht _ (hB hA)
  rw [hx'] at hh
  exact hh.extend (ho.subset_of_mem hd)

/-- Every exceptional set is closed in the compactification. -/
theorem exception_closed (h : Splits V H (aleph1In V))
    (hl : Lines V H (aleph1In V)) (hJ : J ∈ exceptions V) : (space V H).Closed J := by
  refine ⟨fun _ hx ↦ mem_paths.mpr (mem_branches.mp (exception_sub hJ hx)).1, ?_⟩
  obtain ⟨Y, hY, rfl⟩ := mem_exceptions.mp hJ
  intro x hx ht
  by_contra hn
  obtain ⟨⟨p, i⟩, ⟨hp, hs, hi, hi', hr⟩, hu⟩ :=
    meets_row h hY subset_rfl hx (fun _ ↦ hn) ht
  have hp' : x ≠ p := fun e ↦ hn (e ▸ exception_of_subset hp hs)
  obtain ⟨A, hA, hxa, hpa⟩ := h.separate_paths hx (mem_paths.mpr (mem_branches.mp hp).1) hp'
  obtain ⟨d, hd, hA'⟩ := base_bound h.mem hA
  have ho := isOrdinal_aleph1In (M := V)
  have hs' : Segment p (aleph1In V) i x := by
    refine row_of_bounded h hl hx hp hi hi' hd fun B hB hxb ↦ ?_
    obtain ⟨y, hy, hm, c, hc, hpc, he⟩ := hu _ (base_inter h.mem aleph1In_mem hA hB)
      (ZFSet.mem_inter.mpr ⟨hxa, hxb⟩)
    refine ⟨y, ⟨c, ?_, hpc, he⟩, (ZFSet.mem_inter.mp hm).2⟩
    by_contra hc'
    exact hpa ((h.sub (ho.subset_of_mem hd)).agree (trans aleph1In_mem hd) (ho.mem hd)
      (base_sub hA' (ZFSet.mem_inter.mp hm).1) (mem_paths.mpr (mem_branches.mp hp).1)
      (by rw [he, mark_restrict hc']) hA' (ZFSet.mem_inter.mp hm).1)
  obtain ⟨c, hc, hpc, rfl⟩ := hs'
  exact hn (ZFSet.mem_sep.mpr ⟨mark_branch (mem_nodes.mpr ⟨hp, hpc⟩) hc hi hi',
    .inr ⟨p, hp, hs, i, hi, hi', hr, c, hc, hpc, rfl⟩⟩)

/-- A countable subset of one exception missing another has no accumulation
point in the latter. -/
theorem exception_avoids (h : Splits V H (aleph1In V)) (hl : Lines V H (aleph1In V))
    (hJ : J ∈ exceptions V) (hK : K ∈ exceptions V) (hD : D ∈ V) (hc : IsCountableIn V D)
    (hs : D ⊆ K \ J) (hx : x ∈ J) : ¬ (space V H).Adh D x := by
  intro ht
  have hx' := mem_paths.mpr (mem_branches.mp (exception_sub hJ hx)).1
  obtain ⟨d, hd, hbd⟩ := exists_countable_bound hD hc (R := fun y d ↦ dom y ⊆ d)
    (by zfdef) fun _ hy ↦
      (mem_branches.mp (exception_sub hK (ZFSet.mem_sdiff.mp (hs hy)).1)).1.bounded
  obtain ⟨Y, hY, rfl⟩ := mem_exceptions.mp hK
  obtain ⟨⟨p, i⟩, ⟨hp, -, hi, hn, -⟩, hu⟩ := meets_row h hY
    (D := D) (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hs hy)).1) hx'
    (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hs hy)).2 hx) ht
  have hw : Segment p (aleph1In V) i x := by
    refine row_of_bounded h hl hx' hp hi hn hd fun B hB hxb ↦ ?_
    obtain ⟨y, hy, hm, c, -, hpc, he⟩ := hu _ hB hxb
    obtain ⟨e, he', hy'⟩ := hbd _ hy
    refine ⟨y, ⟨c, (isOrdinal_aleph1In.mem hd).mem_trans (hy' ?_) he', hpc, he⟩, hm⟩
    rw [he, mark_dom]
    exact ZFSet.mem_insert _ _
  obtain ⟨y, hy, -, he⟩ := hu _ (base_top h.mem aleph1In_mem) hx'
  obtain ⟨Z, -, rfl⟩ := mem_exceptions.mp hJ
  exact (ZFSet.mem_sdiff.mp (hs hy)).2 (Segment.same_exception hp hi hn hw he hx)

end TopologyByExample.Forcing.Tracked
