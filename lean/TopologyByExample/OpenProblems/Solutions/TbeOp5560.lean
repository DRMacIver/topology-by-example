/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.CollapsedBernstein

/-!
# TBE-OP-5560: Collapsed Bernstein set is not σ-compact

Following the argument of `Collapse.sigmaCompactSpace_of_compactSpace`, if `Collapse A` is
σ-compact for a closed σ-compact subset `A` of a pseudometric space `X`, then each closed set
`F n = {x | 1 / (n + 1) ≤ infDist x A}` avoids `A`, maps to a closed (hence σ-compact) subset of
`Collapse A`, and is therefore σ-compact via the open embedding on `Aᶜ`. Taking the countable union
with `A` would make `BernsteinPlane.carrier` σ-compact, contradicting
`BernsteinPlane.not_sigmaCompactSpace`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5560

open TopologyByExample TopologyByExample.OpenProblems

/-- If collapsing a nonempty closed σ-compact subset `A` of a pseudometric space gives a σ-compact
space, then the space itself is σ-compact. -/
private theorem sigmaCompactSpace_of_collapse_sigmaCompactSpace {X : Type*} [PseudoMetricSpace X]
    {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) (hσ : IsSigmaCompact A)
    [SigmaCompactSpace (Collapse A)] : SigmaCompactSpace X := by
  let F : ℕ → Set X := fun n ↦ { x | 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A }
  have hFA (n : ℕ) : F n ⊆ Aᶜ := fun x hx hxA ↦ by
    have hx' : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A := hx
    rw [Metric.infDist_zero_of_mem hxA] at hx'
    exact (not_le.2 (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hx'
  have hFσ (n : ℕ) : IsSigmaCompact (F n) := by
    have hFcl : IsClosed (F n) := isClosed_le continuous_const (Metric.continuous_infDist_pt A)
    have hsat : Collapse.mk A ⁻¹' (Collapse.mk A '' F n) = F n := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro y ⟨x, hx, hxy⟩
      exact Collapse.eq_of_mk_eq_mk_of_notMem hxy (hFA n hx) ▸ hx
    have himgcl : IsClosed (Collapse.mk A '' F n) :=
      Collapse.isQuotientMap_mk.isClosed_preimage.mp (hsat.symm ▸ hFcl)
    have himgσ : IsSigmaCompact (Collapse.mk A '' F n) :=
      isSigmaCompact_univ.of_isClosed_subset himgcl (subset_univ _)
    obtain ⟨K, hKcomp, hKeq⟩ := himgσ
    have hsub : Collapse.mk A '' F n ⊆ range fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨⟨x, hFA n hx⟩, rfl⟩
    let preK (k : ℕ) : Set ↥(Aᶜ) := (fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val) ⁻¹' K k
    have hpreKcomp (k : ℕ) : IsCompact (preK k) :=
      ((Collapse.isOpenEmbedding_compl hA).isInducing.isCompact_preimage_iff
        ((subset_iUnion K k).trans (hKeq ▸ hsub))).mpr (hKcomp k)
    have hFeq : F n = ⋃ k, Subtype.val '' preK k := by
      ext x
      simp only [mem_iUnion, mem_image, preK, mem_preimage]
      constructor
      · intro hx
        have hmem : Collapse.mk A x ∈ ⋃ k, K k := hKeq.symm ▸ ⟨x, hx, rfl⟩
        obtain ⟨k, hk⟩ := mem_iUnion.1 hmem
        exact ⟨k, ⟨x, hFA n hx⟩, hk, rfl⟩
      · rintro ⟨k, ⟨y, hyA⟩, hyK, rfl⟩
        have hmem : Collapse.mk A y ∈ Collapse.mk A '' F n := hKeq ▸ mem_iUnion.2 ⟨k, hyK⟩
        rw [← hsat]
        exact hmem
    rw [hFeq]
    exact isSigmaCompact_iUnion_of_isCompact (fun k ↦ Subtype.val '' preK k)
      fun k ↦ (hpreKcomp k).image continuous_subtypeVal
  have hU : ⋃ o : Option ℕ, o.elim A F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((hA.notMem_iff_infDist_pos hne).1 hx)
      exact mem_iUnion.2 ⟨some n, hn.le⟩
  rw [← isSigmaCompact_univ_iff, ← hU]
  exact isSigmaCompact_iUnion _ fun
    | none => hσ
    | some n => hFσ n

/-- TBE-OP-5560: `CollapsedBernstein.Space` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCollapsedBernsteinSetHasSigmaCompact := by
  intro h
  have : SigmaCompactSpace CollapsedBernstein.Space := h
  have hspec := CollapsedBernstein.exists_set.choose_spec
  have : Countable CollapsedBernstein.collapsedSet :=
    CollapsedBernstein.countable_collapsedSet.to_subtype
  have hσ : IsSigmaCompact CollapsedBernstein.collapsedSet := by
    simpa using isSigmaCompact_iUnion_of_isCompact
      (fun x : CollapsedBernstein.collapsedSet ↦ ({x.val} : Set BernsteinPlane.carrier))
      fun _ ↦ isCompact_singleton
  exact BernsteinPlane.not_sigmaCompactSpace
    (@sigmaCompactSpace_of_collapse_sigmaCompactSpace _ _ CollapsedBernstein.collapsedSet
      hspec.2.1 hspec.1.nonempty hσ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5560
