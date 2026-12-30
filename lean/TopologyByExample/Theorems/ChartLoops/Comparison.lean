/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Transport
public import TopologyByExample.Theorems.ChartLoops.Gluing
import Mathlib.Tactic.Group

/-!
# Comparison of transports using anchor values

At the anchors compare two systems of labels through a homomorphism
between their target groups. If their discrepancies agree there, the
discrepancy is a single function on the whole space. This suffices to
compare transport around loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι G H : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    [Group G] [Group H] (C : Cover X ι)

/-- Comparing two systems of labels at the anchors determines the change
of transport around every loop based in the initial chart. -/
theorem compare {k : WithBot ι → X → G} {g : WithBot ι → X → H}
    {v : Transport X G} {w : Transport X H}
    (hv : C.Expresses k v) (hw : C.Expresses g w) (φ : G →* H)
    (ha : ∀ i : ι, ∀ b, (φ (k i (C.anchor i b)))⁻¹ * g i (C.anchor i b) =
      (φ (k ⊥ (C.anchor i b)))⁻¹ * g ⊥ (C.anchor i b))
    {r : X} (hr : r ∈ C.U ⊥) (h₀ : φ (k ⊥ r) = g ⊥ r) (p : Path r r) :
    φ (v.run p) = w.run p := by
  let f (i : WithBot ι) (z : X) := (φ (k i z))⁻¹ * g i z
  have step (i : WithBot ι) {x y : X} (q : Path x y) (h : ∀ t, q t ∈ C.U i) :
      f i y = φ (v.run q) * f i x * (w.run q)⁻¹ := by
    rw [← hv i q h, ← hw i q h, map_mul, map_inv]
    unfold f
    group
  obtain ⟨a, he⟩ := C.glue f ha (fun i j _ _ q hi hj h ↦ by
    rw [step i q hi, step j q hj, h])
  have h₁ : a r = 1 := by rw [← he ⊥ r hr]; simp [f, h₀]
  have h : C.Expresses g (v.change φ a) := by
    intro i x y q hq
    have hm : JoinedIn (C.U i) x y := ⟨q, hq⟩
    change _ = (a y)⁻¹ * φ (v.run q) * a x
    rw [← he i y hm.target_mem, ← he i x hm.source_mem, ← hv i q hq, map_mul, map_inv]
    unfold f
    group
  have h₂ : (a r)⁻¹ * φ (v.run p) * a r = w.run p := C.unique h hw p
  simpa only [h₁, inv_one, one_mul, mul_one] using h₂

end Cover

end TopologyByExample.ChartLoops
