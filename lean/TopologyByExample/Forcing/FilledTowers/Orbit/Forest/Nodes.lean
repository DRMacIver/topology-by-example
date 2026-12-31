/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Trim
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# The order on the joined forest

Below a node `(b,j)`, one reads predecessors in the relation indexed
by `b`. At each earlier height `i` the only possible predecessor is
`(trim i b,i)`. Trimming preserves the order up to that
height. Each node has countably many predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open FSFrame TreePoset CaptureFormula

private theorem uniform_needed : Uniform.{u} fun _ _ ρ ↦
    Needed (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Needed Only Same Edge
  uform_auto

theorem term_trim : Term.{u} fun _ _ ρ ↦ trim (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine Term.of_mem (fun _ _ _ h ↦ sep_mem_of_definable ?_ (h 4)) ?_
  · unfold Definable1 pairFst
    zfparams [h 0, h 1, h 2, h 3] using [uniform_needed]
  simp only [mem_trim, pairFst]
  uform_auto [uniform_needed]

theorem uniform_below : Uniform.{u} fun _ _ ρ ↦
    Below (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Below Edge
  uform_auto [term_trim]

variable {O C R a b i j x y : ZFSet.{u}} {V : Set ZFSet.{u}}

/-- The strict order on the joined forest. It is harmless to keep all
labels at each height. Only trimmed labels can have successors. -/
def arcs (O C R : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ Below O C R (pairFst x) (pairSnd x) (pairFst y) (pairSnd y))
    (ZFSet.prod C O) (ZFSet.prod C O)

theorem mem_arcs : ZFSet.pair (ZFSet.pair a i) (ZFSet.pair b j) ∈ arcs O C R ↔
    a ∈ C ∧ i ∈ O ∧ b ∈ C ∧ j ∈ O ∧ Below O C R a i b j := by
  simp only [arcs, pair_mem_pairSep, ZFSet.pair_mem_prod, pairFst_pair, pairSnd_pair, and_assoc]

theorem labels (h : ZFSet.pair x y ∈ arcs O C R) :
    (∃ a i, x = ZFSet.pair a i) ∧ (∃ b j, y = ZFSet.pair b j) := by
  obtain ⟨hx, hy, -⟩ := pair_mem_pairSep.mp h
  obtain ⟨a, -, i, -, e⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨b, -, j, -, e'⟩ := ZFSet.mem_prod.mp hy
  exact ⟨⟨a, i, e⟩, b, j, e'⟩

theorem irrefl (x : ZFSet.{u}) : ZFSet.pair x x ∉ arcs O C R := by
  intro h
  obtain ⟨_, _, rfl⟩ := (labels h).1
  exact ZFSet.mem_irrefl _ (mem_arcs.mp h).2.2.2.2.1

variable [TransitiveModel V]

theorem arcs_mem (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) : arcs O C R ∈ V := by
  refine pairSep_mem ?_ (prod_mem hc ho) (prod_mem hc ho)
  unfold Definable2 pairFst pairSnd
  zfparams [ho, hc, hr] using [uniform_below]

theorem preds_countable (hc : C ∈ V) (hr : R ∈ V) (hy : y ∈ ZFSet.prod C (aleph1In V)) :
    IsCountableIn V (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ arcs (aleph1In V) C R)
      (ZFSet.prod C (aleph1In V))) := by
  have ho := aleph1In_mem (M := V)
  have hd := arcs_mem ho hc hr
  have hym := trans (prod_mem hc ho) hy
  obtain ⟨b, hb, j, hj, rfl⟩ := ZFSet.mem_prod.mp hy
  have hbm := trans hc hb
  refine SouslinPair.countable_of_relation (sep_mem_of_definable (by zfdef) (prod_mem hc ho))
    (trans ho hj) (isCountableIn_of_mem_aleph1In hj)
    (R := fun x i ↦ x = ZFSet.pair (trim (aleph1In V) C R i b) i)
    ?_ ?_ fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm
  · unfold Definable2
    zfparams [ho, hc, hr, hbm] using [term_trim]
  intro x hx
  obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨_, -, i, -, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨-, -, -, -, hij, -, rfl⟩ := mem_arcs.mp h
  exact ⟨i, hij, rfl⟩

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
