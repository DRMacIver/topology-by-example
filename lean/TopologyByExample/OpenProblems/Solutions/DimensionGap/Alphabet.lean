/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# An alphabet with a diagonal avoidance property

For a given set of parameters, take a discrete space of symbols large enough
that its sequences can encode arbitrary subsets of the symbol space. Closed
sets in a countable product of copies of this space are determined by the
finite patterns they meet. Thus a single sequence can record a whole family
of closed sets. A diagonal argument separates the resulting projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.DimensionGap

private def level (X : Type) : ℕ → Type
  | 0 => X ⊕ ℕ
  | n+1 => Set (level X n)

private abbrev Symbol (X : Type) := Σ n, level X n

private def pack {X : Type} (A : Set (Symbol X)) (n : ℕ) : Symbol X :=
  ⟨n + 1, show Set (level X n) from {w | (⟨n, w⟩ : Symbol X) ∈ A}⟩

private theorem pack_injective (X : Type) : Function.Injective (pack (X := X)) := by
  intro A B h
  ext ⟨n, w⟩
  have he : {u : level X n | (⟨n, u⟩ : Symbol X) ∈ A} =
      {u : level X n | (⟨n, u⟩ : Symbol X) ∈ B} :=
    sigma_mk_injective (β := level X) (i := n + 1) (congrFun h n)
  exact Set.ext_iff.mp he w

private abbrev Axis := Option ℕ × ℕ

private abbrev Domain (W : Type) := (ℕ → W) × (ℕ → ℕ → W)

private def flatten {W : Type} (p : Domain W) : Axis → W
  | (none, n) => p.1 n
  | (some i, n) => p.2 i n

private theorem embedding_flatten {W : Type} [TopologicalSpace W] :
    IsEmbedding (flatten (W := W)) := by
  let g : (Axis → W) → Domain W := fun h ↦ (fun n ↦ h (none, n), fun i n ↦ h (some i, n))
  have h : Function.LeftInverse g flatten := fun _ ↦ rfl
  refine h.isEmbedding ((continuous_pi fun n ↦ continuous_apply (none, n)).prodMk
    (continuous_pi fun i ↦ continuous_pi fun n ↦ continuous_apply (some i, n))) ?_
  apply continuous_pi
  rintro ⟨_ | i, n⟩
  · exact (continuous_apply n).comp continuous_fst
  · exact (continuous_apply n).comp ((continuous_apply i).comp continuous_snd)

private def code {X W : Type} (R : X → Set (Domain W)) :
    Set (X × List (Axis × W)) :=
  {u | ∃ p ∈ R u.1, ∀ a ∈ u.2, flatten p a.1 = a.2}

private theorem subset_of_code_subset {X W : Type} [TopologicalSpace W] [DiscreteTopology W]
    {R S : X → Set (Domain W)} (hS : ∀ x, IsClosed (S x)) (h : code R ⊆ code S)
    (x : X) : R x ⊆ S x := by
  classical
  intro p hp
  by_contra hnp
  obtain ⟨V, hV, he⟩ := embedding_flatten.isInducing.isOpen_iff.mp (hS x).isOpen_compl
  have hv : flatten p ∈ V := show p ∈ flatten ⁻¹' V from he.symm ▸ hnp
  obtain ⟨_, ⟨U, F, -, rfl⟩, hu, hsub⟩ :=
    (isTopologicalBasis_pi fun _ : Axis ↦ isTopologicalBasis_singletons W).exists_subset_of_mem_open
      hv hV
  let l := (F.image fun i ↦ (i, flatten p i)).toList
  have hmem : (x, l) ∈ code R := by
    refine ⟨p, hp, ?_⟩
    intro a ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp (Finset.mem_toList.mp ha)
    rfl
  obtain ⟨q, hq, heq⟩ := h hmem
  have hqV : q ∈ flatten ⁻¹' V := by
    refine hsub ?_
    intro i hi
    have hqi : flatten q i = flatten p i :=
      heq (i, flatten p i) (Finset.mem_toList.mpr (Finset.mem_image.mpr ⟨i, hi, rfl⟩))
    rw [hqi]
    exact hu i hi
  rw [he] at hqV
  exact hqV hq

private theorem index_bound (X : Type) : #(X × List (Axis × Symbol X)) ≤ #(Symbol X) := by
  have hX : #X ≤ #(Symbol X) :=
    mk_le_of_injective (f := fun x : X ↦ (⟨0, Sum.inl x⟩ : Symbol X)) fun _ _ h ↦
      Sum.inl.inj (sigma_mk_injective (β := level X) (i := 0) h)
  have hω : ℵ₀ ≤ #(Symbol X) := mk_nat.symm.le.trans
    (mk_le_of_injective (f := fun n : ℕ ↦ (⟨0, Sum.inr n⟩ : Symbol X)) fun _ _ h ↦
      Sum.inr.inj (sigma_mk_injective (β := level X) (i := 0) h))
  have hl : #(List (Axis × Symbol X)) ≤ #(Symbol X) := by
    refine (mk_list_le_max _).trans (max_le hω ?_)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans hω) le_rfl).trans (mul_eq_self hω).le
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hl).trans (mul_eq_self hω).le

open scoped PiCountable in
private theorem power_metrizable (W : Type) [TopologicalSpace W] [DiscreteTopology W] :
    MetrizableSpace (ℕ → W) := by
  let := metrizableSpaceMetric W
  infer_instance

/-- Given an arbitrary index set, there is a metrizable zero-dimensional alphabet
with a set of distinguished letters such that one cannot present its complement
as the union of that many projections of closed relations with sequence witnesses. -/
theorem exists_alphabet_embedding (X : Type) :
    ∃ (C : Type) (_ : TopologicalSpace C) (B : Set C),
      MetrizableSpace C ∧ ZeroDimensionalSpace C ∧
      (∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D) (f : C → ℕ → D),
        IsEmbedding f) ∧
      ∀ R : X → Set (C × (ℕ → C)), (∀ x, IsClosed (R x)) →
        (∀ x c k, (c, k) ∈ R x → c ∉ B) → ∃ c, c ∉ B ∧ ∀ x k, (c, k) ∉ R x := by
  let W := Symbol X
  let : TopologicalSpace W := ⊥
  have : DiscreteTopology W := ⟨rfl⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (index_bound X)
  let C := ℕ → W
  let label (R : X → Set (Domain W)) : C := pack (e '' code R)
  have unique {R S : X → Set (Domain W)} (hr : ∀ x, IsClosed (R x))
      (hs : ∀ x, IsClosed (S x)) (he : label R = label S) : R = S := by
    have h := (Set.image_injective.mpr e.injective) (pack_injective X he)
    exact funext fun x ↦ Subset.antisymm (subset_of_code_subset hs h.le x)
      (subset_of_code_subset hr h.ge x)
  let B : Set C := {c | ∃ R : X → Set (Domain W),
    (∀ x, IsClosed (R x)) ∧ label R = c ∧ ∃ x k, (c, k) ∈ R x}
  refine ⟨C, inferInstance, B, power_metrizable W,
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi,
    ⟨W, inferInstance, inferInstance, id, .id⟩, ?_⟩
  intro R hr hm
  have hmiss (x : X) (k : ℕ → C) : (label R, k) ∉ R x :=
    fun hp ↦ hm x _ _ hp ⟨R, hr, rfl, x, k, hp⟩
  refine ⟨label R, ?_, hmiss⟩
  rintro ⟨S, hs, he, x, k, hk⟩
  obtain rfl := unique hs hr he
  exact hmiss x k hk

end TopologyByExample.OpenProblems.DimensionGap
