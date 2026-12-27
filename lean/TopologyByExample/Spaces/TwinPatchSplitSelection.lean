/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRecolour

/-!
# Selections on the two slices

The branch for the label of a request still picks an actual point
of every row, provided every input bears that label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology Filter

theorem split_selection : splitForest.system.SliceSelection := by
  let M := splitForest.system
  intro b F hb hu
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
  have hs : splitForest.branch (apex d) = some q.recolour := by
    change modified _ = _
    rw [modified, hq]
    rfl
  rw [hde] at ht
  obtain ⟨k, i, -, hi, -, he⟩ := ht b
  refine ⟨_, ?_, _, splitForest.child_tendsto hs b, ?_⟩
  · intro n
    have heq : q.recolour.child (b, n) = (f n (i n)).val := by
      apply Prod.ext
      · change (q.child (b, n)).1 = _
        rw [← hi n, he (fun _ _ ↦ rfl) n]
        change (f ((2 * n + b.toNat) / 2) (i n)).val.1 = _
        rw [show (2 * n + b.toNat) / 2 = n by cases b <;> simp; omega]
      exact (show (f n (i n)).val.2 = b from hb n (hf _ _)).symm
    rw [heq]
    exact hf n (i n)
  intro n
  exact fun e ↦ (splitForest.valid hs).avoid (b, n)
    ((show (q.recolour.child (b, n)).1 = apex d from e) ▸ q.recolour.inside _)

end TopologyByExample.TwinPatches
