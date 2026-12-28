/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGrading
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Reversing the well-order gives hereditary Lindelöfness

Within each ordinary basic patch, the cover member with the largest grade suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Graded

variable {I : Type} [LinearOrder I] {a : Branch → I}

theorem hl [WellFoundedLT Iᵒᵈ] (a : Branch → I) :
    HereditarilyLindelofSpace (Graded a) := by
  classical
  refine ⟨fun A _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} W hw h ↦ ?_⟩
  choose i hi using fun x : A ↦ mem_iUnion.mp (h x.property)
  have patch (x : A) : ∃ B : countableBasis Branch, x.val.val ∈ B.val ∧
      ∀ y : A, y.val.val ∈ B.val → a y.val.val ≤ a x.val.val → y.val ∈ W (i x) := by
    obtain ⟨U, hu, hx, hs⟩ := open_iff.mp (hw (i x)) _ (hi x)
    obtain ⟨B, hb, hbx, hbu⟩ :=
      (isBasis_countableBasis Branch).exists_subset_of_mem_open hx hu
    exact ⟨⟨B, hb⟩, hbx, fun y hy hle ↦ hs y.val (hbu hy) hle⟩
  choose B hb hs using patch
  let rank (x : A) := OrderDual.toDual (a x.val.val)
  have best (b : range B) : ∃ x : A, B x = b.val ∧
      ∀ y : A, B y = b.val → a y.val.val ≤ a x.val.val := by
    let P := {x | B x = b.val}
    have hne : P.Nonempty := b.property
    obtain ⟨x, hx, he⟩ := wellFounded_lt.min_mem (rank '' P) (hne.image rank)
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    change rank x ≤ rank y
    rw [he]
    exact WellFoundedLT.min_le (mem_image_of_mem _ hy)
  choose p hp ht using best
  refine ⟨range (i ∘ p), countable_range _, fun y hy ↦ ?_⟩
  let x : A := ⟨y, hy⟩
  let b : range B := ⟨B x, mem_range_self _⟩
  refine mem_iUnion₂.mpr ⟨i (p b), mem_range_self (f := i ∘ p) b, hs _ x ?_ (ht b x rfl)⟩
  rw [hp]
  exact hb x

end Graded

end TopologyByExample.RankedTrace
