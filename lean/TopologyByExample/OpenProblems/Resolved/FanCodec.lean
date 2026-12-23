/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanForward
public import TopologyByExample.OpenProblems.Resolved.FanInverse
public import TopologyByExample.OpenProblems.Resolved.FanEstimates
import Mathlib.Tactic.Linarith

/-!
# A controlled homeomorphism of null sequences

The estimates depend on the weight and a bounded measurement of the scalar.
The inverse sees that measurement already at its first coordinate.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

variable {δ : ℝ}

/-- Pack the scalar and sequence into the forward output. -/
def pack (hd : 0 < δ) (b : Weight) (t : ℝ) (x : Null) : Null :=
  ⟨encode δ b t x.val, ((encode_trace hd b t x.val).run hd).tends hd x.property⟩

/-- Recover the scalar and sequence by the backward recursion. -/
def unpack (hd : 0 < δ) (b : Weight) (y : Null) : ℝ × Null :=
  (rev δ b y 0, ⟨recover δ b y, recover_tends hd b y⟩)

theorem unpack_pack (hd : 0 < δ) (b : Weight) (t : ℝ) (x : Null) :
    unpack hd b (pack hd b t x) = (t, x) := by
  let y := pack hd b t x
  have ht : Trace δ b x.val y.val (residual δ b t x.val) := encode_trace hd b t x.val
  have hr : rev δ b y = residual δ b t x.val :=
    Sol.unique (y := y) ht.split hd
  refine Prod.ext (congrFun hr 0) (Subtype.ext ?_)
  funext i
  change recover δ b y i = x.val i
  rw [recover, hr, ht.move i, add_sub_cancel_left]

theorem pack_unpack (hd : 0 < δ) (b : Weight) (y : Null) :
    pack hd b (unpack hd b y).1 (unpack hd b y).2 = y :=
  Subtype.ext ((recover_trace hd b y).unique hd)

/-- The parameter is only used at positive scales. -/
def codec : Codec where
  enc δ b t x := if hd : 0 < δ then pack hd b t x else x
  dec δ b y := if hd : 0 < δ then unpack hd b y else (0, y)
  left := by
    intro δ hd b t x
    simp only [dite_eq_left hd, unpack_pack]
  right := by
    intro δ hd b y
    simp only [dite_eq_left hd, pack_unpack]
  continuous_enc := by
    intro δ hd
    simp only [dite_eq_left hd]
    exact (continuous_encode hd continuous_fst (continuous_fst.comp continuous_snd)
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))).subtype_mk _
  continuous_dec := by
    intro δ hd
    simp only [dite_eq_left hd]
    exact (continuous_rev hd 0).prodMk ((continuous_recover hd).subtype_mk _)
  upper := by
    intro δ hd b t x M hM hx i
    simp only [dite_eq_left hd]
    exact ((encode_trace hd b t x.val).run hd).upper hd hM hx i
  lower := by
    intro δ hd b y M hM hy i
    simp only [dite_eq_left hd]
    exact ((recover_trace hd b y).run hd).lower hd hM hy i
  detect := by
    intro δ hd b y
    simp only [dite_eq_left hd]
    exact ((recover_trace hd b y).run hd).detect

end TopologyByExample.OpenProblems.Solutions.Carry
