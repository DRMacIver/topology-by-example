/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellContinuity
public import TopologyByExample.Theorems.CellLike.FacePullback

/-!
# Attaching maps over the next skeleton

Prescribe continuous maps on the new strict simplices.
Agreement with the old map on their faces suffices for a
continuous extension, since new interiors are disjoint.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights

namespace Cells

variable {P X : Type} [PartialOrder P] [Fintype P] [TopologicalSpace X] {n : ℕ}
  {f : Weights P → X}

theorem attach (hf : ContinuousOn f (Cells P n))
    (g : ∀ a : Fin (n + 1) →o P, StrictMono a → Geo (n + 1) → X)
    (hg : ∀ a ha, Continuous (g a ha))
    (he : ∀ a ha i z, g a ha (Geo.face i z) = f (affine a (Geo.face i z))) :
    ∃ u : Weights P → X, ContinuousOn u (Cells P (n + 1)) ∧ Set.EqOn u f (Cells P n) ∧
      ∀ (a : Fin (n + 1) →o P) ha z, u (affine a z) = g a ha z := by
  have exists_val (x : Weights P) : ∃ y : X, (x ∈ Cells P n → y = f x) ∧
      ∀ (a : Fin (n + 1) →o P) ha z, affine a z = x → y = g a ha z := by
    by_cases h : x ∈ Cells P n
    · refine ⟨f x, fun _ ↦ rfl, ?_⟩
      rintro a ha z rfl
      obtain ⟨i, w, rfl⟩ := ((old_iff ha).mp h).face
      exact (he a ha i w).symm
    by_cases hn : x ∈ Cells P (n + 1)
    · obtain ⟨a, ha, z, rfl⟩ := present_new hn h
      refine ⟨g a ha z, fun h' ↦ (h h').elim, ?_⟩
      intro b hb w e
      obtain ⟨rfl, rfl⟩ := presentation_eq ha hb e.symm h
      rfl
    · refine ⟨f x, fun _ ↦ rfl, ?_⟩
      rintro a ha z rfl
      exact (hn (simplex_mem a z)).elim
  choose u hu hu' using exists_val
  have ho : Set.EqOn u f (Cells P n) := fun x hx ↦ hu x hx
  have en (a : Fin (n + 1) →o P) (ha : StrictMono a) (z : Geo (n + 1)) :
      u (affine a z) = g a ha z := hu' _ a ha z rfl
  exact ⟨u, succ_continuousOn (hf.congr ho) (fun a ha ↦ (hg a ha).congr fun z ↦
    (en a ha z).symm), ho, en⟩

end Cells

end TopologyByExample.CellLike
