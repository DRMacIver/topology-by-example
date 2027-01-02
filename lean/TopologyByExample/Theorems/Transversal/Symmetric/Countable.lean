/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Axes
public import TopologyByExample.Theorems.Transversal.Symmetric.Support
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.AlphaFrechet

/-!
# Testing the seven selection properties on almost discrete spaces

Each local profile and each global profile occurs on the natural numbers
with a Hausdorff Fréchet–Urysohn topology having exactly one nonisolated
point. Keep the converging sets at the distinguished point furnished by
the countable support argument and isolate every other point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal

/-- The profile of a point becomes the global profile of a countable
Hausdorff Fréchet–Urysohn space with exactly one nonisolated point. -/
theorem almostDiscrete_point {X : Type*} [TopologicalSpace X] (x : X) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ (∀ k, @Space k ℕ t ↔ Selects k x) ∧
      (@FullTransversalDichotomy ℕ t ↔ FullAt x) ∧
      (@PartialTransversalDichotomy ℕ t ↔ PartialAt x) := by
  obtain ⟨t, a, B, hi, hc, hs, hf, hp⟩ := countable_point x
  let : TopologicalSpace ℕ := t
  have ho : ∀ b ≠ a, @IsOpen ℕ (focus a) {b} := fun _ hn hm ↦ (hn (Eq.symm hm)).elim
  have hn : ¬@IsOpen ℕ (focus a) {a} :=
    fun h ↦ hi ((h rfl B hc).of_sdiff (finite_singleton a))
  have he (S : Set ℕ) : @Converges ℕ (focus a) a (id '' S) ↔ Converges a S := by
    rw [image_id]
    exact focus_iff a S
  have he' (S : Set ℕ) : Converges a (id '' S) ↔ @Converges ℕ (focus a) a S := by
    rw [image_id]
    exact (focus_iff a S).symm
  have hF : @FullAt ℕ (focus a) a ↔ FullAt a :=
    ⟨fun h ↦ @FullAt.restrict ℕ ℕ (focus a) t a a id h injective_id he,
      fun h ↦ @FullAt.restrict ℕ ℕ t (focus a) a a id h injective_id he'⟩
  have hP : @PartialAt ℕ (focus a) a ↔ PartialAt a :=
    ⟨fun h ↦ @PartialAt.restrict ℕ ℕ (focus a) t a a id h injective_id he,
      fun h ↦ @PartialAt.restrict ℕ ℕ t (focus a) a a id h injective_id he'⟩
  refine ⟨focus a, focus_t2 a, focus_frechet a,
    @AlmostDiscreteSpace.mk ℕ (focus a) ⟨a, hn, ho⟩, fun k ↦ ?_,
    (@full_iff_at ℕ (focus a) a ho).trans (hF.trans hf),
    (@partial_iff_at ℕ (focus a) a ho).trans (hP.trans hp)⟩
  have hk : @Selects ℕ (focus a) k a ↔ Selects k a :=
    ⟨fun h ↦ @Selects.restrict ℕ ℕ (focus a) t k a a id h injective_id he,
      fun h ↦ @Selects.restrict ℕ ℕ t (focus a) k a a id h injective_id he'⟩
  exact (@space_iff_at ℕ (focus a) a ho k).trans (hk.trans (hs k))

/-- One countably infinite almost discrete Hausdorff Fréchet–Urysohn
space realizes the complete global profile of any space. -/
theorem almostDiscrete_model (X : Type*) [TopologicalSpace X] :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ (∀ k, @Space k ℕ t ↔ Space k X) ∧
      (@FullTransversalDichotomy ℕ t ↔ FullTransversalDichotomy X) ∧
      (@PartialTransversalDichotomy ℕ t ↔ PartialTransversalDichotomy X) := by
  obtain ⟨Z, _, z, hz, hf, hp⟩ := global_point X
  obtain ⟨t, h₂, hu, hd, hs, hF, hP⟩ := almostDiscrete_point z
  exact ⟨t, h₂, hu, hd, fun k ↦ (hs k).trans (hz k), hF.trans hf, hP.trans hp⟩

end TopologyByExample.Alpha.Transversal
