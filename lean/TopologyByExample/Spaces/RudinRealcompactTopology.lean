/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactification

/-!
# Clopen boxes and the P-space topology on the unrestricted carrier

These arguments use only uncountable coordinate cofinalities, with no finite
uniform bound. They give the topology needed for the realcompactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every basic half-open box is closed. -/
theorem isClosed_box (lower upper : Ambient) : IsClosed (box lower upper) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ (∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n) at hx
  obtain ⟨n, hn⟩ := not_forall.1 hx
  by_cases hlo : lower n < x.coord n
  · have hhi : upper n < x.coord n := lt_of_not_ge (fun h ↦ hn ⟨hlo, h⟩)
    let l : Ambient := Function.update zero n (upper n)
    have hxl : x ∈ box l x.coord := by
      intro k
      by_cases hk : k = n
      · subst k
        simpa [l] using And.intro hhi (le_refl (x.coord n))
      · simpa [l, hk] using And.intro (zero_lt_coord x k) (le_refl (x.coord k))
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds hxl)
    intro y hy hybox
    have hyl : upper n < y.coord n := by simpa [l] using (hy n).1
    exact (not_lt_of_ge (hybox n).2) hyl
  · apply mem_of_superset ((isOpen_box zero x.coord).mem_nhds (mem_box_zero_self x))
    intro y hy hybox
    exact hlo ((hybox n).1.trans_le (hy n).2)

/-- The unrestricted defining boxes are clopen. -/
theorem isClopen_box (lower upper : Ambient) : IsClopen (box lower upper) :=
  ⟨isClosed_box lower upper, isOpen_box lower upper⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply basis.of_isOpen_of_subset
  · exact fun U hU ↦ hU.isOpen
  · rintro U ⟨l, u, rfl⟩
    exact isClopen_box l u

/-- A coordinate inequality yields disjoint clopen neighbourhoods. -/
theorem exists_disjoint_nhds_of_coord_lt {x y : Space} {n : ℕ}
    (h : x.coord n < y.coord n) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  refine ⟨box zero x.coord, (box zero x.coord)ᶜ, isOpen_box _ _,
    (isClosed_box _ _).isOpen_compl, mem_box_zero_self x, ?_, disjoint_compl_right⟩
  intro hy
  exact (not_lt_of_ge (hy n).2) h

instance : T2Space Space where
  t2 x y hxy := by
    have hc : ∃ n, x.coord n ≠ y.coord n := by
      by_contra! h
      exact hxy (Space.ext (funext h))
    obtain ⟨n, hn⟩ := hc
    rcases lt_or_gt_of_ne hn with h | h
    · exact exists_disjoint_nhds_of_coord_lt h
    · obtain ⟨U, V, hUo, hVo, hyU, hxV, hUV⟩ := exists_disjoint_nhds_of_coord_lt h
      exact ⟨V, U, hVo, hUo, hxV, hyU, hUV.symm⟩

/-- Countably many strict coordinate lower bounds have a common strict upper bound
below a point of the unrestricted space. -/
theorem exists_upper_bound_below (x : Space) (lower : ℕ → Ambient)
    (h : ∀ i n, lower i n < x.coord n) :
    ∃ l : Ambient, (∀ n, l n < x.coord n) ∧ ∀ i n, lower i n ≤ l n := by
  let s : ℕ → Ordinal := fun n ↦ ⨆ i, ordinal (lower i n)
  have hs : ∀ n, s n < ordinal (x.coord n) := by
    intro n
    exact Ordinal.iSup_lt_of_lt_cof (by simpa using x.cofinalities n)
      (fun i ↦ ordinal_lt_ordinal.2 (h i n))
  let l : Ambient := fun n ↦ coordinate n (s n) ((hs n).le.trans (ordinal_le _))
  refine ⟨l, ?_, ?_⟩
  · intro n
    exact ordinal_lt_ordinal.1 (by simpa [l] using hs n)
  · intro i n
    apply ordinal_le_ordinal.1
    simpa only [l, ordinal_coordinate] using Ordinal.le_iSup (fun i ↦ ordinal (lower i n)) i

/-- The unrestricted space is a P-space. -/
instance : PSpace Space where
  isOpen_of_isGδ S hS := by
    classical
    obtain ⟨U, hUo, rfl⟩ := hS.eq_iInter_nat
    rw [isOpen_iff_mem_nhds]
    intro x hx
    choose lower hxlower hsubset using fun i ↦
      exists_box_self_subset (hUo i) (mem_iInter.1 hx i)
    obtain ⟨l, hl, hll⟩ := exists_upper_bound_below x lower (fun i n ↦ (hxlower i n).1)
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds (fun n ↦ ⟨hl n, le_rfl⟩))
    intro y hy
    exact mem_iInter.2 fun i ↦ hsubset i (fun n ↦ ⟨(hll i n).trans_lt (hy n).1, (hy n).2⟩)

/-- Bounding one coordinate defines a clopen subset. -/
theorem isClopen_coordinate_le (k : ℕ) (a : Coordinate k) :
    IsClopen {x : Space | x.coord k ≤ a} := by
  classical
  have he : {x : Space | x.coord k ≤ a} = box zero (Function.update top k a) := by
    ext x
    constructor
    · intro hx j
      change x.coord k ≤ a at hx
      refine ⟨zero_lt_coord x j, ?_⟩
      by_cases hj : j = k
      · subst j
        simpa only [Function.update_self] using hx
      · rw [Function.update_of_ne hj]
        apply ordinal_le_ordinal.1
        simpa only [top, ordinal_coordinate] using ordinal_le (x.coord j)
    · intro hx
      change x.coord k ≤ a
      simpa only [Function.update_self] using (hx k).2
  rw [he]
  exact isClopen_box _ _

end TopologyByExample.RudinRealcompactification
