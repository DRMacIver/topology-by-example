/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.GeneralAndOrdered
import all TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson

/-!
# A compact KLΣ-space with no dense metrizable subspace under CH

We apply the null-set computation from Kunen's compact L-space construction
to whole fibres of its projection to the Cantor set. This gives a common
bound on their supports and thus a compact metrizable cover. The proof of
the bound adapts the countable-support argument from the Kunen space module
written by Gemini (Google's AI model) under the direction of David R. MacIver.

That Kunen's space has metrizable fibres over the Cantor set is noted by P. Borodulin-Nadzieja,
*Measures and fibers*, Topology Appl. 210 (2016), 201–215. Consistent examples of this kind are
due to S. Todorčević, see W. Kubiś, O. Okunev and P. Szeptycki, *On some classes of Lindelöf
Σ-spaces*, Topology Appl. 153 (2006), 2574–2590.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.KunenFibres

open KunenChCorson

private theorem fibre_bound (D : KunenData) (c : Cantor) :
    ∃ β : OmegaOne, ∀ x : XSet D, x.val.1 = c → ∀ γ ≥ β, x.val.2 γ = false := by
  let A : Set Ambient := {y | y.1 = c}
  have hA : IsClosed A := isClosed_singleton.preimage continuous_fst
  have hs : SatBelow ⊥ A := fun _ _ h ↦ by simp only [mem_ofPred_eq, h.1, A]
  obtain ⟨β, _, hβ⟩ := exists_stage_schedClosed_eq D hA hs ⊥
  have hn : outerMeasure β (stageNu D β) (schedClosed D β) = 0 := by
    rw [hβ]
    refine le_antisymm ?_ (outerMeasure_nonneg (stageInv_all D β).nu_content A)
    have hle := outerMeasure_le_of_extends (bot_le (a := β))
      (stageInv_all D ⊥).nu_content (stageInv_all D β).nu_content
      (fun B hB ↦ (stageInv_all D β).nu_extends ⊥ bot_le B hB) A
    rw [stageNu_bot] at hle
    exact hle.trans_eq (outerMeasure_cantorFiber_eq_zero c)
  exact ⟨β, fun x hx _ hγ ↦ coord_eq_false_of_null D hn x.property
    (hβ.symm ▸ (show x.val ∈ A from hx)) hγ⟩

private theorem fibre_countable (D : KunenData) (c : Cantor) :
    SecondCountableTopology {x : XSet D | x.val.1 = c} := by
  obtain ⟨β, hβ⟩ := fibre_bound D c
  let A : Set (XSet D) := {x | x.val.1 = c}
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact
  have hc : IsClosed A := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have : CompactSpace A := isCompact_iff_compactSpace.mp hc.isCompact
  let f (x : A) (i : Iio β) := x.val.val.2 i.val
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_snd.comp
      (continuous_subtypeVal.comp continuous_subtypeVal))
  have hi : Injective f := by
    intro x y h
    refine Subtype.ext (Subtype.ext (Prod.ext (Eq.trans x.property (Eq.symm y.property)) ?_))
    funext γ
    rcases lt_or_ge γ β with hγ | hγ
    · exact congrFun h ⟨γ, hγ⟩
    exact (hβ _ x.property _ hγ).trans (hβ _ y.property _ hγ).symm
  have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
  exact (hf.isClosedEmbedding hi).isEmbedding.secondCountableTopology

private theorem both (h : ContinuumHypothesis) :
    Opit2Ch01To17.IsKLSigmaLeOmega (Space h) ∧ GeneralAndOrdered.IsLSigmaLeOmega (Space h) := by
  let f : Space h → Cantor := fun x : XSet (chosenData h) ↦ x.val.1
  have hf : Continuous f := continuous_fst.comp
    (continuous_subtypeVal (p := fun x ↦ x ∈ XSet (chosenData h)))
  let φ (c : Cantor) := f ⁻¹' {c}
  have hcov : ⋃ c, φ c = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  have hc (c : Cantor) : IsCompact (φ c) := (isClosed_singleton.preimage hf).isCompact
  have hs (c : Cantor) : SecondCountableTopology (φ c) := fibre_countable (chosenData h) c
  have hu (U : Set (Space h)) (ho : IsOpen U) : IsOpen {c | φ c ⊆ U} := by
    have he : {c | φ c ⊆ U} = (f '' Uᶜ)ᶜ := by
      ext c
      simp only [mem_ofPred_eq, φ, subset_def, mem_preimage, mem_singleton_iff, mem_compl_iff,
        mem_image]
      grind
    rw [he]
    exact (ho.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl
  exact ⟨⟨Cantor, inferInstance, inferInstance, inferInstance, φ, hcov, fun c ↦
    ⟨hc c, metrizableSpace_of_t3_secondCountable _⟩, hu⟩,
    ⟨Cantor, inferInstance, inferInstance, φ, hcov, fun c ↦ ⟨hc c, hs c⟩, hu⟩⟩

private theorem no_dense (h : ContinuumHypothesis) (A : Set (Space h)) (ha : Dense A) :
    ¬ MetrizableSpace A := by
  intro hm
  have : LindelofSpace A := isLindelof_iff_lindelofSpace.mp
    (HereditarilyLindelofSpace.isLindelof A)
  have hd : DenseRange (Subtype.val : A → Space h) := by
    rw [DenseRange, Subtype.range_coe]
    exact ha
  exact KunenChCorson.not_separableSpace (hd.separableSpace continuous_subtypeVal)

/-- Under CH, Kunen's compactum witnesses the existence in TBE-OP-1387. -/
theorem op1387 (h : Cardinal.continuum.{0} = ℵ₁) :
    Opit2Ch01To17.OkunevZfcKLSigmaOmegaNoDenseMetrizable := by
  refine ⟨Space h, inferInstance, inferInstance, inferInstance, (both h).1, ?_⟩
  rintro ⟨A, ha, hm⟩
  exact no_dense h A ha hm

/-- The same compactum gives a positive consistency result for TBE-OP-2215. -/
theorem op2215 (h : Cardinal.continuum.{0} = ℵ₁) :
    GeneralAndOrdered.TkacenkoCompactLSigmaOmegaDenseMetrizable :=
  ⟨Space h, inferInstance, inferInstance, inferInstance, (both h).2, no_dense h⟩

end TopologyByExample.OpenProblems.Resolved.KunenFibres
