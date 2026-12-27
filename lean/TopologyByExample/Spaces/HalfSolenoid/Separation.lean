/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Convergence

/-!
# Equal images along late circle maps have the same limit in the quotient

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

theorem earlier_char {n k : ℕ} (hk : k ≤ n) {s t}
    (he : charAt n s = charAt n t) : charAt k s = charAt k t :=
  SequentialInverseLimit.projection_eq_of_le (X := fun _ ↦ Circle)
    (fun _ ↦ DyadicSolenoid.square) hk he

theorem same_coord {n : ℕ} {p q : Pair}
    (he : charAt (n + 1) (adjust n p) = charAt (n + 1) (adjust n q))
    (hn : charAt 0 (adjust n p) ≠ 1) :
    ArcFibres.coord (n + 1) (point p) = ArcFibres.coord (n + 1) (point q) := by
  have h := earlier_char (Nat.zero_le _) he
  rw [first_adjust, first_adjust] at h
  rw [first_adjust] at hn
  exact read_coord (angle_unique hn h) hn

theorem equal_limit {u : ℕ → ℕ} {a b : ℕ → Pair} {p q : Pair}
    (hu : Tendsto u atTop atTop) (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (he : ∀ n, charAt (u n + 1) (adjust (u n) (a n)) =
      charAt (u n + 1) (adjust (u n) (b n))) : collapse p = collapse q := by
  have hbase : base p = base q := by
    apply Subtype.ext
    funext k
    refine tendsto_nhds_unique_of_eventuallyEq
      ((charAt k).continuous.continuousAt.tendsto.comp (tendsto_adjust hu ha))
      ((charAt k).continuous.continuousAt.tendsto.comp (tendsto_adjust hu hb)) ?_
    filter_upwards [hu.eventually (eventually_ge_atTop k)] with n hn
    exact earlier_char (Nat.le_succ_of_le hn) (he n)
  by_cases h : charAt 0 (base p) = 1
  · exact identify hbase h
  refine congrArg collapse (pair_ext hbase (ArcFibres.ext_tail (Eventually.of_forall fun k ↦ ?_)))
  have hn := ((charAt 0).continuous.continuousAt.tendsto.comp (tendsto_adjust hu ha)).eventually
    (isClosed_singleton.isOpen_compl.mem_nhds (show charAt 0 (base p) ∈ {1}ᶜ from h))
  have hc := (ArcFibres.coord k).continuous.comp continuous_point
  refine tendsto_nhds_unique_of_eventuallyEq (hc.continuousAt.tendsto.comp ha)
    (hc.continuousAt.tendsto.comp hb) ?_
  filter_upwards [hu.eventually (eventually_ge_atTop k), hn] with n hkn hn
  exact SequentialInverseLimit.projection_eq_of_le (X := fun _ ↦ I)
    ArcFibres.bond (Nat.le_succ_of_le hkn) (same_coord (he n) hn)

end TopologyByExample.HalfSolenoid
