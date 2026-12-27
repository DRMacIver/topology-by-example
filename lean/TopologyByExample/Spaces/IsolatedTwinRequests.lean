/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinSelection

/-!
# Using the lower side of a paired request

The constant label and doubled rows ensure that the lower branch
selects exactly one surviving point from each prescribed row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Topology Filter TwinPatches

/-- Every scheduled branch survives at the same code, with its lower
children fixed wherever the requested point belongs to the given set. -/
def Preserves (T : Forest) (L : Set T.system.Space) : Prop :=
  ∀ a q, assignment a = some q → ∃ r, T.branch a = some r ∧
    ∀ n, T.system.point (q.child (false, n)) ∈ L → r.child (false, n) = q.child (false, n)

theorem Preserves.selects {T : Forest} {L : Set T.system.Space} (h : Preserves T L) :
    LowerSelection T.system L := by
  let M := T.system
  intro F hl hu
  have hne (n : ℕ) : (F n).Nonempty := by
    by_contra hn
    apply hu
    apply Countable.mono (iInter_subset _ n)
    simp [not_nonempty_iff_eq_empty.mp hn]
  choose f hf hd using fun n ↦ M.sample (hne n)
  let r : Request := fun n i ↦ ((f (n / 2) i).val, default)
  have hh : ¬r.target.Countable := by
    refine fun he ↦ hu (he.mono (subset_iInter fun n ↦ ?_))
    exact (iInter_subset _ (n / 2)).trans (closure_minimal (hd (n / 2)) isClosed_closure)
  obtain ⟨d, hde⟩ := listing.surjective r
  obtain ⟨q, hq, t, ht⟩ := assign_realises (d := d) (hde.symm ▸ hh)
  rw [hde] at ht
  obtain ⟨k, i, -, hi, -, he⟩ := ht false
  obtain ⟨v, hv, hv'⟩ := h _ _ hq
  have hm (n : ℕ) : M.point (q.child (false, n)) ∈ F n := by
    rw [← hi n, he (fun _ _ ↦ rfl) n]
    change f ((2 * n + 0) / 2) (i n) ∈ F n
    rw [show (2 * n + 0) / 2 = n by omega]
    exact hf _ _
  refine ⟨_, _, ?_, T.child_tendsto hv false, ?_⟩
  · intro n
    rw [hv' n (hl n (hm n))]
    exact hm n
  intro n
  exact fun e ↦ (T.valid hv).avoid (false, n)
    ((show (v.child (false, n)).1 = apex d from e) ▸ v.inside _)

theorem original_selection (L : Set scheduled.system.Space) :
    LowerSelection scheduled.system L :=
  Preserves.selects (T := scheduled) fun _ q h ↦ ⟨q, h, fun _ _ ↦ rfl⟩

end TopologyByExample.IsolatedTwins
