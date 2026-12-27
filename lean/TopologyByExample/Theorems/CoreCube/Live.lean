/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Data
public import TopologyByExample.Theorems.CoreCube.Rows

/-!
# Infinite specialization chains and embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem live_map {f : X → Y} (hf : IsEmbedding f) {x : X} (h : Live x) :
    Live (f x) := by
  obtain ⟨g, rfl, hg⟩ := h
  exact ⟨f ∘ g, rfl, fun n ↦ ⟨(hg n).1.map hf.continuous, hf.injective.ne (hg n).2⟩⟩

theorem rich_map {f : X → Y} (hf : IsEmbedding f) {x : X} (h : Rich x) :
    Rich (f x) := by
  obtain ⟨y, z, hy, hz, hyz, hzy, ly, lz⟩ := h
  exact ⟨f y, f z, hy.map hf.continuous, hz.map hf.continuous,
    mt hf.isInducing.specializes_iff.mp hyz, mt hf.isInducing.specializes_iff.mp hzy,
    live_map hf ly, live_map hf lz⟩

theorem live_iff (e : X ≃ₜ Y) (x : X) : Live (e x) ↔ Live x :=
  ⟨fun h ↦ by simpa using live_map e.symm.isEmbedding h, live_map e.isEmbedding⟩

theorem rich_iff (e : X ≃ₜ Y) (x : X) : Rich (e x) ↔ Rich x :=
  ⟨fun h ↦ by simpa using rich_map e.symm.isEmbedding h, rich_map e.isEmbedding⟩

/-- Closedness ensures that every specialization chain from the image stays there. -/
theorem not_live_of_closed {f : X → Y} (hf : IsClosedEmbedding f)
    (h : ¬ ∃ y : ℕ → X, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1)) (x : X) :
    ¬ Live (f x) := by
  rintro ⟨y, h0, hy⟩
  have hm : ∀ n, y n ∈ range f := by
    intro n
    induction n with
    | zero => exact ⟨x, h0.symm⟩
    | succ n ih => exact (hy n).1.mem_closed hf.isClosed_range ih
  choose z hz using hm
  apply h
  refine ⟨z, fun n ↦ ⟨hf.isInducing.specializes_iff.mp ?_, fun he ↦ (hy n).2 ?_⟩⟩
  · simpa only [hz] using (hy n).1
  · rw [← hz n, ← hz (n + 1), he]

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Restrictions on the specialization order needed to recognize the rows. -/
structure ChainData (A : Design) (S T : Type) [TopologicalSpace S] [TopologicalSpace T] :
    Prop where
  /-- Off the sites every point is maximal or has branching infinite chains. -/
  off : ∀ b ∉ A.D, (∀ y, b ⤳ y → b = y) ∨ Rich b
  /-- No infinite strict specialization chain in the first attachment. -/
  first : ¬ ∃ y : ℕ → S, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1)
  /-- No infinite strict specialization chain in the second attachment. -/
  second : ¬ ∃ y : ℕ → T, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1)

theorem row_live (r : A.Index) (n : ℕ) : Live (row r (some n) : Space A S T) := by
  refine ⟨fun m ↦ row r (some (n + m)), rfl, fun m ↦ ⟨row_specializes.mpr ?_, ?_⟩⟩
  · exact Nat.le_succ (n + m)
  · simp

theorem leaf_not_live (r : A.Index) : ¬ Live (row r none : Space A S T) := by
  rintro ⟨f, h0, hf⟩
  have hs := (hf 0).1
  rw [h0] at hs
  obtain ⟨j, he, hj⟩ := above_row hs
  cases j with
  | none => exact (hf 0).2 (h0.trans he.symm)
  | some => exact hj

end Space

end TopologyByExample.CoreCube
