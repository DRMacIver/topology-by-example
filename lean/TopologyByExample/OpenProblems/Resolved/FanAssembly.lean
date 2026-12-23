/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAverage
public import TopologyByExample.OpenProblems.Resolved.FanContract
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Assembling the finite rows of a pointwise homeomorphism

At each cell we encode one entry and one null sequence as a null sequence. The weight
at a cell depends on the earlier entries of the row. To recover these weights start
with a zero array and repeatedly decode all cells using the previous array to supply
the weights. After k iterations the first k columns are correct. This also proves
continuity of each decoded coordinate, since it is given by a finite iteration.

The estimates on the individual blocks and the row criterion justify restricting
the maps to the two subspaces with the required convergence conditions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanAssembly

open FanAverage Carry


/-- Pad the finite rows by zeros. -/
@[expose] def row (a : Cell → ℝ) (n m : ℕ) : ℝ :=
  if h : m ≤ n then a ⟨n, m, Nat.lt_succ_of_le h⟩ else 0

/-- Arrays whose mean bounded magnitude tends to zero. -/
abbrev Entries := {a : Cell → ℝ // Tendsto (avg (row a)) atTop (𝓝 0)}

private theorem row_eq (a : Cell → ℝ) (n : ℕ) (m : Fin (n + 1)) :
    row a n m.val = a ⟨n, m⟩ :=
  dite_eq_left (Nat.le_of_lt_succ m.isLt)

private theorem weight_congr (a b : Cell → ℝ) (n : ℕ) (m : Fin (n + 1))
    (h : ∀ k : Fin (n + 1), k.val < m.val → a ⟨n, k⟩ = b ⟨n, k⟩) :
    weight (row a) n m.val = weight (row b) n m.val := by
  have hs : (∑ k ∈ Finset.range m.val, q (row a n k)) =
      ∑ k ∈ Finset.range m.val, q (row b n k) := by
    apply Finset.sum_congr rfl
    intro k hk
    have hkm := Finset.mem_range.mp hk
    have hkn := Nat.le_of_lt_succ (hkm.trans m.isLt)
    rw [row, row, dite_eq_left hkn, dite_eq_left hkn]
    exact congrArg q (h ⟨k, Nat.lt_succ_of_le hkn⟩ hkm)
  unfold weight
  rw [hs]

private theorem cell_weight_cont (n : ℕ) (m : Fin (n + 1)) :
    Continuous (fun a : Cell → ℝ ↦ weight (row a) n m.val) := by
  apply continuous_weight row n m.val
  intro k hk
  have hkn := Nat.le_of_lt_succ (hk.trans m.isLt)
  simp only [row, dite_eq_left hkn]
  exact continuous_apply _

private def δ (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem δ_pos (n : ℕ) : 0 < δ n := by
  unfold δ
  positivity

private theorem δ_lim : Tendsto δ atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private def param (a : Cell → ℝ) (j : Cell) : Weight :=
  ⟨weight (row a) j.1 j.2.val, weight_pos _ _ _, weight_le_one _ (Nat.le_of_lt_succ j.2.isLt)⟩

private theorem param_cont (j : Cell) : Continuous (fun a ↦ param a j) :=
  (cell_weight_cont j.1 j.2).subtype_mk _

private theorem param_congr (a b : Cell → ℝ) (j : Cell)
    (h : ∀ k : Fin (j.1 + 1), k.val < j.2.val → a ⟨j.1, k⟩ = b ⟨j.1, k⟩) :
    param a j = param b j :=
  Subtype.ext (weight_congr a b j.1 j.2 h)

private theorem aux_cont (j : Cell) : Continuous (fun y : Aux ↦ y.val j) :=
  (continuous_apply j).comp continuous_subtypeVal

variable (c : Codec)

/-! ## Encoding -/

private def encode (z : Entries × Aux) : Aux := by
  refine ⟨fun j ↦ c.enc (δ j.1) (param z.1.val j) (z.1.val j) (z.2.val j), ?_⟩
  intro ε hε
  have he : 0 < ε / 11 := by positivity
  filter_upwards [δ_lim.eventually_lt_const he, z.2.prop _ he,
    (criterion _).mp z.1.prop _ he] with n hd hx ht
  intro m i
  have h := ht m.val (Nat.le_of_lt_succ m.isLt)
  rw [row_eq z.1.val n m] at h
  have hu := c.upper (δ_pos n) (param z.1.val ⟨n, m⟩) (z.1.val ⟨n, m⟩)
    (z.2.val ⟨n, m⟩) _ he.le (fun k ↦ (hx m k).le) i
  change (param z.1.val ⟨n, m⟩).val * q (z.1.val ⟨n, m⟩) < ε / 11 at h
  exact hu.trans_lt (by linarith)

private theorem encode_cont : Continuous (encode c) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun j ↦ ?_
  have ht : Continuous (fun z : Entries × Aux ↦ z.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  exact (c.continuous_enc (δ_pos j.1)).comp (((param_cont j).comp ht).prodMk
    (((continuous_apply j).comp ht).prodMk ((aux_cont j).comp continuous_snd)))

/-! ## Decoding -/

private def step (y : Aux) (a : Cell → ℝ) (j : Cell) : ℝ × Null :=
  c.dec (δ j.1) (param a j) (y.val j)

private theorem step_cont (j : Cell) {a : Aux → Cell → ℝ} (ha : Continuous a) :
    Continuous (fun y ↦ step c y (a y) j) :=
  (c.continuous_dec (δ_pos j.1)).comp (((param_cont j).comp ha).prodMk (aux_cont j))

private def approx (y : Aux) : ℕ → Cell → ℝ
  | 0 => fun _ ↦ 0
  | k + 1 => fun j ↦ (step c y (approx y k) j).1

private theorem approx_cont (k : ℕ) : Continuous (fun y ↦ approx c y k) := by
  induction k with
  | zero => exact continuous_const
  | succ k ih =>
    exact continuous_pi fun j ↦ (step_cont c j ih).fst

private theorem stable (y : Aux) (k : ℕ) :
    ∀ l ≥ k, ∀ j : Cell, j.2.val < k → approx c y l j = approx c y k j := by
  induction k with
  | zero =>
    intro l _ j h
    exact (Nat.not_lt_zero _ h).elim
  | succ k ih =>
    rintro (_ | l) h j hj
    · exact (Nat.not_succ_le_zero _ h).elim
    have hw := param_congr (approx c y l) (approx c y k) j fun i hi ↦
      ih l (Nat.le_of_succ_le_succ h) ⟨j.1, i⟩ (hi.trans_le (Nat.le_of_lt_succ hj))
    simp only [approx, step, hw]

private def scalar (y : Aux) (j : Cell) : ℝ :=
  approx c y (j.2.val + 1) j

private theorem scalar_cont : Continuous (scalar c) := by
  exact continuous_pi fun j ↦ (continuous_apply j).comp (approx_cont c (j.2.val + 1))

private theorem scalar_step (y : Aux) (j : Cell) :
    scalar c y j = (step c y (scalar c y) j).1 := by
  have hw := param_congr (approx c y j.2.val) (scalar c y) j fun i hi ↦
    stable c y (i.val + 1) _ hi ⟨j.1, i⟩ (Nat.lt_succ_self _)
  change (step c y (approx c y j.2.val) j).1 = _
  unfold step
  rw [hw]

private theorem scalar_avg (y : Aux) : Tendsto (avg (row (scalar c y))) atTop (𝓝 0) := by
  apply (criterion _).mpr
  intro ε hε
  filter_upwards [y.prop (ε / 3) (by positivity)] with n h
  intro m hm
  let j : Cell := ⟨n, m, Nat.lt_succ_of_le hm⟩
  rw [row, dite_eq_left hm]
  change (param (scalar c y) j).val * q (scalar c y j) < ε
  rw [scalar_step c y j]
  exact (c.detect (δ_pos j.1) _ _).trans_lt (by linarith [h j.2 0])

private def rest (y : Aux) : Aux := by
  refine ⟨fun j ↦ (step c y (scalar c y) j).2, ?_⟩
  intro ε hε
  have he : 0 < ε / 4 := by positivity
  filter_upwards [δ_lim.eventually_lt_const he, y.prop _ he] with n hd hy
  intro m i
  exact (c.lower (δ_pos n) (param (scalar c y) ⟨n, m⟩) (y.val ⟨n, m⟩)
    _ he.le (fun k ↦ (hy m k).le) i).trans_lt (by linarith)

private def decode (y : Aux) : Entries × Aux := (⟨scalar c y, scalar_avg c y⟩, rest c y)

private theorem decode_cont : Continuous (decode c) := by
  refine ((scalar_cont c).subtype_mk _).prodMk ?_
  exact (continuous_pi fun j ↦ (step_cont c j (scalar_cont c)).snd).subtype_mk _

/-! ## The two inverse laws -/

private theorem step_encode (z : Entries × Aux) (j : Cell) :
    step c (encode c z) z.1.val j = (z.1.val j, z.2.val j) :=
  c.left (δ_pos j.1) _ _ _

private theorem approx_encode (z : Entries × Aux) (k : ℕ) :
    ∀ j : Cell, j.2.val < k → approx c (encode c z) k j = z.1.val j := by
  induction k with
  | zero => exact fun _ h ↦ (Nat.not_lt_zero _ h).elim
  | succ k ih =>
    intro j hj
    have hw := param_congr (approx c (encode c z) k) z.1.val j fun i hi ↦
      ih ⟨j.1, i⟩ (hi.trans_le (Nat.le_of_lt_succ hj))
    change (step c (encode c z) (approx c (encode c z) k) j).1 = _
    unfold step
    rw [hw]
    exact congrArg Prod.fst (step_encode c z j)

private theorem decode_encode (z : Entries × Aux) : decode c (encode c z) = z := by
  have he : scalar c (encode c z) = z.1.val := by
    exact funext fun j ↦ approx_encode c z _ j (Nat.lt_succ_self _)
  refine Prod.ext (Subtype.ext he) (Subtype.ext (funext fun j ↦ ?_))
  change (step c (encode c z) (scalar c (encode c z)) j).2 = _
  rw [he, step_encode]

private theorem encode_decode (y : Aux) : encode c (decode c y) = y := by
  refine Subtype.ext (funext fun j ↦ ?_)
  change c.enc (δ j.1) (param (scalar c y) j) (scalar c y j)
    (step c y (scalar c y) j).2 = y.val j
  rw [scalar_step c y j]
  exact c.right (δ_pos j.1) _ _

/-- A triangular parametrized family absorbs all arrays with vanishing row averages. -/
def homeo : (Entries × Aux) ≃ₜ Aux where
  toFun := encode c
  invFun := decode c
  left_inv := decode_encode c
  right_inv := encode_decode c
  continuous_toFun := encode_cont c
  continuous_invFun := decode_cont c

end TopologyByExample.OpenProblems.Solutions.FanAssembly
