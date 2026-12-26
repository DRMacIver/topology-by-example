/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalBasis
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Tactic.Linarith

/-!
# Compact open neighbourhoods from overlapping intervals

An ultrafilter on a union of bands either concentrates on one band or
induces a free ultrafilter on the indexing set. The latter is itself a
limit in the appropriate fibre. This controls the two ends of every
interval and gives a basis of compact opens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space StoneCechRemainder

variable {x a b : ℝ} {s : Bool} {A : Set ℕ} {u : Ultrafilter Space}

private theorem choose_band (h : (⋃ n ∈ A, band x s n) ∈ u) :
    (∃ n ∈ A, band x s n ∈ u) ∨
      ∃ p : StoneCechRemainder, A ∈ p.val ∧ (u : Filter Space) ≤ 𝓝 (tip x s p) := by
  classical
  have sel (y : Space) : ∃ n, y ∈ ⋃ n ∈ A, band x s n → n ∈ A ∧ y ∈ band x s n := by
    by_cases hy : y ∈ ⋃ n ∈ A, band x s n
    · obtain ⟨n, hn, hy'⟩ := mem_iUnion₂.mp hy
      exact ⟨n, fun _ ↦ ⟨hn, hy'⟩⟩
    exact ⟨0, fun h ↦ (hy h).elim⟩
  choose k hk using sel
  let v := u.map k
  have ha : A ∈ v := Ultrafilter.mem_map.mpr (mem_of_superset h fun y hy ↦ (hk y hy).1)
  by_cases hv : v ∈ range (pure : ℕ → Ultrafilter ℕ)
  · obtain ⟨n, hn⟩ := hv
    have ht : {n} ∈ v := by rw [← hn]; simp
    have he : k ⁻¹' {n} ∈ u := Ultrafilter.mem_map.mp ht
    refine Or.inl ⟨n, by simpa only [← hn, Ultrafilter.mem_pure] using ha, ?_⟩
    exact mem_of_superset (inter_mem h he) fun y hy ↦
      (show k y = n from hy.2) ▸ (hk y hy.1).2
  refine Or.inr ⟨⟨v, hv⟩, ha, ?_⟩
  intro V hV
  obtain ⟨W, hw, ho, ht⟩ := mem_nhds_iff.mp hV
  obtain ⟨B, hb, hs⟩ := patch_subset ho ht
  have he : k ⁻¹' B ∈ u := Ultrafilter.mem_map.mp hb
  exact mem_of_superset (inter_mem h he) fun y hy ↦
    hw (hs (Or.inr (mem_iUnion₂.mpr ⟨k y, hy.2, (hk y hy.1).2⟩)))

