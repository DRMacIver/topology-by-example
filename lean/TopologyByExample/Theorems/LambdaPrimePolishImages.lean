/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0149
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Polish images in λ′-sets

Remove the open subsets with countable image. On the closed remainder
all fibres are nowhere dense. The λ′ property applied to the image of
a countable dense subset contradicts the Baire theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LambdaBranches

open OpenProblems.Solutions.TbeOp0149

private theorem empty_of_thin_fibres {Y : Type*} [TopologicalSpace Y] [PolishSpace Y]
    {f : Y → Cantor} (hf : Continuous f) (hl : LambdaPrime (range f))
    (he : ∀ b, Dense (f ⁻¹' {b})ᶜ) : IsEmpty Y := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
  let C := f '' D
  have hC : C.Countable := hc.image _
  have := hC.to_subtype
  obtain ⟨K, hk, hdis, hcov⟩ := hl C hC
  let U : ℕ ⊕ C → Set Y := Sum.elim (fun n ↦ (f ⁻¹' K n)ᶜ) (fun b ↦ (f ⁻¹' {b.val})ᶜ)
  have ho : ∀ i, IsOpen (U i)
    | .inl n => ((hk n).preimage hf).isOpen_compl
    | .inr _ => (isClosed_singleton.preimage hf).isOpen_compl
  have hu : ∀ i, Dense (U i)
    | .inl n => hd.mono fun _ h h' ↦ disjoint_left.mp (hdis n) h' (mem_image_of_mem _ h)
    | .inr b => he b.val
  refine ⟨fun y ↦ ?_⟩
  have : Nonempty Y := ⟨y⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hu).nonempty
  have hn : f x ∉ C := fun h ↦ mem_iInter.mp hx (.inr ⟨_, h⟩) rfl
  obtain ⟨n, h⟩ := hcov _ (mem_range_self x) hn
  exact mem_iInter.mp hx (.inl n) h

/-- A continuous Polish image which is a λ′-set is countable. -/
theorem countable_polish_image {Y : Type*} [TopologicalSpace Y] [PolishSpace Y]
    {f : Y → Cantor} (hf : Continuous f) (hl : LambdaPrime (range f)) :
    (range f).Countable := by
  let I := {V : Set Y // IsOpen V ∧ (f '' V).Countable}
  let W := ⋃ V : I, V.val
  have ho : IsOpen W := isOpen_iUnion fun V ↦ V.property.1
  obtain ⟨t, ht, he⟩ := isOpen_iUnion_countable (fun V : I ↦ V.val) fun V ↦ V.property.1
  have hw : (f '' W).Countable := by
    refine (ht.biUnion fun V _ ↦ V.property.2).mono ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨V, hv, h⟩ := mem_iUnion₂.mp (he.ge hy)
    exact mem_iUnion₂.mpr ⟨V, hv, mem_image_of_mem _ h⟩
  have : PolishSpace (Wᶜ : Set Y) := ho.isClosed_compl.polishSpace
  let g : (Wᶜ : Set Y) → Cantor := fun y ↦ f y.val
  have hg : Continuous g := hf.comp continuous_subtypeVal
  have hl' : LambdaPrime (range g) := by
    intro C hc
    obtain ⟨K, hk, hd, h⟩ := hl C hc
    refine ⟨K, hk, hd, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact h _ (mem_range_self y.val)
  have hd (b : Cantor) : Dense (g ⁻¹' {b})ᶜ := by
    refine dense_iff_inter_open.mpr ?_
    rintro _ ⟨V, hv, rfl⟩ ⟨y, hy⟩
    by_contra hn
    have hc : (f '' V).Countable := by
      refine (hw.insert b).mono ?_
      rintro _ ⟨z, hz, rfl⟩
      by_cases h : z ∈ W
      · exact .inr (mem_image_of_mem _ h)
      exact .inl (by_contra fun h' ↦ hn ⟨⟨z, h⟩, hz, h'⟩)
    exact y.property (mem_iUnion.mpr ⟨⟨V, hv, hc⟩, hy⟩)
  have hh := empty_of_thin_fibres hg hl' hd
  refine hw.mono ?_
  rintro _ ⟨y, rfl⟩
  exact mem_image_of_mem _ (by_contra fun h ↦ hh.false ⟨y, h⟩)

end TopologyByExample.LambdaBranches
