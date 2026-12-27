/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTailPartition
public import TopologyByExample.Theorems.Paracompactness

/-!
# Countable covers of stabilising test sequences

A decreasing sequence of closed cofinal sets has no decreasing
open expansion with empty intersection of the closures.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

variable {D} {e : OmegaOne ↪ D.Y}

theorem Stabilises.no_countablyParacompact (hs : D.Stabilises e) :
    ¬ CountablyParacompactSpace D.Space := by
  intro h
  obtain ⟨f, hf⟩ := unbounded_colours
  let F (n : ℕ) := (tip : D.Y → D.Space) '' (e '' {y | n ≤ f y})
  have hc (n) : IsClosed (F n) := D.tips_closed _
  have ha : Antitone F := fun _ _ h ↦ image_mono (image_mono (fun _ he ↦ le_trans h he))
  have ht : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨_, ⟨y, _, rfl⟩, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨_, ⟨z, h, rfl⟩, he⟩ := mem_iInter.mp hx (f y + 1)
    obtain rfl := e.injective (D.tip_injective he)
    exact Nat.not_succ_le_self _ h
  obtain ⟨G, hg, hle, _, he⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hc ha ht
  have hl (n : ℕ) (y : OmegaOne) (hy : f y = n) : tip (e y) ∈ G n :=
    hle n (mem_image_of_mem _ (mem_image_of_mem e (show y ∈ {z | n ≤ f z} from hy.ge)))
  choose a hh using fun n ↦ hs.closure_tail (hf n) (hg n) (hl n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨z, hz⟩ := exists_gt b
  have hm : tip (e z) ∈ ⋂ n, closure (G n) :=
    mem_iInter.mpr fun n ↦ hh n z ((hb (mem_range_self n)).trans_lt hz)
  exact he.subset hm

end TopologyByExample.FiniteTests.Data
