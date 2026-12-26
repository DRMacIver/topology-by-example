/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MatrixLindelof
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Connectedness after countable deletions

Every nonempty open set in the range is the trace of a countable union
of boxes, by hereditary Lindelöfness. A separation of a cocountable set
would therefore be a cut by two coded open sets. Some row beyond all
the deleted rows defeats the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.ConnectedRows

variable {f : OmegaOne → Point}

private theorem open_trace (h : Matrix f) {U : Set (range f)}
    (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ p : Code, (boxes p).Nonempty ∧ ∀ x : range f, x ∈ U ↔ x.val ∈ boxes p := by
  have : HereditarilyLindelofSpace (range f) := h.hereditarilyLindelof
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ho
  have hex (x : U) : ∃ b : Box, x.val.val ∈ box b ∧ box b ⊆ V :=
    exists_box hv (show x.val ∈ Subtype.val ⁻¹' V from he.symm ▸ x.prop)
  choose b hb hs using hex
  let W (x : U) := {y : range f | y.val ∈ box (b x)}
  obtain ⟨D, hc, hd⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover W
    (fun x ↦ (open_box (b x)).preimage continuous_subtypeVal)
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hb _⟩)
  obtain ⟨x, hx⟩ := hu
  obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hd hx)
  obtain ⟨e, he'⟩ := hc.exists_eq_range ⟨y, hy⟩
  refine ⟨fun n ↦ b (e n), ⟨_, mem_iUnion.mpr ⟨0, hb (e 0)⟩⟩, fun z ↦ ⟨?_, ?_⟩⟩
  · intro hz
    obtain ⟨w, hw, hw'⟩ := mem_iUnion₂.mp (hd hz)
    obtain ⟨n, rfl⟩ := he'.subset hw
    exact mem_iUnion.mpr ⟨n, hw'⟩
  · intro hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact he.subset (show z ∈ Subtype.val ⁻¹' V from hs (e n) hn)

/-- Every cocountable set of rows is preconnected. -/
theorem Matrix.preconnected_compl (h : Matrix f) {D : Set (range f)} (hd : D.Countable) :
    IsPreconnected Dᶜ := by
  intro U V hu hv he h₁ h₂
  obtain ⟨p, hp, hp'⟩ := open_trace h hu (h₁.mono inter_subset_right)
  obtain ⟨q, hq, hq'⟩ := open_trace h hv (h₂.mono inter_subset_right)
  have hinj : Function.Injective (rangeFactorization f) :=
    fun _ _ eq ↦ h.injective (congrArg Subtype.val eq)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hd.preimage hinj)
  obtain ⟨a, ha, hac⟩ := h.cuts p q hp hq b
  let x := rangeFactorization f a
  have hx : x ∈ Dᶜ := fun hmem ↦ ha.not_ge (hb hmem)
  have hiff : x ∈ U ↔ x ∈ V := (hp' x).trans (hac.trans (hq' x).symm)
  rcases he hx with h | h
  · exact ⟨x, hx, h, hiff.mp h⟩
  · exact ⟨x, hx, hiff.mpr h, h⟩

/-- The matrix has no countable dispersion set. -/
theorem Matrix.no_dispersion (h : Matrix f) : ¬ HasCountableDispersionSet (range f) := by
  rintro ⟨D, hd, ht⟩
  have hs := ht Dᶜ Subset.rfl (h.preconnected_compl hd)
  have hc : Countable (range f) := countable_univ_iff.mp (by simpa using hd.union hs.countable)
  exact not_countable (α := OmegaOne) (Function.Injective.countable
    (f := rangeFactorization f) fun _ _ eq ↦ h.injective (congrArg Subtype.val eq))

/-- Under CH there is a regular Hausdorff hereditarily Lindelöf space in
which every countable set is closed and leaves a connected complement. -/
theorem exists_space (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧
      HereditarilyLindelofSpace X ∧ CountableSetsClosed X ∧
      (∀ D : Set X, D.Countable → IsPreconnected Dᶜ) ∧ ¬ HasCountableDispersionSet X := by
  obtain ⟨f, h⟩ := exists_matrix ch
  exact ⟨range f, inferInstance, inferInstance, inferInstance, h.hereditarilyLindelof,
    h.countableSetsClosed, fun _ ↦ h.preconnected_compl, h.no_dispersion⟩

end TopologyByExample.ConnectedRows
