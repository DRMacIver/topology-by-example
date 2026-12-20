/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.FortSpaces

/-!
# Hereditary σ-metacompactness over a Fort space

The catalogue notes for TBE-OP-1883 and TBE-OP-2311 suggest testing nonmetrizable
Eberlein compacta. For the one-point compactification of an uncountable discrete space,
we apply Lucas Wiman's approximation criterion. A continuous function has only finitely
many values away from any given neighbourhood of its value at infinity. A list of
rationals records approximations at the exceptional coordinates, and one more rational
approximates the value at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace OnePoint Filter Set

namespace TopologyByExample.OpenProblems.Resolved.FortFunctionSigmaMetacompact

open TkachukCpOpenProblems CompactHausdorff

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

private theorem finite_large (f : OnePoint D → ℝ) (hf : Continuous f) (δ : ℝ) (hδ : 0 < δ) :
    {i : D | δ < |f i - f ∞|}.Finite := by
  have h := (OnePoint.continuous_iff_from_discrete f).mp hf (Metric.ball_mem_nhds (f ∞) hδ)
  apply (Filter.mem_cofinite.mp h).subset
  intro i hi hmem
  exact not_lt.mpr (le_of_lt hi) (by simpa [Metric.mem_ball, Real.dist_eq] using hmem)

/-- The function space on a Fort space is hereditarily σ-metacompact. -/
public theorem hereditary (S : Set (CpSpace (OnePoint D))) : IsSigmaMetacompact ↥S := by
  classical
  let σ (F : Finset D) (q : ℚ × List ℚ) : OnePoint D → ℝ :=
    OnePoint.rec (q.1 : ℝ) fun i ↦
      if i ∈ F then ((q.2[F.toList.idxOf i]?).getD 0 : ℚ) else (q.1 : ℝ)
  refine CpOrdinal.isSigmaMetacompact_of_approx (fun i : D ↦ (i : OnePoint D))
    (fun _ ↦ ∞) σ finite_large ?_ S
  intro f hf δ hδ
  let F := (finite_large f hf (δ / 2) (half_pos hδ)).toFinset
  have appr (x : OnePoint D) : ∃ q : ℚ, |f x - q| < δ / 2 := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show f x - δ / 2 < f x + δ / 2 by linarith)
    exact ⟨q, abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩⟩
  choose r hr using appr
  have hF (i : D) : i ∈ F ↔ δ / 2 < |f i - f ∞| := Set.Finite.mem_toFinset _
  refine ⟨F, (r ∞, F.toList.map (fun i : D ↦ r i)), ?_, ?_⟩
  · intro i hi he
    have h := (hF i).mp hi
    rw [he, sub_self, abs_zero] at h
    exact h.not_ge (half_pos hδ).le
  · intro x
    cases x using OnePoint.rec with
    | infty => exact (hr ∞).trans (half_lt_self hδ)
    | coe i =>
      change |f i - (if i ∈ F then
        ((((F.toList.map (fun j : D ↦ r j))[F.toList.idxOf i]?).getD 0 : ℚ) : ℝ)
        else (r ∞ : ℝ))| < δ
      by_cases hi : i ∈ F
      · have hm : i ∈ F.toList := Finset.mem_toList.mpr hi
        simp only [ite_eq_left hi, List.getElem?_map, List.getElem?_idxOf hm]
        exact (hr i).trans (half_lt_self hδ)
      · have hsmall := le_of_not_gt (mt (hF i).mpr hi)
        have hle := abs_sub_le (f i) (f ∞) (r ∞)
        have hlt := hr ∞
        rw [ite_eq_right hi]
        linarith

/-- TBE-OP-2311. The one-point compactification is Eberlein but fails first countability. -/
public theorem eberlein :
    ¬ EberleinCompactCpHereditarilySigmaMetacompactImpliesMetrizable := by
  intro h
  let D := Set ℕ
  have : Uncountable D := Cardinal.aleph0_lt_mk_iff.mp
    (Cardinal.mk_set_nat.symm ▸ Cardinal.aleph0_lt_continuum)
  let : TopologicalSpace D := ⊥
  let : DiscreteTopology D := ⟨rfl⟩
  have : MetrizableSpace (OnePoint D) := h _ inferInstance fort_eberleinCompact hereditary
  exact FortSpaces.not_firstCountableTopology (X := D) inferInstance

/-- TBE-OP-1883. Every Eberlein compactum is Corson. -/
public theorem corson :
    ¬ CorsonCompactCpHereditarilySigmaMetacompactImpliesMetrizable := by
  intro h
  apply eberlein
  intro X _ ht he
  exact h X ht eberleinCompact_corsonCompact

end TopologyByExample.OpenProblems.Resolved.FortFunctionSigmaMetacompact
