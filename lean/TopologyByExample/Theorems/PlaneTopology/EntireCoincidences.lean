/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Separating countably many entire functions

If their values are pairwise distinct even once then they are
pairwise distinct outside a countable set of parameters. The result
holds without any common growth condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

/-- An entire function nonzero somewhere has at most countably many zeros. -/
theorem countable_zeros_of_entire {f : ℂ → ℂ} (hd : Differentiable ℂ f) {x : ℂ} (hx : f x ≠ 0) :
    {z | f z = 0}.Countable := by
  have ha : AnalyticOnNhd ℂ f univ := fun w _ ↦ hd.analyticAt w
  have he := (ha.eqOn_zero_or_eventually_ne_zero_of_preconnected isPreconnected_univ).resolve_left
    fun h ↦ hx (h (mem_univ x))
  rw [← iUnion_inter_closedBall_nat {z | f z = 0} 0]
  apply countable_iUnion
  intro n
  have hs : {z | f z ≠ 0} ∈ codiscreteWithin (closedBall (0 : ℂ) n) :=
    codiscreteWithin_mono (subset_univ _) he
  have hfin := (isCompact_closedBall (0 : ℂ) n).finite_sdiff_of_mem_codiscreteWithin
    (s := {z | f z ≠ 0}) hs
  refine hfin.countable.mono ?_
  intro z hz
  exact ⟨hz.2, fun hn ↦ hn hz.1⟩

/-- For a countable family of entire functions separating the indices
at one point, all pairwise coincidence loci together remain countable. -/
theorem countable_not_injective_of_entire {ι : Type*} [Countable ι] {F : ι → ℂ → ℂ}
    (hd : ∀ i, Differentiable ℂ (F i)) {x : ℂ} (hx : Injective fun i ↦ F i x) :
    {z | ¬ Injective (fun i ↦ F i z)}.Countable := by
  let P := {p : ι × ι // p.1 ≠ p.2}
  let Z (p : P) := {z | F p.val.1 z - F p.val.2 z = 0}
  have hc (p : P) : (Z p).Countable :=
    countable_zeros_of_entire ((hd p.val.1).sub (hd p.val.2))
      (x := x) (sub_ne_zero.mpr (hx.ne p.property))
  refine (countable_iUnion hc).mono fun z hz ↦ ?_
  by_contra hn
  refine hz fun i j he ↦ ?_
  by_contra hij
  exact hn (mem_iUnion.mpr ⟨⟨(i, j), hij⟩, sub_eq_zero.mpr he⟩)

end TopologyByExample
