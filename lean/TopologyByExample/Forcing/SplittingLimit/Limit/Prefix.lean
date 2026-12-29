/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Limit.Run

/-!
# Agreement with a prescribed prefix

After a transition every later filter still restricts into the source filter of the
transition. This uses uniformity for suitable lower bounds. Consequently even a run
which visits just the target state of that transition respects the original prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J θ₀ θ K X n a b p g f gl x y v w c r u t m : ZFSet.{u}}
  (h : AtLimit S o H J θ₀ θ K X n a)

/-- The current filter restricts into the prescribed filter. -/
def Linked (c g x : ZFSet.{u}) : Prop :=
  ∃ b p u, x = state b p u ∧ c ⊆ b ∧ ∀ t ∈ u, restrict t c ∈ g

theorem linked_self (hg : Filt S K c g) : Linked c g (state c p g) := by
  refine ⟨c, p, g, rfl, fun _ hx ↦ hx, fun t ht ↦ ?_⟩
  obtain ⟨-, hp, hd⟩ := hg.sub _ ht
  rwa [restrict_self (spec_of hp).2.1 hd]

include h

theorem linked_step (hx : x ∈ statesWith S K n a (goodTraces M.carrier H J K))
    (hy : y ∈ statesWith S K n a (goodTraces M.carrier H J K))
    (he : NextState S n a w x y) (hl : Linked c g x) : Linked c g y := by
  obtain ⟨_, _, rfl, b, p, rfl, _, u', rfl, b', p', rfl, hbb, _, hu, _⟩ := he
  obtain ⟨⟨hbK, hba, _, _, _, hf, _, _, q, hq, hs⟩, -⟩ := (h.ctx.mem_statesWith h.stage).mp hx
  obtain ⟨⟨-, -, -, -, -, hf', -⟩, -⟩ := (h.ctx.mem_statesWith h.stage).mp hy
  obtain ⟨r, _, _, hr, hr'⟩ := hu _ hq (hs.mono ((csIter_isOrdinal S h.stage).isTransitive _
    ((h.ctx.mem_statesWith h.stage).mp hy).1.2.1))
  obtain ⟨d, t, u, hh, hcd, hgu⟩ := hl
  obtain ⟨rfl, rfl, rfl⟩ := state_inj hh
  refine ⟨b', p', u', rfl, fun _ hi ↦ hbb (hcd hi), fun t ht ↦ ?_⟩
  rw [← restrict_restrict_of_subset (p := t) hcd]
  refine hgu _ (hf.mem_of h.ctx.base.model h.ctx.base.P_mem h.ctx.base.le_mem hbK
    (h.ctx.base.model.restrict_mem (hf'.sub _ ht).1 hbK) dom_restrict_subset ?_)
  intro s hs'
  have hle := restrict_le (ZFSet.mem_insert_of_mem κ (h.stage_mem hba)) (hr' _ ht)
  rw [hr] at hle
  exact ⟨q, hs.2.1, hs.2.2.1 _ hs', hle⟩

theorem linked_mem (hx : x ∈ statesWith S K n a (goodTraces M.carrier H J K))
    (hl : Linked c g x) : restrict (move x) c ∈ g := by
  obtain ⟨b, p, u, rfl, hcb, he⟩ := hl
  obtain ⟨⟨-, -, -, -, -, -, -, hp, -⟩, -⟩ := (h.ctx.mem_statesWith h.stage).mp hx
  rw [move_state, ← restrict_restrict_of_subset (p := p) hcb]
  exact he _ hp

variable {h}
  {hv : Schedule M.carrier K v}
  {hg : GoodWith S K n a b p u (goodTraces M.carrier H J K)}
  (hr : (h.search hv hg).Run f)
include hr

theorem later (hl : Linked c g (apply f m)) (hm : m ∈ ZFSet.omega)
    (hgen : Search.Generates (csIterPoset M S h.stage) K move f gl) (ht : t ∈ gl) :
    ∃ r ∈ K, (csIterPoset M S h.stage).Le r t ∧
      (csIterPoset M S h.stage).Le r (move (apply f m)) ∧ restrict r c ∈ g := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hlink {i : ℕ} (hi : m ≤ i) : Linked c g (apply f (zfNat i)) := by
    induction i, hi using Nat.le_induction with
    | base => exact hl
    | succ i _ ih =>
      have hi := zfNat_mem_omega.{u} i
      exact h.linked_step (hr.state hi) (hr.state (ZFSet.omega_succ hi)) (hr.step _ hi) ih
  obtain ⟨-, i, hi, hle⟩ := (hgen _).mp ht
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hd := descends hr
  have hk := zfNat_mem_omega.{u} (max m i)
  exact ⟨_, hd.model _ hk, (hd.le (le_max_right m i)).trans hle,
    hd.le (le_max_left m i), h.linked_mem (hr.state hk) (hlink (le_max_left m i))⟩

end TopologyByExample.Forcing.SplittingLimit.AtLimit
