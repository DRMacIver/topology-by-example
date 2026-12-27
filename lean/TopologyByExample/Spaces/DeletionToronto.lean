/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Toronto spaces with deletions on initial segments

Use an initial ordinal with neighbourhoods obtained by deleting at most
a fixed infinite cardinal of points from initial segments. The induced
topology uses the same rule on each suborder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

variable {μ : Cardinal.{0}}

/-- Allow at least countably many deletions. -/
def bound (μ : Cardinal.{0}) := max ℵ₀ μ

/-- Size of the initial segment of isolated points. -/
def width (μ : Cardinal.{0}) := Order.succ (bound μ)

/-- The initial ordinal two cardinal steps above the deletion bound. -/
def Space (μ : Cardinal.{0}) := (Order.succ (width μ)).ord.ToType

theorem aleph0_le_bound (μ : Cardinal.{0}) : ℵ₀ ≤ bound μ := le_max_left _ _

theorem bound_lt (μ : Cardinal.{0}) : bound μ < width μ := Order.lt_succ _

theorem aleph0_le_width (μ : Cardinal.{0}) : ℵ₀ ≤ width μ :=
  (aleph0_le_bound μ).trans (bound_lt μ).le

theorem size (μ : Cardinal.{0}) : #(Space μ) = Order.succ (width μ) := mk_ord_toType _

instance : LinearOrder (Space μ) :=
  inferInstanceAs (LinearOrder (Order.succ (width μ)).ord.ToType)

instance : WellFoundedLT (Space μ) :=
  inferInstanceAs (WellFoundedLT (Order.succ (width μ)).ord.ToType)

theorem type_eq_ord (μ : Cardinal.{0}) : typeLT (Space μ) = (Order.succ (width μ)).ord :=
  type_toType _

instance : TopologicalSpace (Space μ) where
  IsOpen U := ∀ x ∈ U, #(Iic x \ U : Set (Space μ)) ≤ bound μ
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact Cardinals.mk_union_le_of_bounds (aleph0_le_bound μ) (hu x hx.1) (hv x hx.2)
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (mk_le_mk_of_subset (sdiff_subset_sdiff_right
      (subset_sUnion_of_mem hu))).trans (hs U hu x hx)

/-- All small subsets are closed. -/
theorem closed_small {F : Set (Space μ)} (hf : #F ≤ bound μ) : IsClosed F := by
  apply isOpen_compl_iff.mp
  intro x _
  refine (mk_le_mk_of_subset ?_).trans hf
  exact fun _ h ↦ not_not.mp h.2

instance : T1Space (Space μ) :=
  ⟨fun x ↦ closed_small (by rw [mk_singleton]; exact one_le_aleph0.trans (aleph0_le_bound μ))⟩

/-- Small deletions from closed initial segments give open sets. -/
theorem initial (x : Space μ) {F : Set (Space μ)} (hf : #F ≤ bound μ) :
    IsOpen (Iic x \ F) := by
  intro y hy
  refine (mk_le_mk_of_subset ?_).trans hf
  exact fun z hz ↦ by_contra fun h ↦ hz.2
    ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hz.1) (mem_Iic.mp hy.1)), h⟩

theorem initial_open (x : Space μ) : IsOpen (Iic x) := by
  simpa only [sdiff_empty] using initial x (F := ∅) (by simp)

theorem scattered (μ : Cardinal.{0}) : ScatteredSpace (Space μ) :=
  scatteredSpace_of_isOpen_Iic initial_open

theorem pspace (μ : Cardinal.{0}) : PSpace (Space μ) where
  isOpen_of_isGδ _ hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    intro x hx
    rw [sdiff_iInter]
    exact Cardinals.mk_iUnion_nat_le_of_bounds (aleph0_le_bound μ) fun n ↦
      hu n x (mem_iInter.mp hx n)


private theorem order_type {Y : Set (Space μ)} (e : Space μ ≃ Y) :
    Nonempty (Space μ ≃o Y) := by
  have hle : typeLT Y ≤ typeLT (Space μ) := type_set_le _
  have hge : typeLT (Space μ) ≤ typeLT Y := by
    rw [type_eq_ord, ← size, mk_congr e]
    exact ord_le_type _
  obtain ⟨f⟩ := type_eq.mp (le_antisymm hge hle)
  exact ⟨⟨f.toEquiv, fun {x y} ↦ by
    rw [← not_lt, ← not_lt]
    exact not_congr (f.map_rel_iff)⟩⟩

/-- Increasing enumeration of any full-sized subset gives a homeomorphism. -/
theorem toronto (μ : Cardinal.{0}) : TorontoSpace (Space μ) := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨e⟩ := order_type b
  let f : Space μ → Space μ := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨⟨e.toEquiv, continuous_def.mpr ?_, continuous_def.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    intro x hx
    rw [← mk_image_eq hi]
    refine (mk_le_mk_of_subset ?_).trans (hu (f x) hx)
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨e.monotone hy.1, hy.2⟩
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  let F := Iic (e.symm y) \ U
  refine ⟨Subtype.val ⁻¹' (Iic y.val \ f '' F), ?_,
    (initial y.val (mk_image_le.trans (hu _ hy))).preimage continuous_subtypeVal,
    mem_Iic.mpr le_rfl, ?_⟩
  · intro z hz
    by_contra hn
    exact hz.2 ⟨e.symm z, ⟨e.symm.monotone hz.1, hn⟩, by simp [f]⟩
  rintro ⟨x, hx, hx'⟩
  have he : e x = y := Subtype.ext hx'
  exact hx.2 (by simpa only [← he, OrderIso.symm_apply_apply] using (show e.symm y ∈ U from hy))

end

end TopologyByExample.DeletionToronto
