/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationHomology
public import TopologyByExample.Theorems.HomologyIsoProperties
public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# Euler characteristic of the realization of a finite order

McCord's map identifies the rational homology of the order complex
with that of the finite upper-set space. Thus the Euler number computed
from singular homology counts nonempty chains with alternating signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PL

open TopologyByExample.CWComplexes TopologyByExample.FiniteT0

/-- A finite order complex has Euler characteristic the alternating count
of its nonempty chains. The empty chain has sign one in `chainSum`. -/
theorem chainSum_eq_of_hasEuler {P : Type*} [PartialOrder P] [Fintype P] {z : ℤ}
    (h : HasEuler (McCord.Realization P) z) :
    chainSum (· ≤ ·) (Finset.univ : Finset P) = 1 - z := by
  classical
  let : Fintype (WithUpperSet P) := inferInstanceAs (Fintype P)
  have hf := (McCord.Realization.homologyIso_comparison ℚ).hasEuler_iff.mp h
  obtain ⟨n, hn, hv⟩ := ((eventually_ge_atTop (Nat.card (WithUpperSet P))).and hf.value).exists
  change ratEulerSum (WithUpperSet P) (n + 1) = z at hv
  rw [ratEulerSum_eq_eulerNumber (hn.trans (Nat.le_succ _)), eulerNumber_eq_chainSum_le] at hv
  change 1 - chainSum (· ≤ ·) (Finset.univ : Finset P) = z at hv
  omega

end TopologyByExample.PL
