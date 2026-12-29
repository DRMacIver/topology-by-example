/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.DifferencePairs
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.DifferenceRows
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.SelectionImages

/-!
# Borel ω-selection fails to be hereditary under CH

Use the marked tower with zero as an extra shift. Retain pairs whose
differences include the marked infinite tower while avoiding all marked
finite supports. These pairs defeat even finite selections on the subspace.
The full set of translates has single selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open GammaPair MichaelTower MichaelModification SelectionPrinciples SelectionAndReals

private theorem anchored {X : Type} [TopologicalSpace X] [Nonempty X] (hg : OmegaGamma X)
    {r : X → ℝ} (hr : Continuous r) : OmegaGamma ↥(insert (0 : ℝ) (range r)) := by
  let R := insert (0 : ℝ) (range r)
  let g (b : Bool) (x : X) : R :=
    if b then ⟨r x, Or.inr (mem_range_self x)⟩ else ⟨0, Or.inl rfl⟩
  refine hg.of_countable_images g (fun b ↦ ?_) (fun z ↦ ?_)
  · cases b
    · exact continuous_const
    exact hr.subtype_mk _
  obtain ⟨z, hz⟩ := z
  rcases hz with rfl | ⟨x, rfl⟩
  · exact ⟨false, Classical.arbitrary X, rfl⟩
  exact ⟨true, x, rfl⟩

/-- A subset of a set with single Borel ω-selection may fail even
finite Borel ω-selection, assuming CH. -/
theorem heredity_failure (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ X Y : Set ℝ, Y ⊆ X ∧ SelectionS1 (Rows X) (Rows X) ∧
      ¬ SelectionSfin (Rows Y) (Rows Y) := by
  obtain ⟨x, hι, hx, hl⟩ := long_tower hCH
  let : Nonempty (Tower x) := ⟨spike x ⊥⟩
  let g : Tower x → ℝ := mark ∘ out
  let R := insert (0 : ℝ) (range g)
  have hg : OmegaGamma R := anchored (gamma hι hx)
    (show Continuous g from mark_embedding.continuous.comp continuous_out)
  obtain ⟨A⟩ := arrangement hCH R
  let r (i : OmegaOne) := mark (bits (x i))
  have hr (i) : r i ∈ R := Or.inr ⟨spike x i, rfl⟩
  have hs (i) : r i ∉ forbidden := fun h ↦
    bits_not_mem (hx.infinite i) (mark_embedding.injective.mem_set_image.mp h)
  obtain ⟨Y, hY, hy, hp⟩ := A.realize_pairs (Or.inl rfl) r hr (fun i ↦ mark_pos _) hs
  refine ⟨A.points, Y, hY, A.selected hg, no_finite hy fun f ↦ ?_⟩
  obtain ⟨i, hi⟩ := hl f
  obtain ⟨z, hz, y, hy', he⟩ := hp i
  refine ⟨⟨z, hz⟩, ⟨y, hy'⟩, fun n ↦ ?_⟩
  change z - y ∈ test n (f n)
  rw [he]
  exact late_test hi n

/-- TBE-OP-3031 fails under CH. -/
theorem not_single_hereditary (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ S1BorelOmegaOmegaHereditary := by
  obtain ⟨X, Y, hs, hx, hy⟩ := heredity_failure hCH
  exact fun h ↦ hy (finite_of_one (h X Y hs hx))

/-- TBE-OP-3752 fails under CH. -/
theorem not_finite_hereditary (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ SfinBorelOmegaOmegaHereditary := by
  obtain ⟨X, Y, hs, hx, hy⟩ := heredity_failure hCH
  exact fun h ↦ hy (h X Y hs (finite_of_one hx))

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
