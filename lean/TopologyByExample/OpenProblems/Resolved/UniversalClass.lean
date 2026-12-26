/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalT0
import Mathlib.Topology.Inseparable

/-!
# Universal spaces for classes of `T₀`-spaces

A `T₀`-space of weight at most `τ` is homeomorphic to a subspace of the product of `τ` Sierpiński
spaces. Hence each topological class of such spaces has a set of representatives, and there is a
`T₀`-space of weight at most `τ` which contains all of them and each point of which has the small
inductive dimension of a point of one of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalT0

open IndRelation

theorem topWeight_le_of_base {Y I : Type} [TopologicalSpace Y] {τ : Cardinal.{0}} (hI : #I ≤ τ)
    {B : I → Set Y} (hB : ∀ i, IsOpen (B i))
    (h : ∀ (y : Y) (U : Set Y), IsOpen U → y ∈ U → ∃ i, y ∈ B i ∧ B i ⊆ U) : topWeight Y ≤ τ := by
  have hb : IsTopologicalBasis (range B) := isTopologicalBasis_of_isOpen_of_nhds
    (by rintro _ ⟨i, rfl⟩; exact hB i) fun y U hy hU ↦ by
      obtain ⟨i, h1, h2⟩ := h y U hU hy
      exact ⟨_, ⟨i, rfl⟩, h1, h2⟩
  have hm : #(range B) ∈ {κ : Cardinal.{0} | ∃ B : Set (Set Y), IsTopologicalBasis B ∧ #B = κ} :=
    ⟨_, hb, rfl⟩
  exact (csInf_le' hm).trans (Cardinal.mk_range_le.trans hI)

theorem topWeight_le_of_homeomorph {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (h : topWeight Y ≤ τ) (e : Y ≃ₜ Z) : topWeight Z ≤ τ := by
  obtain ⟨B, hB, hb⟩ := exists_base (I := τ.out) hτ (Cardinal.mk_out τ).ge h
  refine topWeight_le_of_base (Cardinal.mk_out τ).le (B := fun i ↦ e.symm ⁻¹' B i)
    (fun i ↦ (hB i).preimage e.symm.continuous) fun z U hU hz ↦ ?_
  obtain ⟨i, h1, h2⟩ := hb (e.symm z) (e ⁻¹' U) (hU.preimage e.continuous) (by simpa using hz)
  exact ⟨i, h1, fun w hw ↦ by simpa using h2 hw⟩

/-- A `T₀`-space of weight at most `τ` embeds into a product of `τ` Sierpiński spaces. -/
theorem exists_isEmbedding {Y I : Type} [TopologicalSpace Y] [T0Space Y] {τ : Cardinal.{0}}
    (hτ : ℵ₀ ≤ τ) (hI : τ ≤ #I) (h : topWeight Y ≤ τ) :
    ∃ e : Y → I → Prop, IsEmbedding e := by
  obtain ⟨B, hB, hb⟩ := exists_base hτ hI h
  have hc : Continuous fun (y : Y) (i : I) ↦ y ∈ B i :=
    continuous_pi fun i ↦ continuous_Prop.2 (hB i)
  have hi : IsInducing fun (y : Y) (i : I) ↦ y ∈ B i := by
    refine isInducing_iff_nhds.2 fun y ↦ le_antisymm hc.continuousAt.le_comap fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hy⟩ := mem_nhds_iff.1 hU
    obtain ⟨i, h1, h2⟩ := hb y V hV hy
    refine Filter.mem_comap.2 ⟨{p | p i}, ?_, fun z hz ↦ hVU (h2 hz)⟩
    exact (continuous_Prop.1 (continuous_apply i)).mem_nhds h1
  exact ⟨_, hi, hi.injective⟩

/-- Universal spaces for topological classes of `T₀`-spaces of weight at most `τ`. -/
theorem exists_class {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (δ : Ordinal.{0}) (hδ : δ.card ≤ τ)
    (P : ∀ (X : Type) [TopologicalSpace X], Prop)
    (hP : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], X ≃ₜ Y → P X → P Y) :
    ∃ (T : Type) (_ : TopologicalSpace T), T0Space T ∧ topWeight T ≤ τ ∧
      (∀ (X : Type) [TopologicalSpace X], T0Space X → topWeight X ≤ τ → P X →
        ∃ e : X → T, IsEmbedding e) ∧
      ∀ t : T, ∃ (X : Type) (_ : TopologicalSpace X) (e : X → T) (x : X), P X ∧
        IsEmbedding e ∧ e x = t ∧ ∀ β ≤ δ, At β x (univ : Set X) → At β t (univ : Set T) := by
  let Λ := {S : Set (τ.out → Prop) // topWeight S ≤ τ ∧ P S}
  obtain ⟨T, _, h0, hw, e, he, hs, hT⟩ := exists_universal (Λ := Λ) (X := fun l ↦ l.val) hτ
    (fun l ↦ l.property.1) δ hδ
  refine ⟨T, inferInstance, h0, hw, fun X _ _ hX hPX ↦ ?_, fun t ↦ ?_⟩
  · obtain ⟨f, hf⟩ := exists_isEmbedding hτ (Cardinal.mk_out τ).ge hX
    let l : Λ := ⟨range f, topWeight_le_of_homeomorph hτ hX hf.toHomeomorph,
      hP _ _ hf.toHomeomorph hPX⟩
    exact ⟨_, (he l).comp hf.toHomeomorph.isEmbedding⟩
  · obtain ⟨l, x, rfl⟩ := hs t
    exact ⟨_, inferInstance, e l, x, l.property.2, he l, rfl, fun β hβ ↦ hT β hβ l x⟩

end TopologyByExample.OpenProblems.Resolved.UniversalT0
