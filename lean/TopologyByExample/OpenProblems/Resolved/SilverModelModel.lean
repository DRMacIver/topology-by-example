/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelGeneric
public import TopologyByExample.OpenProblems.Resolved.SilverModelBridge
import TopologyByExample.Forcing.ProperIteration.Extension
import TopologyByExample.OpenProblems.Resolved.SparseUltrafilter

/-!
# A Q-point and a large continuum without P-points

The countable support Silver product of length ℵ₃ over a constructible model
gives the two consistency results of Chodounský and Guzmán, *There are no
P-points in Silver extensions*, Theorems 6 and 7. For the Q-point use
Mathias's theorem on the dominating number.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Cardinal PorterWoodsMonkSetTheory

private theorem model :
    ∃ N : CTM.{0}, SmallDominating N.carrier ∧ LargeContinuum N.carrier := by
  obtain ⟨V, hc⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨N, hl, hd, hn⟩ := extension V hc
  exact ⟨N, ⟨hd, hn⟩, hl, hn⟩

/-- The Silver extension gives a small dominating family and no P-points. -/
def forcing0943 : ConsistentWithZFC (SmallDominating (Set.univ : Set ZFSet.{0})) :=
  smallOfModel (model.imp fun _ h ↦ h.1)

/-- Mathias's theorem provides a Q-point under the first model hypothesis. -/
theorem op0943 (h : SmallDominating (Set.univ : Set ZFSet.{0})) : QPointWithoutPPointConsistent :=
  ⟨SparseUltrafilter.exists_qpoint ((dominatingNumberEqAleph1In_univ_iff.mp h.1).le.trans
    aleph_one_le_towerNumber),
    fun ⟨_, hu⟩ ↦ h.2 ⟨_, code_isPPointIn hu⟩⟩

/-- The Silver extension has continuum larger than ℵ₂ and no P-points. -/
def forcing0346 : ConsistentWithZFC (LargeContinuum (Set.univ : Set ZFSet.{0})) :=
  largeOfModel (model.imp fun _ h ↦ h.2)

/-- The second model hypothesis gives the required continuum lower bound. -/
theorem op0346 (h : LargeContinuum (Set.univ : Set ZFSet.{0})) :
    NoPPointConsistentWithContinuumAtLeastAlephThree := by
  refine ⟨?_, fun ⟨_, hu⟩ ↦ h.2 ⟨_, code_isPPointIn hu⟩⟩
  have hc := Order.succ_le_iff.mpr (continuumGtAleph2In_univ_iff.mp h.1)
  rw [succ_aleph] at hc
  norm_num at hc
  exact hc

end TopologyByExample.OpenProblems.Resolved.Silver
