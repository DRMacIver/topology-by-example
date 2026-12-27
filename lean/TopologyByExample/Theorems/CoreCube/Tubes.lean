/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces

/-!
# Basic neighbourhoods of the base with specified row cutoffs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- In the uniform case it suffices to use bounded cutoffs. -/
def Allowed (A : Design) (f : A.D → ℕ) : Prop :=
  A.uniform = true → ∃ n, ∀ d, f d ≤ n

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem allowed_const (A : Design) (n : ℕ) : Allowed A (fun _ ↦ n) :=
  fun _ ↦ ⟨n, fun _ ↦ le_rfl⟩

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem tails_of_cut {U : Set (Space A S T)} (ho : IsOpen (base ⁻¹' U))
    {f : A.D → ℕ} (hf : Allowed A f)
    (h : ∀ d ∈ A.active, base d.val ∈ U → ∀ j ≥ f d, ∀ i, row (d, j) i ∈ U) : Tails U := by
  intro b hb
  refine ⟨base ⁻¹' U, ho, hb, ?_⟩
  have hn : ∃ n, ∀ d : A.D, (A.uniform = true ∨ d.val = b) → f d ≤ n := by
    by_cases ha : A.uniform = true
    · obtain ⟨n, hn⟩ := hf ha
      exact ⟨n, fun d _ ↦ hn d⟩
    by_cases hd : b ∈ A.D
    · refine ⟨f ⟨b, hd⟩, fun d he ↦ ?_⟩
      rw [show d = ⟨b, hd⟩ from Subtype.ext (he.resolve_left ha)]
    · exact ⟨0, fun d he ↦ (hd ((he.resolve_left ha) ▸ d.property)).elim⟩
  obtain ⟨n, hn⟩ := hn
  exact ⟨n, fun d hd hm hu j hj ↦ h d hd hm j ((hn d hu).trans hj)⟩

/-- The base part over `V` together with the prescribed active tails. -/
def tube (V : Set A.B) (f : A.D → ℕ) : Set (Space A S T) :=
  {x | foot x ∈ V ∧ match x with
    | base _ => True
    | row r _ => r.1 ∈ A.active ∧ f r.1 ≤ r.2
    | left _ | right _ => False}

omit [TopologicalSpace S] [TopologicalSpace T] in
@[simp] theorem base_tube {V : Set A.B} {f : A.D → ℕ} {b : A.B} :
    (base b : Space A S T) ∈ tube V f ↔ b ∈ V := by
  simp [tube, foot]

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem row_tube {V : Set A.B} {f : A.D → ℕ} {d : A.D} {j : ℕ} {i : Option ℕ} :
    (row (d, j) i : Space A S T) ∈ tube V f ↔
      d.val ∈ V ∧ d ∈ A.active ∧ f d ≤ j := Iff.rfl

theorem open_tube {V : Set A.B} (hv : IsOpen V) {f : A.D → ℕ} (hf : Allowed A f) :
    IsOpen (tube V f : Set (Space A S T)) := by
  have ho : IsOpen (base ⁻¹' (tube V f : Set (Space A S T))) := by
    rwa [show base ⁻¹' (tube V f : Set (Space A S T)) = V by ext; simp]
  refine open_iff.mpr ⟨ho, ?_, ?_, fun _ hx ↦ base_tube.mpr hx.1,
    fun _ _ _ _ h ↦ h, tails_of_cut ho hf ?_⟩
  · rw [show left ⁻¹' (tube V f : Set (Space A S T)) = ∅ by ext; simp [tube]]
    exact isOpen_empty
  · rw [show right ⁻¹' (tube V f : Set (Space A S T)) = ∅ by ext; simp [tube]]
    exact isOpen_empty
  · exact fun _ hd hb _ hj _ ↦ row_tube.mpr ⟨base_tube.mp hb, hd, hj⟩

theorem has_tail {U : Set (Space A S T)} (h : IsOpen U)
    (d : A.D) (hd : d ∈ A.active) (hb : base d.val ∈ U) :
    ∃ n : ℕ, ∀ j ≥ n, ∀ i, row (d, j) i ∈ U := by
  obtain ⟨V, _, hv, n, hn⟩ := (open_iff.mp h).tails _ hb
  exact ⟨n, hn d hd hv (.inr rfl)⟩

end Space

end TopologyByExample.CoreCube
