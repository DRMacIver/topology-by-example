/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# The internal chain condition under change of presentation

The countable chain condition passes to complete suborders, and it is preserved in both directions
by dense embeddings. In particular a poset is ccc if and only if its Boolean completion is ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}

namespace CompleteEmbedding

/-- A complete subforcing of a ccc forcing is ccc. -/
theorem hasCCC (i : CompleteEmbedding P Q) (h : HasCCC M Q) : HasCCC M P := by
  refine h.of_relation (R := fun p q => pair p q ∈ i.fn)
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
      i.fn_mem 0 1).toDefinable
    (fun _ hp => ⟨_, i.apply_mem_P hp, i.graph_pair hp⟩) ?_
  intro a ha b hb x _ y _ hx hy
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hx,
    ← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hy]
  exact i.compat_of_apply ha hb

/-- Equivalent presentations have the same internal chain condition. -/
theorem Dense.hasCCC_iff {i : CompleteEmbedding P Q} (hd : i.Dense) :
    HasCCC M Q ↔ HasCCC M P := by
  refine ⟨i.hasCCC, fun h => ?_⟩
  have ht := TransitiveModel.trans (M := M)
  have hr : Definable2 M (fun x p => ∃ a ∈ Q.P, pair p a ∈ i.fn ∧ Q.Le a x) :=
    (Delta0Pred.bex_const ht Q.P_mem
      ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty i.fn_mem 2 0).and
        (Q.delta0_le 0 1))).toDefinable
  refine h.of_relation hr ?_ ?_
  · intro x hx
    obtain ⟨p, hp, hle⟩ := hd x hx
    exact ⟨p, hp, _, i.apply_mem_P hp, i.graph_pair hp, hle⟩
  rintro x _ y _ a ha b hb ⟨u, _, hu, hux⟩ ⟨v, _, hv, hvy⟩ ⟨c, hc, hca, hcb⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hu] at hux
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hv] at hvy
  exact ⟨_, i.apply_mem_P hc, (i.mono _ hc _ ha hca).trans hux,
    (i.mono _ hc _ hb hcb).trans hvy⟩

end CompleteEmbedding

/-- Passing to the positive cone of the internal Boolean completion preserves ccc. -/
theorem ForcingPoset.boolean_hasCCC_iff (P : ForcingPoset M) :
    HasCCC M P.booleanPoset ↔ HasCCC M P :=
  P.booleanEmbedding_dense.hasCCC_iff

end TopologyByExample.Forcing
