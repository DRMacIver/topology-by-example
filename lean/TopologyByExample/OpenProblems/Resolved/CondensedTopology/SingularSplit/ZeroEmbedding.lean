/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroLift
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The initial Cohen forcing embeds completely into every nonempty prefix

Reading the first value of an iteration condition gives a reduction.
Any stronger nonempty Cohen condition lifts below the restriction to
the first stage and so can be amalgamated with the rest of the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero.Start

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {J : FSFrame M.carrier} {I p q x α b : ZFSet.{u}}
  {hi : I ∈ M.carrier} {hb : b ∈ M.carrier} {hf : ZFSet.IsFunc J.L J.names b}
  {h0 : ∅ ∈ J.L} (h : Start J hi hb hf h0)
  (hα : α ∈ insert J.L J.L) (ha : ∅ ∈ α)

include h ha

/-- Decoding the first entry is a reduction at any nonempty stage. -/
theorem reduction (hx : x ∈ J.conds α) (hp : p ∈ (poset hi).P)
    (hs : decode hi (apply x ∅) ⊆ p) :
    (J.poset b hb hf α hα).Compat (lift (aleph1In M.carrier) p) x := by
  by_cases he : p = ∅
  · rw [he, lift_empty]
    exact ⟨_, hx, (J.poset b hb hf α hα).le_one _ hx, .refl hx⟩
  obtain ⟨h1, h1s⟩ := J.succ_stage hα ha
  have hu := h.lift_mem h1 (ZFSet.mem_insert _ _) hp
  have hr := J.restrict_mem_conds (J.stage_mem hα) (J.stage_mem h1) h1s hx
  have hle : ZFSet.pair (lift (aleph1In M.carrier) p) (restrict x (insert ∅ ∅)) ∈
      J.le b (insert ∅ ∅) := by
    have hd {t} (ht : t ∈ dom (restrict x (insert ∅ ∅))) : t = ∅ := by
      rcases ZFSet.mem_insert_iff.1 (J.mem_dom_or_lt h1 hr ht) with rfl | hn
      · rfl
      exact (ZFSet.notMem_empty _ hn).elim
    refine (J.mem_le_iff (J.stage_subset h1) (J.stage_mem h1)).2
      ⟨hu, hr, fun _ ht ↦ (hd ht).symm ▸ lift_zero _ he, ?_⟩
    intro t ht _
    obtain rfl := hd ht
    obtain ⟨w, hw⟩ := mem_dom.1 ht
    have hz := (pair_mem_restrict.1 hw).1
    obtain ⟨_, hsub, hfn, _⟩ := (J.mem_conds (J.stage_mem hα)).1 hx
    have hw' := (ZFSet.pair_mem_prod.1 (hsub hz)).2
    rw [lift_apply, apply_eq_of_mem (isFunction_restrict hfn) hw,
      h.first_iff _ (h.codes _ hp) hw', decode_code hi hp]
    rwa [apply_eq_of_mem hfn hz] at hs
  obtain ⟨hm, _, hq, hx'⟩ := J.iter_compat_of_le_restrict hα h1 h1s hx hu hle
  exact ⟨_, hm, hq, hx'⟩

/-- The ground graph of the lift is a complete embedding. -/
theorem exists_embedding :
    ∃ E : CompleteEmbedding (poset hi) (J.poset b hb hf α hα), ∀ p ∈ (poset hi).P,
      apply E.fn p = lift (aleph1In M.carrier) p := by
  let P := J.poset b hb hf α hα
  obtain ⟨f, hm, hfun, hv⟩ := exists_selector_of_definable (poset hi).P_mem P.P_mem
    (def_lift (M := M)) (fun _ hp ↦ ⟨_, h.lift_mem hα ha hp, rfl⟩)
  have he (p) (hp : p ∈ (poset hi).P) : apply f p = lift (aleph1In M.carrier) p := (hv _ hp).symm
  refine ⟨⟨f, hm, hfun, (he _ (poset hi).one_mem_P).trans (lift_empty _), ?_, ?_, ?_⟩, he⟩
  · intro p hp q hq hle
    rw [he _ hp, he _ hq]
    exact h.lift_mono hα ha hp hq ((cohenPoset_le_iff _).1 hle).2.2
  · intro p hp q hq hn
    rw [he _ hp, he _ hq]
    rintro ⟨x, _, hxp, hxq⟩
    have hr := decode_mem hi (apply x ∅)
    exact hn ⟨_, hr, (cohenPoset_le_iff _).2 ⟨hr, hp, h.below_lift hxp hp⟩,
      (cohenPoset_le_iff _).2 ⟨hr, hq, h.below_lift hxq hq⟩⟩
  intro x hx
  refine ⟨_, decode_mem hi (apply x ∅), fun q hq hle ↦ ?_⟩
  rw [he _ hq]
  exact h.reduction hα ha hx hq ((cohenPoset_le_iff _).1 hle).2.2

/-- The embedding of the Cohen forcing at the first coordinate. -/
def embedding : CompleteEmbedding (poset hi) (J.poset b hb hf α hα) :=
  (h.exists_embedding hα ha).choose

theorem apply_embedding (hp : p ∈ (poset hi).P) :
    apply (h.embedding hα ha).fn p = lift (aleph1In M.carrier) p :=
  (h.exists_embedding hα ha).choose_spec p hp

assert_standard_axioms apply_embedding

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero.Start
