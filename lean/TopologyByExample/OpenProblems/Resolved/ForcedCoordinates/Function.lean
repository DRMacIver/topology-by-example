/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Selector
public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Probe
import Mathlib.Tactic

/-!
# A real function continuous in every Hausdorff group topology

At the selected index ask whether the independent permutation commutes
with a fixed transposition. The selection is locally constant, and so
is each test since a finite conjugacy class is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

open Equiv

/-- A permutation with one possibly nontrivial coordinate. -/
def put (i : OmegaOne) (s : S) : G := (1, Pi.mulSingle i s)

/-- The first transposition. -/
def a : S := swap 0 1

/-- The second transposition. -/
def b : S := swap 1 2

theorem conj_put (i : OmegaOne) (s : S) (g : G) :
    g * put i s * g⁻¹ = put i (g.2 i * s * (g.2 i)⁻¹) := by
  apply Prod.ext
  · simp [put]
  funext j
  by_cases h : j = i
  · simp [put, h]
  simp [put, Pi.mulSingle_eq_of_ne h]

/-- The real test of the selected permutation. -/
def test (g : G) : ℝ :=
  let i := pick (word g)
  if g.2 i * a * (g.2 i)⁻¹ = a then 0 else 1

theorem cont (t : TopologicalSpace G) [@IsTopologicalGroup G t _] [@T2Space G t] :
    @Continuous G ℝ t _ test := by
  let := t
  apply continuous_iff_continuousAt.mpr
  intro g
  let i := pick (word g)
  let c (x : G) := x * put i a * x⁻¹
  have hc : Continuous c := by unfold c; fun_prop
  have hf : (range c).Finite := (finite_range (put i)).subset (by
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (conj_put i a x).symm⟩)
  have he : ∀ᶠ x in 𝓝 g, c x = c g := by
    have hu := (show (range c \ {c g}).Finite from hf.sdiff).isClosed.compl_mem_nhds (x := c g)
      (fun h ↦ h.2 rfl)
    filter_upwards [hc.continuousAt hu] with x hx
    exact by_contradiction fun hn ↦ hx ⟨mem_range_self _, hn⟩
  suffices h : ∀ᶠ x in 𝓝 g, test g = test x from tendsto_const_nhds.congr' h
  filter_upwards [he, readAt_locally t g i] with x hx hi
  unfold c at hx
  rw [conj_put, conj_put] at hx
  have hab : x.2 i * a * (x.2 i)⁻¹ = g.2 i * a * (g.2 i)⁻¹ := by
    simpa [put] using congrArg (fun y : G ↦ y.2 i) hx
  simp only [test, pick_local hi]
  rw [hab]

theorem put_mul (i : OmegaOne) (s u : S) : put i (s * u) = put i s * put i u := by
  apply Prod.ext
  · simp [put]
  funext j
  by_cases h : j = i
  · simp [put, h]
  simp [put, Pi.mulSingle_eq_of_ne h]

theorem test_single (i : OmegaOne) (s : S) :
    test (translate (Finsupp.single i 1) * put i s) =
      if s * a * s⁻¹ = a then 0 else 1 := by
  let x := translate (Finsupp.single i 1)
  have he : word (x * put i s) = word x := by
    change Classical.choose ((x.1 * 1 : ↥shifts).property) = _
    simp [word]
  change test (x * put i s) = _
  simp only [test, he, x, word_translate, pick_single]
  simp [put, translate]

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
