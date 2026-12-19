/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DeletedSquareCuts
public import TopologyByExample.Theorems.DeletedSquareFrechet
public import TopologyByExample.Theorems.DeletedSquareLimits
public import TopologyByExample.Theorems.DeletedSquareSupport
import Mathlib.Analysis.Real.Cardinality

/-!
# Two nonseparable compacta with functionally countable deleted squares

For a compactified almost disjoint family, meeting an uncountable matching
infinitely often in a product of distinct members ensures accumulation off
the diagonal. The two constructions on the real line differ in the
Fréchet–Urysohn property.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was extracted and generalised by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.DeletedSquare

open PsiCompact PsiCompact.Space

/-- A matching meeting a rectangle of two distinct members infinitely often
accumulates at the corresponding pair of tips. -/
public theorem PsiCompact.matchingsAccumulate {D : Type} {A : Set (Set D)}
    (hit : ∀ (ι : Type) [Uncountable ι] (x y : ι → D),
      Injective x → Injective y → (∀ i, x i ≠ y i) →
      ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) :
    MatchingsAccumulate (pt (𝒜 := A)) := by
  intro ι _ x y hx hy hn
  obtain ⟨a, b, hab, hi⟩ := hit ι x y hx hy hn
  refine ⟨tip a, tip b, fun e ↦ hab (tip.inj e), ?_⟩
  intro W hw
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp hw
  have outside {c : A} {P : Set (Space A)} (h : P ∈ 𝓝 (tip c)) :
      (c.val \ pt ⁻¹' P).Finite := by
    apply ((mem_cofinite.mp (tendsto_pt c h)).image Subtype.val).subset
    exact fun d hd ↦ ⟨⟨d, hd.1⟩, hd.2, rfl⟩
  apply (hi.sdiff (((outside hu).preimage hx.injOn).union ((outside hv).preimage hy.injOn))).mono
  rintro i ⟨⟨h₁, h₂⟩, h⟩
  exact hs ⟨by_contra fun e ↦ h (.inl ⟨h₁, e⟩), by_contra fun e ↦ h (.inr ⟨h₂, e⟩)⟩

/-- For any uncountable ground set, a matching condition on a countable-set family
gives countable support on the deleted square of its compactification. -/
public theorem PsiCompact.countable_support {D : Type} [Uncountable D] {A : Set (Set D)}
    (hc : ∀ a : A, a.val.Countable) (hi : ∀ a : A, a.val.Infinite)
    (had : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite)
    (hit : ∀ (ι : Type) [Uncountable ι] (x y : ι → D),
      Injective x → Injective y → (∀ i, x i ≠ y i) →
      ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] (hδ : IsGδ (diagonal Y))
    (f : C(Off (Space A), Y)) : HasCountableSupport f := by
  have : T2Space (Space A) := hausdorff had
  exact (matchingsAccumulate hit).countable_support (fun _ _ e ↦ pt.inj e) (dense_pt hc hi)
    (fun _ ↦ by simp) (tendsto_id_star hc) hδ f

/-- Countable range in every Hausdorff target with Gδ diagonal. -/
public theorem PsiCompact.deleted_square {D : Type} [Uncountable D] {A : Set (Set D)}
    (hc : ∀ a : A, a.val.Countable) (hi : ∀ a : A, a.val.Infinite)
    (had : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite)
    (hit : ∀ (ι : Type) [Uncountable ι] (x y : ι → D),
      Injective x → Injective y → (∀ i, x i ≠ y i) →
      ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] (hδ : IsGδ (diagonal Y))
    (f : C(Off (Space A), Y)) : (range f).Countable := by
  exact (countable_support hc hi had hit hδ f).countable_range

/-- The maximal family gives a non-Fréchet compactum with uncountable cellularity
and functionally countable deleted square. -/
public theorem example_space :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ¬ SeparableSpace X ∧ ¬ MetrizableSpace X ∧ ¬ OpenProblems.topCellularity X ≤ ℵ₀ ∧
      ¬ FrechetUrysohnSpace X ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y], IsGδ (diagonal Y) →
        ∀ f : C(Off X, Y), (range f).Countable := by
  obtain ⟨A, ha, hd, hm, hit⟩ := exists_family
  have ad : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite :=
    fun a b h ↦ hd _ a.property _ b.property (fun e ↦ h (Subtype.ext e))
  have hc (a : A) := (ha _ a.property).1
  have hi (a : A) := (ha _ a.property).2
  exact ⟨Space A, inferInstance, inferInstance, hausdorff ad, not_separable A,
    nonmetrizable A, not_ccc A, not_frechet hc hi ad hm, fun _ _ _ ↦ deleted_square hc hi ad hit⟩

/-- Assigning distinct real limits yields a Fréchet–Urysohn example with the same
conclusions about separability, metrizability, cellularity and continuous images. -/
public theorem frechet_example_space :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ¬ SeparableSpace X ∧ ¬ MetrizableSpace X ∧ ¬ OpenProblems.topCellularity X ≤ ℵ₀ ∧
      FrechetUrysohnSpace X ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y], IsGδ (diagonal Y) →
        ∀ f : C(Off X, Y), (range f).Countable := by
  obtain ⟨A, ha, hd, hit, L, hL, ht⟩ := exists_frechet_family
  have ad : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite :=
    fun a b h ↦ hd _ a.property _ b.property (fun e ↦ h (Subtype.ext e))
  have : T2Space (Space A) := hausdorff ad
  exact ⟨Space A, inferInstance, inferInstance, this, not_separable A, nonmetrizable A,
    not_ccc A, frechet A L hL ht, fun _ _ _ ↦
      deleted_square (fun a ↦ (ha _ a.property).1) (fun a ↦ (ha _ a.property).2) ad hit⟩

end TopologyByExample.DeletedSquare
