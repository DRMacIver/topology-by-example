/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Euler number of a rationally acyclic finite space

Only the zeroth rational Betti number contributes to the alternating sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.JoinRows

open FiniteT0 CWComplexes Module

theorem rational_euler {Y : Type} [TopologicalSpace Y] [Finite Y] [T0Space Y]
    (hq : RationallyAcyclicSpace Y) : eulerNumber Y = 1 := by
  have := hq.pathConnected
  rw [← ratEulerSum_card_eq_eulerNumber]
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le'
    (show 1 ≤ Nat.card Y from Nat.card_pos)
  rw [hn]
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ Y 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).finrank_eq, finrank_self]
  have hpos (m : ℕ) : finrank ℚ (SingularHomology ℚ Y (m + 1)) = 0 := by
    have := hq.vanish (m + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp [h0, hpos]

end TopologyByExample.FinitePoset.DoubleCylinder.JoinRows
