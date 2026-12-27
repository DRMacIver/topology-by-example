/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FreeGroup.PolishTests
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.NetworkExtent

/-!
# Spaces with separable metric images

A locally finite family in a metric image pulls back to a locally
finite family. Thus a countability condition on open families on
the original space suffices to give each metric image a countable
base. This covers weakly Lindelöf spaces, completely regular
pseudocompact spaces, and T₁ spaces of countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

variable {X : Type z} [TopologicalSpace X]

/-- Pseudo-ℵ₁-compactness, tested on families in a fixed universe. -/
def CountableOpenFamilies (X : Type z) [TopologicalSpace X] : Prop :=
  ∀ {I : Type u} (U : I → Set X), LocallyFinite U → (∀ i, IsOpen (U i)) →
    (∀ i, (U i).Nonempty) → Countable I

theorem CountableOpenFamilies.separableImages (h : CountableOpenFamilies.{u, z} X) :
    SeparableImages.{u, z} X := by
  intro Y _ f hf
  have : SigmaLocallyFiniteBase (range f) := sigmaLocallyFiniteBase_of_metrizableSpace
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := range f)
  have hc (n : ℕ) : (Subtype.val '' {b : B n | (b : Set (range f)).Nonempty}).Countable := by
    let I := {b : B n | (b : Set (range f)).Nonempty}
    have hl' := (hl n).comp_injective (Subtype.val_injective (p := fun b : B n ↦ b.val.Nonempty))
    have hi : Countable I := h _ (hl'.preimage_continuous (hf.subtype_mk
      (fun x ↦ mem_range_self (f := f) x))) (fun i ↦
        (hb.isOpen (mem_iUnion.mpr ⟨n, i.val.property⟩)).preimage (hf.subtype_mk _))
      fun i ↦ by
        obtain ⟨⟨y, x, rfl⟩, hy⟩ := i.property
        exact ⟨x, hy⟩
    exact (countable_coe_iff.mp hi).image _
  have : SecondCountableTopology (range f) := by
    apply hb.sdiff_empty.secondCountableTopology
    apply (countable_iUnion hc).mono
    rintro s ⟨hs, hne⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    exact mem_iUnion.mpr ⟨n, ⟨⟨s, hn⟩, ne_empty_iff_nonempty.mp hne, rfl⟩⟩
  exact IsSeparable.of_subtype _

theorem SeparableImages.of_weaklyLindelof [WeaklyLindelofSpace X] :
    SeparableImages.{u, z} X := by
  apply CountableOpenFamilies.separableImages
  intro I U hl ho hn
  exact countable_univ_iff.mp ((WeaklyLindelofSpace.countable_nonempty hl ho).mono
    fun i _ ↦ hn i)

theorem SeparableImages.of_lindelof [LindelofSpace X] : SeparableImages.{u, z} X := by
  have : WeaklyLindelofSpace X := WeaklyLindelofSpace.of_lindelof
  exact @SeparableImages.of_weaklyLindelof.{u, z} X _ this

theorem SeparableImages.of_pseudocompact [CompletelyRegularSpace X] [PseudocompactSpace X] :
    SeparableImages.{u, z} X := by
  apply CountableOpenFamilies.separableImages
  intro I U hl ho hn
  exact countable_univ_iff.mp ((finite_nonempty_locallyFinite_open hl ho).countable.mono
    fun i _ ↦ hn i)

theorem SeparableImages.of_countableExtent [T1Space X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : SeparableImages.{u, z} X := by
  apply CountableOpenFamilies.separableImages
  intro I U hl _ hn
  exact countable_of_locallyFinite_of_countableExtent (countable_empty) (fun x ↦
    ⟨x, subset_closure (mem_singleton _), Or.inl isClosed_singleton⟩) he hl hn

end TopologyByExample.Banach.Markov
