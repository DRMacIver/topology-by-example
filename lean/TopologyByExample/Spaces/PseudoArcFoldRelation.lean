/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcLocalFold
import TopologyByExample.Theorems.MinimumPairs

/-!
# The diagonal component of the near-pair relation of a folded chart

Truncate the chart from below at one end width before taking pairs
differing by at most four end widths. Truncating instead at five end
widths shows that every pair at the second turning level belongs to
the diagonal component, by the minimum-pair theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PseudoArcConstruction.LocalFold

variable {B : Set Space} {δ η : ℝ} (L : LocalFold B δ η)

instance compactSpace_K : CompactSpace L.K := isCompact_iff_compactSpace.mp L.compact

instance connectedSpace_K : ConnectedSpace L.K := isConnected_iff_connectedSpace.mp L.conn

/-- Pairs within four end widths in the chart truncated at one end width. -/
def M : Set (L.K × L.K) :=
  {z | |max (L.u z.1) L.a - max (L.u z.2) L.a| ≤ 4 * L.a}

/-- The relation is closed. -/
theorem isClosed_M : IsClosed L.M := by
  have hu : Continuous (fun x : L.K => max (L.u x) L.a) :=
    (L.hu.comp continuous_subtypeVal).max continuous_const
  exact isClosed_le (((hu.comp continuous_fst).sub (hu.comp continuous_snd)).abs) continuous_const

instance compactSpace_M : CompactSpace L.M := isCompact_iff_compactSpace.mp L.isClosed_M.isCompact

/-- A pair on the diamond boundary belongs to the relation. -/
theorem diamond_mem_M (x y : L.K)
    (h : |L.v x - (1 - L.a)| + |L.v y - (2 - 3 * L.a)| = 1 - 2 * L.a) :
    (x, y) ∈ L.M :=
  (abs_max_sub_max_le_abs _ _ _).trans (L.diamond_le x y h)

/-- Pairs in the relation are δ-close in the ambient metric. -/
theorem dist_lt_M (z : L.M) : dist z.val.1.val z.val.2.val < δ := by
  have h (x : L.K) : max (L.u x) L.a ≤ L.u x + L.a :=
    max_le (le_add_of_nonneg_right L.ha.le)
      (le_add_of_nonneg_left (L.interval x x.property).1)
  have hz : |max (L.u z.val.1) L.a - max (L.u z.val.2) L.a| ≤ 4 * L.a := z.property
  obtain ⟨h₁, h₂⟩ := abs_le.mp hz
  apply L.near
  rw [abs_le]
  constructor
  · linarith [h z.val.1, le_max_left (L.u z.val.2) L.a]
  · linarith [h z.val.2, le_max_left (L.u z.val.1) L.a]

/-- A point of the diagonal as a pair in the relation. -/
def diag (x : L.K) : L.M :=
  ⟨(x, x), by
    change |max (L.u x) L.a - max (L.u x) L.a| ≤ 4 * L.a
    rw [sub_self, abs_zero]
    exact mul_nonneg (by norm_num) L.ha.le⟩

/-- The component of the diagonal. -/
def D : Set L.M := connectedComponent (L.diag L.p)

instance compactSpace_D : CompactSpace L.D :=
  isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact

instance connectedSpace_D : ConnectedSpace L.D :=
  isConnected_iff_connectedSpace.mp isConnected_connectedComponent

/-- All diagonal points lie in one component. -/
theorem diag_mem_D (x : L.K) : L.diag x ∈ L.D := by
  have h : Continuous L.diag := (continuous_id.prodMk continuous_id).subtype_mk _
  exact (isPreconnected_range h).subset_connectedComponent (mem_range_self L.p)
    (mem_range_self x)

private theorem truncate_eq_mem (x y : L.K) (hxy : max (L.u x) (5 * L.a) = max (L.u y) (5 * L.a)) :
    (x, y) ∈ L.M := by
  have h (x : L.K) : max (L.u x) L.a ≤ max (L.u x) (5 * L.a) ∧
      max (L.u x) (5 * L.a) ≤ max (L.u x) L.a + 4 * L.a := by
    have ha := L.ha
    exact ⟨max_le_max le_rfl (by linarith), max_le (by linarith [le_max_left (L.u x) L.a])
      (by linarith [le_max_right (L.u x) L.a])⟩
  change |max (L.u x) L.a - max (L.u y) L.a| ≤ 4 * L.a
  exact abs_le.mpr (by constructor <;> linarith [h x, h y])

/-- Every pair in the relation whose second entry is at the second
turning level lies in the diagonal component. -/
theorem mem_D_of_level (z : L.M) (hz : L.v z.val.2 = 2 - 3 * L.a) : z ∈ L.D := by
  let w (x : L.K) := max (L.u x) (5 * L.a)
  have hw : Continuous w := (L.hu.comp continuous_subtypeVal).max continuous_const
  have hy := L.level hz
  have h : |max (L.u z.val.1) L.a - max (L.u z.val.2) L.a| ≤ 4 * L.a := z.property
  rw [hy, max_self] at h
  have hx : L.u z.val.1 ≤ 5 * L.a := by
    linarith [(abs_le.mp h).2, le_max_left (L.u z.val.1) L.a]
  have hmin (x : L.K) (hux : L.u x ≤ 5 * L.a) (t : L.K) : w x ≤ w t := by
    unfold w
    rw [max_eq_right hux]
    exact le_max_right _ _
  have hpair := ProductWinding.minimum_pair hw L.isClosed_M L.truncate_eq_mem
    z.val.1 z.val.2 (hmin _ hx) (hmin _ (by linarith [L.ha]))
  change z.val ∈ connectedComponentIn L.M (L.diag z.val.1).val at hpair
  rw [connectedComponentIn_eq_image (L.diag z.val.1).property] at hpair
  obtain ⟨c, hc, he⟩ := hpair
  have he' : c = z := Subtype.ext he
  rw [← he']
  unfold D
  rw [connectedComponent_eq (L.diag_mem_D z.val.1)]
  exact hc

end TopologyByExample.PseudoArcConstruction.LocalFold
