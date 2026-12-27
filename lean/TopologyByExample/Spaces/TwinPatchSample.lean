/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSplitSelection

/-!
# Varying one constant label

The same countable list of reserved points can be used with
continuum many constant labels. Every resulting branch converges
inside the closure of that list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter Topology TopologicalSpace Cardinal BernsteinRecursion

theorem reserve_sample : ∃ u : ℕ → Code, (∀ n, u n ∈ range reserve) ∧
    ¬(closure (range u)).Countable := by
  have hu : ¬(range reserve).Countable := fun e ↦ aleph0_lt_continuum.not_ge
    ((mk_range_eq _ reserve_injective |>.trans cardinal_index).symm.trans_le e.le_aleph0)
  have hn : Nonempty (range reserve) := (ne_empty_iff_nonempty.mp
    (show range reserve ≠ ∅ from fun h ↦ hu (h.symm ▸ countable_empty))).to_subtype
  obtain ⟨u, hh⟩ := exists_dense_seq (range reserve)
  refine ⟨fun n ↦ (u n).val, fun _ ↦ (u _).property, fun hc ↦ hu (hc.mono ?_)⟩
  intro x hx
  exact map_mem_closure continuous_subtypeVal (hh (⟨x, hx⟩ : range reserve))
    (fun _ h ↦ by obtain ⟨i, rfl⟩ := h; exact mem_range_self i)

/-- A countable sample of isolated points on the first slice. -/
def seed (n : ℕ) : Point := (reserve_sample.choose n, false)

/-- Repetition of the common sample, labelled by a single code. -/
def repeated (t : Code) : Request := fun _ i ↦ (seed i, t)

/-- The stage processing a given constant label. -/
def stage (t : Code) : Index := listing.symm (repeated t)

/-- The first twin added in response to this request. -/
def marker (t : Code) : Point := (apex (stage t), false)

theorem stage_eq (t : Code) : listing (stage t) = repeated t :=
  listing.apply_symm_apply _

theorem marker_injective : Function.Injective marker := by
  intro s t h
  have he : repeated s = repeated t :=
    listing.symm.injective (apex_injective (congrArg (fun x : Point ↦ x.1) h))
  exact congrArg (fun r : Request ↦ (r 0 0).2) he

theorem marker_away (t : Code) : marker t ∉ range seed := by
  rintro ⟨n, hn⟩
  obtain ⟨d, hd⟩ := reserve_sample.choose_spec.1 n
  exact reserve_not_apex d ⟨stage t, ((congrArg Prod.fst hn).symm.trans hd.symm)⟩

theorem request_branch (t : Code) :
    ∃ q, assignment (marker t).1 = some q ∧ ∀ n, q.child (false, n) ∈ range seed := by
  have hh : ¬(listing (stage t)).target.Countable := by
    rw [stage_eq, Request.target]
    simp only [repeated, seed, iInter_const]
    exact reserve_sample.choose_spec.2
  obtain ⟨q, hq, t', ht⟩ := assign_realises hh
  rw [stage_eq] at ht
  obtain ⟨_, i, -, hi, -⟩ := ht false
  exact ⟨q, hq, fun n ↦ ⟨i n, hi n⟩⟩

end TopologyByExample.TwinPatches
