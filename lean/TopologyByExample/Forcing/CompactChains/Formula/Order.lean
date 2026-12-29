/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Prepared
public import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# Conditions and comparison in the point order

Countable sets of promises enter a condition as its third component.
An extension restricts each old promise to pairs whose second entries
belong to all newly added points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Formula

open TransitiveModel TreePoset FarRelationRows CaptureFormula
open PointProduct.Single.Formula (term_fst term_snd)

variable {a b c d : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem term_proms (ha : Term a) (hb : Term b) (hc : Term c) :
    Term fun V _ ρ ↦ proms V (a V ρ) (b V ρ) (c V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ proms V (ρ 0) (ρ 1) (ρ 2) := by
    refine Term.of_mem (fun V _ ρ h ↦ ?_) ?_
    · have ho := aleph1In_mem (M := V)
      have hr := realsIn_mem (V := V)
      have hR := h 0
      have hk := h 1
      have hI := h 2
      refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem ho hr))
      unfold CompactPoints.IsPromise Often Inside At co In Far
      zfdef
      exact defTerm_co (.var 2)
    · have h : Uniform.{u} fun V _ ρ ↦
          ρ 0 ∈ powersetIn V (ZFSet.prod (aleph1In V) (realsIn V)) ∧
            CompactPoints.IsPromise V (ρ 1) (ρ 2) (ρ 3) (ρ 0) := by
        unfold CompactPoints.IsPromise Often Inside At co In Far realsIn
        uform_auto
      exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_sep.symm
  exact h.substitute (.cons ha (.cons hb (.last hc)))

theorem term_restr (ha : Term a) (hb : Term b) (hc : Term c) (hd : Term d) :
    Term fun V _ ρ ↦ restr (a V ρ) (b V ρ) (c V ρ) (d V ρ) := by
  have h : Term.{u} fun _ _ ρ ↦ restr (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    refine Term.of_mem (fun _ _ _ h ↦ restr_mem (h 0) (h 1) (h 2) (h 3)) ?_
    have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 2 ∧
        ∀ ξ ∈ ρ 3, ξ ∉ ρ 4 → In (ρ 1) ξ (snd (ρ 0)) := by
      unfold In
      uform_auto [term_snd]
    exact h.of_iff fun _ _ _ _ ↦ by rw [restr, ZFSet.mem_sep]
  exact h.substitute (.cons ha (.cons hb (.cons hc (.last hd))))

theorem conditions : Uniform.{u} fun V _ ρ ↦
    ρ 0 ∈ CompactPoints.conds V (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ ZFSet.prod (ZFSet.prod (supps V) (rests V (ρ 1) (ρ 2) (ρ 3)))
        {pars V (ρ 1) (ρ 2) (ρ 3)} ∧ Apart V (ρ 1) (ρ 2) (ρ 3) (sup (ρ 0)) (ht (ρ 0)) := by
    unfold supps rests ctbl pars Apart Within At Far In realsIn sup ht
    uform_auto [term_proms, term_fst, term_snd]
  exact h.of_iff fun _ _ _ _ ↦ by rw [CompactPoints.conds, ZFSet.mem_sep]

theorem comparison : Uniform.{u} fun _ _ ρ ↦
    CompactPoints.CondLe (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold CompactPoints.CondLe At sup pro ht
  uform_auto [term_restr, term_fst, term_snd]

end TopologyByExample.Forcing.CompactPoints.Cells.Formula
