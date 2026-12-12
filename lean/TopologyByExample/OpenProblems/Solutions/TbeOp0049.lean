/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Splitting
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Vanishing

/-!
# Schauder's conjecture for Hausdorff real topological vector spaces

The proof uses the strategy of controlled chain maps and a Lefschetz trace from
R. Cauty, *Rétractes absolus de voisinage algébriques* (2005). We work directly on
the compact convex set. The symmetric midpoint operation gives a degree bound on
local mod-two homology by the external square splitting and the higher diagonal.
Finiteness in each remaining degree yields a controlled finite-rank approximation
on singular chains. A trace argument then forces a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Schauder

open Set EncyclopediaAndHandbook

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]

omit [TopologicalSpace E] in
/-- Conversion from the catalogue's segment convention to Mathlib convexity. -/
private theorem convex_of_segments {D : Set E} (hd : IsConvexSubset D) : Convex ℝ D := by
  intro x hx y hy a b ha hb hab
  have h : 1 - b = a := by linarith
  simpa only [h] using hd x hx y hy b hb (by linarith)

/-- Midpoint gives the required symmetric operation. -/
theorem hasMean_of_convex [ContinuousAdd E] [ContinuousSMul ℝ E]
    {D : Set E} (hd : Convex ℝ D) : PearlTopologyProceedings2.HasMean D := by
  refine ⟨fun p ↦ ⟨(1 / 2 : ℝ) • (p.1 : E) + (1 / 2 : ℝ) • (p.2 : E),
    hd p.1.property p.2.property (by norm_num) (by norm_num) (by norm_num)⟩, by fun_prop, ?_, ?_⟩
  · intro x
    apply Subtype.ext
    dsimp only
    rw [← add_smul, show (1 / 2 : ℝ) + 1 / 2 = 1 by norm_num, one_smul]
  · exact fun x y ↦ Subtype.ext (add_comm _ _)

/-- Apply the square vanishing bound to the midpoint on the original compact convex set. -/
theorem schauder_of_squareVanishing (h : SquareVanishing) :
    SchauderConjectureHausdorffTvs := by
  intro E _ _ _ hE _ C hc hd hn
  have : ContinuousAdd E := ⟨hE.1⟩
  have : ContinuousSMul ℝ E := ⟨hE.2⟩
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have hconv := convex_of_segments hd
  have := hconv.contractibleSpace hn
  obtain ⟨m, hm, hdiag, hsym⟩ := hasMean_of_convex hconv
  have hv := localVanishing_of_squareVanishing h m hm hdiag hsym
  have hr := localFiniteRank_of_localVanishing (localContractions_of_convex hconv) hv
  exact fixedPoint_of_chainApproximation (chainApproximation_of_localFiniteRank hr)

open HigherDiagonal in
/-- Above a bound determined by the finite cover, a symmetric map on the union
of its squares kills small cycles after composition with the diagonal. -/
theorem squareVanishing : SquareVanishing := by
  apply vanishing_of_splitting
  intro P _ Q hQ
  exact (sing P).exists_splits Good good_closed good_inter (sing_detects P) Q hQ

/-- Every continuous self-map of a nonempty compact convex subset of a Hausdorff
real topological vector space has a fixed point. -/
theorem schauder : SchauderConjectureHausdorffTvs :=
  schauder_of_squareVanishing squareVanishing

end TopologyByExample.OpenProblems.Schauder
