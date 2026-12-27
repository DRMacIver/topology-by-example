/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionToronto
import Mathlib.Tactic.TypeStar

/-!
# Isolated points of the Toronto spaces with deletions

The first nonisolated point has rank the successor cardinal of the deletion
bound. Above it every neighbourhood contains almost all isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

variable {μ : Cardinal.{0}}

/-- The first point above the isolated part. -/
def pivot (μ : Cardinal.{0}) : Space μ :=
  enum (α := Space μ) (· < ·) ⟨(width μ).ord, by
    change (width μ).ord < typeLT (Space μ)
    rw [type_eq_ord]
    exact ord_lt_ord.mpr (Order.lt_succ _)⟩

theorem pivot_rank (μ : Cardinal.{0}) : typein LT.lt (pivot μ) = (width μ).ord :=
  typein_enum _ _

theorem pivot_size (μ : Cardinal.{0}) : #(Iio (pivot μ)) = width μ := by
  change (typein LT.lt (pivot μ)).card = _
  rw [pivot_rank, card_ord]

theorem isolated {x : Space μ} (hx : x < pivot μ) : IsOpen ({x} : Set (Space μ)) := by
  have hm : #(Iio x) ≤ bound μ := by
    change (typein LT.lt x).card ≤ bound μ
    apply Order.lt_succ_iff.mp
    rw [← lt_ord, ← show (width μ).ord = (Order.succ (bound μ)).ord from rfl, ← pivot_rank]
    exact (typein_lt_typein _).mpr hx
  rintro _ (rfl : _ = x)
  refine (mk_le_mk_of_subset ?_).trans hm
  exact fun _ h ↦ lt_of_le_of_ne h.1 h.2

theorem initial_size (x : Space μ) : #(Iic x) ≤ width μ := by
  have h := mk_Iic_lt x (by rw [size, type_eq_ord])
    (by rw [size]; exact (aleph0_le_width μ).trans (Order.le_succ _))
  rw [size] at h
  exact Order.lt_succ_iff.mp h

theorem tail_size (U : Set (Space μ)) (ho : IsOpen U) {x : Space μ}
    (hx : x ∈ U) (hp : pivot μ ≤ x) : #(Iio (pivot μ) \ U : Set (Space μ)) ≤ bound μ :=
  (mk_le_mk_of_subset (sdiff_subset_sdiff_left fun _ h ↦
    le_trans (le_of_lt (mem_Iio.mp h)) hp)).trans (ho x hx)

/-- Above the pivot every open neighbourhood contains more than the deletion bound
of isolated points. -/
theorem large {U : Set (Space μ)} (ho : IsOpen U) {x : Space μ}
    (hx : x ∈ U) (hp : pivot μ ≤ x) : bound μ < #(Iio (pivot μ) ∩ U : Set (Space μ)) := by
  by_contra! hn
  have hb := Cardinals.mk_union_le_of_bounds (aleph0_le_bound μ) hn (tail_size U ho hx hp)
  rw [inter_union_sdiff, pivot_size] at hb
  exact (bound_lt μ).not_ge hb

theorem dense (μ : Cardinal.{0}) : Dense (Iio (pivot μ)) := by
  intro x
  rcases lt_or_ge x (pivot μ) with h | h
  · exact subset_closure h
  apply mem_closure_iff.mpr
  intro U ho hx
  rw [inter_comm]
  exact mk_set_ne_zero_iff.mp (zero_le.trans_lt (large ho hx h)).ne'

theorem smaller_subset {A : Set (Space μ)} {κ : Cardinal.{0}} (hk : κ ≤ #A) :
    ∃ B ⊆ A, #B = κ := by
  obtain ⟨f⟩ := (show Nonempty (κ.ord.ToType ↪ A) from (mk_ord_toType κ).le.trans hk)
  let g : κ.ord.ToType → Space μ := Subtype.val ∘ f
  have hg : Function.Injective g := Subtype.val_injective.comp f.injective
  exact ⟨range g, range_subset_iff.mpr fun i ↦ (f i).property,
    by simpa using mk_range_eq_of_injective hg⟩


/-- Every set of size at most the first successor is bounded. -/
theorem bounded {A : Set (Space μ)} (ha : #A ≤ width μ) :
    ∃ x, ∀ y ∈ A, y < x := by
  have h := Cardinals.mk_iUnion_le_of_bounds (aleph0_le_width μ) ha
    (fun i : A ↦ initial_size i.val)
  obtain ⟨x, hx⟩ := compl_nonempty_of_mk_lt_mk
    (h.trans_lt ((Order.lt_succ _).trans_eq (size μ).symm))
  exact ⟨x, fun y hy ↦ lt_of_not_ge fun hn ↦ hx (mem_iUnion.mpr ⟨⟨y, hy⟩, hn⟩)⟩

/-- Two points above the isolated part have intersecting open neighbourhoods. -/
theorem common {x y : Space μ} (hp : pivot μ ≤ x) (hq : pivot μ ≤ y)
    {U V : Set (Space μ)} (ho : IsOpen U) (hv : IsOpen V)
    (hx : x ∈ U) (hy : y ∈ V) : (U ∩ V).Nonempty := by
  by_contra hn
  have hs : Iio (pivot μ) ∩ U ⊆ Iio (pivot μ) \ V :=
    fun z hz ↦ ⟨hz.1, fun h ↦ hn ⟨z, hz.2, h⟩⟩
  exact (large ho hx hp).not_ge ((mk_le_mk_of_subset hs).trans (tail_size V hv hy hq))

theorem not_t2 (μ : Cardinal.{0}) : ¬ T2Space (Space μ) := by
  intro ht
  obtain ⟨y, hy⟩ := bounded (initial_size (pivot μ))
  have he := hy (pivot μ) self_mem_Iic
  obtain ⟨U, V, ho, hv, hp, hq, hd⟩ := t2_separation he.ne
  exact (common le_rfl he.le ho hv hp hq).ne_empty (disjoint_iff_inter_eq_empty.mp hd)

end

end TopologyByExample.DeletionToronto
