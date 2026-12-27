/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DerivedImages
public import TopologyByExample.Theorems.BanachCK.HolsztynskiCompact
public import TopologyByExample.Theorems.BanachCK.DualPower
public import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Derivative bounds from isometric embeddings of C(K)

An isometric linear embedding of finite powers forces a cardinal
inequality at every finite Cantor–Bendixson level. This compares
different compacta as well as different exponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {K L I J : Type*} [TopologicalSpace K]

section

variable [TopologicalSpace I] [DiscreteTopology I]

/-- Finite Cantor–Bendixson derivatives are computed componentwise in a discrete sum. -/
theorem mk_mem_cbDerivedSetIter_iff (n : ℕ) (i : I) (x : K) :
    (i, x) ∈ cbDerivedSetIter n (univ : Set (I × K)) ↔ x ∈ cbDerivedSetIter n univ := by
  have h : IsOpenEmbedding (Prod.mk i : K → I × K) := by
    refine ⟨isEmbedding_prodMkRight i, ?_⟩
    have he : range (Prod.mk i : K → I × K) = Prod.fst ⁻¹' {i} := by
      ext ⟨j, y⟩
      simp [eq_comm]
    rw [he]
    exact (isOpen_discrete _).preimage continuous_fst
  change x ∈ Prod.mk i ⁻¹' cbDerivedSetIter n univ ↔ _
  rw [preimage_cbDerivedSetIter_of_isOpenEmbedding h, preimage_univ]

/-- Identify the n-th derivative of a discrete sum of copies with the sum of derivatives. -/
def discreteProdDerivedEquiv (I K : Type*) [TopologicalSpace I] [DiscreteTopology I]
    [TopologicalSpace K] (n : ℕ) :
    (cbDerivedSetIter n (univ : Set (I × K))) ≃ I × (cbDerivedSetIter n (univ : Set K)) where
  toFun x := (x.val.1, ⟨x.val.2, (mk_mem_cbDerivedSetIter_iff n _ _).mp x.property⟩)
  invFun x := ⟨(x.1, x.2.val), (mk_mem_cbDerivedSetIter_iff n _ _).mpr x.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

end

namespace BanachCK

variable [CompactSpace K] [T2Space K] [TopologicalSpace L] [CompactSpace L]

/-- Isometric linear embeddings of compact function spaces compare all finite derivatives. -/
theorem nonempty_embedding_derived_of_linearIsometry (T : C(K, ℝ) →ₗᵢ[ℝ] C(L, ℝ)) (n : ℕ) :
    Nonempty ((cbDerivedSetIter n (univ : Set K)) ↪ (cbDerivedSetIter n (univ : Set L))) := by
  obtain ⟨S, p, hc, hp, -⟩ := holsztynski T
  exact nonempty_embedding_cbDerivedSetIter hc p.continuous hp n

variable [Fintype I] [Fintype J]

/-- The comparison of derivatives with finite multiplicities. -/
theorem nonempty_embedding_derived_of_linearIsometry_powers
    (T : (I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(L, ℝ))) (n : ℕ) :
    Nonempty ((I × (cbDerivedSetIter n (univ : Set K))) ↪
      (J × (cbDerivedSetIter n (univ : Set L)))) := by
  let : TopologicalSpace I := ⊥
  let : TopologicalSpace J := ⊥
  have := discreteTopology_bot I
  have := discreteTopology_bot J
  let a := (finitePowerIsometry I K ℝ).toLinearIsometry
  let b := (finitePowerIsometry J L ℝ).symm.toLinearIsometry
  obtain ⟨e⟩ := nonempty_embedding_derived_of_linearIsometry (b.comp (T.comp a)) n
  exact ⟨((discreteProdDerivedEquiv I K n).symm.toEmbedding.trans e).trans
    (discreteProdDerivedEquiv J L n).toEmbedding⟩

/-- At every finite derivative level with finite target, the cardinal inequality
takes the form of an inequality of products of natural numbers. -/
theorem card_derived_le_of_linearIsometry_powers
    (T : (I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(L, ℝ))) (n : ℕ)
    (h : (cbDerivedSetIter n (univ : Set L)).Finite) :
    Fintype.card I * Nat.card (cbDerivedSetIter n (univ : Set K)) ≤
      Fintype.card J * Nat.card (cbDerivedSetIter n (univ : Set L)) := by
  obtain ⟨e⟩ := nonempty_embedding_derived_of_linearIsometry_powers T n
  have := h.to_subtype
  simpa only [Nat.card_prod, Nat.card_eq_fintype_card] using
    Nat.card_le_card_of_injective e e.injective

/-- A unique point at the same derivative level in both compacta forces
the expected inequality on the multiplicities. -/
theorem card_le_of_singleton_derived (T : (I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(L, ℝ))) {n : ℕ}
    {x : K} {y : L} (hx : cbDerivedSetIter n univ = {x}) (hy : cbDerivedSetIter n univ = {y}) :
    Fintype.card I ≤ Fintype.card J := by
  have h := card_derived_le_of_linearIsometry_powers T n (hy ▸ finite_singleton y)
  simpa [hx, hy] using h

end BanachCK

end TopologyByExample
