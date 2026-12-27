/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CompactCodes
public import TopologyByExample.Theorems.ConnectedCuts.Norm
public import TopologyByExample.Theorems.ConnectedCuts.Cosets

/-!
# Compact parameter spaces of subspaces avoiding an obstacle

Inside a fixed subspace, prescribe finitely many positive and negative
membership tests. The span of the positive vectors realizes the same
prescription, as does every extension avoiding the negative vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- Subspace indicators in `W` that vanish on the forbidden set `D`. -/
def cell (W : Flat) (D : Set V) : Set Full :=
  range fullCode ∩ {g | ∀ x ∈ (W : Set V)ᶜ ∪ D, g x = 0}

variable {W L : Flat} {D : Set V}

theorem cell_closed (W : Flat) (D : Set V) : IsClosed (cell W D) := by
  unfold cell
  refine fullCode_closed.inter ?_
  simp_rw [ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply x) continuous_const

theorem code_cell : fullCode L ∈ cell W D ↔ L ≤ W ∧ Disjoint (L : Set V) D := by
  constructor
  · rintro ⟨_, h⟩
    have ha (x : V) (hx : x ∈ L) (hn : x ∈ (W : Set V)ᶜ ∪ D) : False :=
      one_ne_zero (((fullCode_iff _ _).mpr hx).symm.trans (h x hn))
    exact ⟨fun x hx ↦ by_contra fun hn ↦ ha x hx (.inl hn),
      disjoint_left.mpr fun x hx hn ↦ ha x hx (.inr hn)⟩
  · rintro ⟨hl, hd⟩
    refine ⟨mem_range_self L, fun x hx ↦ (bit_cases _).resolve_right fun h ↦ ?_⟩
    have hm := (fullCode_iff _ _).mp h
    exact hx.elim (fun hn ↦ hn (hl hm)) (disjoint_left.mp hd hm)

theorem cell_nonempty (W : Flat) (h : (0 : V) ∉ D) : (cell W D).Nonempty :=
  ⟨fullCode ⊥, code_cell.mpr ⟨bot_le, by simpa using h⟩⟩

/-- Every nonempty relative open set contains all extensions of some finite
subspace subject to finitely many exclusions. -/
theorem cell_basis {U : Set (cell W D)} (hf : D.Finite) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (T : Window) (B : Set V), T.val ≤ W ∧ D ⊆ B ∧ B.Finite ∧
      Disjoint (T.val : Set V) B ∧
      ∀ L : Flat, T.val ≤ L → L ≤ W → Disjoint (L : Set V) B →
        fullCode L ∈ Subtype.val '' U := by
  classical
  obtain ⟨O, hp, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨⟨_, h⟩, hu⟩ := hn
  obtain ⟨M, rfl⟩ := h.1
  obtain ⟨hm, hd⟩ := code_cell.mp h
  obtain ⟨E, J, hj, hs⟩ := isOpen_pi_iff.mp hp _ hu
  let P := (E : Set V) ∩ M
  let T : Window :=
    ⟨Submodule.span Scalar P, finite_span (E.finite_toSet.subset inter_subset_left)⟩
  have ht : T.val ≤ M := Submodule.span_le.mpr inter_subset_right
  let B := D ∪ ((E : Set V) \ M)
  refine ⟨T, B, ht.trans hm, subset_union_left, hf.union E.finite_toSet.sdiff,
    disjoint_left.mpr ?_, fun L hl hw hb ↦ ?_⟩
  · rintro x hx (hx' | hx')
    · exact disjoint_left.mp hd (ht hx) hx'
    · exact hx'.2 (ht hx)
  · have hc := code_cell.mpr ⟨hw, hb.mono_right (show D ⊆ B from subset_union_left)⟩
    refine ⟨⟨_, hc⟩, hs ?_, rfl⟩
    intro x hx
    have he : x ∈ L ↔ x ∈ M := by
      refine ⟨fun hxl ↦ by_contra fun hxm ↦ disjoint_left.mp hb hxl (.inr ⟨hx, hxm⟩),
        fun hxm ↦ hl (Submodule.subset_span (show x ∈ P from ⟨hx, hxm⟩))⟩
    have he' : fullCode L x = fullCode M x := by
      simp only [fullCode, Conj5PolishCutSubgroup.indicator, he]
    change fullCode L x ∈ J x
    rw [he']
    exact (hj x hx).2

end TopologyByExample.ConnectedCuts.Boolean
