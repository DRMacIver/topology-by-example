/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0306.Cosmic
public import TopologyByExample.Spaces.BaireSpace

/-!
# Analytic hosts for pointwise function spaces

Tkachuk, Vol. 2, Open Problems 4.1.1–4.1.3. A topological embedding of
`Cₚ(X)` in an analytic Tychonoff space yields countable point-separating
coordinates, hereditary Lindelöfness and a monotone family of pointwise bounds.
The implication from such bounds to σ-compactness uses the results of Ferrando,
Kąkol and Śliwa, *Bounded resolutions for spaces Cₚ(X) and a characterization
in terms of X*, Theorems 13 and 15, and Okunev, *On analyticity in cosmic
spaces*, Theorem 1.5. We prove the needed implications in the supporting modules.
Both proposed embeddings over Baire space consequently fail.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

open TkachukCpOpenProblems

/-- An analytic host for the pointwise function space forces σ-compactness. -/
public theorem sigmaCompact_of_analytic_host : CpEmbedsInAnalyticImpliesSigmaCompact := by
  rintro X _ hX ⟨Y, tY, e, ⟨hy, q, hq, hs⟩, he⟩
  obtain ⟨S, r, hr, hrs⟩ := parameter hq hs he
  obtain ⟨v, hv, hsep⟩ := cutoffs hr hrs
  let t := fun (x : X) (j : ℕ) ↦ v j x
  have ht : Continuous t := continuous_pi hv
  have hi : Injective t := by
    intro x y heq
    by_contra h
    obtain ⟨j, hj, hz⟩ := hsep x {y}
    have he' : v j x = v j y := congrFun heq j
    rw [he', hz y (Finset.mem_singleton_self _) (Ne.symm h)] at hj
    norm_num at hj
  exact sigma_of_resolution (all_lindelof hr hrs) ht hi (resolution hq hs he hv hsep)

/-- Baire space is not σ-compact. -/
public theorem no_cp_irrationals_host : ¬ CpIrrationalsEmbedsInAnalytic :=
  fun h ↦ TopologyByExample.BaireSpace.not_sigmaCompactSpace
    (sigmaCompact_of_analytic_host (ℕ → ℕ) inferInstance h)

/-- Evaluation along the constant sequences maps the first function space onto
the countable power of the real line, ruling out its σ-compactness. -/
public theorem no_iterated_cp_irrationals_host : ¬ CpCpIrrationalsEmbedsInAnalytic := by
  intro h
  have ht : T35Space (CpSpace (ℕ → ℕ)) := by unfold CpSpace; infer_instance
  have hc : SigmaCompactSpace (CpSpace (ℕ → ℕ)) := sigmaCompact_of_analytic_host _ ht h
  let f := fun (g : CpSpace (ℕ → ℕ)) (n : ℕ) ↦ g.val (fun _ ↦ n)
  have hf : Continuous f := continuous_pi fun _ ↦ continuous_eval _
  have hs : Surjective f := fun a ↦
    ⟨⟨fun p ↦ a (p 0), (continuous_of_discreteTopology (f := a)).comp (continuous_apply 0)⟩, rfl⟩
  have hR := isSigmaCompact_range hf
  rw [hs.range_eq, isSigmaCompact_univ_iff, sigmaCompactSpace_pi_nat_iff] at hR
  have hu : IsCompact (univ : Set ℝ) := isCompact_univ
  obtain ⟨M, hM⟩ := hu.bddAbove
  exact (lt_add_one M).not_ge (hM (mem_univ _))

end TopologyByExample.OpenProblems.AnalyticHost
