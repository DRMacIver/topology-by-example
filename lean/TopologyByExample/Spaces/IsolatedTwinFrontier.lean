/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinConstruction
public import TopologyByExample.Spaces.TwinPatchSample

/-!
# Deleted points accumulating on the retained sheet

In the original paired system the upper limits of the repeated
reserved list all lie in the closure of the retained points. None
of those upper limits is retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Filter Topology TwinPatches Cardinal

/-- The upper point at the marker code for a constant auxiliary label. -/
def opposite (t : Code) : scheduled.system.Space :=
  scheduled.system.point ((marker t).1, true)

theorem opposite_injective : Function.Injective opposite := by
  intro u v h
  apply marker_injective
  have he := congrArg scheduled.system.code h
  exact Prod.ext he rfl

theorem upper_branch (t : Code) :
    ∃ q, assignment (marker t).1 = some q ∧ ∀ n, q.child (true, n) ∈ range seed := by
  have hh : ¬(listing (stage t)).target.Countable := by
    rw [stage_eq, Request.target]
    simp only [repeated, seed, iInter_const]
    exact reserve_sample.choose_spec.2
  obtain ⟨q, hq, t', ht⟩ := assign_realises hh
  rw [stage_eq] at ht
  obtain ⟨_, i, -, hi, -⟩ := ht true
  exact ⟨q, hq, fun n ↦ ⟨i n, hi n⟩⟩

variable {A : Set Code} (ha : A ⊆ range reserve)

theorem opposite_omitted (t : Code) : opposite t ∉ (after ha).region := by
  rintro (h | h)
  · exact Bool.false_ne_true h.symm
  obtain ⟨d, hd⟩ := ha h
  exact reserve_not_apex d ⟨stage t, hd.symm⟩

theorem opposite_limit (t : Code) : opposite t ∈ closure (after ha).region := by
  obtain ⟨q, hq, hi⟩ := upper_branch t
  refine mem_closure_of_tendsto (scheduled.child_tendsto hq true)
    (Eventually.of_forall fun n ↦ ?_)
  obtain ⟨i, he⟩ := hi n
  change scheduled.system.point (q.child (true, n)) ∈ (after ha).region
  rw [← he]
  exact Or.inl rfl

theorem after_boundary : ¬(closure (after ha).region \ (after ha).region).Countable := by
  intro hc
  have ht : (range opposite).Countable := hc.mono (by
    rintro _ ⟨t, rfl⟩
    exact ⟨opposite_limit ha t, opposite_omitted ha t⟩)
  exact aleph0_lt_continuum.not_ge
    ((mk_range_eq _ opposite_injective |>.trans code_size).symm.trans_le ht.le_aleph0)

end TopologyByExample.IsolatedTwins
