/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreWeakFaces
public import TopologyByExample.Spaces.WeakProductMetric

/-!
# A closed copy of the enlarged factor in a square

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {G : Type} [TopologicalSpace G]

theorem factor_square [T2Space G] [Nontrivial G] :
    ∃ f : Factor G → G × G, IsClosedEmbedding f := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  have ha : IsClosedEmbedding (fun x : G ↦ (x, a)) := by
    refine ⟨isEmbedding_prodMkLeft a, ?_⟩
    have he : range (fun x : G ↦ (x, a)) = Prod.snd ⁻¹' {a} := by
      ext ⟨x, y⟩
      simp [eq_comm]
    rw [he]
    exact isClosed_singleton.preimage continuous_snd
  have hb : IsClosedEmbedding (fun _ : Unit ↦ (a, b)) :=
    continuous_const.isClosedEmbedding fun _ _ _ ↦ Subsingleton.elim _ _
  refine ⟨_, ha.sumElim hb ?_⟩
  rintro (x | ⟨⟩) (y | ⟨⟩) h
  · exact congrArg Sum.inl (congrArg Prod.fst h)
  · exact (hn (congrArg Prod.snd h)).elim
  · exact (hn (congrArg Prod.snd h.symm)).elim
  exact rfl

/-- Unzip a power of a Cartesian square by separating the two entries. -/
def unzip (D G : Type) [TopologicalSpace G] : (D → G × G) ≃ₜ (D → G) × (D → G) where
  toFun x := (fun i ↦ (x i).1, fun i ↦ (x i).2)
  invFun x i := (x.1 i, x.2 i)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem weak_factor_power [T2Space G] [Nontrivial G]
    (h : ∀ n : ℕ, WeaklyInfiniteDimensionalSpace (Fin n → G))
    (D : Type) [Finite D] : WeaklyInfiniteDimensionalSpace (D → Factor G) := by
  let e := Homeomorph.sumArrowHomeomorphProdArrow (ι := D) (ι' := D) (X := G)
  let p := Homeomorph.piCongrLeft (Y := fun _ : Fin (Nat.card (D ⊕ D)) ↦ G)
    (Finite.equivFin (D ⊕ D))
  obtain ⟨f, hf⟩ := factor_square (G := G)
  have := h (Nat.card (D ⊕ D))
  exact PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    ((((unzip D G).trans e.symm).trans p).isClosedEmbedding.comp
      (IsClosedEmbedding.piMap fun _ : D ↦ hf))

end TopologyByExample.WeakProduct.Switch
