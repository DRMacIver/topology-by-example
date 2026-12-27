/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpMarkedApproximants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Failure of ω-monolithicity in the ambient function space

Characteristic functions of a countable basis of the usual line, viewed on
the discrete summand, have every singleton spike in their pointwise closure.
These spikes form an uncountable discrete subspace. This rules out both
monolithicity assertions in the ambient function space.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpMarkedApproximants

open TkachukCpOpenProblems

private def e : A ≃ ℝ := WithTopology.equiv ℝ ⊥

private def cut (T : Set ℝ) : CpSpace X := by
  classical
  exact ⟨Sum.elim (fun a ↦ if e a ∈ T then 1 else 0) (fun _ ↦ 0),
    continuous_of_discreteTopology.sumElim continuous_const⟩

private def H : Set (CpSpace X) := cut '' countableBasis ℝ

private theorem countable_H : H.Countable := (countable_countableBasis ℝ).image _

private theorem spike (t : ℝ) : cut {t} ∈ closure H := by
  classical
  refine mem_closure_iff.mpr fun U hu ht ↦ ?_
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, ho, hs⟩ := isOpen_pi_iff.mp hv (cut {t}).val ((Set.ext_iff.mp he _).mpr ht)
  let T := (Sum.inl : A → X) ⁻¹' (F : Set X)
  have hT : T.Finite := F.finite_toSet.preimage Sum.inl_injective.injOn
  let K := (e '' T) \ {t}
  have hk : K.Finite := (hT.image e).sdiff
  obtain ⟨W, hw, htW, hW⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (show t ∈ Kᶜ from fun h ↦ h.2 rfl) hk.isClosed.isOpen_compl
  refine ⟨cut W, (Set.ext_iff.mp he _).mp (hs fun x hx ↦ ?_), mem_image_of_mem _ hw⟩
  have h : (cut W).val x = (cut {t}).val x := by
    cases x with
    | inr d => rfl
    | inl a =>
      by_cases ha : e a = t
      · simp [cut, ha, htW]
      · have hn : e a ∉ W := fun h ↦ hW h ⟨mem_image_of_mem e (show a ∈ T from hx), ha⟩
        simp [cut, hn, ha]
  rw [h]
  exact (ho x hx).2

private theorem no_network {N : Set (Set (CpSpace X))} (hN : N.Countable)
    (h : TkachukCpVol4.IsExternalNetwork (closure H) N) : False := by
  let U := fun t : ℝ ↦ {f : CpSpace X | f.val (.inl (e.symm t)) ≠ 0}
  have ho (t : ℝ) : IsOpen (U t) := isOpen_ne_fun
    ((continuous_apply (Sum.inl (e.symm t) : X)).comp
      (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ))) continuous_const
  have hs (t : ℝ) : cut {t} ∈ U t := by
    change (cut {t}).val (.inl (e.symm t)) ≠ 0
    simp [cut]
  choose B hb hm hu using fun t ↦ h _ (spike t) _ (ho t) (hs t)
  have hinj : Function.Injective B := by
    intro t u he
    have ht := hu u (he ▸ hm t : cut {t} ∈ B u)
    by_contra hn
    change (cut {t}).val (.inl (e.symm u)) ≠ 0 at ht
    simp [cut, Ne.symm hn] at ht
  exact not_countable_univ ((show MapsTo B univ N from fun t _ ↦ hb t).countable_of_injOn
    hinj.injOn hN)

private theorem failure : ¬ IsOmegaMonolithic (CpSpace X) := by
  intro h
  obtain ⟨N, hN, hn⟩ := h H countable_H
  let i := (Subtype.val : closure H → CpSpace X)
  apply no_network (hN.image (fun B ↦ i '' B))
  intro x hx U hu hxU
  obtain ⟨B, hb, hm, hs⟩ := hn (i ⁻¹' U) (hu.preimage continuous_subtypeVal) ⟨x, hx⟩ hxU
  exact ⟨i '' B, mem_image_of_mem _ hb, mem_image_of_mem i hm, image_subset_iff.mpr hs⟩

/-- TBE-OP-3206, Tkachuk, Volume 2, Problem 4.3.7. -/
theorem refute : ¬ CpUniformlyDenseOmegaMonolithicImpliesOmegaMonolithic :=
  fun h ↦ failure (h X Y inferInstance uniform monolithic)

/-- TBE-OP-4401, Tkachuk, Volume 4, Problem 4.7.5. -/
theorem refute_monotone : ¬ TkachukCpVol4.UniformlyDenseMonotonicallyOmegaMonolithicCp := by
  intro h
  obtain ⟨_, hn, -⟩ := h X Y inferInstance uniform monotone
  exact no_network (hn H countable_H).1 (hn H countable_H).2

end TopologyByExample.OpenProblems.Resolved.CpMarkedApproximants
