/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealExtension
public import TopologyByExample.Theorems.RealUltrafilters
public import TopologyByExample.Spaces.RudinCellBounds

/-!
# Realcompactness of the unrestricted Rudin space

For a real-convergent ultrafilter, take the least accepted upper cut in each
coordinate. Countable completeness on clopen sets forces these endpoints to
have uncountable cofinality. Their coordinate function is the ultrafilter limit.
This is the coordinate-cut argument of Simon's Theorems 2 and 3, applied to the
original bounds in Rudin's Section IV.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every coordinate has a least upper cut belonging to an ultrafilter. -/
theorem exists_least_cut (F : Ultrafilter Space) (k : ℕ) :
    ∃ a : Coordinate k, {x : Space | x.coord k ≤ a} ∈ F ∧
      ∀ b < a, {x : Space | x.coord k ≤ b} ∉ F := by
  have htop : {x : Space | x.coord k ≤ top k} = univ := by
    ext x
    simp only [mem_ofPred_eq, mem_univ, iff_true]
    rw [← ordinal_le_ordinal, top, ordinal_coordinate]
    exact ordinal_le _
  have hne : {a : Coordinate k | {x : Space | x.coord k ≤ a} ∈ F}.Nonempty :=
    ⟨top k, by change {x : Space | x.coord k ≤ top k} ∈ F; rw [htop]; exact univ_mem⟩
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min _ hne
  exact ⟨a, ha, fun b hba hb ↦ hmin b hb hba⟩

/-- The coordinatewise least accepted upper cuts. -/
def endpoint (F : Ultrafilter Space) : Ambient := fun k ↦ (exists_least_cut F k).choose

/-- Each endpoint upper cut belongs to the ultrafilter. -/
theorem endpoint_cut_mem (F : Ultrafilter Space) (k : ℕ) :
    {x : Space | x.coord k ≤ endpoint F k} ∈ F :=
  (exists_least_cut F k).choose_spec.1

/-- Every strict lower cut is excluded by minimality. -/
theorem below_endpoint_not_mem (F : Ultrafilter Space) (k : ℕ) {b : Coordinate k}
    (hb : b < endpoint F k) : {x : Space | x.coord k ≤ b} ∉ F :=
  (exists_least_cut F k).choose_spec.2 b hb

/-- A least accepted cut is a nonzero limit ordinal. -/
theorem endpoint_isSuccLimit (F : Ultrafilter Space) (k : ℕ) :
    Order.IsSuccLimit (ordinal (endpoint F k)) := by
  rw [Ordinal.isSuccLimit_iff, Order.isSuccPrelimit_iff_succ_lt]
  constructor
  · obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (endpoint_cut_mem F k)
    have hp := ordinal_lt_ordinal.2 (zero_lt_coord x k)
    simp only [zero, ordinal_coordinate] at hp
    exact (hp.trans_le (ordinal_le_ordinal.2 hx)).ne'
  · intro a ha
    let b := coordinate k a (ha.le.trans (ordinal_le _))
    have hb : b < endpoint F k := ordinal_lt_ordinal.1 (by simpa [b] using ha)
    have hl : {x : Space | x.coord k ≤ b}ᶜ ∈ F :=
      Ultrafilter.compl_mem_iff_notMem.2 (below_endpoint_not_mem F k hb)
    obtain ⟨x, hxu, hxl⟩ := Filter.nonempty_of_mem (Filter.inter_mem (endpoint_cut_mem F k) hl)
    have hax : a < ordinal (x.coord k) := by
      have := ordinal_lt_ordinal.2 (lt_of_not_ge hxl)
      simpa only [b, ordinal_coordinate] using this
    have hxlim : Order.IsSuccLimit (ordinal (x.coord k)) :=
      Ordinal.one_lt_cof_iff.1 (Cardinal.one_lt_aleph0.trans (x.cofinalities k))
    exact (hxlim.succ_lt hax).trans_le (ordinal_le_ordinal.2 hxu)