private theorem between_radii {t : ℝ} (ht : 0 < t) (ht' : t < radius 0) :
    ∃ n, radius (n + 2) < t ∧ t < radius n := by
  have h : ∃ k, radius k ≤ t :=
    (radius_tendsto.eventually (ge_mem_nhds ht)).exists
  have h₀ : radius (Nat.find h) ≤ t := Nat.find_spec h
  have hp : 0 < Nat.find h := Nat.pos_of_ne_zero fun e ↦ ht'.not_ge (e ▸ h₀)
  refine ⟨Nat.find h - 1, ?_, lt_of_not_ge (Nat.find_min h (by omega))⟩
  exact (radius_anti (show Nat.find h < Nat.find h - 1 + 2 by omega)).trans_le h₀

private theorem end_limit (ht : Tendsto coord u (𝓝 x))
    (hs : ∀ᶠ y in u, 0 < (if s then coord y - x else x - coord y)) :
    ∃ p : StoneCechRemainder, (u : Filter Space) ≤ 𝓝 (tip x s p) := by
  have hd : Tendsto (fun y ↦ if s then coord y - x else x - coord y) u (𝓝 0) := by
    cases s
    · simpa using (tendsto_const_nhds (x := x)).sub ht
    simpa using ht.sub (tendsto_const_nhds (x := x))
  have h : (⋃ n ∈ (univ : Set ℕ), band x s n) ∈ u := by
    filter_upwards [hs, hd.eventually (gt_mem_nhds (radius_pos 0))] with y hy hy'
    obtain ⟨n, hl, hr⟩ := between_radii hy hy'
    refine mem_iUnion₂.mpr ⟨n, mem_univ _, Or.inl ?_⟩
    change lo x s n < coord y ∧ coord y < hi x s n
    cases s <;> simp only [lo, hi, Bool.false_eq_true, ↓reduceIte] at * <;> constructor <;> linarith
  rcases choose_band h with ⟨n, _, hn⟩ | ⟨p, _, hp⟩
  · obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem
      (inter_mem hn (hd.eventually (gt_mem_nhds (radius_pos (n + 2)))))
    change (if s then coord y - x else x - coord y) < radius (n + 2) at hy'
    exact (hy'.not_ge (coord_band hy).1).elim
  exact ⟨p, hp⟩

private theorem line_limit (ht : Tendsto coord u (𝓝 x))
    (h : ∀ᶠ y in u, coord y = x → y = line x) : (u : Filter Space) ≤ 𝓝 (line x) := by
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨a, ha, b, hb, hs⟩ := ordinary_subset ho hx
  filter_upwards [h, ht.eventually (Ioo_mem_nhds ha hb)] with y hy hy'
  exact hv (hs (or_iff_not_imp_left.mpr fun hn ↦ ⟨Or.inl hy', mt hy hn⟩))

/-- A whole fibre is compact. -/
theorem compact_fibre (x : ℝ) (s : Bool) : IsCompact (range (tip x s)) :=
  isCompact_range (embedding_tip x s).continuous

/-- Inward endpoint fibres compactify the open interval. -/
theorem compact_segment (hab : a < b) : IsCompact (segment a b) := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro u hu
  by_cases h : ∃ x s, range (tip x s) ∈ u
  · obtain ⟨x, s, hs⟩ := h
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := Filter.nonempty_of_mem (inter_mem hs hu)
    obtain ⟨_, ⟨q, rfl⟩, hq⟩ := (compact_fibre x s).ultrafilter_le_nhds' _ hs
    exact ⟨_, tip_mem_segment.mpr (tip_mem_segment.mp hp), hq⟩
  have no (x : ℝ) : ∀ᶠ y in u, coord y = x → y = line x := by
    have hn (s : Bool) : (range (tip x s))ᶜ ∈ u :=
      u.compl_mem_iff_notMem.mpr fun h' ↦ h ⟨x, s, h'⟩
    filter_upwards [hn false, hn true] with y hl hr hy
    cases y with
    | line z => exact congrArg line hy
    | tip z t p =>
      change z = x at hy
      subst z
      cases t
      · exact (hl ⟨p, rfl⟩).elim
      exact (hr ⟨p, rfl⟩).elim
  have hI : Icc a b ∈ u.map coord := Ultrafilter.mem_map.mpr
    (mem_of_superset hu fun _ h ↦ coord_mem hab h)
  obtain ⟨x, ⟨ha, hb⟩, ht⟩ := isCompact_Icc.ultrafilter_le_nhds' _ hI
  change Tendsto coord u (𝓝 x) at ht
  rcases ha.eq_or_lt with rfl | ha
  · have he : ∀ᶠ y in u, a < coord y := by
      filter_upwards [hu, no a] with y hy hy'
      exact lt_of_le_of_ne (coord_mem hab hy).1 fun e ↦
        lt_irrefl a (line_mem_segment.mp (hy' e.symm ▸ hy)).1
    obtain ⟨p, hp⟩ := end_limit (s := true) ht (he.mono fun y hy ↦ sub_pos.mpr hy)
    exact ⟨_, tip_mem_segment.mpr (.inr (.inl ⟨rfl, rfl⟩)), hp⟩
  rcases hb.eq_or_lt with rfl | hb
  · have he : ∀ᶠ y in u, coord y < x := by
      filter_upwards [hu, no x] with y hy hy'
      exact lt_of_le_of_ne (coord_mem hab hy).2 fun e ↦
        lt_irrefl x (line_mem_segment.mp (hy' e ▸ hy)).2
    obtain ⟨p, hp⟩ := end_limit (s := false) ht (he.mono fun y hy ↦ sub_pos.mpr hy)
    exact ⟨_, tip_mem_segment.mpr (.inr (.inr ⟨rfl, rfl⟩)), hp⟩
  exact ⟨line x, line_mem_segment.mpr ⟨ha, hb⟩, line_limit ht (no x)⟩

/-- Omitting both added fibres over an interior point preserves compactness. -/
theorem compact_ordinary (ha : a < x) (hb : x < b) : IsCompact (ordinary x a b) := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro u hu
  obtain ⟨y, hy, ht⟩ := (compact_segment (ha.trans hb)).ultrafilter_le_nhds' u
    (mem_of_superset hu (ordinary_subset_segment ha hb))
  by_cases he : coord y = x
  · have hc := (continuous_coord.tendsto y).mono_left ht
    rw [he] at hc
    refine ⟨line x, mem_insert _ _, line_limit hc ?_⟩
    filter_upwards [hu] with z hz hz'
    exact hz.resolve_right fun h ↦ h.2 hz'
  exact ⟨y, Or.inr ⟨hy, he⟩, ht⟩

/-- The ultrafilter neighbourhoods are compact. -/
theorem compact_patch (x : ℝ) (s : Bool) (A : Set ℕ) : IsCompact (patch x s A) := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro u hu
  rcases Ultrafilter.union_mem_iff.mp hu with h | h
  · have hc := (isClopen_basicSet A).isClosed.isCompact.image (embedding_tip x s).continuous
    obtain ⟨y, hy, ht⟩ := hc.ultrafilter_le_nhds' u h
    exact ⟨y, Or.inl hy, ht⟩
  rcases choose_band h with ⟨n, hn, h⟩ | ⟨p, hp, h⟩
  · obtain ⟨y, hy, ht⟩ := (compact_segment (lo_lt_hi x s n)).ultrafilter_le_nhds' u h
    exact ⟨y, Or.inr (mem_iUnion₂.mpr ⟨n, hn, hy⟩), ht⟩
  exact ⟨_, tip_mem_patch.mpr hp, h⟩

/-- Both types of neighbourhood yield a basis of compact opens. -/
instance : PrespectralSpace Space where
  isTopologicalBasis := by
    apply isTopologicalBasis_of_isOpen_of_nhds
      (s := {U : Set Space | IsOpen U ∧ IsCompact U}) (fun _ h ↦ h.1)
    rintro (x | ⟨x, s, p⟩) U hx ho
    · obtain ⟨a, ha, b, hb, hs⟩ := ordinary_subset ho hx
      exact ⟨_, ⟨isOpen_ordinary ha hb, compact_ordinary ha hb⟩, mem_insert _ _, hs⟩
    obtain ⟨A, hA, hs⟩ := patch_subset ho hx
    exact ⟨_, ⟨isOpen_patch _ _ _, compact_patch _ _ _⟩, tip_mem_patch.mpr hA, hs⟩

end TopologyByExample.UltrafilterIntervals
