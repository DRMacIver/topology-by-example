/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRealisation

/-!
# Selection without passing to later rows

When all labels are constant the branches can use exact parity.
Doubling every row therefore supplies an unthinned selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter Topology

/-- Common limits on the code side lift to convergent selections
when there are uncountably many choices of code. -/
def System.ExactSelection (M : System) : Prop :=
  ∀ F : ℕ → Set M.Space, ¬(⋂ n, closure (M.code '' F n)).Countable →
    ∃ u : ℕ → M.Space, (∀ n, u n ∈ F n) ∧ ∃ z, Tendsto u atTop (𝓝 z) ∧ ∀ n, M.code (u n) ≠ M.code z

theorem Forest.child_tendsto (T : Forest) {a : Code} {q : Branch}
    (h : T.branch a = some q) (b : Bool) :
    Tendsto (fun n ↦ T.system.point (q.child (b, n))) atTop (𝓝 (T.system.point (a, b))) := by
  apply T.system.tendsto
  · exact fun n ↦ mem_image_of_mem T.system.point (T.child_mem (x := (a, b)) h n)
  intro U hu
  rw [Filter.mem_map]
  exact ((T.valid h).shrink b U hu).mono fun _ hn ↦ hn (q.inside _)

theorem scheduled_exact : scheduled.system.ExactSelection := by
  let M := scheduled.system
  intro F hu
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
  refine ⟨_, ?_, _, scheduled.child_tendsto hq false, ?_⟩
  · intro n
    rw [← hi n, he (fun _ _ ↦ rfl) n]
    change f ((2 * n + 0) / 2) (i n) ∈ F n
    rw [show (2 * n + 0) / 2 = n by omega]
    exact hf _ _
  intro n
  exact fun e ↦ (scheduled.valid hq).avoid (false, n)
    ((show (q.child (false, n)).1 = apex d from e) ▸ q.inside _)

end TopologyByExample.TwinPatches
