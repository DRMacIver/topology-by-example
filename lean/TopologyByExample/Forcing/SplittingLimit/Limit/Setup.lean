/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Play
public import TopologyByExample.Forcing.SplittingLimit.Transfer

/-!
# The search for a good trace at a limit of the iteration

Use the usual stages, filters and conditions in the proof of preservation of reals.
Each intermediate filter must also be good. A run records all bits of all names
read from the conditions that occur, with one name per page.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals

/-- The common parameters for reading names in the iteration. -/
structure Equipped (V : Set ZFSet.{u}) [TransitiveModel V] (H J U K : ZFSet.{u})
    : Prop extends HasData V H J K where
  names : readers V U ∈ K

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J θ₀ θ K X n a b c p g t y v : ZFSet.{u}}

/-- The induction hypotheses at a limit stage. -/
structure AtLimit (S : CSIterSpec M κ) (o H J θ₀ θ K X n a : ZFSet.{u}) : Prop where
  ctx : CtxWith S o θ₀ θ K X n (goodTraces M.carrier H J K)
  system : System M.carrier H J
  data : Equipped M.carrier H J (full S).P K
  stage : a ∈ insert κ κ
  mem : a ∈ K
  limit : ∀ c ∈ a, insert c c ∈ a
  steps : ∀ c ∈ K, ∀ c' ∈ K, c ∈ a → c ⊆ c' → c' ∈ a →
    StepWith S K n c c' (goodTraces M.carrier H J K)
  keep : ∀ c ∈ a, ∀ hc : c ∈ κ, NoNew (before S hc)
  many : ∀ c ∈ a, ∀ hc : c ∈ κ, Many (before S hc) H J

namespace AtLimit

/-- The state is a stage, a condition at the limit and a filter at the stage. -/
def state (c p g : ZFSet.{u}) := ZFSet.pair (ZFSet.pair c p) g

/-- Extract the limit condition. -/
def move (x : ZFSet.{u}) := snd (fst x)

theorem move_state : move (state c p g) = p := by rw [move, state, fst_pair, snd_pair]

theorem state_inj {c' p' g'} (he : state c p g = state c' p' g') :
    c = c' ∧ p = p' ∧ g = g' := by
  obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  exact ⟨rfl, rfl, rfl⟩

variable (h : AtLimit S o H J θ₀ θ K X n a)
include h

theorem frame (R) (hr : R ∈ K) : Frame H J (csIterPoset M S h.stage) R θ₀ K := by
  have m := h.ctx.base.model
  obtain ⟨hp, hl, _⟩ := csIter_reflect_stage S m.mem m.regular (ZFSet.mem_insert κ κ)
    h.ctx.base.pow m.elem h.ctx.base.P_mem h.ctx.base.le_mem h.stage
    (stage_subset S h.stage) h.mem
  exact ⟨h.data.toHasData, h.system, m, hp, hl, hr⟩

theorem stage_mem (hc : c ∈ a) : c ∈ κ := stage_subset S h.stage hc

theorem zero : (∅ : ZFSet.{u}) ∈ K := (h.frame _ h.mem).zero

/-- Schedule the tasks of the submodel and publish the entries of their matrices. -/
def search (hv : Schedule M.carrier K v)
    (hg : GoodWith S K n a b p g (goodTraces M.carrier H J K)) : Search M.carrier where
  states := statesWith S K n a (goodTraces M.carrier H J K)
  mem := h.ctx.statesWith_mem h.stage h.mem
  count := h.ctx.statesWith_count h.stage h.mem
  start := state b p g
  first := (h.ctx.mem_statesWith h.stage).mpr hg
  next := fun i ↦ NextState S n a (apply v i)
  step := by
    have := hv.mem
    zfdef [succ_definable (S := S) h.ctx.tower.mem (h.ctx.base.model.trans h.mem)]
  mark := Search.publish (csIterPoset M S h.stage) K v move
  bits := Search.publish_definable h.ctx.base.model.elem.1 hv.mem
    (defTerm_snd (defTerm_fst (.var 0)))

theorem total (hv : Schedule M.carrier K v)
    (hg : GoodWith S K n a b p g (goodTraces M.carrier H J K)) :
    (h.search hv hg).Total := by
  intro i hi x hx
  obtain ⟨c, q, f, rfl⟩ := stateWith_cases hx
  obtain ⟨c', q', f', hr, hs⟩ := h.ctx.exists_succ h.stage h.limit h.steps
    ((h.ctx.mem_statesWith h.stage).mp hx) (apply_mem_codomain hv.func hi)
  exact ⟨_, (h.ctx.mem_statesWith h.stage).mpr hr, _, _, rfl, c, q, rfl, _, _, rfl,
    c', q', rfl, hs⟩

end AtLimit

end TopologyByExample.Forcing.SplittingLimit
