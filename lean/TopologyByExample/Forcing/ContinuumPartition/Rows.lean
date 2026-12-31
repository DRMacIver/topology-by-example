/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Diagonal

/-!
# Row intersections in a uniform matrix

The intersection of the entries in a row contains every coordinate shared by
two entries there. These intersections agree on their common domains. If a
coordinate occurs in two row intersections it occurs in all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U e f E A : ZFSet.{u}} {hk : κ ∈ M}
  {i j k l x : ZFSet.{u}}

/-- The matrix together with the function giving each row intersection. -/
structure Rows (hk : κ ∈ M) (U e f E A : ZFSet.{u}) extends Uniform hk U e f E where
  mem : A ∈ M
  func : IsFunc U (poset hk).P A
  spec : ∀ i ∈ U, ∀ z ∈ prod κ (words M),
    z ∈ apply A i ↔ ∀ j ∈ U, i ∈ j → z ∈ entry f i j

theorem Uniform.exists_rows (h : Uniform hk U e f E) : ∃ A, Rows hk U e f E A := by
  let X := prod κ (words M)
  have hu := h.indices
  have hf := h.matrix
  have hx : X ∈ M := prod_mem hk words_mem
  let R (i p : ZFSet.{u}) := ∀ z ∈ X, z ∈ p ↔ ∀ j ∈ U, i ∈ j → z ∈ entry f i j
  have hd : Definable2 M R := by unfold R entry; zfdef
  obtain ⟨A, ha, hA, hsel⟩ := exists_selector_of_definable hu (poset hk).P_mem hd fun i hi ↦ by
    let p := ZFSet.sep (fun z ↦ ∀ j ∈ U, i ∈ j → z ∈ entry f i j) X
    have hiM := trans hu hi
    have hp : p ∈ M := sep_mem_of_definable (by unfold entry; zfdef) hx
    obtain ⟨j, hij⟩ := h.later hi
    refine ⟨p, cond_of_subset (h.cond hi hij.second) hp
      (fun _ hz ↦ (mem_sep.mp hz).2 j hij.second hij.lt), fun z hz ↦ ?_⟩
    exact ⟨fun h ↦ (mem_sep.mp h).2, fun h ↦ mem_sep.mpr ⟨hz, h⟩⟩
  exact ⟨A, h, ha, hA, hsel⟩

namespace Rows

theorem row_cond (h : Rows hk U e f E A) (hi : i ∈ U) : apply A i ∈ (poset hk).P :=
  apply_mem_codomain h.func hi

theorem sub (h : Rows hk U e f E A) (g : Inc U i j) : apply A i ⊆ entry f i j :=
  fun z hz ↦ (h.spec i g.first z (cond_subset (h.row_cond g.first) hz)).mp hz j g.second g.lt

theorem dom_sub (h : Rows hk U e f E A) (g : Inc U i j) : dom (apply A i) ⊆ dom (entry f i j) :=
  finSeqs_subset_dom_of_subset (h.sub g)

theorem dom_of_two (h : Rows hk U e f E A) (g : IncreasingTriple U i j k)
    (hj : x ∈ dom (entry f i j)) (hk' : x ∈ dom (entry f i k)) : x ∈ dom (apply A i) := by
  have hp := h.cond g.first g.second
  have hz := pair_apply_mem (CohenPseudoProduct.func hp) hj
  refine mem_dom.mpr ⟨_, (h.spec i g.first _ (cond_subset hp hz)).mpr fun l hl hil ↦ ?_⟩
  have gil : Inc U i l := ⟨g.first, hl, hil⟩
  have hx := h.common_row g hj hk' gil
  rw [h.agree_row ⟨g.first, g.second, g.left⟩ gil x hj hx]
  exact pair_apply_mem (CohenPseudoProduct.func (h.cond g.first hl)) hx

theorem above_two (h : Rows hk U e f E A) (hi : i ∈ U) (hj : j ∈ U) :
    ∃ k, Inc U i k ∧ Inc U j k := by
  rcases h.trichotomy hi hj with hij | rfl | hji
  · obtain ⟨k, g⟩ := h.later hj
    exact ⟨k, ⟨hi, g.second, h.lt_trans g.second g.lt hij⟩, g⟩
  · obtain ⟨k, g⟩ := h.later hi
    exact ⟨k, g, g⟩
  obtain ⟨k, g⟩ := h.later hi
  exact ⟨k, g, hj, g.second, h.lt_trans g.second g.lt hji⟩

theorem agree (h : Rows hk U e f E A) (hi : i ∈ U) (hj : j ∈ U) :
    Agree (apply A i) (apply A j) := by
  obtain ⟨k, gi, gj⟩ := h.above_two hi hj
  exact Agree.mono (h.cond hi gi.second) (h.cond hj gj.second) (h.row_cond hi)
    (h.row_cond hj) (h.agree_column gi gj) (h.sub gi) (h.sub gj)

/-- Every two distinct rows have the same domain intersection. -/
theorem common (h : Rows hk U e f E A) (g : Inc U i j) (hl : l ∈ U)
    (hi : x ∈ dom (apply A i)) (hj : x ∈ dom (apply A j)) : x ∈ dom (apply A l) := by
  have aux {k} (gj : Inc U j k) (gl : Inc U l k) : x ∈ dom (entry f l k) :=
    have t : IncreasingTriple U i j k := ⟨g.first, g.second, gj.second, g.lt, gj.lt⟩
    h.common_column t (h.dom_sub (h.outer t) hi) (h.dom_sub gj hj) gl
  obtain ⟨k, gj, gl⟩ := h.above_two g.second hl
  obtain ⟨m, gm⟩ := h.later gj.second
  exact h.dom_of_two ⟨hl, gj.second, gm.second, gl.lt, gm.lt⟩ (aux gj gl)
    (aux ⟨g.second, gm.second, h.lt_trans gm.second gm.lt gj.lt⟩
      ⟨hl, gm.second, h.lt_trans gm.second gm.lt gl.lt⟩)

end Rows

end TopologyByExample.Forcing.CohenPseudoProduct
