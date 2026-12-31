/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointExactMotion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ambient realisation of homotopic embeddings on chart lines

Move one embedding close to the other along the given homotopy.
The final correction can be made exactly by a second isotopy, using
the chart in which the target lies on finitely many lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [MetricSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Two compact embeddings on finitely many lines in their respective
charts which are homotopic in O can be matched by an ambient isotopy
fixed pointwise outside O. -/
theorem OnChartLines.match_homotopic (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {b c : P → X} (hb : OnChartLines m b) (hc' : OnChartLines m c)
    {O : Set X} (ho : IsOpen O) {J : I × P → X} (hJ : Continuous J)
    (h₀ : ∀ x, J (0, x) = b x) (h₁ : ∀ x, J (1, x) = c x)
    (hs : range J ⊆ O) :
    ∃ H : Isotopy X, (∀ t y, y ∉ O → H.map t y = y) ∧ ∀ x, H.map 1 (b x) = c x := by
  have h := hb.approximate_homotopy hm hc ho (isCompact_range hJ) hs
    (fun t x ↦ J (t, x)) hJ h₀ (fun x ↦ Or.inr fun t ↦ mem_range_self (t, x))
  have hb' : range b ⊆ O := range_subset_iff.mpr fun x ↦ hs ⟨(0, x), h₀ x⟩
  have hc'' : range c ⊆ O := range_subset_iff.mpr fun x ↦ hs ⟨(1, x), h₁ x⟩
  apply hb.match_of_limit hm hc' ho hb' hc''
  rwa [show (fun x ↦ J (1, x)) = c from funext h₁] at h

assert_standard_axioms OnChartLines.match_homotopic

end TopologyByExample.FixedPointIndex
