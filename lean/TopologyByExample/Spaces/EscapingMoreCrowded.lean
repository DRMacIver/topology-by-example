/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceWitnesses
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Order.DenselyOrdered

/-!
# Crowded old copies in escaping extensions

The rational line and Baire space have no isolated points. They prevent
scatteredness of their escaping extensions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology Filter

theorem crowded_rat : PerfectSpace ℚ := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  exact (nhdsGT_neBot x).mono (nhdsWithin_mono _ (fun _ h ↦ (ne_of_gt h)))

theorem crowded_baire : PerfectSpace (ℕ → ℕ) := by
  constructor
  refine preperfect_iff_nhds.mpr ?_
  intro x _ U hu
  let u (n : ℕ) := Function.update x n (x n + 1)
  have ht : Tendsto u atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually hu)
  refine ⟨u n, ⟨hn n le_rfl, mem_univ _⟩, ?_⟩
  intro he
  exact Nat.succ_ne_self _ ((Function.update_self _ _ _).symm.trans (congrFun he n))

theorem Data.not_scattered {X : Type} [TopologicalSpace X] [Nonempty X] (M : Data X)
    (h : PerfectSpace X) : ¬ScatteredSpace M.Space := by
  intro hs
  exact Set.univ_nonempty.ne_empty
    ((M.scattered_iff.mp hs).eq_empty_of_preperfect _ h.univ_preperfect)

end TopologyByExample.EscapingTraces
