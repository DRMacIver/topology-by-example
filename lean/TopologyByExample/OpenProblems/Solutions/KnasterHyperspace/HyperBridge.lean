/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Hyper
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Basic

/-!
# Images and closed embeddings of subcontinuum hyperspaces

The catalogue topology embeds into the Vietoris topology on nonempty compact sets. A closed
embedding induces a closed embedding on subcontinua.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
namespace TopologyByExample.OpenProblems.Solutions.Knaster54
noncomputable section
variable {Z : Type} [TopologicalSpace Z]

/-! ### The Vietoris topology on subcontinua -/

/-- The Vietoris hyperspace of nonempty compact connected subsets. -/
abbrev Hyp := SubcontinuaHyperspace

/-- A subcontinuum regarded as a nonempty compact set. -/
def asNC (K : Hyp Z) : NonemptyCompacts Z := ⟨⟨K.val.val, K.property.1⟩, K.val.property.2⟩

/-- The Vietoris topology on nonempty closed sets is the topology induced by the Vietoris
topology on the powerset. -/
theorem inducing_vietorisVal :
    @IsInducing (VietorisHyperspace Z) (Set Z) _ (TopologicalSpace.vietoris Z) Subtype.val := by
  refine @IsInducing.mk _ _ (instTopologicalSpaceVietoris Z) (TopologicalSpace.vietoris Z) _ ?_
  rw [instTopologicalSpaceVietoris, TopologicalSpace.vietoris]
  unfold VietorisHyperspace
  rw [induced_generateFrom_eq,
    image_union, image_image, image_image]
  congr 1
  ext S
  constructor
  · rintro (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    exacts [Or.inl ⟨U, hU, rfl⟩, Or.inr ⟨U, hU, rfl⟩]
  · rintro (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    exacts [Or.inl ⟨U, hU, rfl⟩, Or.inr ⟨U, hU, rfl⟩]

/-- Sending a subcontinuum to its underlying nonempty compact set is a topological embedding. -/
theorem embedding_asNC : IsEmbedding (asNC (Z := Z)) := by
  let _ := TopologicalSpace.vietoris Z
  apply NonemptyCompacts.isEmbedding_coe.of_comp_iff.mp
  exact ⟨inducing_vietorisVal.comp
    (⟨rfl⟩ : IsInducing (Subtype.val : Hyp Z → VietorisHyperspace Z)),
    fun _ _ h => Subtype.ext (Subtype.ext h)⟩

/-- The Vietoris hyperspace of subcontinua of a metrizable space is metrizable. -/
instance hypMetrizable [MetrizableSpace Z] : MetrizableSpace (Hyp Z) := by
  let _ := TopologicalSpace.metrizableSpaceMetric Z
  exact embedding_asNC.metrizableSpace

/-! ### Maps induced on hyperspaces -/

/-- The direct image of a subcontinuum under a continuous map to a Hausdorff space. -/
def hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    (f : Z → W) (hf : Continuous f) (K : Hyp Z) : Hyp W :=
  let K' := f '' K.val.val
  let hc := K.property.1.image hf
  ⟨⟨K', hc.isClosed, K.val.property.2.image _⟩, hc, K.property.2.image _ hf.continuousOn⟩

theorem continuous_hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    {f : Z → W} (hf : Continuous f) : Continuous (hypMap f hf) := by
  apply embedding_asNC.continuous_iff.mpr
  exact (hf.nonemptyCompacts_map).comp embedding_asNC.continuous

/-- A closed embedding induces a closed embedding of hyperspaces. Its image consists of the
subcontinua lying in the range of the original embedding. -/
theorem closedEmbedding_hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    {f : Z → W} (hf : IsClosedEmbedding f) :
    IsClosedEmbedding (hypMap f hf.continuous) := by
  have emb : IsEmbedding (hypMap f hf.continuous) :=
    embedding_asNC.of_comp_iff.mp (hf.nonemptyCompacts_map.isEmbedding.comp embedding_asNC)
  have hr : range (hypMap f hf.continuous) = {K : Hyp W | K.val.val ⊆ range f} := by
    ext K
    constructor
    · rintro ⟨L, rfl⟩
      exact image_subset_range ..
    · intro hK
      let U := f ⁻¹' K.val.val
      have eqU : f '' U = K.val.val := image_preimage_eq_of_subset hK
      have hu := hf.isCompact_preimage K.property.1
      have hv : IsConnected U := ⟨image_nonempty.mp (eqU.symm ▸ K.property.2.nonempty),
        hf.isInducing.isPreconnected_image.mp (eqU.symm ▸ K.property.2.isPreconnected)⟩
      exact ⟨⟨⟨U, K.val.property.1.preimage hf.continuous, hv.nonempty⟩, hu, hv⟩,
        Subtype.ext (Subtype.ext eqU)⟩
  refine ⟨emb, ?_⟩
  rw [hr, ← isOpen_compl_iff]
  convert (WijsmanBaire.isOpen_lower hf.isClosed_range.isOpen_compl).preimage
    (continuous_subtypeVal (p := fun K : VietorisHyperspace W =>
      IsCompact K.val ∧ IsConnected K.val)) using 1
  ext K
  exact not_subset

/-- For a fixed subset of a T₁ space, the subcontinua containing that subset form a closed
family in the Vietoris topology. -/
theorem closed_contains [T1Space Z] (T : Set Z) : IsClosed {K : Hyp Z | T ⊆ K.val.val} := by
  have hx (x : Z) : IsClosed {K : Hyp Z | x ∈ K.val.val} := by
    rw [← isOpen_compl_iff]
    convert (WijsmanBaire.isOpen_upper (isOpen_compl_singleton (x := x))).preimage
      (continuous_subtypeVal (p := fun K : VietorisHyperspace Z =>
        IsCompact K.val ∧ IsConnected K.val)) using 1
    ext K
    simp
  simpa [iInter_ofPred, subset_def] using isClosed_biInter (fun x (_ : x ∈ T) => hx x)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54
