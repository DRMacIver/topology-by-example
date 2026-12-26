/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Classification

/-!
# Lipschitz retracts at finite Cantor–Bendixson rank

At finite rank, C(K) embeds topologically in C(L) exactly when the points
of K inject into the points of L. The embedding can always be chosen with
a Lipschitz left inverse and Lipschitz forward map. When L is infinite,
a continuous map from C(L) to C(K) with dense range suffices as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Topology Set
open scoped NNReal ZeroAtInfty

namespace TopologyByExample

namespace Banach

/-- A Lipschitz section and Lipschitz retraction between two metric spaces. -/
def IsLipschitzRetractOf (X Y : Type*) [PseudoMetricSpace X] [PseudoMetricSpace Y] : Prop :=
  ∃ s : X → Y, ∃ r : Y → X, ∃ c d : ℝ≥0, LipschitzWith c s ∧ LipschitzWith d r ∧
    LeftInverse r s

namespace IsLipschitzRetractOf

variable {X Y Z : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y] [PseudoMetricSpace Z]

/-- One factor splits off from a product with any nonempty space. -/
theorem of_prod [Nonempty Z] (h : BiLipschitzEquivalent Y (X × Z)) :
    IsLipschitzRetractOf X Y := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  obtain ⟨e, _, _, he, hi⟩ := h
  exact ⟨fun x ↦ e.symm (x, z), Prod.fst ∘ e, _, _,
    hi.comp (LipschitzWith.id.prodMk (LipschitzWith.const z)),
    LipschitzWith.prod_fst.comp he, fun x ↦ congrArg Prod.fst (e.apply_symm_apply (x, z))⟩

/-- A composition of Lipschitz retractions is a Lipschitz retraction. -/
theorem trans (h : IsLipschitzRetractOf X Y) (k : IsLipschitzRetractOf Y Z) :
    IsLipschitzRetractOf X Z := by
  obtain ⟨s, r, _, _, hs, hr, hl⟩ := h
  obtain ⟨t, q, _, _, ht, hq, hm⟩ := k
  exact ⟨t ∘ s, r ∘ q, _, _, ht.comp hs, hr.comp hq, fun x ↦
    (congrArg r (hm (s x))).trans (hl x)⟩

/-- In a Hausdorff space the section gives a closed embedding. -/
theorem exists_isClosedEmbedding [T2Space Y] (h : IsLipschitzRetractOf X Y) :
    ∃ f : X → Y, IsClosedEmbedding f := by
  obtain ⟨s, _, _, _, hs, hr, hl⟩ := h
  exact ⟨s, hl.isClosedEmbedding hr.continuous hs.continuous⟩

/-- The retraction is a continuous surjection. -/
theorem exists_continuous_surjective (h : IsLipschitzRetractOf X Y) :
    ∃ f : Y → X, Continuous f ∧ Surjective f := by
  obtain ⟨_, r, _, _, -, hr, hl⟩ := h
  exact ⟨r, hr.continuous, hl.surjective⟩

end IsLipschitzRetractOf

end Banach

namespace BanachCK

open Banach Cardinals

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]
  [FiniteCantorBendixsonRankSpace K] [FiniteCantorBendixsonRankSpace L]

/-- Every injection of the underlying point sets gives a product decomposition. -/
theorem biLipschitzEquivalent_prod_of_embedding (e : K ↪ L) :
    BiLipschitzEquivalent C(L, ℝ)
      (C(K, ℝ) × C₀(WithDiscreteTopology (↥((range e)ᶜ)), ℝ)) := by
  classical
  let a := (WithTopology.equiv K ⊥).trans (Equiv.ofInjective e e.injective)
  let b := WithTopology.equiv (↥((range e)ᶜ)) ⊥
  let r := ((Equiv.sumCongr a b).trans (Equiv.Set.sumCompl (range e))).trans
    (WithTopology.equiv L ⊥).symm
  exact ((biLipschitzEquivalent_c0_of_finiteRank L).trans
    (BiLipschitzEquivalent.of_equiv ((C0.reindex (𝕜 := ℝ) r.symm).trans C0.sumEquiv))).trans
      ((biLipschitzEquivalent_c0_of_finiteRank K).symm.prodCongr (BiLipschitzEquivalent.refl _))

/-- Embeddings of the function spaces correspond exactly to injections of the point sets. -/
theorem exists_embedding_iff_of_finiteRank :
    (∃ f : C(K, ℝ) → C(L, ℝ), IsEmbedding f) ↔ Nonempty (K ↪ L) := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  have : ScatteredSpace L := scatteredSpace_of_finiteCantorBendixsonRankSpace
  refine ⟨fun ⟨_, hf⟩ ↦ nonempty_embedding_of_isEmbedding hf, fun ⟨e⟩ ↦ ?_⟩
  obtain ⟨f, hf⟩ := (IsLipschitzRetractOf.of_prod
    (biLipschitzEquivalent_prod_of_embedding e)).exists_isClosedEmbedding
  exact ⟨f, hf.isEmbedding⟩

/-- The same criterion holds for Lipschitz retracts. -/
theorem isLipschitzRetractOf_iff_of_finiteRank :
    IsLipschitzRetractOf C(K, ℝ) C(L, ℝ) ↔ Nonempty (K ↪ L) := by
  refine ⟨fun h ↦ ?_, fun ⟨e⟩ ↦ .of_prod (biLipschitzEquivalent_prod_of_embedding e)⟩
  obtain ⟨f, hf⟩ := h.exists_isClosedEmbedding
  exact exists_embedding_iff_of_finiteRank.mp ⟨f, hf.isEmbedding⟩

/-- A continuous map in the other direction with dense range suffices when L is infinite. -/
theorem exists_denseRange_iff_of_finiteRank [Infinite L] :
    (∃ f : C(L, ℝ) → C(K, ℝ), Continuous f ∧ DenseRange f) ↔ Nonempty (K ↪ L) := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  have : ScatteredSpace L := scatteredSpace_of_finiteCantorBendixsonRankSpace
  constructor
  · rintro ⟨f, hf, hd⟩
    have h := weight_le_of_denseRange hf hd
    rw [weight_eq_card_of_scattered, weight_eq_card_of_scattered, card_eq_mk L] at h
    exact Cardinal.lift_mk_le'.mp ((Cardinal.lift_le.mpr (mk_le_card K)).trans h)
  intro h
  obtain ⟨f, hf, hs⟩ :=
    (isLipschitzRetractOf_iff_of_finiteRank.mpr h).exists_continuous_surjective
  exact ⟨f, hf, hs.denseRange⟩

end BanachCK

end TopologyByExample
