/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.AnalyticTests
public import TopologyByExample.Theorems.ParameterizedHL.PsiHits

/-!
# Analytic codes of maps on Mrówka spaces

No family of continuous functions whose restrictions to the isolated
points form an analytic set can separate all the added points. For
a family indexed by a finite product of Cantor spaces we obtain both
agreement for all parameters and uniform convergence on a perfect product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology TopologicalSpace MeasureTheory PsiSpace CoverGames
open OpenProblems.Solutions.TbeOp0201 CardinalCharacteristics
open scoped Cardinal

variable {𝒜 : Set (Set ℕ)} {K : Type*} {S : Set ℕ}

/-- The code of a map on the countable set of isolated points. -/
def isolatedCode (F : PsiSpace 𝒜 → K) : ℕ → K := fun n ↦ F (nat n)

section Regular

variable [TopologicalSpace K] [T3Space K] [SecondCountableTopology K]

/-- An analytic family of codes of continuous functions admits one positive
set of indices with convergence for every function in the family. All those
functions are constant on its set of subsequential limits. -/
theorem analytic_psi (hm : IsMADFamily 𝒜) (hs : S ∉ compactTraces (nat : ℕ → PsiSpace 𝒜))
    {ℱ : Set (PsiSpace 𝒜 → K)} (hc : ∀ F ∈ ℱ, Continuous F)
    (he : AnalyticSet (isolatedCode '' ℱ)) :
    ∃ R ⊆ S, R ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) ∧
      almostDisjointNumber ≤ #(psiLimits 𝒜 R) ∧
      ∀ F ∈ ℱ, ∃ v, Tendsto (isolatedCode F) (atTop ⊓ 𝓟 R) (𝓝 v) ∧
        ∀ p ∈ psiLimits 𝒜 R, F p = v := by
  have hseq (Y : Set ℕ) (_ : Y ⊆ S) (hi : Y.Infinite) :
      ∃ a : ℕ → ℕ, StrictMono a ∧ range a ⊆ Y ∧ ∀ u ∈ isolatedCode '' ℱ,
        ∃ v, Tendsto (u ∘ a) atTop (𝓝 v) := by
    obtain ⟨p, _, a, ha, hr, ht⟩ := psiLimits_nonempty hm hi
    refine ⟨a, ha, hr, ?_⟩
    rintro _ ⟨F, hf, rfl⟩
    exact ⟨F p, ((hc _ hf).tendsto p).comp ht⟩
  obtain ⟨R, hr, hp, hv⟩ :=
    (diagonal_of_ad (mad_pairwiseAD hm)).analytic_convergence (S := S)
      (fun h ↦ hs (psi_compact_iff.mpr h)) he hseq
  refine ⟨R, hr, fun h ↦ hp (psi_compact_iff.mp h), card_psiLimits hm hp, ?_⟩
  intro F hf
  obtain ⟨v, ht⟩ := hv _ (mem_image_of_mem _ hf)
  refine ⟨v, ht, ?_⟩
  rintro p ⟨_, a, ha, har, ht'⟩
  have h : Tendsto a atTop (atTop ⊓ 𝓟 R) :=
    tendsto_inf.mpr ⟨ha.tendsto_atTop, tendsto_principal.mpr
      (Eventually.of_forall fun i ↦ har (mem_range_self i))⟩
  exact tendsto_nhds_unique (((hc _ hf).tendsto p).comp ht') (ht.comp h)

/-- An analytic family of codes cannot separate all the added points. -/
theorem not_analytic_of_separates (hm : IsMADFamily 𝒜)
    {ℱ : Set (PsiSpace 𝒜 → K)} (hc : ∀ F ∈ ℱ, Continuous F)
    (hsep : ∀ M N : 𝒜, M ≠ N → ∃ F ∈ ℱ, F (point M) ≠ F (point N)) :
    ¬ AnalyticSet (isolatedCode '' ℱ) := by
  intro he
  obtain ⟨R, _, hr, _, ht⟩ := analytic_psi hm (S := univ)
    (fun h ↦ mad_not_inIdeal_univ hm (psi_compact_iff.mp h)) hc he
  have hi := mad_infinite_options hm (fun h ↦ hr (psi_compact_iff.mpr h))
  obtain ⟨M, ⟨hM, hiM⟩⟩ := hi.nonempty
  obtain ⟨N, ⟨hN, hiN⟩, hne⟩ := hi.exists_notMem_finite (finite_singleton M)
  obtain ⟨F, hf, hF⟩ := hsep ⟨M, hM⟩ ⟨N, hN⟩
    (fun h ↦ hne (congrArg (fun x : 𝒜 ↦ x.val) h.symm))
  obtain ⟨v, _, hv⟩ := ht F hf
  exact hF ((hv _ (mem_psiLimits _ hiM)).trans (hv _ (mem_psiLimits _ hiN)).symm)

/-- In particular the codes of all continuous functions to a nontrivial
second-countable regular Hausdorff space are not analytic. This includes
real functions and also characteristic functions of clopen sets. -/
theorem not_analytic_continuous_codes (hm : IsMADFamily 𝒜) [Nontrivial K] :
    ¬ AnalyticSet (isolatedCode '' {F : PsiSpace 𝒜 → K | Continuous F}) := by
  classical
  apply not_analytic_of_separates hm (fun _ h ↦ h)
  intro M N hne
  obtain ⟨u, v, huv⟩ := exists_pair_ne K
  let W := basic M ∅
  have hw : IsClopen W := isClopen_basic (mad_pairwiseAD hm) M ∅
  let F (p : PsiSpace 𝒜) := if p ∈ W then u else v
  refine ⟨F, ?_, ?_⟩
  · change Continuous F
    apply continuous_iff_continuousAt.mpr
    intro p
    by_cases hp : p ∈ W
    · refine (continuousAt_const (y := u)).congr ?_
      filter_upwards [hw.isOpen.mem_nhds hp] with x hx
      exact (ite_eq_left hx).symm
    · refine (continuousAt_const (y := v)).congr ?_
      filter_upwards [hw.isClosed.isOpen_compl.mem_nhds hp] with x hx
      exact (ite_eq_right hx).symm
  · have hno : point N ∉ W := fun h ↦ hne (inr_mem_basic_iff.mp h).symm
    simpa only [F, ite_eq_left (show point M ∈ W from mem_basic _ _), ite_eq_right hno] using huv

end Regular

/-- For every MAD space and finite product of Cantor parameter spaces,
a single positive set of isolated indices gives convergence at every
parameter and uniform convergence on a perfect product. All the maps agree
in the sense that each is constant on the same large closed discrete set. -/
theorem psi_global_uniform (hm : IsMADFamily 𝒜)
    (hs : S ∉ compactTraces (nat : ℕ → PsiSpace 𝒜))
    {d : ℕ} [MetricSpace K] [SecondCountableTopology K] [MeasurableSpace K] [BorelSpace K]
    (F : (Fin d → Path) → PsiSpace 𝒜 → K) (hc : ∀ x, Continuous (F x))
    (hf : ∀ n, Measurable (fun x ↦ F x (nat n))) :
    ∃ A ⊆ S, A ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) ∧
      IsClosed (psiLimits 𝒜 A) ∧ IsDiscrete (psiLimits 𝒜 A) ∧
      almostDisjointNumber ≤ #(psiLimits 𝒜 A) ∧ ∃ v : (Fin d → Path) → K,
        (∀ x, Tendsto (isolatedCode (F x)) (atTop ⊓ 𝓟 A) (𝓝 (v x))) ∧
        (∀ p ∈ psiLimits 𝒜 A, ∀ x, F x p = v x) ∧
        ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
          TendstoUniformlyOn (fun n x ↦ F x (nat n)) v (atTop ⊓ 𝓟 A) {x | ∀ j, x j ∈ P j} := by
  have hcodes : Measurable (isolatedCode ∘ F) := measurable_pi_iff.mpr hf
  have he : AnalyticSet (isolatedCode '' range F) := by
    simpa only [image_univ, range_comp] using MeasurableSet.univ.analyticSet_image hcodes
  obtain ⟨R, hr, hp, _, hR⟩ := analytic_psi hm hs (forall_mem_range.mpr hc) he
  choose v ht heq using fun x ↦ hR (F x) (mem_range_self x)
  obtain ⟨A, ha, hA, hl, P, hP, w, hw, hw'⟩ := psi_common_fibre hm d K F hc hf R hp
  have hs' : psiLimits 𝒜 A ⊆ addedPoints := fun _ h ↦ h.1
  have hd : IsDiscrete (addedPoints (𝒜 := 𝒜)) := isDiscrete_iff_discreteTopology.mpr inferInstance
  have hlc : IsClosed (psiLimits 𝒜 A) := by
    have hL : point '' (point ⁻¹' psiLimits 𝒜 A) = psiLimits 𝒜 A := image_preimage_eq_of_subset hs'
    exact hL ▸ isClosed_image_point (point ⁻¹' psiLimits 𝒜 A)
  have hv (p) (h : p ∈ psiLimits 𝒜 A) (x) : F x p = v x := by
    obtain ⟨hmem, a, hm', hsub, hlim⟩ := h
    exact heq x p ⟨hmem, a, hm', hsub.trans ha, hlim⟩
  refine ⟨A, ha.trans hr, hA, hlc, hd.mono hs', hl, v, ?_, hv, P, hP, hw.congr_right ?_⟩
  · exact fun x ↦ (ht x).mono_left (inf_le_inf_left _ (principal_mono.mpr ha))
  obtain ⟨p, hmem⟩ := psiLimits_nonempty hm (fun h ↦ hA (compactTraces.finite _ h))
  exact fun x hx ↦ (hw' p hmem x hx).symm.trans (hv p hmem x)

/-- The project's fixed space admits no analytic set of continuous real
function codes separating its added points. -/
theorem madPsiSpace_not_analytic {ℱ : Set (MADPsiSpace → ℝ)} (hc : ∀ F ∈ ℱ, Continuous F)
    (hsep : ∀ M N : infiniteMADFamily, M ≠ N → ∃ F ∈ ℱ, F (point M) ≠ F (point N)) :
    ¬ AnalyticSet (isolatedCode '' ℱ) :=
  not_analytic_of_separates (mad_of_maximal infinite_infiniteMADFamily maximal_infiniteMADFamily)
    hc hsep

end TopologyByExample.ParameterizedHL
