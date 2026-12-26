/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiScale
public import TopologyByExample.Spaces.PsiExtraction

/-!
# Cardinalities of pseudonormal Ψ-like spaces

At uncountable cardinals the spectrum is exactly the spectrum of λ-sets.
A scale gives such a space at the bounding number and the equivalence gives
one at every intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.PsiPartitions

open CardinalCharacteristics

/-- Cardinalities of pseudonormal, locally compact, first countable Hausdorff
spaces with a dense countable set of isolated points and discrete remainder. -/
def Realizes (κ : Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (D : Set X),
    T2Space X ∧ LocallyCompactSpace X ∧ FirstCountableTopology X ∧
    D.Countable ∧ Dense D ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧ IsDiscrete Dᶜ ∧
    PseudonormalSpace X ∧ #X = κ

/-- Any pseudonormal indexed family space with infinitely many labels realizes
the cardinality of the labels. -/
theorem Data.realizes {I : Type} [Infinite I] (A : Data I) (h : PseudonormalSpace A.Space) :
    Realizes #I := by
  have := A.t2Space
  refine ⟨A.Space, inferInstance, range A.pt, A.t2Space, inferInstance, inferInstance,
    countable_range _, A.dense, A.isolated, ?_, h, A.cardinality_infinite⟩
  rw [A.compl_range]
  exact A.closed_discrete.2

/-- A cardinal criterion for the existence of pseudonormal Ψ-like spaces. -/
theorem realizes_iff {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) :
    Realizes κ ↔ ∃ T : Set Bits, LambdaSet T ∧ #T = κ := by
  constructor
  · rintro ⟨X, t, D, ht, _, hf, hc, hd, ho, he, hp, rfl⟩
    have : SeparableSpace X := ⟨D, hc, hd⟩
    have : Uncountable X := aleph0_lt_mk_iff.mp hκ
    have h : IsOpen D := isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, ho x hx, rfl⟩
    obtain ⟨T, hT, hcard⟩ := exists_lambdaSet h.isClosed_compl he
    exact ⟨T, hT, hcard.trans (mk_compl_of_infinite D
      ((le_aleph0_iff_set_countable.mpr hc).trans_lt hκ))⟩
  rintro ⟨T, hT, rfl⟩
  have : Uncountable T := aleph0_lt_mk_iff.mp hκ
  exact (branches T).realizes ((branches.pseudonormalSpace_iff T).mpr hT)

/-- A λ-set inherits its defining property on all subspaces. -/
theorem LambdaSet.mono {T U : Set Bits} (h : LambdaSet T) (hu : U ⊆ T) : LambdaSet U := by
  intro S hs
  let f := Set.inclusion hu
  have hi : Injective f := Set.inclusion_injective hu
  have hc : Continuous f := continuous_subtypeVal.subtype_mk _
  simpa only [preimage_image_eq _ hi] using (h _ (hs.image f)).preimage hc

/-- Any smaller cardinality occurs among λ-sets. -/
theorem LambdaSet.exists_of_le {T : Set Bits} (h : LambdaSet T) {κ : Cardinal.{0}}
    (hle : κ ≤ #T) : ∃ U : Set Bits, LambdaSet U ∧ #U = κ := by
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ↪ T) := (mk_ord_toType κ).le.trans hle
  let f := (Subtype.val : T → Bits) ∘ e
  have hi : Injective f := Subtype.val_injective.comp e.injective
  exact ⟨range f, h.mono (range_subset_iff.mpr fun x ↦ (e x).property),
    (mk_range_eq f hi).trans (mk_ord_toType κ)⟩

/-- The graph family supplies a pseudonormal Ψ-like space of size 𝔟. -/
theorem realizes_boundingNumber : Realizes boundingNumber := by
  have := Scale.uncountable
  rw [← cardinal_boundingIndex]
  exact Scale.exampleScale.graphs.realizes Scale.exampleScale.pseudonormalSpace

/-- Every uncountable cardinal up to and including 𝔟 occurs. -/
theorem realizes_of_le {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hle : κ ≤ boundingNumber) :
    Realizes κ := by
  obtain ⟨T, hT, ht⟩ := (realizes_iff aleph0_lt_boundingNumber).mp realizes_boundingNumber
  exact (realizes_iff hκ).mpr (hT.exists_of_le (hle.trans_eq ht.symm))

/-- If 𝔟 and 𝔡 are equal the desired space has size 𝔡. -/
theorem realizes_dominatingNumber (h : boundingNumber = dominatingNumber) :
    Realizes dominatingNumber := h ▸ realizes_boundingNumber

end TopologyByExample.PsiPartitions
