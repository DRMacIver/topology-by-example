/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Inducing
public import TopologyByExample.Theorems.Transversal.Inducing.Bounded
public import TopologyByExample.Theorems.AlphaJoins.Overlap
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Full transversals in common refinements

Each topology sees the same full transversals. Its cofinite-capture
ideal is therefore tall. Intersect those ideals using the bounds on
the number of topologies and on the number failing α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Cardinal hiding univ
open CardinalCharacteristics Transversal TallIdeal

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X}
    {T : I → TopologicalSpace X} {s : ℕ → Set X}

theorem JointConvergence.hasFull (h : JointConvergence x T) (ht : HasFull x s) (i : I) :
    @HasFull X (T i) x s := by
  intro t hsub hi
  obtain ⟨A, ha, he⟩ := ht t hsub hi
  exact ⟨A, (h _).mp ha i, he⟩

private theorem capture_of_tall (h : Tall (rowIdeal .cofinite x s)) :
    ∃ A, Converges x A ∧ Captures s A .half := by
  obtain ⟨K, -, hi, B, hb, ht⟩ := h univ infinite_univ
  exact ⟨B, hb, hi.mono fun n hn ↦ ht n hn⟩

/-- The full dichotomy survives the common refinement of fewer than
𝔟 topologies if fewer than 𝔥 fail α₁. -/
theorem JointConvergence.fullAt (h : JointConvergence x T) (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    (hf : ∀ i, @FullAt X (T i) x) : FullAt x := by
  intro s hs hd ht
  apply capture_of_tall
  refine h.tall hi hh hs fun i ↦ ?_
  have hf' := h.hasFull ht i
  have hs' := h.rows hs i
  let := T i
  exact HasFull.tall_subrows hf' hs' (fun _ ↦ Subset.rfl) fun e he hr ↦
    hf i (s ∘ e) hr fun _ _ hn ↦ hd (he.ne hn)

/-- The same bound works with unrestricted overlaps. -/
theorem JointConvergence.unrestrictedFullAt (h : JointConvergence x T)
    (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    (hf : ∀ i, @UnrestrictedFullAt X (T i) x) : UnrestrictedFullAt x := by
  intro s hs ht
  apply capture_of_tall
  refine h.tall hi hh hs fun i ↦ ?_
  have hf' := h.hasFull ht i
  have hs' := h.rows hs i
  let := T i
  exact HasFull.tall_subrows hf' hs' (fun _ ↦ Subset.rfl)
    fun e _ ↦ hf i (s ∘ e)

end TopologyByExample.Alpha
