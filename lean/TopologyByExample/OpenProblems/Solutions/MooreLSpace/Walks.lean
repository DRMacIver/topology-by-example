/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface

/-!
# Walks on the countable ordinals and the lower trace

We fix a C-sequence on `Ω = ω₁`: `cSeq α` consists of `⊥` and the running maxima of an
enumeration of the ordinals below `α`. It lies below `α` (for `⊥ < α`), is cofinal in `α`, and
meets every initial segment `Iio γ`, `γ < α`, in a finite set. The walk from `β` down to `α < β`
steps to `step α β`, the least element of `cSeq β` that is at least `α`. The lower trace
`lowerTrace α β` collects, along the walk, the maxima `maxBelow α β` of `cSeq β` below `α`,
keeping only those not exceeded later; it satisfies `LowerTraceAxioms`.

## Main results

* `lowerTrace_of_lt`: the unfolding equation of `lowerTrace`.
* `lowerTraceAxioms`: the lower trace satisfies `LowerTraceAxioms`.
* `coherentFTO_coherentSeq`: the library's coherent sequence satisfies `CoherentFTO`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

open TopologyByExample.OmegaOne

/-- The library's coherent sequence satisfies the interface. -/
theorem coherentFTO_coherentSeq : CoherentFTO coherentSeq :=
  ⟨finite_coherentSeq_le, fun _ _ h ↦ finite_coherentSeq_ne h⟩

/-- A C-sequence: `⊥` together with the running maxima of an enumeration of `Iio α`. -/
noncomputable def cSeq (α : Ω) : Set Ω :=
  insert ⊥ (range fun n : ℕ ↦ (Finset.range (n + 1)).sup' (by simp) (fun j ↦ enumIio α j))

/-- The C-sequence of `α` lies below `α`, for `⊥ < α`. -/
theorem cSeq_subset {α : Ω} (hα : ⊥ < α) : cSeq α ⊆ Iio α :=
  sorry

/-- The C-sequence of `β` is cofinal below `β`. -/
theorem exists_cSeq_ge {α β : Ω} (h : α < β) : ∃ c ∈ cSeq β, α ≤ c :=
  sorry

/-- The C-sequence of `α` meets each initial segment `Iio γ`, `γ < α`, in a finite set. -/
theorem finite_cSeq_inter {α γ : Ω} (h : γ < α) : (cSeq α ∩ Iio γ).Finite :=
  sorry

/-- `⊥` belongs to every C-sequence. -/
theorem bot_mem_cSeq (α : Ω) : ⊥ ∈ cSeq α := mem_insert _ _

/-- One step of the walk from `β` down to `α`: `min (C β \ α)`. -/
noncomputable def step (α β : Ω) : Ω := sInf {c ∈ cSeq β | α ≤ c}

/-- A step of the walk goes strictly down. -/
theorem step_lt {α β : Ω} (h : α < β) : step α β < β :=
  sorry

/-- A step of the walk towards `α` does not go below `α`. -/
theorem le_step {α β : Ω} (h : α < β) : α ≤ step α β :=
  sorry

/-- `max (C β ∩ α)` (for `⊥ < α`; junk value `⊥` otherwise). -/
noncomputable def maxBelow (α β : Ω) : Ω := sSup (cSeq β ∩ Iio α)

/-- The lower trace of the walk from `β` to `α`, by well-founded recursion on `β`. -/
noncomputable def lowerTrace : Ω → Ω → Finset Ω := fun α ↦
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      have hs : step α β < β := step_lt h
      insert (maxBelow α β) ((rec (step α β) hs).filter (maxBelow α β ≤ ·))
    else ∅

/-- The unfolding equation of the lower trace. -/
theorem lowerTrace_of_lt {α β : Ω} (h : α < β) :
    lowerTrace α β =
      insert (maxBelow α β) ((lowerTrace α (step α β)).filter (maxBelow α β ≤ ·)) :=
  sorry

/-- The least element of the lower trace is `maxBelow α β`. -/
theorem min_lowerTrace {α β : Ω} (hα : ⊥ < α) (h : α < β) :
    ∀ x ∈ lowerTrace α β, maxBelow α β ≤ x :=
  sorry

/-- The lower trace satisfies the interface. -/
theorem lowerTraceAxioms : LowerTraceAxioms lowerTrace :=
  sorry

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
