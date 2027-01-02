/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.SmallLimits
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Sequences in an ω₁-indexed union

Each internal sequence in the union lies in a bounded part of the union. Closing
each stage under limits from earlier stages therefore makes the final union
sequentially closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I J Y r x f X τ : ZFSet.{u}}

/-- Membership in an indexed union in terms of function application. -/
theorem mem_sUnion_ran (h : ZFSet.IsFunc I Y r) :
    x ∈ ZFSet.sUnion (ran r) ↔ ∃ i ∈ I, x ∈ apply r i := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨A, ha, hx⟩
    rw [mem_ran_iff (isFunction_of_isFunc h), dom_eq_of_isFunc h] at ha
    obtain ⟨i, hi, rfl⟩ := ha
    exact ⟨i, hi, hx⟩
  · rintro ⟨i, hi, hx⟩
    exact ⟨_, apply_mem_ran_of_isFunc h hi, hx⟩

theorem mem_sUnion_ran_restrict (h : ZFSet.IsFunc I Y r) (hs : J ⊆ I) :
    x ∈ ZFSet.sUnion (ran (restrict r J)) ↔ ∃ i ∈ J, x ∈ apply r i := by
  rw [mem_sUnion_ran (isFunc_restrict_of_subset h hs)]
  refine exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
  rw [apply_restrict (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hs hi) hi]

/-- Every sequence in an ω₁-indexed union belongs to some bounded part. -/
theorem sequence_in_initial_union (hr : r ∈ M) (h : ZFSet.IsFunc (aleph1In M) Y r)
    (hf : f ∈ funsIn M ZFSet.omega (ZFSet.sUnion (ran r))) :
    ∃ α ∈ aleph1In M, f ∈ funsIn M ZFSet.omega (ZFSet.sUnion (ran (restrict r α))) := by
  obtain ⟨hm, hff⟩ := (mem_funsIn omega_mem (sUnion_mem (ran_mem hr))).mp hf
  obtain ⟨α, ha, he⟩ := exists_countable_bound omega_mem isCountableIn_omega
    (R := fun n ξ ↦ apply f n ∈ apply r ξ) (by in_model)
    fun _ hn ↦ (mem_sUnion_ran h).mp (apply_mem_codomain hff hn)
  have hr' := restrict_mem hr (trans aleph1In_mem ha)
  refine ⟨α, ha, (mem_funsIn omega_mem (sUnion_mem (ran_mem hr'))).mpr
    ⟨hm, isFunc_of_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff) ?_⟩⟩
  exact fun n hn ↦ (mem_sUnion_ran_restrict h (isOrdinal_aleph1In.subset_of_mem ha)).mpr
    (he n hn)

/-- A chain adding all limits of earlier sequences has sequentially closed union. -/
theorem seqClosed_sUnion_ran (hr : r ∈ M) (h : ZFSet.IsFunc (aleph1In M) Y r)
    (hs : ∀ α ∈ aleph1In M, limits M X τ (ZFSet.sUnion (ran (restrict r α))) ⊆ apply r α) :
    SeqClosed M X τ (ZFSet.sUnion (ran r)) := by
  intro f hf x hx hc
  obtain ⟨α, ha, hf'⟩ := sequence_in_initial_union hr h hf
  exact (mem_sUnion_ran h).mpr ⟨α, ha, hs α ha (mem_limits.mpr ⟨hx, f, hf', hc⟩)⟩

end TopologyByExample.Forcing.Internal
