/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Adherence
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Uniform predicates for lists of points

An ultrafilter may be given by a set or by a section of a relation.
For the latter, bounding the quantifiers by the model suffices as
long as every member of the section belongs to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Formula

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem noFree : Uniform.{u} fun V _ ρ ↦ NoFree V (ρ 0) := by
  have hf := Uniform.of_pure (isFreeSequenceOn_def.{u} 0 1 2 3 4 5)
  unfold NoFree realsIn
  uform_auto [hf]

theorem farRel : Uniform.{u} fun V _ ρ ↦ FarRel V (ρ 0) := by
  have hf := Uniform.of_pure (isFarOn_def.{u} 0 1 2).toPureFormula
  have h : Uniform.{u} fun V _ ρ ↦ IsFarOn ZFSet.omega (realsIn V) (ρ 0) := by
    unfold realsIn
    uform_auto [hf]
  exact h.of_iff fun _ _ _ hρ ↦ ⟨fun hp ↦ ⟨hρ 0, hp⟩, FarRel.far⟩

/-- The ultrafilter axioms with all quantifiers bounded by the model. -/
@[expose] def FilterOn (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop) : Prop :=
  (∀ A ∈ V, P A → ∃ n ∈ V, n ∈ A) ∧
  (∀ A ∈ V, ∀ B ∈ V, P A → P B → P (A ∩ B)) ∧
  (∀ A ∈ V, ∀ B ∈ realsIn V, P A → A ⊆ B → P B) ∧
  (∀ A ∈ realsIn V, P A ∨ P (co A))

theorem filterOn_iff {P : ZFSet.{u} → Prop} (hs : ∀ A, P A → A ∈ V) :
    FilterOn V P ↔ IsUltra V P := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · refine ⟨fun {A} hA ↦ ?_, fun {A B} hA hB ↦ h.2.1 A (hs A hA) B (hs B hB) hA hB,
      fun {A B} hA hB ↦ h.2.2.1 A (hs A hA) B hB hA, fun hA ↦ h.2.2.2 _ hA⟩
    obtain ⟨n, -, hn⟩ := h.1 A (hs A hA) hA
    exact ⟨n, hn⟩
  · refine ⟨fun A hA ha ↦ ?_, fun _ _ _ _ ↦ h.inter, fun _ _ _ hB ha ↦ h.up ha hB,
      fun _ ↦ h.ultra⟩
    obtain ⟨n, hn⟩ := h.nonempty ha
    exact ⟨n, trans hA hn, hn⟩

theorem ultra : Uniform.{u} fun V _ ρ ↦ IsUltra V (· ∈ ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ FilterOn V (· ∈ ρ 0) := by
    unfold FilterOn co realsIn
    uform_auto
  exact h.of_iff fun _ _ _ hρ ↦ filterOn_iff fun _ ↦ trans (hρ 0)

theorem pointList : Uniform.{u} fun V _ ρ ↦ PointList V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      FarRel V (ρ 0) ∧ Far (ρ 0) ∅ ZFSet.omega ∧
      ρ 1 ⊆ ZFSet.prod (aleph1In V) (realsIn V) ∧
      (∀ ξ ∈ aleph1In V, FilterOn V (In (ρ 1) ξ)) ∧
      (∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) f → ∃ ξ ∈ aleph1In V,
        ∀ A ∈ realsIn V, ∀ a ∈ realsIn V, Far (ρ 0) A a → In (ρ 1) ξ a →
          ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ¬ In (ρ 1) (apply f n) A) ∧
      ∃ E ∈ V, E ⊆ aleph1In V ∧ IsCountableIn V E ∧ ∀ A ∈ realsIn V,
        (∀ η ∈ E, In (ρ 1) η A) → ∀ a ∈ realsIn V, Far (ρ 0) A a → a = ∅ := by
    unfold FilterOn In co Far realsIn
    uform_auto [farRel]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  have hi (ξ) : FilterOn V (In (ρ 1) ξ) ↔ IsUltra V (In (ρ 1) ξ) :=
    filterOn_iff fun _ h ↦ (of_pair_mem (trans (hρ 1) h)).2
  constructor
  · rintro ⟨hf, he, hs, hu, hc, hd⟩
    exact ⟨hf, he, aleph1In_mem, hρ 1, hs, fun h ↦ (hi _).mp (hu _ h), hc, hd⟩
  · exact fun S ↦ ⟨S.toFarRel, S.far_empty, S.filt_sub, fun ξ h ↦ (hi ξ).mpr (S.isUltra h),
      S.cluster, S.dense⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Formula
