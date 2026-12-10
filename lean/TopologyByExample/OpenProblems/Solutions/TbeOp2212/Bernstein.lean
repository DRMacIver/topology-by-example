/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.CardinalityBounds
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Analysis.Real.Cardinality

/-!
# Splitting compact connected subsets of a separable metric space

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {M : Type} [MetricSpace M] [SecondCountableTopology M]

private theorem cardinal_preconnected {C : Set M} (hC : IsPreconnected C)
    (h : C.Nontrivial) : #C = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  let : PreconnectedSpace C := Subtype.preconnectedSpace hC
  let f : C → ℝ := fun z ↦ dist z.val x
  have hf : Continuous f := continuous_subtypeVal.dist continuous_const
  have h₀ : 0 ∈ range f := ⟨⟨x, hx⟩, dist_self x⟩
  have h₁ : dist y x ∈ range f := ⟨⟨y, hy⟩, rfl⟩
  have hi := (isPreconnected_range hf).Icc_subset h₀ h₁
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real (dist_pos.mpr hxy.symm)).symm ▸ mk_le_mk_of_subset hi
  exact hc.trans mk_range_le

/-- Some subset of a second-countable metric space splits every nondegenerate subcontinuum. -/
theorem exists_splitting_set (M : Type) [MetricSpace M] [SecondCountableTopology M] :
    ∃ S : Set M, ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty := by
  classical
  let F := {K : NonemptyCompacts M // IsPreconnected (K : Set M) ∧ (K : Set M).Nontrivial}
  cases isEmpty_or_nonempty F with
  | inl hempty =>
    refine ⟨∅, fun C hK hC hn ↦ ?_⟩
    exact (hempty.false ⟨⟨⟨C, hK⟩, hn.nonempty⟩, hC, hn⟩).elim
  | inr hnon =>
    let := hnon
    have hcard : #F ≤ #BernsteinRecursion.Index := by
      rw [BernsteinRecursion.cardinal_index]
      exact cardinal_mk_le_continuum_of_secondCountable_t0
    obtain ⟨e⟩ := hcard
    let enum := Function.invFun e
    have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
    let C (a : BernsteinRecursion.Index) : Set M := (enum a).val
    have hc (a) : #(C a) = continuum :=
      cardinal_preconnected (enum a).property.1 (enum a).property.2
    let p := BernsteinRecursion.pairs C hc
    refine ⟨range (fun a ↦ (p a).1), fun K hK hC hn ↦ ?_⟩
    let k : F := ⟨⟨⟨K, hK⟩, hn.nonempty⟩, hC, hn⟩
    obtain ⟨a, ha⟩ := hon k
    have he : C a = K := congrArg (fun t : F ↦ (t.val : Set M)) ha
    have hs := BernsteinRecursion.pairs_spec C hc a
    refine ⟨⟨(p a).1, he ▸ hs.1, ⟨a, rfl⟩⟩, (p a).2, he ▸ hs.2.1, ?_⟩
    exact fun h ↦ disjoint_left.1 (BernsteinRecursion.disjoint_ranges C hc) h ⟨a, rfl⟩

omit [SecondCountableTopology M] in
/-- A monochromatic compactum for a splitting set is totally disconnected. -/
theorem totallyDisconnected_of_splitting {S K : Set M} (hK : IsCompact K)
    (hs : ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty) (hm : K ⊆ S ∨ K ⊆ Sᶜ) :
    TotallyDisconnectedSpace K := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  intro x
  by_contra h
  have hn := not_subsingleton_iff.mp h
  let A := Subtype.val '' connectedComponent x
  have hc : IsCompact A := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hp : IsPreconnected A :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have ha : A.Nontrivial := hn.image Subtype.val_injective
  obtain ⟨⟨a, ⟨a', _, rfl⟩, ha⟩, ⟨b, ⟨b', _, rfl⟩, hb⟩⟩ := hs A hc hp ha
  exact hm.elim (fun H ↦ hb (H b'.property)) (fun H ↦ H a'.property ha)

end TopologyByExample.OpenProblems.Solutions.TbeOp2212
