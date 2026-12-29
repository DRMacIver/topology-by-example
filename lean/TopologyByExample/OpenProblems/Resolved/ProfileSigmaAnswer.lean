/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.ProfileSigmaPerfect
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A pseudocompact group without a strictly finer pseudocompact group topology

The same group as in the answer to TBE-OP-0327 works. For a finite
perfect factor, consider a separating function on any pseudocompact
refinement. Project its graph to countably many coordinates chosen by
the commutator estimate. The image is a compact set separating the
identity from the complement of a given neighborhood.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SigmaRefinement


open TopologicalSpace SigmaProduct

/-- Any continuous bijective homomorphism from a pseudocompact group
to a Σ-product of copies of a finite perfect group has continuous inverse. -/
public theorem continuous_inverse {X I F : Type}
    [Group X] [TopologicalSpace X] [IsTopologicalGroup X] [PseudocompactSpace X]
    [Group F] [TopologicalSpace F] [Finite F] [DiscreteTopology F] (hp : commutator F = ⊤)
    (e : X ≃* sigmaProduct I F) (he : Continuous e) : Continuous e.symm := by
  apply continuous_of_tendsto_nhds_one
  intro U hu
  have : CompletelyRegularSpace X :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace X, rfl⟩
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp hu
  obtain ⟨g, hg, hzero, hone⟩ := CompletelyRegularSpace.completely_regular 1 Wᶜ
    ho.isClosed_compl (fun h => h hw)
  have hN : g ⁻¹' {1}ᶜ ∈ 𝓝 (1 : X) := isClosed_singleton.isOpen_compl.preimage hg |>.mem_nhds
    (show g 1 ≠ 1 by simp [hzero])
  obtain ⟨S, hs, hS⟩ := tail_small e.symm.toMonoidHom hp hN
  have : Countable S := hs
  let p (x : sigmaProduct I F) (i : S) := x.val i.val
  have pc : Continuous p := continuous_pi fun i =>
    (continuous_apply i.val).comp continuous_subtypeVal
  let q (x : X) := (p (e x), g x)
  have qc : Continuous q := (pc.comp he).prodMk hg
  have : PseudocompactSpace (range q) :=
    PseudocompactSpace.of_surjective qc.rangeFactorization rangeFactorization_surjective
  have : CountablyCompactSpace (range q) :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hc : IsCompact (range q) := isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace
  have hnot : (p 1, 1) ∉ range q := by
    rintro ⟨x, hx⟩
    have h := hS (e x) fun i hi => congrFun (congrArg Prod.fst hx) ⟨i, hi⟩
    change g (e.symm (e x)) ≠ 1 at h
    rw [e.symm_apply_apply] at h
    exact h (congrArg Prod.snd hx)
  have hn := (hc.isClosed.isOpen_compl.preimage
    (pc.prodMk (continuous_const (y := (1 : unitInterval))))).mem_nhds (x := 1) hnot
  apply Filter.mem_of_superset hn
  intro y hy
  apply hW
  by_contra hw'
  apply hy
  exact ⟨e.symm y, Prod.ext (congrArg p (e.apply_symm_apply y)) (hone hw')⟩

/-- Comfort's Question 4.1(b) has a negative answer (TBE-OP-1539). -/
public theorem op1539 : ¬ Opit2Ch38To55.ComfortNonAbelianPseudocompactStrictRefinement := by
  intro h
  let F := alternatingGroup (Fin 5)
  let : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  obtain ⟨τ, hτ, hg, _, hp⟩ := h (sigmaProduct ℝ F) inferInstance inferInstance inferInstance
    (Solutions.TbeOp0327.uncountable_weight ℝ F)
  have hF : commutator F = ⊤ := commutator_alternatingGroup_eq_top (by simp)
  have hcont := continuous_id_iff_le.mpr hτ.le
  have hrev := @continuous_inverse (sigmaProduct ℝ F) ℝ F _ τ hg hp _ _ _ _ hF
    (MulEquiv.refl _) hcont
  exact hτ.not_ge (continuous_id_iff_le.mp hrev)

assert_standard_axioms op1539

end TopologyByExample.OpenProblems.Resolved.SigmaRefinement
