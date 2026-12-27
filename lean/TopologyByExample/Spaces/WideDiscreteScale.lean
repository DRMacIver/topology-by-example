/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteDiagonal
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.SparseTwin009

/-!
# A matrix of converging sequences from an unbounded family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.WideDiscrete

namespace Scale

/-- Distinguish a position by its tag, and test it against each
function of the unbounded family. -/
abbrev Index (F : Set (ℕ → ℕ)) := (ℕ × ℕ) ⊕ F

variable {F : Set (ℕ → ℕ)} {I X : Type}

/-- Mark the pair itself, and each function whose running maximum reaches the column. -/
def test (n k : ℕ) : Index F → Prop
  | .inl p => (n, k) = p
  | .inr f => ∃ m ≤ n, k ≤ f.val m

/-- For each fixed coordinate, the exceptional values stop at a
finite position within each row. -/
theorem stops (n : ℕ) (i : Index F) : ∀ᶠ k in atTop, ¬test n k i := by
  cases i with
  | inl p =>
    filter_upwards [eventually_gt_atTop p.2] with k hk
    exact fun he ↦ hk.ne (congrArg Prod.snd he).symm
  | inr f =>
    obtain ⟨b, hb⟩ := ((finite_Iic n).image f.val).bddAbove
    filter_upwards [eventually_gt_atTop b] with k hk
    rintro ⟨m, hm, h⟩
    exact hk.not_ge (h.trans (hb (mem_image_of_mem _ hm)))

open Classical in
/-- Use one of two distinct values according to the coordinate test. -/
def entry (a b : X) (e : I → Index F) (n k : ℕ) (i : I) :=
  if test n k (e i) then a else b

variable {a b : X} {e : I → Index F}

theorem distinct (h : a ≠ b) (he : Surjective e) (n m k l : ℕ)
    (ht : entry a b e n k = entry a b e m l) : n = m ∧ k = l := by
  classical
  obtain ⟨i, hi⟩ := he (.inl (n, k))
  have hx := congrFun ht i
  by_cases q : (m, l) = (n, k)
  · exact Prod.mk.inj q.symm
  simp only [entry, hi, test, q, ite_false, ite_true] at hx
  exact (h hx).elim

variable [TopologicalSpace X]

theorem tends (a b : X) (e : I → Index F) (n : ℕ) :
    Tendsto (entry a b e n) atTop (𝓝 fun _ ↦ b) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [stops n (e i)] with k hk
  exact (ite_eq_right hk).symm

end Scale

end TopologyByExample.WideDiscrete
