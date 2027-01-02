/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Antichain
public import TopologyByExample.Theorems.AlphaArity.Lists
public import TopologyByExample.Theorems.AlphaArity.Distinct
public import TopologyByExample.Theorems.AlphaArity.Independent
public import TopologyByExample.Theorems.AlphaArity.Powers

/-!
# Independent cutoffs and families of incompatible pairs

The partial orders of multiplicities in a product can encode independent
bounds on the powers of as many as 2^𝔠 spaces. A different application
realises any matching of this size as the set of incompatible pairs,
with every subcontinuum product avoiding those pairs having α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

variable {U V : Type}

/-- Independently prescribe an arbitrary admissible pattern on each of
at most 2^𝔠 families with at most continuum many labels per family. -/
theorem independent_patterns {Q : U → ∀ J : Type, (J → V) → Prop}
    (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠)
    [Nonempty V] (hv : #V ≤ 𝔠) (hq : ∀ u, Pattern (Q u)) :
    ∃ (X : U × V → Type) (_ : ∀ p, TopologicalSpace (X p)), (∀ p, Witness (X p)) ∧
      ∀ (J : Type) (f : J → U × V),
        Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ ∀ u, Q u _ (sublist f u)) :=
  Uniform.independent h hu fun u ↦
    (Uniform.classify h _).mp ((classify h hv _).mpr (hq u))

/-- Independently prescribe the first bad power of each of at most
2^𝔠 pairwise nonhomeomorphic spaces. The only additional obstruction
to α₄ in mixed products is the size of the index set. -/
theorem independent_cutoffs (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠)
    (κ : U → Cardinal.{0}) (hl : ∀ u, 1 < κ u) (hr : ∀ u, κ u ≤ 𝔠) :
    ∃ (X : U → Type) (_ : ∀ u, TopologicalSpace (X u)), (∀ u, Witness (X u)) ∧
      (Pairwise fun a b ↦ ¬Nonempty (X a ≃ₜ X b)) ∧
      ∀ (J : Type) (f : J → U),
        Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ ∀ u, multiplicity f u < κ u) := by
  let Q (u : U) (J : Type) (_ : J → Unit) := #J < κ u
  have hq (u) : Uniform.Representable (Q u) := by
    obtain ⟨X, t, hw, hp⟩ := realize_cutoff h (hl u) (hr u)
    exact (Uniform.classify h _).mp ⟨fun _ ↦ X, fun _ ↦ t, fun _ ↦ hw, fun J _ ↦ hp J⟩
  obtain ⟨X, t, hw, hp⟩ := Uniform.independent h hu hq
  let P (J : Type) (f : J → U) := #J < 𝔠 ∧ ∀ u, multiplicity f u < κ u
  refine (Uniform.classify_distinct h P).mpr ⟨hu, (Uniform.classify h P).mp ?_⟩
  exact ⟨fun u ↦ X (u, ()), fun u ↦ t (u, ()), fun u ↦ hw (u, ()),
    fun J f ↦ hp J (fun j ↦ (f j, ()))⟩

private theorem monochromatic (h : pseudoIntersectionNumber = 𝔠) (hv : #V ≤ 2 ^ 𝔠) :
    Uniform.Representable (fun J (f : J → V) ↦ #J < 𝔠 ∧ ∀ i j, f i = f j) := by
  obtain ⟨W, X, t, hw, hh, -, hp⟩ := incompatible_family h
  obtain ⟨e⟩ : #V ≤ #W := hv.trans_eq hw.symm
  refine (Uniform.classify h _).mp ⟨fun v ↦ X (e v), fun v ↦ t (e v), fun v ↦ hh (e v),
    fun J f ↦ (hp J (e ∘ f)).congr ?_⟩
  simp only [comp_apply, EmbeddingLike.apply_eq_iff_eq]

private theorem same_if {J : Type} {f : J → U × V} (hj : #J < 𝔠) :
    (∀ u, #{j // (f j).1 = u} < 𝔠 ∧ ∀ i j, sublist f u i = sublist f u j) ↔
    ∀ i j, (f i).1 = (f j).1 → (f i).2 = (f j).2 :=
  ⟨fun h i j he ↦ (h _).2 ⟨i, he⟩ ⟨j, rfl⟩,
   fun h _ ↦ ⟨(mk_subtype_le _).trans_lt hj,
     fun i j ↦ h i.val j.val (i.property.trans j.property.symm)⟩⟩

/-- Inside each family every two distinct members are incompatible.
Across the families, the only obstructions below the continuum are
these pairs. Taking two members per family prescribes a matching. -/
theorem incompatible_classes (h : pseudoIntersectionNumber = 𝔠)
    (hu : #U ≤ 2 ^ 𝔠) (hv : #V ≤ 2 ^ 𝔠) :
    ∃ (X : U × V → Type) (_ : ∀ p, TopologicalSpace (X p)), (∀ p, Witness (X p)) ∧
      (Pairwise fun a b ↦ ¬Nonempty (X a ≃ₜ X b)) ∧
      ∀ (J : Type) (f : J → U × V), Outcome J (∀ j, X (f j))
        (#J < 𝔠 ∧ ∀ i j, (f i).1 = (f j).1 → (f i).2 = (f j).2) := by
  have hs : #(U × V) ≤ 2 ^ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    have hb : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 :=
      aleph0_le_continuum.trans (cantor _).le
    exact (mul_le_mul' hu hv).trans_eq (mul_eq_self hb)
  obtain ⟨X, t, hw, hp⟩ := Uniform.independent h hu (fun _ ↦ monochromatic h hv)
  let P (J : Type) (f : J → U × V) :=
    #J < 𝔠 ∧ ∀ i j, (f i).1 = (f j).1 → (f i).2 = (f j).2
  refine (Uniform.classify_distinct h P).mpr ⟨hs, (Uniform.classify h P).mp ?_⟩
  exact ⟨X, t, hw, fun J f ↦ (hp J f).congr (and_congr_right same_if)⟩

end TopologyByExample.Alpha.Arity
