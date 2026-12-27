/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.LeafBundle027

/-!
# Subspaces of products with an indiscrete factor and of the full Babel cubes

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FullBabelSubspaces

open Cardinal Topology TopologicalSpace

variable {B X I : Type} [TopologicalSpace B] [TopologicalSpace X]
  [TopologicalSpace I] [IndiscreteTopology I]

/-- An embedding in a product with an indiscrete factor is controlled by
the Kolmogorov quotient and the cardinalities of its fibres. -/
theorem product_iff [T0Space B] :
    (∃ f : X → B × I, IsEmbedding f) ↔
      (∃ g : SeparationQuotient X → B, IsEmbedding g) ∧
      ∀ q : SeparationQuotient X, #{x : X // SeparationQuotient.mk x = q} ≤ #I := by
  classical
  constructor
  · rintro ⟨f, hf⟩
    let g := Prod.fst ∘ f
    have hg : IsInducing g :=
      isInducing_fst_of_indiscreteTopology.comp hf.isInducing
    obtain ⟨s, hs⟩ := (SeparationQuotient.surjective_mk (X := X)).hasRightInverse
    have h : IsInducing s := SeparationQuotient.isInducing_mk.of_comp_iff.mp
      (hs.comp_eq_id.symm ▸ IsInducing.id)
    refine ⟨⟨g ∘ s, (hg.comp h).isEmbedding⟩, fun q ↦ ?_⟩
    refine mk_le_of_injective (f := fun x : {x : X // SeparationQuotient.mk x = q} ↦
      (f x.val).2) ?_
    intro x y e
    have hx := SeparationQuotient.mk_eq_mk.mp (x.property.trans y.property.symm)
    exact Subtype.ext (hf.injective (Prod.ext (hx.map hg.continuous).eq e))
  · rintro ⟨⟨g, hg⟩, h⟩
    let j (q : SeparationQuotient X) : {x : X // SeparationQuotient.mk x = q} ↪ I :=
      (h q).some
    let k (x : X) := j (SeparationQuotient.mk x) ⟨x, rfl⟩
    refine ⟨fun x ↦ (g (SeparationQuotient.mk x), k x), ?_, ?_⟩
    · exact isInducing_fst_of_indiscreteTopology.of_comp_iff.mp
        (hg.isInducing.comp SeparationQuotient.isInducing_mk)
    · intro x y e
      have he : SeparationQuotient.mk x = SeparationQuotient.mk y :=
        hg.injective (congrArg Prod.fst e)
      have hh (x : X) (q : SeparationQuotient X) (hx : SeparationQuotient.mk x = q) :
          k x = j q ⟨x, hx⟩ := by subst q; rfl
      exact congrArg Subtype.val ((j (SeparationQuotient.mk y)).injective
        (show j (SeparationQuotient.mk y) ⟨x, he⟩ = j (SeparationQuotient.mk y) ⟨y, rfl⟩ from
          (hh _ _ he).symm.trans (congrArg Prod.snd e)))

/-- The product of a universal second-countable T₀ space and an indiscrete
continuum contains every second-countable space of size at most continuum. -/
theorem universal_iff [SecondCountableTopology B] [T0Space B]
    (hB : ∀ (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] [T0Space Y],
      ∃ f : Y → B, IsEmbedding f)
    (h : #B = 𝔠) (hI : #I = 𝔠) :
    (∃ f : X → B × I, IsEmbedding f) ↔ SecondCountableTopology X ∧ #X ≤ 𝔠 := by
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨(isInducing_fst_of_indiscreteTopology.comp hf.isInducing).secondCountableTopology,
      (mk_le_of_injective hf.injective).trans_eq ?_⟩
    rw [mk_prod, h, hI, lift_id, continuum_mul_self]
  · rintro ⟨hc, hx⟩
    have : SecondCountableTopology (SeparationQuotient X) :=
      SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology
    exact product_iff.mpr ⟨hB _, fun _ ↦ (mk_le_of_injective Subtype.val_injective).trans
      (hx.trans_eq hI.symm)⟩

/-- Subspaces of the product of the Babel cube and the indiscrete continuum. -/
theorem babel (X : Type) [TopologicalSpace X] :
    (∃ f : X → BabelCube × (ℕ → WithTopology Bool ⊤), IsEmbedding f) ↔
      SecondCountableTopology X ∧ #X ≤ 𝔠 := by
  have := BabelCube.secondCountableTopology
  have := BabelCube.t0Space
  exact universal_iff (fun Y _ _ _ ↦ BabelCube.exists_isEmbedding Y)
    BabelCube.mk_eq_continuum FullBabelCube.mk_pi_nat_indiscretePair

/-- Subspaces of the product of the connected Babel cube and the indiscrete continuum. -/
theorem connectedBabel (X : Type) [TopologicalSpace X] :
    (∃ f : X → ConnectedBabelCube × (ℕ → WithTopology Bool ⊤), IsEmbedding f) ↔
      SecondCountableTopology X ∧ #X ≤ 𝔠 := by
  have := ConnectedBabelCube.secondCountableTopology
  have := ConnectedBabelCube.t0Space
  exact universal_iff (fun Y _ _ _ ↦ ConnectedBabelCube.exists_isEmbedding Y)
    ConnectedBabelCube.mk_eq_continuum FullBabelCube.mk_pi_nat_indiscretePair

private theorem transfer {Z : Type} [TopologicalSpace Z] (e : Z ≃ₜ B) :
    (∃ f : X → Z, IsEmbedding f) ↔ (∃ f : X → B, IsEmbedding f) :=
  ⟨fun ⟨f, hf⟩ ↦ ⟨e ∘ f, e.isEmbedding.comp hf⟩,
    fun ⟨f, hf⟩ ↦ ⟨e.symm ∘ f, e.symm.isEmbedding.comp hf⟩⟩

/-- Embedding criterion for the product over all finite nonempty spaces. -/
theorem full (X : Type) [TopologicalSpace X] :
    (∃ f : X → FullBabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ #X ≤ 𝔠 :=
  (transfer FullBabelCube.nonempty_homeomorph_prod.some).trans (babel X)

/-- Embedding criterion for the product over all connected finite nonempty spaces. -/
theorem fullConnected (X : Type) [TopologicalSpace X] :
    (∃ f : X → FullConnectedBabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ #X ≤ 𝔠 :=
  (transfer FullConnectedBabelCube.nonempty_homeomorph_prod.some).trans (connectedBabel X)

end TopologyByExample.FullBabelSubspaces
