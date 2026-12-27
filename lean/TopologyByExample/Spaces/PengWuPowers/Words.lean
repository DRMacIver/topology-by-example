/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Group

/-!
# Finite words in finite powers

Combine the supports of finitely many words. Viewed by rows, a tuple is a finite sum
of scalar columns times vector coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

variable {n k : ℕ}

/-- Vector-valued word on a specified set of columns. -/
def value (n : ℕ) (s : Finset Ω) (f : Ω → Fin k → coeff) (a : Ω) : Fin k → ℝ :=
  ∑ b ∈ s, column n b a • sample (f b) a

namespace Blocks

variable {B : Blocks n}

/-- View a tuple of group elements as a matrix with rows indexed by countable ordinals. -/
def rows (x : Fin k → B.group) : Ω → Fin k → ℝ := fun a i ↦ (x i).val a

theorem rows_embedding : IsEmbedding (rows (B := B) (k := k)) := by
  let e : (Fin k → Ω → ℝ) ≃ₜ (Ω → Fin k → ℝ) :=
    { toFun := fun x a i ↦ x i a
      invFun := fun y i a ↦ y a i
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun a ↦ continuous_pi fun i ↦
        (continuous_apply a).comp (continuous_apply i)
      continuous_invFun := continuous_pi fun i ↦ continuous_pi fun a ↦
        (continuous_apply i).comp (continuous_apply a) }
  have hv : IsEmbedding (Pi.map (fun _ : Fin k ↦ (Subtype.val : B.group → Ω → ℝ))) :=
    .piMap fun _ ↦ .subtypeVal
  exact e.isEmbedding.comp hv

theorem word (x : Fin k → B.group) :
    ∃ (s : Finset Ω) (f : Ω → Fin k → coeff), (∀ b ∈ s, b ∈ B.selected) ∧
      ∀ t : Finset Ω, s ⊆ t → ∀ a, rows x a = value n t f a := by
  choose s g hs hg using fun i ↦ (x i).property
  refine ⟨Finset.univ.biUnion s, fun b i ↦ g i b, ?_, ?_⟩
  · intro b hb
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hb
    exact hs i b hi
  intro t ht a
  funext i
  rw [value, Finset.sum_apply]
  exact hg i t (fun b hb ↦ ht (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, hb⟩)) a

theorem not_separable_power (B : Blocks n) (hk : 0 < k) :
    ¬SeparableSpace (Fin k → B.group) := by
  intro h
  let i : Fin k := ⟨0, hk⟩
  have hs : Function.Surjective (fun x : Fin k → B.group ↦ x i) := fun x ↦ ⟨fun _ ↦ x, rfl⟩
  exact B.not_separable (hs.denseRange.separableSpace (continuous_apply i))

end Blocks

end TopologyByExample.PengWuPowers
