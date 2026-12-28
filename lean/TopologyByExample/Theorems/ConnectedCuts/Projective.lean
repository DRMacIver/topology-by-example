/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization

/-!
# The second projective level

A Σ¹₂ set is a projection of a coanalytic set with a Polish witness
space. A Π¹₂ set has Σ¹₂ complement. The definitions allow arbitrary
Polish witness spaces so that a projected variable or a sequence of
witnesses can be retained directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

open MeasureTheory TopologicalSpace

namespace TopologyByExample.DescriptiveSetTheory

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A projection of a coanalytic set along a Polish factor. -/
def Sigma12 (A : Set X) : Prop :=
  ∃ (P : Type) (_ : TopologicalSpace P) (R : Set (X × P)), PolishSpace P ∧
    AnalyticSet Rᶜ ∧ ∀ x, x ∈ A ↔ ∃ p, (x, p) ∈ R

/-- The dual pointclass of the projections of coanalytic sets. -/
def Pi12 (A : Set X) : Prop := Sigma12 Aᶜ

/-- Simultaneous membership in both pointclasses. -/
def Delta12 (A : Set X) : Prop := Sigma12 A ∧ Pi12 A

variable [PolishSpace X] [PolishSpace Y]

theorem Sigma12.preimage {A : Set X} (h : Sigma12 A) {f : Y → X} (hf : Continuous f) :
    Sigma12 (f ⁻¹' A) := by
  obtain ⟨P, t, R, hp, hr, he⟩ := h
  let F := fun z : Y × P ↦ (f z.1, z.2)
  have hc : Continuous F := (hf.comp continuous_fst).prodMk continuous_snd
  exact ⟨P, t, F ⁻¹' R, hp, coanalytic_preimage_of_continuous hc hr, fun y ↦ he (f y)⟩

theorem Pi12.preimage {A : Set X} (h : Pi12 A) {f : Y → X} (hf : Continuous f) :
    Pi12 (f ⁻¹' A) := Sigma12.preimage (A := Aᶜ) h hf

theorem Sigma12.iInter {ι : Type} [Countable ι] {A : ι → Set X} (h : ∀ i, Sigma12 (A i)) :
    Sigma12 (⋂ i, A i) := by
  unfold Sigma12 at h
  choose P t R hp hr he using h
  let : ∀ i, TopologicalSpace (P i) := t
  have : ∀ i, PolishSpace (P i) := hp
  have hw : PolishSpace (∀ i, P i) := by constructor
  let F := fun i (z : X × (∀ j, P j)) ↦ (z.1, z.2 i)
  have hc (i : ι) : Continuous (F i) :=
    continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)
  refine ⟨_, _, ⋂ i, F i ⁻¹' R i, hw, coanalytic_iInter
    (fun i ↦ coanalytic_preimage_of_continuous (hc i) (hr i)), ?_⟩
  intro x
  simp only [mem_iInter, he, mem_preimage, F]
  exact Classical.skolem

theorem Pi12.iUnion {ι : Type} [Countable ι] {A : ι → Set X} (h : ∀ i, Pi12 (A i)) :
    Pi12 (⋃ i, A i) := by
  rw [Pi12, compl_iUnion]
  exact Sigma12.iInter h

variable {Z : Type} [TopologicalSpace Z] [PolishSpace Z]

theorem Sigma12.exists {A : Set (X × Z)} (h : Sigma12 A) :
    Sigma12 {x | ∃ z, (x, z) ∈ A} := by
  obtain ⟨P, _, R, hp, hr, he⟩ := h
  let F := fun t : X × Z × P ↦ ((t.1, t.2.1), t.2.2)
  have hc : Continuous F := (continuous_fst.prodMk (continuous_fst.comp continuous_snd)).prodMk
    (continuous_snd.comp continuous_snd)
  refine ⟨Z × P, inferInstance, F ⁻¹' R, inferInstance,
    coanalytic_preimage_of_continuous hc hr, ?_⟩
  intro x
  simp only [mem_ofPred_eq, he, Prod.exists, mem_preimage, F]

theorem Pi12.forall {A : Set (X × Z)} (h : Pi12 A) :
    Pi12 {x | ∀ z, (x, z) ∈ A} := by
  have he : {x | ∀ z, (x, z) ∈ A}ᶜ = {x | ∃ z, (x, z) ∈ Aᶜ} := by
    ext
    simp
  rw [Pi12, he]
  exact Sigma12.exists h

end TopologyByExample.DescriptiveSetTheory
