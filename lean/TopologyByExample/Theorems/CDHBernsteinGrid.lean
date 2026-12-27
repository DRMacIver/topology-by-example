/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CDHBernsteinLattice
public import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Punctiform planar subspaces have dimension at most one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CDHBernstein

open PolishSpaces

variable {X Y : Type} [MetricSpace X] [TopologicalSpace Y]

/-- On a line, the other coordinate recovers the topology, so
punctiformity suffices for zero-dimensionality. -/
theorem parallel {f : Y → ℝ × ℝ} (hf : IsEmbedding f) (q : ℝ)
    (h : ∀ y, (f y).1 = q) [PunctiformSpace Y] : ZeroDimensionalSpace Y := by
  have : EmbeddableInRealLine Y := by
    refine ⟨fun y ↦ (f y).2, IsEmbedding.of_comp hf.continuous.snd
      (continuous_const.prodMk continuous_id : Continuous (fun t : ℝ ↦ (q, t))) ?_⟩
    exact (show (fun t : ℝ ↦ (q, t)) ∘ (fun y ↦ (f y).2) = f from
      funext fun y ↦ Prod.ext (h y).symm rfl).symm ▸ hf
  exact embeddableInRealLine_punctiform_zeroDimensional

/-- Dimension bound for a punctiform space embedded in the plane. -/
theorem planar [SecondCountableTopology X] [PunctiformSpace X]
    {f : X → ℝ × ℝ} (hf : IsEmbedding f) : DimAtMostOneSpace X := by
  let S := {x : X | ∃ q : ℚ, (f x).1 = q ∨ (f x).2 = q}
  have : ZeroDimensionalSpace (Sᶜ : Set X) :=
    off_grid (hf.comp IsEmbedding.subtypeVal)
      (fun x q he ↦ x.property ⟨q, Or.inl he⟩) (fun x q he ↦ x.property ⟨q, Or.inr he⟩)
  obtain ⟨u, hu⟩ := exists_surjective_nat (Bool × ℚ)
  let G (n : ℕ) : S → ℝ × ℝ := fun x ↦
    if (u n).1 then f x.val else (f x.val).swap
  have hg (n) : IsEmbedding (G n) := by
    by_cases h : (u n).1 = true
    · simpa only [G, h, ↓reduceIte, Function.comp_def] using hf.comp
        (IsEmbedding.subtypeVal (p := (· ∈ S)))
    simp only [G, ite_eq_right h]
    exact ((Homeomorph.prodComm ℝ ℝ).isEmbedding.comp
        (hf.comp (IsEmbedding.subtypeVal (p := (· ∈ S)))))
  let A (n : ℕ) := {x : S | (G n x).1 = (u n).2}
  have : ZeroDimensionalSpace S := by
    refine zeroDimensionalSpace_of_countable_isClosed_union A
      (fun n ↦ isClosed_eq (hg n).continuous.fst continuous_const) (eq_univ_of_forall ?_)
      (fun n ↦ ?_)
    · rintro ⟨x, q, h | h⟩
      · obtain ⟨n, hn⟩ := hu (true, q)
        exact mem_iUnion.mpr ⟨n, by simpa [A, G, hn] using h⟩
      obtain ⟨n, hn⟩ := hu (false, q)
      exact mem_iUnion.mpr ⟨n, by simpa [A, G, hn] using h⟩
    let e : A n → X := fun x ↦ x.val.val
    have he : IsEmbedding e := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have : PunctiformSpace (A n) := by
      refine ⟨fun K hk hp x hx y hy ↦ he.injective ?_⟩
      exact PunctiformSpace.out (e '' K) (hk.image he.continuous)
        (hp.image e he.continuous.continuousOn) (mem_image_of_mem e hx) (mem_image_of_mem e hy)
    exact parallel ((hg n).comp IsEmbedding.subtypeVal) (u n).2 (fun x ↦ x.property)
  exact dimAtMostOne_of_union_two_zeroDimensional S Sᶜ (union_compl_self S)

end TopologyByExample.CDHBernstein
