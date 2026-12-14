/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Cardinal criteria for nonmetrizable dyadic compacta

The Gerlits–Efimov theorem places the Cantor cube of weight `ℵ₁` in every nonmetrizable
dyadic compactum. Consequently:

* under CH every nonmetrizable dyadic compactum contains a copy of `βℕ`;
* if the splitting number is `ℵ₁`, no nonmetrizable dyadic compactum is sequentially compact;
* every dyadic compactum that is not first countable has at least `2 ^ ℵ₁` points.

The first two results were written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The cardinality bound was written by
Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal TopologicalSpace Topology

namespace TopologyByExample

namespace CantorCubeOmegaOne

/-- The Cantor cube of weight `ℵ₁` has `2 ^ ℵ₁` points. -/
theorem mk_space : #CantorCubeOmegaOne.Space = (2 : Cardinal.{0}) ^ aleph 1 := by
  change #(OmegaOne → Bool) = _
  rw [mk_arrow, lift_id, lift_id, mk_bool, OrdinalCardinalities.omegaOne]

end CantorCubeOmegaOne

namespace CompactHausdorff

/-- Under CH every nonmetrizable dyadic compactum contains a copy of `βℕ`. -/
theorem containsBetaNat_of_dyadic_of_ch {X : Type*} [TopologicalSpace X] [DyadicSpace X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (hm : ¬MetrizableSpace X) :
    ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  obtain ⟨⟨g, hg⟩⟩ := CantorCubeOmegaOne.containsBetaNat_of_ch hCH
  exact ⟨⟨f ∘ g, hf.comp hg⟩⟩

/-- If the splitting number is `ℵ₁`, then no nonmetrizable dyadic compactum is sequentially
compact. -/
theorem not_seqCompactSpace_of_dyadic_of_splittingNumber_eq {X : Type*} [TopologicalSpace X]
    [DyadicSpace X] (he : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)
    (hm : ¬MetrizableSpace X) : ¬SeqCompactSpace X := by
  intro hs
  have : T2Space X := (‹DyadicSpace X›.out).2.1
  obtain ⟨f, hf⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  have hcl := hf.continuous.isClosedEmbedding hf.injective
  exact CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one he
    hcl.seqCompactSpace

/-- A dyadic compactum that is not first countable has at least `2 ^ ℵ₁` points. -/
theorem two_pow_aleph_one_le_mk_of_dyadic {X : Type} [TopologicalSpace X] [DyadicSpace X]
    (hn : ¬FirstCountableTopology X) : (2 : Cardinal) ^ aleph 1 ≤ #X := by
  have hm : ¬MetrizableSpace X := fun _ ↦ hn inferInstance
  obtain ⟨e, he⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  exact CantorCubeOmegaOne.mk_space.ge.trans (mk_le_of_injective he.injective)

end CompactHausdorff

end TopologyByExample
