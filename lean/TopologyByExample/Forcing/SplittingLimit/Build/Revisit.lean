/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Pages

/-!
# The tails of a sequence of registered sets

Choose a point in each current lift and take a cluster point. The family test,
applied with the nth tail at index n, gives one record at that cluster point.
The unique rank of each registered set lets us schedule the sequence by its ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a H R J Q f g n s j N M : ZFSet.{u}}

/-- The family of terms strictly after index n. -/
def tailOf (f n : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ ∃ m ∈ ZFSet.omega, n ∈ m ∧ j = apply f m) (ran f)

/-- The request for the tails of f at the point s. -/
def returnRequest (V : Set ZFSet.{u}) [TransitiveModel V] (H a f s : ZFSet.{u}) :=
  familyRequest V H a {s} (tailOf f)

/-- A code for a sequence by its ranks, all below a. -/
def ByRanks (a g f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, fst (apply f n) ∈ a ∧ fst (apply f n) = apply g n

/-- Recording the request for the sequence with the specified ranks. -/
def Returning (V : Set ZFSet.{u}) [TransitiveModel V] (H J a g N : ZFSet.{u}) : Prop :=
  ∀ f ∈ funsIn V ZFSet.omega J, ByRanks a g f →
    ∃ s ∈ apply H a, returnRequest V H a f s ∈ N

theorem tail_mem (hf : f ∈ V) (hn : n ∈ V) : tailOf f n ∈ V :=
  sep_mem_of_definable (by zfdef) (ran_mem hf)

theorem mem_tail : j ∈ tailOf f n ↔
    j ∈ ran f ∧ ∃ m ∈ ZFSet.omega, n ∈ m ∧ j = apply f m := ZFSet.mem_sep

theorem return_mem (hh : H ∈ V) (ha : a ∈ V) (hf : f ∈ V) (hs : s ∈ V) :
    returnRequest V H a f s ∈ V :=
  pack_mem ha ha (singleton_mem hs) (series_mem (by unfold tailOf; zfdef))

private theorem choose_return (h : Working V a H Q R) (hr : Register V a H Q J)
    (hf : f ∈ V) (hfn : ZFSet.IsFunc ZFSet.omega J f) :
    ∃ s ∈ apply H a, Fresh V a H R (returnRequest V H a f s) := by
  have ht : ∀ j ∈ J, fst j ⊆ a :=
    fun _ hj ↦ h.frame.ord.subset_of_mem (hr.plate _ hj).rank
  have hh := h.frame.mem
  have ha := h.frame.am
  have hkm := h.frame.km
  have hp : ∀ n ∈ ZFSet.omega, ∃ x ∈ apply H a, x ∈ lift H a (apply f n) := by
    intro n hn
    have hj := apply_mem_codomain hfn hn
    obtain ⟨x, hx⟩ := hr.lift_ne h.frame hj (last a) (ht _ hj)
    exact ⟨_, (mem_lift.mp hx).1, hx⟩
  obtain ⟨p, hm, hi, he⟩ := exists_selector_of_definable omega_mem hkm
    (P := fun n x ↦ x ∈ lift H a (apply f n)) (by zfdef) hp
  obtain ⟨s, hs, hc⟩ := h.frame.top.cluster ha hkm hm hi
  refine ⟨s, hs, family_fresh h hr (last a) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hs)
    (fun _ hn ↦ tail_mem hf (trans omega_mem hn)) (fun n _ j hj ↦ ?_)
    (fun n hn z hz U hu hz' ↦ ?_) (fun _ _ x hx ↦ ?_)⟩
  · have hj' := ran_subset_of_isFunc hfn (mem_tail.mp hj).1
    exact ⟨hj', ht _ hj'⟩
  · rw [ZFSet.mem_singleton.mp hz] at hz'
    obtain ⟨m, hm, hlt, hh⟩ := hc U hu hz' n hn
    have ht : apply f m ∈ tailOf f n := mem_tail.mpr
      ⟨apply_mem_ran_of_isFunc hfn hm, m, hm, hlt, rfl⟩
    exact ⟨_, mem_combined.mpr ⟨apply_mem_codomain hi hm, _, ht, he m hm⟩, hh⟩
  exact (fork_self (fun _ ↦ h.frame.top_sub) (mem_forked.mp hx).2).elim

theorem log_return (h : Working V a H Q R) (hr : Register V a H Q J) (g : ZFSet.{u}) :
    ∃ N, Addition V a H R N ∧ Returning V H J a g N := by
  by_cases he : ∃ f ∈ funsIn V ZFSet.omega J, ByRanks a g f
  · obtain ⟨f, hf, hg⟩ := he
    obtain ⟨hm, hi⟩ := (mem_funsIn omega_mem hr.mem).mp hf
    obtain ⟨s, hs, ht⟩ := choose_return h hr hm hi
    refine ⟨_, .one (return_mem h.frame.mem h.frame.am hm (trans h.frame.km hs)) ht,
      fun p hp hb ↦ ?_⟩
    have hp' := ((mem_funsIn omega_mem hr.mem).mp hp).2
    have heq := isFunc_ext hp' hi fun n hn ↦ hr.unique _ (apply_mem_codomain hp' hn)
      _ (apply_mem_codomain hi hn) ((hb n hn).2.trans (hg n hn).2.symm)
    exact ⟨s, hs, ZFSet.mem_singleton.mpr (by rw [heq])⟩
  exact ⟨∅, .empty, fun f hf hg ↦ (he ⟨f, hf, hg⟩).elim⟩

theorem Returning.mono (h : Returning V H J a g N) (hs : N ⊆ M) : Returning V H J a g M := by
  intro f hf hg
  obtain ⟨s, hx, hh⟩ := h f hf hg
  exact ⟨s, hx, hs hh⟩

end TopologyByExample.Forcing.SplittingLimit.Build
