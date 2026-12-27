/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Binary
public import TopologyByExample.Forcing.Cichon.InternalCategory.Codes

/-!
# Testing a dense open set on encoded prefixes

The chart records the test for each selected word and all its complete
block extensions with more than n blocks. This last condition ensures
that points with finitely many blocks miss a stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

/-- A word together with a sufficiently long extension. -/
abbrev StageIndex := {p : ℕ × Word × Word // p.2.1 <+: p.2.2 ∧ p.1 < p.2.2.length}

/-- The chart of all possible witnesses to meeting a stage. -/
def stageChart : ZFSet.{u} :=
  range fun p : StageIndex => pair (pair (zfNat p.val.1)
    (zfNat (testIndex p.val.1 p.val.2.1))) (graph (encode p.val.2.2))

theorem stageChart_fixed : Fixed stageChart.{u} :=
  Fixed.range fun _ => ((Fixed.nat _).pair (Fixed.nat _)).pair (fixed _)

/-- No occurrence in u of a sufficiently long complete extension of a
word selected by c at stage n. -/
def Avoids (c n u : ZFSet.{u}) : Prop :=
  ∀ i ∈ omega, ∀ t ∈ rndBinSeqs, pair (pair n i) t ∈ stageChart → t ⊆ u → pair i ∅ ∈ c

/-- A tree of words avoiding one stage. -/
def tree (c : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.sep (Avoids c (zfNat n)) rndBinSeqs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c u : ZFSet.{u}} {a : ℕ → ℕ}

theorem avoids_definable (hc : stageChart ∈ N) : Definable3 N Avoids := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have he : Delta0Pred N (fun ρ => pair (pair (ρ 3) (ρ 1)) (ρ 0) ∈ stageChart) := by
    have h := Delta0Pred.bex_const ht (dom_mem hc) ((Delta0Pred.isPair ht hn 4 2 0).and
      (Delta0Pred.pair_mem_const ht hn hc 0 1))
    exact h.of_iff fun _ _ => ⟨fun ⟨_, _, he, hm⟩ => he ▸ hm,
      fun h => ⟨_, mem_dom.mpr ⟨_, h⟩, rfl, h⟩⟩
  have hz := (Delta0Pred.pair_mem ht hn 2 0 3).spec (TransitiveModel.empty_mem N)
  exact (Delta0Pred.ball_const ht TransitiveModel.omega_mem
    (Delta0Pred.ball_const ht rndBinSeqs_mem
      (he.imp ((Delta0Pred.subset ht hn 0 4).imp hz)))).toDefinable

theorem outside_tree (ha : ReadsReal c a) (n : ℕ) (hu : u ∈ rndBinSeqs) :
    u ∉ tree c n ↔ ∃ s v : Word, s <+: v ∧ n < v.length ∧
      graph (encode v) ⊆ u ∧ wordCode a n s := by
  rw [tree, mem_sep, and_iff_right hu]
  constructor
  · intro h
    by_contra he
    refine h fun i _ t _ hp ht => ?_
    obtain ⟨⟨⟨m, s, v⟩, hs, hv⟩, hk⟩ := mem_range.mp hp
    obtain ⟨hi, rfl⟩ := pair_inj.mp hk
    obtain ⟨hm, rfl⟩ := pair_inj.mp hi
    obtain rfl := zfNat_injective hm
    exact (ha (testIndex m s) 0).mpr (by
      by_contra hx
      exact he ⟨s, v, hs, hv, ht, hx⟩)
  · rintro ⟨s, v, hs, hv, ht, hx⟩ h
    have hp : pair (pair (zfNat n) (zfNat (testIndex n s))) (graph (encode v)) ∈
        stageChart.{u} := mem_range.mpr ⟨⟨(n, s, v), hs, hv⟩, rfl⟩
    exact hx ((ha _ 0).mp (h _ (zfNat_mem_omega _) _
      (binary_graph (binary_encode _)) hp ht))

end TopologyByExample.Forcing.Reflection.Cantor