/-- Real convergence excludes countable cofinality at a least accepted endpoint. -/
theorem endpoint_uncountable_cofinality (F : Ultrafilter Space)
    (hF : RealConvergent (F : Filter Space)) (k : ℕ) :
    ℵ₀ < (ordinal (endpoint F k)).cof := by
  classical
  by_contra! hcount
  have heq : (ordinal (endpoint F k)).cof = ℵ₀ := hcount.antisymm
    (Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 (endpoint_isSuccLimit F k)))
  obtain ⟨a, ha, hcofinal⟩ := RudinDowker.exists_nat_cofinal_of_cof_eq_aleph0 heq
  let b : ℕ → Coordinate k := fun n ↦ coordinate k (a n) ((ha n).le.trans (ordinal_le _))
  have hb (n : ℕ) : b n < endpoint F k :=
    ordinal_lt_ordinal.1 (by simpa only [b, ordinal_coordinate] using ha n)
  have hlow : (⋂ n, {x : Space | x.coord k ≤ b n}ᶜ) ∈ F := hF.iInter_mem _
    (fun n ↦ (isClopen_coordinate_le k (b n)).compl)
    (fun n ↦ Ultrafilter.compl_mem_iff_notMem.2 (below_endpoint_not_mem F k (hb n)))
  obtain ⟨x, hxu, hxl⟩ := Filter.nonempty_of_mem (Filter.inter_mem (endpoint_cut_mem F k) hlow)
  have he : ordinal (x.coord k) = ordinal (endpoint F k) := by
    apply le_antisymm (ordinal_le_ordinal.2 hxu)
    by_contra! hlt
    obtain ⟨n, hn⟩ := hcofinal _ hlt
    apply mem_iInter.1 hxl n
    apply ordinal_le_ordinal.1
    simpa only [b, ordinal_coordinate] using hn
  have hc := x.cofinalities k
  rw [he, heq] at hc
  exact hc.false

/-- The coordinate endpoints of a real-convergent ultrafilter define an actual point. -/
def ultrafilterLimit (F : Ultrafilter Space) (hF : RealConvergent (F : Filter Space)) : Space :=
  ⟨endpoint F, endpoint_uncountable_cofinality F hF⟩

/-- The ultrafilter converges to its coordinatewise endpoint. -/
theorem le_nhds_ultrafilterLimit (F : Ultrafilter Space)
    (hF : RealConvergent (F : Filter Space)) :
    (F : Filter Space) ≤ 𝓝 (ultrafilterLimit F hF) := by
  rw [le_nhds_iff]
  intro U hxU hU
  obtain ⟨lower, hxlower, hlowerU⟩ := exists_box_self_subset hU hxU
  have hbox : box lower (ultrafilterLimit F hF).coord ∈ F := by
    have he : box lower (ultrafilterLimit F hF).coord =
        ⋂ k, ({x : Space | x.coord k ≤ endpoint F k} ∩
          {x : Space | x.coord k ≤ lower k}ᶜ) := by
      ext x
      simp only [box, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_compl_iff,
        not_le, ultrafilterLimit, and_comm]
    rw [he]
    apply hF.iInter_mem
    · intro k
      exact (isClopen_coordinate_le k (endpoint F k)).inter
        (isClopen_coordinate_le k (lower k)).compl
    · intro k
      exact Filter.inter_mem (endpoint_cut_mem F k) (Ultrafilter.compl_mem_iff_notMem.2
        (below_endpoint_not_mem F k (hxlower k).1))
  exact mem_of_superset hbox hlowerU

instance : RealcompactSpace Space :=
  RealcompactSpace.of_real_ultrafilters (fun F hF ↦
    ⟨ultrafilterLimit F hF, le_nhds_ultrafilterLimit F hF⟩)

/-- The unrestricted carrier is the actual Hewitt realcompactification of the
original Rudin space. -/
def hewittHomeomorph : Space ≃ₜ HewittRealcompactification RudinDowker.Space :=
  HewittRealcompactification.homeomorph inclusion isEmbedding_inclusion.continuous
    denseRange_inclusion realExtension realExtension_inclusion

/-- The identification sends each original point to its canonical evaluation point. -/
theorem hewittHomeomorph_inclusion (x : RudinDowker.Space) :
    hewittHomeomorph (inclusion x) = HewittRealcompactification.unit x :=
  HewittRealcompactification.homeomorph_apply_inclusion inclusion isEmbedding_inclusion.continuous
    denseRange_inclusion realExtension realExtension_inclusion x

end TopologyByExample.RudinRealcompactification
