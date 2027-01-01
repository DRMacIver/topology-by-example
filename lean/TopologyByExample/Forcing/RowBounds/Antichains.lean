/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.CCC
public import TopologyByExample.Forcing.RowBounds.Closure
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closing a list under deciding antichains

Each value has its own antichain of conditions forcing membership
in the graph. Take the union of their supports over all potential
values at one input.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- Arguments at which to evaluate the proposed counterexample. -/
def inputs (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod ZFSet.omega (finSubsetsIn V (aleph2In V))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem inputs_mem : inputs V ∈ V := prod_mem omega_mem (finSubsetsIn_mem aleph2In_mem)

/-- All indices used by the antichains for a single input. -/
def uses (F t s : ZFSet.{u}) : Prop :=
  ∃ a ∈ ZFSet.omega, ∃ p ∈ apply F (ZFSet.pair t a), s ∈ supp p

namespace System

variable (S : System V)

/-- A nice name for a subset of the set of input-value pairs. -/
def Codes (F : ZFSet.{u}) :=
  F ∈ funsIn V (ZFSet.prod (inputs V) ZFSet.omega) (antichainsIn V S.poset)

variable {S} {F t a : ZFSet.{u}}

theorem Codes.mem (h : S.Codes F) : F ∈ V :=
  ((mem_funsIn (prod_mem inputs_mem omega_mem) (antichainsIn_mem S.poset)).mp h).1

theorem Codes.chain (h : S.Codes F) (ht : t ∈ inputs V) (ha : a ∈ ZFSet.omega) :
    apply F (ZFSet.pair t a) ∈ V ∧ S.poset.IsAntichain (apply F (ZFSet.pair t a)) :=
  (mem_antichainsIn S.poset).mp (apply_mem_codomain
    ((mem_funsIn (prod_mem inputs_mem omega_mem) (antichainsIn_mem S.poset)).mp h).2
    (ZFSet.pair_mem_prod.mpr ⟨ht, ha⟩))

/-- The countable chain condition bounds the number of labels needed
to decide the value at a given argument. -/
theorem Codes.countable (h : S.Codes F) (ht : t ∈ inputs V) :
    IsCountableIn V (ZFSet.sep (uses F t) (aleph2In V)) := by
  have hP := S.poset.P_mem
  have htV := trans inputs_mem ht
  have hF := h.mem
  let W := ZFSet.sep (fun p ↦ ∃ a ∈ ZFSet.omega, p ∈ apply F (ZFSet.pair t a)) S.poset.P
  have hW : W ∈ V := sep_mem_of_definable (by zfdef) hP
  have hwc : IsCountableIn V W := by
    refine hasInjectionIn_of_cover (R := fun a p ↦ p ∈ apply F (ZFSet.pair t a))
      omega_mem isCardinalIn_omega subset_rfl hW omega_mem isCountableIn_omega (by zfdef)
      (fun _ hp ↦ (ZFSet.mem_sep.mp hp).2) fun a ha ↦ ?_
    have haV := trans (omega_mem (M := V)) ha
    obtain ⟨hc, hc'⟩ := h.chain ht ha
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hW) hc
      (fun _ hz ↦ (ZFSet.mem_sep.mp hz).2) (S.ccc _ hc hc')
  have hI : ZFSet.sep (uses F t) (aleph2In V) ∈ V :=
    sep_mem_of_definable (by unfold uses supp; zfdef) aleph2In_mem
  refine hasInjectionIn_of_cover (R := fun p s ↦ s ∈ supp p) omega_mem
    isCardinalIn_omega subset_rfl hI hW hwc (by unfold supp; zfdef) ?_ ?_
  · intro s hs
    obtain ⟨-, a, ha, p, hp, hps⟩ := ZFSet.mem_sep.mp hs
    exact ⟨p, ZFSet.mem_sep.mpr ⟨(h.chain ht ha).2.1 hp, a, ha, hp⟩, hps⟩
  intro p hp
  have hm := (ZFSet.mem_sep.mp hp).1
  have hs := supp_mem (trans hP hm)
  exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hI) hs
    (fun _ hz ↦ (ZFSet.mem_sep.mp hz).2)
    (isCountableIn_of_isFiniteIn hs (isFiniteIn_of_finite hs
      (supp_finite (S.mem_iff.mp hm).finite)))

/-- The support of a decision at an input using only listed labels
is itself confined to listed labels, and the list omits its index. -/
structure ClosedRow (S : System V) (F i M : ZFSet.{u}) : Prop where
  index : i ∈ aleph2In V
  mem : M ∈ V
  sub : M ⊆ aleph2In V
  base : ZFSet.omega ⊆ M
  fresh : i ∉ M
  listed : ∀ s, s ∈ M ↔ ∃ j ∈ ZFSet.omega, apply S.e (ZFSet.pair i j) = s
  closed : ∀ n ∈ ZFSet.omega, ∀ A ∈ finSubsetsIn V M,
    ∀ s ∈ aleph2In V, uses F (ZFSet.pair n A) s → s ∈ M

theorem Codes.exists_closed (h : S.Codes F) (hex : ExactIn V (aleph2In V) S.e) :
    ∃ i M, S.ClosedRow F i M := by
  have hF := h.mem
  obtain ⟨i, hi, M, hm, hsub, hb, hf, hl, hc⟩ := closed_index hex (uses F)
    (by unfold uses supp; zfdef) (fun _ ht ↦ h.countable ht)
  exact ⟨i, M, hi, hm, hsub, hb, hf, hl, hc⟩

end System

end TopologyByExample.Forcing.RowBounds

end
