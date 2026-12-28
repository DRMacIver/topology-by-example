/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SmallPairs
public import TopologyByExample.Theorems.Approachability.SizeBounds
public import TopologyByExample.Theorems.Approachability.PairQuery

/-!
# Getting arbitrary small constructible sets into the record hierarchy

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

open Forcing

theorem interval_of_size (μ : Cardinal.{0}) : ∃ m : Idx (succ μ), #(Iio m) = μ := by
  have ho : μ.ord < Ordinal.type (α := Idx (succ μ)) (· < ·) := by
    rw [Ordinal.type_toType]
    exact ord_lt_ord.mpr (lt_succ _)
  obtain ⟨m, hm⟩ := Ordinal.typein_surj _ ho
  refine ⟨m, ?_⟩
  change (number m).card = μ
  rw [show number m = _ from hm, card_ord]

variable {m a g d : Idx (succ μ)} {f : Table (Idx (succ μ))}

theorem ordinal_envelope (d : Idx (succ μ)) : Envelope μ (number d).toZFSet := by
  refine ⟨(ZFSet.isOrdinal_toZFSet _).isTransitive, ?_⟩
  rw [Ordinal.card_toZFSet]
  exact lt_succ_iff.mp (mk_before d)

theorem Complete.high_code (hf : Complete f) (h : ℵ₀ ≤ μ) (d : Idx (succ μ))
    {x : ZFSet.{0}} (hx : x ∈ lStage (succ μ).ord) :
    ∃ g > d, ∃ t < mark g, Staged t ∧ (f t).value = x := by
  have : NoMaxOrder (Idx (succ μ)) := Cardinal.noMaxOrder (h.trans (le_succ _))
  obtain ⟨o, ho, hy⟩ := in_successor hx
  rw [← Ordinal.type_toType (succ μ).ord] at ho
  obtain ⟨b, hb⟩ := Ordinal.typein_surj _ ho
  obtain ⟨g, hg⟩ := exists_gt (max d b)
  have hl : o < number g := hb.symm.trans_lt
    (number_lt.mpr ((le_max_right _ _).trans_lt hg))
  obtain ⟨t, ht, hs, he⟩ := hf.covers (lStage_mono (succ_le_of_lt hl) hy)
  exact ⟨g, (le_max_left _ _).trans_lt hg, t, ht, hs, he⟩

theorem ordinal_point_inj {L : Type} [LinearOrder L] [WellFoundedLT L] :
    Function.Injective (fun i : L ↦ (number i).toZFSet) :=
  Ordinal.toZFSet_injective.comp
    (show StrictMono (number (L := L)) from fun _ _ h ↦ number_lt.mpr h).injective

theorem ordinal_member {L : Type} [LinearOrder L] [WellFoundedLT L] {i j : L} (h : i < j) :
    (number i).toZFSet ∈ (number j).toZFSet :=
  Ordinal.toZFSet_mem_toZFSet_iff.mpr (number_lt.mpr h)

end TopologyByExample.Approachability
