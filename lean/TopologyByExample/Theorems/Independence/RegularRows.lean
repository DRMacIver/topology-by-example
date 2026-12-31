/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin011

/-!
# Combining free sets along a well-ordered family of cardinals

Use successor cardinal rows. The part removed by all earlier rows,
including their outgoing neighbours, is strictly smaller than the next
row. The common-column argument removes edges in the reverse direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open Order

universe u

variable {X J : Type u} [LinearOrder J] [WellFoundedLT J]

/-- A single free set dominates a small increasing list of cardinals
between the palette size and the size of the ambient set. -/
theorem free_above_rows (F : X → Set X) {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hF : ∀ x, #(F x) ≤ κ) (hJ : #J ≤ κ)
    (s : J → Cardinal) (hs : StrictMono s) (hb : ∀ j, succ κ ≤ s j ∧ s j < #X) :
    ∃ D : Set X, (∀ j, s j ≤ #D) ∧ D.Pairwise (fun x y ↦ y ∉ F x) := by
  classical
  let I := (succ κ).ord.ToType
  have hi : #I = succ κ := by rw [mk_toType, card_ord]
  have : Nonempty I := mk_ne_zero_iff.mp (by rw [hi]; exact (aleph0_pos.trans
    (hκ.trans_lt (lt_succ _))).ne')
  have hcof : κ < Order.cof I := by
    change κ < Order.cof (succ κ).ord.ToType
    rw [Ordinal.cof_toType, (isRegular_succ hκ).cof_ord]
    exact lt_succ κ
  let r (j : J) := succ (s j)
  have hk (j : J) := (lt_succ κ).le.trans (hb j).1
  have hreg (j : J) : (r j).IsRegular := isRegular_succ (hκ.trans (hk j))
  have hbig (j : J) : #I < r j := hi.trans_lt ((hb j).1.trans_lt (lt_succ _))
  choose B hc hd using fun j ↦ Hajnal.regular_free_subset (I := I) F κ (r j) hκ
    ((lt_succ _).trans_eq hi.symm) (hbig j) (hreg j) (succ_le_of_lt (hb j).2) hF
  let T (j : J) := B j ∪ ⋃ x ∈ B j, F x
  have ht (j : J) : #(T j) ≤ r j := by
    have hk' : κ ≤ r j := (hk j).trans (lt_succ _).le
    have hr := hκ.trans hk'
    refine (mk_union_le _ _).trans (add_le_of_le hr (hc j).le ?_)
    exact (mk_biUnion_le _ _).trans ((mul_le_mul' (hc j).le
      (ciSup_le' fun x : B j ↦ (hF x.val).trans hk')).trans_eq (mul_eq_self hr))
  let U (j : J) := ⋃ i : Iio j, T i.val
  have hu (j : J) : #(U j) ≤ s j := by
    refine (mk_iUnion_le _).trans ((mul_le_mul' ((mk_set_le _).trans (hJ.trans (hk j)))
      ?_).trans_eq (mul_eq_self (hκ.trans (hk j))))
    exact ciSup_le' fun i ↦ (ht i.val).trans (succ_le_of_lt (hs i.property))
  let G (j : J) := B j \ U j
  have hg (j : J) : r j ≤ #(G j) := by
    have hbi := aleph0_le_mk_set.mp ((hreg j).aleph0_le.trans_eq (hc j).symm)
    have hlt := ((hu j).trans_lt (lt_succ _)).trans_eq (hc j).symm
    exact ((mk_sdiff_eq_left hbi hlt).trans (hc j)).ge
  have sep (i j : J) (hij : i < j) (x : X) (hx : x ∈ G i) (y : X) (hy : y ∈ G j) :
      y ≠ x ∧ y ∉ F x := by
    have hn : y ∉ T i := fun h ↦ hy.2 (mem_iUnion.mpr ⟨⟨i, hij⟩, h⟩)
    exact ⟨fun he ↦ hn (Or.inl (he.symm ▸ hx.1)),
      fun h ↦ hn (Or.inr (mem_iUnion₂.mpr ⟨x, hx.1, h⟩))⟩
  obtain ⟨D, hD, hfree⟩ := Hajnal.free_of_regular_rows_indexed F κ hκ hcof hF hJ G r hg
    hreg hbig sep fun j ↦ (hd j).mono sdiff_subset
  exact ⟨D, fun j ↦ (lt_succ _).le.trans (hD j), hfree⟩

end TopologyByExample.Independence
