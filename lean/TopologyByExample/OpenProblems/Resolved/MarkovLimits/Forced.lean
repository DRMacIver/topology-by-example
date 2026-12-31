/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkovLimits.Sign
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic

/-!
# Conjugation forces a unique limit

Conjugating a transposition supported at the coordinate S detects precisely
the terms indexed by S. No central element in the closure of the sequence
can be approached using only those terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MarkovLimits

open Classical in
/-- One test for each small set. -/
def test (s : Index) (k : K) : G := (fun t ↦ if t = s then k else 1, 1)

private theorem different (s : Index) : test s b ≠ test s (a * b * a⁻¹) := by
  intro he
  have eq := congrArg (fun g : G ↦ g.1 s 0) he
  simp [test, a, b, Equiv.swap_apply_def] at eq

/-- All terms from a given small set conjugate the test in the same way. -/
theorem detect (s : Index) (n : ℕ) (hn : n ∈ s.val) :
    point n * test s b * (point n)⁻¹ = test s (a * b * a⁻¹) := by
  apply Prod.ext
  · funext t
    by_cases h : t = s
    · subst t
      simp [point, test, hn]
    · simp [test, h]
  · simp [point, test]

/-- Closure at a central target forces convergence along the original ultrafilter. -/
theorem forced (t : TopologicalSpace G) [IsTopologicalGroup G] [T2Space G]
    (u : ℤˣ) (h : centre u ∈ closure (range point)) :
    Tendsto point (p : Filter ℕ) (𝓝 (centre u)) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  by_contra hn
  let s : Index := ⟨point ⁻¹' U, hn⟩
  let C (x : G) := x * test s b * x⁻¹
  have hc : Continuous C := (continuous_id.mul continuous_const).mul continuous_inv
  have hv : C (centre u) = test s b := by
    apply Prod.ext <;> simp [C, centre, test]
  have hw : C ⁻¹' {test s (a * b * a⁻¹)}ᶜ ∈ 𝓝 (centre u) :=
    (isClosed_singleton.isOpen_compl.preimage hc).mem_nhds (by
      change C (centre u) ≠ _
      rw [hv]
      exact different s)
  obtain ⟨_, ⟨hU, hC⟩, n, rfl⟩ := mem_closure_iff_nhds.mp h _ (inter_mem hu hw)
  exact hC (detect s n hU)

/-- No Hausdorff group topology realizes both individual closures. -/
theorem incompatible (t : TopologicalSpace G) [IsTopologicalGroup G] [T2Space G]
    (h : centre 1 ∈ closure (range point)) (h' : centre (-1) ∈ closure (range point)) :
    False := by
  have e := tendsto_nhds_unique (forced t _ h) (forced t _ h')
  exact (show (1 : ℤˣ) ≠ -1 by decide) (congrArg Prod.snd e)

end TopologyByExample.OpenProblems.Resolved.MarkovLimits
