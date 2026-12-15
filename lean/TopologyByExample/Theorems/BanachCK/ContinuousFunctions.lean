/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import TopologyByExample.Theorems.BanachCK.Complemented

/-!
# Functoriality of `C(K, ℝ)` and complemented embeddings

For compact spaces `K`, `L`, a continuous map `φ : L → K` induces the composition operator
`φ* : C(K, ℝ) →L C(L, ℝ)`, `f ↦ f ∘ φ`, of norm at most `1`. We record its functoriality, the fact
that a homeomorphism induces a continuous linear equivalence, and the three standard sources of
complemented embeddings `C(A) ◁ C(B)`:

* `ComplementedEmbedding.ofSectionRetraction`: a section–retraction pair `A → B → A`
  (`r ∘ s = id`) gives `C(A) ◁ C(B)`;
* `ComplementedEmbedding.ofAveraging`: a surjection-like `φ : Z → K` with an *averaging operator*
  `u : C(Z) →L C(K)` satisfying `u (g ∘ φ) = g` gives `C(K) ◁ C(Z)`;
* `ComplementedEmbedding.ofExtension`: a map `s : A → K` with an *extension operator*
  `E : C(A) →L C(K)` satisfying `(E f) ∘ s = f` gives `C(A) ◁ C(K)`.

Finally `sumEquivProd`, the splitting `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`.

## References

These are standard; see A. Pełczyński, *Linear extensions, linear averagings, and their applications
to linear topological classification of spaces of continuous functions*, Dissertationes Math. 58
(1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

noncomputable section

open ContinuousMap

variable {K L A B Z : Type*} [TopologicalSpace K] [TopologicalSpace L] [TopologicalSpace A]
  [TopologicalSpace B] [TopologicalSpace Z]
  [CompactSpace K] [CompactSpace L] [CompactSpace A] [CompactSpace B] [CompactSpace Z]

/-- The composition operator `f ↦ f ∘ φ` of a continuous map `φ : L → K`, as a continuous linear
map `C(K, ℝ) →L[ℝ] C(L, ℝ)` of norm at most `1`. -/
def compCLM (φ : C(L, K)) : C(K, ℝ) →L[ℝ] C(L, ℝ) :=
  LinearMap.mkContinuous
    { toFun := fun f => f.comp φ
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } 1
    (fun f => by
      rw [one_mul]
      exact (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f (φ x))

@[simp] theorem compCLM_apply (φ : C(L, K)) (f : C(K, ℝ)) : compCLM φ f = f.comp φ := rfl

theorem norm_compCLM_le (φ : C(L, K)) : ‖compCLM φ‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

@[simp] theorem compCLM_id : compCLM (ContinuousMap.id K) = ContinuousLinearMap.id ℝ C(K, ℝ) :=
  rfl

theorem compCLM_comp (φ : C(L, K)) (ψ : C(A, L)) :
    compCLM (φ.comp ψ) = (compCLM ψ).comp (compCLM φ) := rfl

/-- A homeomorphism `L ≃ₜ K` induces a continuous linear equivalence `C(K, ℝ) ≃L C(L, ℝ)`. -/
def compEquiv (e : L ≃ₜ K) : C(K, ℝ) ≃L[ℝ] C(L, ℝ) :=
  .ofContinuousLinearMap (compCLM e.toContinuousMap) (compCLM e.symm.toContinuousMap)
    (by ext f x; simp)
    (by ext f x; simp)

@[simp] theorem compEquiv_apply (e : L ≃ₜ K) (f : C(K, ℝ)) :
    compEquiv e f = f.comp e.toContinuousMap := rfl

namespace ComplementedEmbedding

/-- (Section–retraction.) If `s : A → B` and `r : B → A` are continuous with `r ∘ s = id`, then
`C(A, ℝ)` is complemented in `C(B, ℝ)`, via `f ↦ f ∘ r` and `g ↦ g ∘ s`. -/
def ofSectionRetraction (s : C(A, B)) (r : C(B, A)) (h : ∀ a, r (s a) = a) :
    ComplementedEmbedding ℝ C(A, ℝ) C(B, ℝ) where
  embed := compCLM r
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [h]

/-- (Averaging.) If `φ : Z → K` is continuous and `u : C(Z) →L C(K)` satisfies
`u (g ∘ φ) = g` for all `g`, then `C(K, ℝ)` is complemented in `C(Z, ℝ)`. -/
def ofAveraging (φ : C(Z, K)) (u : C(Z, ℝ) →L[ℝ] C(K, ℝ))
    (hu : ∀ g : C(K, ℝ), u (g.comp φ) = g) : ComplementedEmbedding ℝ C(K, ℝ) C(Z, ℝ) where
  embed := compCLM φ
  proj := u
  proj_comp_embed := by
    ext g x
    simp [hu]

/-- (Extension.) If `s : A → K` is continuous and `E : C(A) →L C(K)` satisfies `(E f) ∘ s = f`,
then `C(A, ℝ)` is complemented in `C(K, ℝ)`. -/
def ofExtension (s : C(A, K)) (E : C(A, ℝ) →L[ℝ] C(K, ℝ))
    (hE : ∀ f : C(A, ℝ), (E f).comp s = f) : ComplementedEmbedding ℝ C(A, ℝ) C(K, ℝ) where
  embed := E
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [hE]

end ComplementedEmbedding

/-- A homeomorphism gives a complemented embedding (indeed an equivalence) of the function
spaces. -/
theorem hasComplementedEmbedding_of_homeomorph (e : L ≃ₜ K) :
    HasComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ) :=
  HasComplementedEmbedding.of_equiv (compEquiv e)

/-- `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`. -/
def sumEquivProd : C(K ⊕ L, ℝ) ≃L[ℝ] (C(K, ℝ) × C(L, ℝ)) :=
  (LinearEquiv.toContinuousLinearEquivOfBounds
    { toFun := fun f => (f.comp ⟨Sum.inl, continuous_inl⟩, f.comp ⟨Sum.inr, continuous_inr⟩)
      invFun := fun p => ⟨Sum.elim p.1 p.2, p.1.continuous.sumElim p.2.continuous⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun f => by ext (x | x) <;> rfl
      right_inv := fun p => by ext x <;> rfl } 1 1
    (fun f => by
      rw [one_mul, Prod.norm_def, max_le_iff]
      exact ⟨(ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _,
        (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _⟩)
    (fun p => by
      rw [one_mul]
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 ?_
      rintro (x | x)
      · exact (norm_coe_le_norm p.1 x).trans (le_max_left _ _)
      · exact (norm_coe_le_norm p.2 x).trans (le_max_right _ _)))

end

end BanachCK

end TopologyByExample
