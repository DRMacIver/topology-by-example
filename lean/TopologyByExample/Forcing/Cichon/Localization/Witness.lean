/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.RandomStep
public import TopologyByExample.Forcing.Cichon.Localization.Shrink

/-!
# A readable witness to failure of null inclusion

Starting from Cantor space, choose nested clopens retaining positive
intersection with the kernel. The m-th choice fixes bit m and one hit at
a stage at least m. Compactness gives a point satisfying all these choices.
Its bits are computed by the recursion, so they are readable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open MeasureTheory Set TopologicalSpace

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random Point

attribute [local instance] countable_bases

/-- Successive clopen refinements for the challenge and candidate null bound. -/
def branch (x z : ℕ → ℕ) : ℕ → Clopens Bits
  | 0 => ⊤
  | m + 1 => candidate x m (branch x z m) (pick x z m (branch x z m))

/-- Pair chosen when deciding bit m. -/
def selected (x z : ℕ → ℕ) (m : ℕ) : ℕ := pick x z m (branch x z m)

/-- The sequence of chosen bits, in the Baire-space convention for coding Cantor reals. -/
def witness (x z : ℕ → ℕ) (m : ℕ) : ℕ := (selected x z m).unpair.2

theorem branch_pos {x z : ℕ → ℕ} (h : ¬ Localized x (response z)) (m : ℕ) :
    0 < μ.real (kernel z ∩ branch x z m) := by
  induction m with
  | zero => simpa [branch] using kernel_pos z
  | succ m ih => exact (pick_spec h m _ ih).2

theorem branch_point {x z : ℕ → ℕ} (h : ¬ Localized x (response z)) :
    ∃ y, y ∈ kernel z ∧ ∀ m, y ∈ branch x z m := by
  let t (m : ℕ) := kernel z ∩ branch x z m
  have hsub (m : ℕ) : t (m + 1) ⊆ t m := fun _ hw ↦ ⟨hw.1, hw.2.1.1⟩
  have hc (m : ℕ) : IsClosed (t m) :=
    (isClosed_iInter fun _ ↦ (strip_clopen _ _ _).compl.isClosed).inter (branch x z m).isClosed
  have hn (m : ℕ) : (t m).Nonempty := nonempty_of_measureReal_ne_zero (branch_pos h m).ne'
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed t hsub hn
    (hc 0).isCompact hc
  exact ⟨y, (mem_iInter.mp hy 0).1, fun m ↦ (mem_iInter.mp hy m).2⟩

theorem witness_spec {x z : ℕ → ℕ} (h : ¬ Localized x (response z)) :
    Visits (challengeCode x) (bits (witness x z)) ∧ ¬ Visits z (bits (witness x z)) := by
  obtain ⟨y, hy, hb⟩ := branch_point h
  have he : bits (witness x z) = y := funext fun m ↦ Eq.symm (hb (m + 1)).2
  rw [he]
  refine ⟨fun m ↦ ?_, kernel_not_visits hy⟩
  refine ⟨stage (selected x z m), (pick_spec h m _ (branch_pos h m)).1, ?_⟩
  rw [challengeCode, region_eventCode]
  exact (hb (m + 1)).1.2

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_branch (x z : RealName B) (m : ℕ) :
    Readable fun w ↦ branch (real w x) (real w z) m := by
  induction m with
  | zero => exact Readable.const _
  | succ m ih =>
    refine ih.bind (fun C w ↦ candidate (real w x) m C (pick (real w x) (real w z) m C)) ?_
    intro C
    exact (readable_pick x z m C).bind (fun t w ↦ candidate (real w x) m C t)
      (readable_candidate x m C)

theorem readable_witness (x z : RealName B) (m : ℕ) :
    Readable fun w ↦ witness (real w x) (real w z) m := by
  have h := (readable_branch x z m).bind
    (fun C w ↦ pick (real w x) (real w z) m C) (readable_pick x z m)
  exact h.map (fun t ↦ t.unpair.2)

end TopologyByExample.Forcing.Cichon.Localization
