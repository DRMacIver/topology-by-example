/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Operators.CocountableDensity
import Mathlib.Tactic.TypeStar

/-!
# Cantor copies and complete Baireness in co-countable extensions

The original space is closed, with the complement a union of clopen
copies of a second space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

namespace CocountableCopyFamily

variable {Y ι : Type*} [TopologicalSpace Y] [Nonempty ι] {b : X → Y} {f : ι → N → Y}

/-- Complete Baireness is equivalent to complete Baireness of both spaces. -/
theorem completelyBaire_iff (h : CocountableCopyFamily b f) :
    CompletelyBaire Y ↔ CompletelyBaire X ∧ CompletelyBaire N := by
  refine ⟨fun hy ↦ ⟨hy.of_closedEmbedding h.base,
    hy.of_openEmbedding (h.opened (Classical.arbitrary ι))⟩, ?_⟩
  rintro ⟨hx, hn⟩
  refine CompletelyBaire.of_open_outside h.base.isEmbedding hx fun y hy ↦ ?_
  obtain ⟨i, hi⟩ := (h.cover y).resolve_left hy
  exact ⟨_, hi, (h.opened i).isOpen_range,
    (CompletelyBaire.invariant (h.opened i).isEmbedding.toHomeomorph).mp hn⟩

/-- A Cantor copy occurs exactly when one of the two spaces contains one. -/
theorem containsCantor_iff (h : CocountableCopyFamily b f) :
    ContainsCantorSet Y ↔ ContainsCantorSet X ∨ ContainsCantorSet N := by
  refine ⟨?_, fun hu ↦ hu.elim (fun hx ↦ hx.embedding h.base.isEmbedding)
    (fun hn ↦ hn.embedding (h.opened (Classical.arbitrary ι)).isEmbedding)⟩
  rintro ⟨g, hg⟩
  refine or_iff_not_imp_right.mpr fun hn ↦ ContainsCantorSet.of_subset_range
    h.base.isEmbedding hg fun x ↦ ?_
  by_contra hx
  obtain ⟨i, hi⟩ := (h.cover (g x)).resolve_left hx
  exact hn (ContainsCantorSet.of_open_trace (h.opened i) hg ⟨x, hi⟩)

end CocountableCopyFamily

namespace CocountableExtension

/-- Complete Baireness of the co-countable extension. -/
theorem completelyBaire_iff :
    CompletelyBaire (CocountableExtension X N) ↔ CompletelyBaire X ∧ CompletelyBaire N :=
  clopenCopies.completelyBaire_iff

/-- Cantor copies in the co-countable extension. -/
theorem containsCantor_iff :
    ContainsCantorSet (CocountableExtension X N) ↔ ContainsCantorSet X ∨ ContainsCantorSet N :=
  clopenCopies.containsCantor_iff

end CocountableExtension

namespace PrivateCocountableExtension

variable [Nonempty X]

/-- Complete Baireness of the private co-countable extension. -/
theorem completelyBaire_iff :
    CompletelyBaire (PrivateCocountableExtension X N) ↔ CompletelyBaire X ∧ CompletelyBaire N :=
  clopenCopies.completelyBaire_iff

/-- Cantor copies in the private co-countable extension. -/
theorem containsCantor_iff :
    ContainsCantorSet (PrivateCocountableExtension X N) ↔
      ContainsCantorSet X ∨ ContainsCantorSet N :=
  clopenCopies.containsCantor_iff

end PrivateCocountableExtension

end TopologyByExample
