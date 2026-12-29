/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Local
import TopologyByExample.Forcing.Tracked.Compact

/-!
# Compactness and separation for the one-point extension

For a centred family of closed sets missing the extra point, one
member is covered by a fixed finite union of compact sets of the
system. This argument works for families in larger models too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H b c : ZFSet.{u}}
  (hH : H ∈ V) (h : IsDenseSystemIn V H)

include hH

theorem compl (hb : b ∈ base V H) : carrier V \ b ∈ base V H := by
  obtain ⟨c, hc, rfl | rfl⟩ := (mem_base hH).mp hb
  · exact compl_basic hH hc
  have he : carrier V \ (carrier V \ block V H c) = block V H c := by
    ext x
    rw [ZFSet.mem_sdiff, ZFSet.mem_sdiff]
    exact ⟨fun ⟨hx, hn⟩ ↦ by_contra fun he ↦ hn ⟨hx, he⟩,
      fun hx ↦ ⟨ZFSet.sep_subset hx, fun he ↦ he.2 hx⟩⟩
  rw [he]
  exact block_basic hH hc

theorem clopen (b) (hb : b ∈ base V H) : (space V H).Clopen b := by
  refine ⟨⟨basic_sub hb, fun x hx had ↦ ?_⟩,
    ⟨fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1, fun x hx had ↦ ZFSet.mem_sdiff.mpr ⟨hx, ?_⟩⟩⟩
  · by_contra hn
    obtain ⟨y, hy, hm⟩ := had _ (compl hH hb) (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
    exact (ZFSet.mem_sdiff.mp hm).2 hy
  · intro he
    obtain ⟨y, hy, hm⟩ := had b hb he
    exact (ZFSet.mem_sdiff.mp hy).2 hm

include h

theorem cover (x) (hx : x ∈ carrier V) : ∃ b ∈ base V H, x ∈ b := by
  rcases mem_carrier.mp hx with rfl | hx
  · have hc : ∅ ∈ codes V := empty_mem_finSubsetsIn (prod_mem aleph1In_mem omega_mem)
    exact ⟨_, compl_basic hH hc, extra_compl h⟩
  obtain ⟨b, hb, hx, -⟩ := open_subspace h hH x hx
  exact ⟨b, hb, hx⟩

theorem separate (x) (hx : x ∈ carrier V) (y) (hy : y ∈ carrier V) (he : x ≠ y) :
    ∃ b ∈ base V H, x ∈ b ∧ y ∉ b := by
  rcases mem_carrier.mp hx with rfl | hx
  · have hy' := (mem_carrier.mp hy).resolve_left (Ne.symm he)
    obtain ⟨b, hb, hyb, hs⟩ := open_subspace h hH y hy'
    exact ⟨_, compl hH hb, ZFSet.mem_sdiff.mpr ⟨extra, fun hm ↦ ZFSet.mem_irrefl _ (hs hm)⟩,
      fun hm ↦ (ZFSet.mem_sdiff.mp hm).2 hyb⟩
  rcases mem_carrier.mp hy with rfl | hy
  · obtain ⟨b, hb, hxb, hs⟩ := open_subspace h hH x hx
    exact ⟨b, hb, hxb, fun hm ↦ ZFSet.mem_irrefl _ (hs hm)⟩
  obtain ⟨n, hn⟩ := h.nb_separate hx hy he
  have hw := zfNat_mem_omega.{u} n
  exact ⟨_, unit_basic hH hx hw, center h hx hw, fun hm ↦
    hn _ ((mem_unit h hx hw).mp hm) (h.2.1 y hy _ hw)⟩

theorem refine (b) (hb : b ∈ base V H) (c) (hc : c ∈ base V H)
    (x) (hxb : x ∈ b) (hxc : x ∈ c) : ∃ u ∈ base V H, x ∈ u ∧ u ⊆ b ∩ c := by
  rcases mem_carrier.mp (basic_sub hb hxb) with rfl | hx
  · obtain ⟨d, hd, rfl⟩ := extra_basic h hH hb hxb
    obtain ⟨e, he, rfl⟩ := extra_basic h hH hc hxc
    have hu : d ∪ e ∈ codes V :=
      union_mem_finSubsetsIn (prod_mem aleph1In_mem omega_mem) hd he
    refine ⟨_, compl_basic hH hu, extra_compl h, fun y hy ↦ ?_⟩
    obtain ⟨hyK, hn⟩ := ZFSet.mem_sdiff.mp hy
    have miss {s : ZFSet.{u}} (hs : s ⊆ d ∪ e) : y ∈ carrier V \ block V H s :=
      ZFSet.mem_sdiff.mpr ⟨hyK, fun hm ↦ hn ((mem_block h).mpr (((mem_block h).mp hm).mono hs))⟩
    exact ZFSet.mem_inter.mpr ⟨miss fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      miss fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  obtain ⟨m, hm⟩ := local_base h hH hx hb hxb
  obtain ⟨n, hn⟩ := local_base h hH hx hc hxc
  have hw := zfNat_mem_omega.{u} (max m n)
  refine ⟨_, unit_basic hH hx hw, center h hx hw, fun y hy ↦ ?_⟩
  have hm' := (mem_unit h hx hw).mp hy
  exact ZFSet.mem_inter.mpr ⟨hm y (h.nb_anti (le_max_left _ _) hm'),
    hn y (h.nb_anti (le_max_right _ _) hm')⟩

/-- Compactness holds for all internal families, even in a larger model. -/
theorem compact {W : Set ZFSet.{u}} [TransitiveModel W] (F) (hF : F ∈ W)
    (hf : ∀ D ∈ F, (space V H).Closed D)
    (hi : ∀ L ∈ W, L ⊆ F → IsFiniteIn W L → ∃ x ∈ carrier V, ∀ D ∈ L, x ∈ D) :
    ∃ x ∈ carrier V, ∀ D ∈ F, x ∈ D := by
  by_contra! hn
  obtain ⟨D, hD, hp⟩ := hn _ extra
  obtain ⟨b, hb, hpb, hm⟩ := (hf D hD).avoid extra hp
  obtain ⟨c, hc, rfl⟩ := extra_basic h hH hb hpb
  have step (x) (hx : Cov V H c x) :
      ∃ (n : ℕ) (E : ZFSet.{u}), E ∈ F ∧ ∀ y, Nb H x (zfNat n) y → y ∉ E := by
    have hx' := cov_sub h hx
    obtain ⟨E, hE, hxe⟩ := hn x (sub hx')
    obtain ⟨b, hb, hxb, he⟩ := (hf E hE).avoid (sub hx') hxe
    obtain ⟨n, hh⟩ := local_base h hH hx' hb hxb
    exact ⟨n, E, hE, fun y hy ↦ he y (hh y hy)⟩
  choose! m E hE hmiss using step
  obtain ⟨Z, hZ, hZf, hcov⟩ := (h.cpt_cov (mem_codes.mp hc).2).2 m
  obtain ⟨L, hL, he⟩ := exists_mem_finSubsetsIn hF ((hZf.image E).insert D) fun A hA ↦ by
    rcases hA with rfl | ⟨x, hx, rfl⟩
    exacts [hD, hE _ (hZ hx)]
  obtain ⟨hl, hs, hfin⟩ := (mem_finSubsetsIn hF).mp hL
  obtain ⟨y, hy, hcommon⟩ := hi L hl hs hfin
  have hyc : Cov V H c y := by
    by_contra he'
    exact hm y (ZFSet.mem_sdiff.mpr ⟨hy, fun hh ↦ he' ((mem_block h).mp hh)⟩)
      (hcommon D ((he D).mpr (.inl rfl)))
  obtain ⟨x, hx, hxy⟩ := hcov y hyc
  exact hmiss x (hZ hx) y hxy (hcommon _ ((he _).mpr (.inr ⟨x, hx, rfl⟩)))

end TopologyByExample.Forcing.Tracked.OnePoint
