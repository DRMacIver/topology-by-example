/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Exception.Basic
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Listing sparse sets of branches

At a common bound on their supports mark all the branches of a countable
set by ω. The resulting set of ends occurs on the given list. Removing
the last mark recovers the branches, with their supports now bounded
by the index of the entry.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- A list of sparse sets of branches, each supported by its index. -/
structure SparseList (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : Prop where
  mem : w ∈ V
  supported : ∀ a ∈ aleph1In V, apply w a ⊆ nodes V a
  sparse : ∀ a ∈ aleph1In V, Sparse V (apply w a)
  lists : ∀ D ∈ V, D ⊆ branches V → IsCountableIn V D → Sparse V D →
    ∃ a ∈ aleph1In V, apply w a = D

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D g a : ZFSet.{u}}

private def decoded (g a x : ZFSet.{u}) : Prop :=
  ∃ d ∈ a, dom x ⊆ d ∧ mark x d ZFSet.omega ∈ apply g a

private theorem exists_encoding (hg : Guesses V g) (hD : D ∈ V)
    (hs : D ⊆ branches V) (hc : IsCountableIn V D) :
    ∃ a ∈ aleph1In V, ∀ x ∈ branches V, x ∈ D ↔ decoded g a x := by
  obtain ⟨b, hb, hbound⟩ := exists_countable_bound hD hc (R := fun x b ↦ dom x ⊆ b)
    (by zfdef) fun _ hx ↦ (mem_branches.mp (hs hx)).1.bounded
  have hnode {x} (hx : x ∈ D) : x ∈ nodes V b := by
    obtain ⟨t, ht, hd⟩ := hbound _ hx
    exact mem_nodes.mpr ⟨hs hx, fun _ hy ↦ (isOrdinal_aleph1In.mem hb).mem_trans (hd hy) ht⟩
  have hm := trans aleph1In_mem hb
  have hw := omega_mem (M := V)
  obtain ⟨f, hf, hfn, he⟩ := exists_selector_of_definable hD ends_mem
    (P := fun x y ↦ y = mark x b ZFSet.omega) (by unfold mark; zfdef)
    fun _ hx ↦ ⟨_, mark_end (hnode hx) hb, rfl⟩
  obtain ⟨a, ha, hguess⟩ := hg.lists _ (ran_mem hf) (ran_subset_of_isFunc hfn)
    (isCountableIn_ran hD hc hf hfn)
  refine ⟨a, ha, fun x hx ↦ ⟨fun hxD ↦ ?_, ?_⟩⟩
  · have hmark : mark x b ZFSet.omega ∈ apply g a := by
      rw [hguess, ← he x hxD]
      exact apply_mem_ran_of_isFunc hfn hxD
    exact ⟨b, hg.frozen a ha _ hmark (mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩),
      (mem_nodes.mp (hnode hxD)).2, hmark⟩
  · rintro ⟨d, hd, hx', h⟩
    rw [hguess, mem_ran_iff (isFunction_of_isFunc hfn), dom_eq_of_isFunc hfn] at h
    obtain ⟨y, hy, heq⟩ := h
    have e := mark_inj (mem_nodes.mpr ⟨hx, hx'⟩) (hnode hy) (mem_aleph1_trans hd ha) hb
      (heq.trans (he y hy))
    exact e.1.symm ▸ hy

/-- Decode last marks and discard nonsparse entries. -/
theorem Guesses.exists_sparseList (hg : Guesses V g) : ∃ w, SparseList V w := by
  let R := branches V
  have hR : R ∈ V := branches_mem
  have hP := powersetIn_mem hR
  have h0 := empty_mem V
  have hw := omega_mem (M := V)
  have hm := hg.mem
  obtain ⟨w, hwm, -, he⟩ := exists_selector_of_definable aleph1In_mem hP
    (P := fun a D ↦ ∃ U ∈ powersetIn V R, (∀ x ∈ R, x ∈ U ↔ decoded g a x) ∧
      ((Sparse V U ∧ D = U) ∨ (¬Sparse V U ∧ D = ∅)))
    (by unfold decoded mark; zfdef [def_sparse (V := V)]) fun a ha ↦ by
      let U := ZFSet.sep (decoded g a) R
      have ha' := trans aleph1In_mem ha
      have hu : U ∈ V := sep_mem_of_definable (by unfold decoded mark; zfdef) hR
      have hU := (mem_powersetIn hR).mpr ⟨hu, ZFSet.sep_subset⟩
      have e : ∀ x ∈ R, x ∈ U ↔ decoded g a x :=
        fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)
      by_cases h : Sparse V U
      · exact ⟨U, hU, U, hU, e, .inl ⟨h, rfl⟩⟩
      exact ⟨∅, (mem_powersetIn hR).mpr ⟨h0, ZFSet.empty_subset _⟩, U, hU, e, .inr ⟨h, rfl⟩⟩
  refine ⟨w, hwm, fun a ha x hx ↦ ?_, fun a ha ↦ ?_, fun D hD hs hc hsp ↦ ?_⟩
  · obtain ⟨U, hU, het, hh⟩ := he a ha
    rcases hh with ⟨_, ht⟩ | ⟨_, ht⟩
    · rw [ht] at hx
      have hr := ((mem_powersetIn hR).mp hU).2 hx
      obtain ⟨d, hd, hs, -⟩ := (het x hr).mp hx
      exact mem_nodes.mpr ⟨hr, fun _ hy ↦ (isOrdinal_aleph1In.mem ha).mem_trans (hs hy) hd⟩
    exact (ZFSet.notMem_empty _ (ht ▸ hx)).elim
  · obtain ⟨U, _, _, ⟨h, ht⟩ | ⟨_, ht⟩⟩ := he a ha
    · exact ht.symm ▸ h
    rw [ht]
    exact fun _ _ _ _ _ _ hx ↦ (ZFSet.notMem_empty _ hx).elim
  obtain ⟨a, ha, hd⟩ := exists_encoding hg hD hs hc
  obtain ⟨U, hU, hu, hh⟩ := he a ha
  have ht : U = D := ZFSet.ext fun x ↦
    ⟨fun hx ↦ (hd x (((mem_powersetIn hR).mp hU).2 hx)).mpr
      ((hu x (((mem_powersetIn hR).mp hU).2 hx)).mp hx),
      fun hx ↦ (hu x (hs hx)).mpr ((hd x (hs hx)).mp hx)⟩
  subst U
  exact ⟨a, ha, (hh.resolve_right fun h ↦ h.1 hsp).2⟩

end TopologyByExample.Forcing.Tracked
