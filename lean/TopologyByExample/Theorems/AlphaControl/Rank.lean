/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Patches

/-!
# Two low Borel classes and continuous reductions

Use Baire space as the source of reductions throughout. Completeness
combines an upper bound with the assertion that every set in the class
on Baire space is the continuous preimage of the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Control

variable {Y Z T : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace T]

/-- A countable union of closed sets. -/
def FSigma (A : Set Y) : Prop :=
  ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ A = ⋃ n, C n

/-- A countable intersection of countable unions of closed sets. -/
def FSigmaDelta (A : Set Y) : Prop :=
  ∃ C : ℕ → Set Y, (∀ n, FSigma (C n)) ∧ A = ⋂ n, C n

/-- A continuous reduction of one membership problem to another. -/
def Reduces (A : Set Y) (B : Set Z) : Prop :=
  ∃ g : Y → Z, Continuous g ∧ A = g ⁻¹' B

/-- Every Fσ subset of Baire space reduces to this set. -/
def FSigmaHard (B : Set Z) : Prop :=
  ∀ A : Set Param, FSigma A → Reduces A B

/-- Every Fσδ subset of Baire space reduces to this set. -/
def FSigmaDeltaHard (B : Set Z) : Prop :=
  ∀ A : Set Param, FSigmaDelta A → Reduces A B

/-- Fσ-completeness under continuous reductions from Baire space. -/
def FSigmaComplete (B : Set Z) : Prop := FSigma B ∧ FSigmaHard B

/-- Fσδ-completeness under continuous reductions from Baire space. -/
def FSigmaDeltaComplete (B : Set Z) : Prop := FSigmaDelta B ∧ FSigmaDeltaHard B

variable {A : Set Y} {B : Set Z} {D : Set T}

/-- Reductions compose. -/
theorem Reduces.trans (h : Reduces A B) (k : Reduces B D) : Reduces A D := by
  obtain ⟨g, hg, rfl⟩ := h
  obtain ⟨f, hf, rfl⟩ := k
  exact ⟨f ∘ g, hf.comp hg, rfl⟩

/-- Reductions commute with complementation. -/
theorem Reduces.compl (h : Reduces A B) : Reduces Aᶜ Bᶜ := by
  obtain ⟨g, hg, rfl⟩ := h
  exact ⟨g, hg, rfl⟩

/-- Fσ sets pull back along reductions. -/
theorem Reduces.fSigma (h : Reduces A B) (hb : FSigma B) : FSigma A := by
  obtain ⟨g, hg, rfl⟩ := h
  obtain ⟨C, hc, rfl⟩ := hb
  exact ⟨fun n ↦ g ⁻¹' C n, fun n ↦ (hc n).preimage hg, preimage_iUnion⟩

/-- Fσδ sets pull back along reductions. -/
theorem Reduces.fSigmaDelta (h : Reduces A B) (hb : FSigmaDelta B) : FSigmaDelta A := by
  obtain ⟨g, hg, rfl⟩ := h
  obtain ⟨C, hc, rfl⟩ := hb
  exact ⟨fun n ↦ g ⁻¹' C n, fun n ↦ Reduces.fSigma ⟨g, hg, rfl⟩ (hc n), preimage_iInter⟩

/-- All closed sets are Fσ. -/
theorem FSigma.of_closed (h : IsClosed A) : FSigma A :=
  ⟨fun _ ↦ A, fun _ ↦ h, (iUnion_const A).symm⟩

/-- A closed representation with two indices witnesses the Fσδ upper bound. -/
theorem FSigmaDelta.of_closed
    (h : ∃ C : ℕ → ℕ → Set Y, (∀ i j, IsClosed (C i j)) ∧ A = ⋂ i, ⋃ j, C i j) :
    FSigmaDelta A := by
  obtain ⟨C, hc, rfl⟩ := h
  exact ⟨fun i ↦ ⋃ j, C i j, fun i ↦ ⟨C i, hc i, rfl⟩, rfl⟩

/-- Fσδ sets admit a two-index closed representation. -/
theorem FSigmaDelta.closed_representation (h : FSigmaDelta A) :
    ∃ C : ℕ → ℕ → Set Y, (∀ i j, IsClosed (C i j)) ∧ A = ⋂ i, ⋃ j, C i j := by
  obtain ⟨C, hc, rfl⟩ := h
  choose K hk he using hc
  exact ⟨K, hk, congrArg iInter (funext he)⟩

/-- Fσδ sets are closed under intersections. -/
theorem FSigmaDelta.inter {B : Set Y} (h : FSigmaDelta A) (k : FSigmaDelta B) :
    FSigmaDelta (A ∩ B) := by
  obtain ⟨C, hc, rfl⟩ := h
  obtain ⟨D, hd, rfl⟩ := k
  let E (n : ℕ) := if Even n then C (n / 2) else D (n / 2)
  refine ⟨E, fun n ↦ ?_, ?_⟩
  · unfold E
    split
    · exact hc _
    exact hd _
  ext y
  constructor
  · rintro ⟨hy, hz⟩
    refine mem_iInter.mpr fun n ↦ ?_
    unfold E
    split
    · exact mem_iInter.mp hy _
    exact mem_iInter.mp hz _
  intro hy
  refine ⟨mem_iInter.mpr fun n ↦ ?_, mem_iInter.mpr fun n ↦ ?_⟩
  · simpa [E] using mem_iInter.mp hy (2 * n)
  simpa [E, show (2 * n + 1) / 2 = n by omega] using mem_iInter.mp hy (2 * n + 1)

end TopologyByExample.Alpha.Control
