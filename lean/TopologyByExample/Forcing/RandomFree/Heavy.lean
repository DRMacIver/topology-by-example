/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Weights
public import TopologyByExample.Forcing.RandomFree.Diagonal
public import TopologyByExample.Forcing.HereditaryRandom.Bounded

/-!
# The threshold array for a counterexample is sparse

Apply the sampling argument to the two identity functions. A slot
recurring on an unbounded set and on ultrafilter-many columns at
each point would give a large set with bounds for its finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p E T : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- A non-sparse array gives a heavy pair at a single fixed threshold. -/
theorem Thresholds.heavy (h : Thresholds m p E T) (ht : T ∈ M.carrier)
    (hs : ¬ Sparse M.carrier T) :
    ∃ U J R, IsHeavy m p E (idFunc W) (idFunc W) U J R := by
  have hl (β) (hb : β ∈ W) x (hx : x ∈ W) n (hn : n ∈ ZFSet.omega)
      (hf : ZFSet.pair β (ZFSet.pair x n) ∈ T) : x ∈ β := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ((h _ hb _ hx k).mp hf).1
  obtain ⟨n, hn, J, hj, hjs, hju, U, hu, hU⟩ := diagonal ht hl hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hi := idFunc_mem (aleph1In_mem (M := M.carrier))
  have hf := (isBijection_idFunc W).1.1
  obtain ⟨y, hy, -⟩ := hju _ omega_mem_aleph1In
  refine ⟨U, J, 8 * 2 ^ k, hi, hf, hi, hf, hu, hj, hjs, hju, ?_, ?_, ?_⟩
  · exact fun γ hγ ↦ ⟨γ, hγ, fun x hx hγx ↦ (apply_idFunc (hjs hx)).symm ▸ hγx⟩
  · exact ⟨_, hU _ hy, fun γ hγ ↦ ⟨γ, hγ, fun x hx hγx ↦
      (apply_idFunc (ZFSet.sep_subset hx)).symm ▸ hγx⟩⟩
  · refine fun x hx ↦ ⟨_, hU _ hx, fun β hb ↦ ?_⟩
    obtain ⟨hb, hbx⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨-, q, hqp, hq, hμ⟩ := (h _ hb _ (hjs hx) k).mp hbx
    rw [apply_idFunc (hjs hx), apply_idFunc hb]
    exact ⟨q, hqp, hq, by simpa using hμ⟩

/-- With independent thresholds, a name forced to have no large
bounded or free set has a sparse array. -/
theorem Thresholds.sparse (h : Thresholds m p E T) (ht : T ∈ M.carrier)
    (he : IsRelationName M P p E) (hc : HasCCC M.carrier P)
    (ctx : SamplingContext m p (ZFSet.prod W W) E)
    (hn : ForcesNoLarge M P p E) : Sparse M.carrier T := by
  by_contra hs
  obtain ⟨U, J, R, hh⟩ := h.heavy ht hs
  exact hh.not_forcesNoLarge he hc ctx hn

end TopologyByExample.Forcing.RandomFree
