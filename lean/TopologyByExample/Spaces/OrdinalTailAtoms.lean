/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailBasic

/-!
# Nonmaximal coordinates and singleton supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Positions followed by another letter. -/
def active (I : Type) [LinearOrder I] : Set I := {i | ∃ j, i < j}

variable {I : Type} [LinearOrder I]

theorem active_card (I : Type) [LinearOrder I] [Infinite I] : #(active I) = #I := by
  have hs : (active I)ᶜ.Subsingleton := by
    intro a ha b hb
    exact le_antisymm (le_of_not_gt fun h ↦ hb ⟨a, h⟩) (le_of_not_gt fun h ↦ ha ⟨b, h⟩)
  have : Infinite (active I) := by
    rw [infinite_coe_iff]
    intro hf
    exact infinite_univ (by rw [← union_compl_self (active I)]; exact hf.union hs.finite)
  apply le_antisymm (mk_set_le _)
  rw [← mk_univ (α := I), ← union_compl_self (active I)]
  exact (mk_union_le _ _).trans ((add_le_add le_rfl
    (hs.countable.le_aleph0.trans (aleph0_le_mk _))).trans_eq (add_eq_self (aleph0_le_mk _)))

/-- Embed the nonmaximal coordinates into the test alphabet. -/
def addr (i : active I) : WithTop I := i.val

theorem addr_injective : Function.Injective (addr (I := I)) :=
  fun _ _ h ↦ Subtype.ext (WithTop.coe_injective h)

variable [WellFoundedLT I]

/-- The immediate successor of a nonmaximal letter. -/
def succ (i : active I) : I :=
  wellFounded_lt.min (Ioi i.val) (show (Ioi i.val).Nonempty by
    obtain ⟨j, hj⟩ := i.property
    exact ⟨j, hj⟩)

theorem lt_succ (i : active I) : i.val < succ i :=
  mem_Ioi.mp (wellFounded_lt.min_mem (Ioi i.val) _)

theorem succ_le (i : active I) {a : I} (h : i.val < a) : succ i ≤ a :=
  le_of_not_gt (wellFounded_lt.not_lt_min _ h)

theorem succ_injective : Function.Injective (succ (I := I)) := by
  intro i j h
  apply Subtype.ext
  exact le_antisymm (le_of_not_gt fun hi ↦ (lt_succ i).not_ge (h.le.trans (succ_le j hi)))
    (le_of_not_gt fun hj ↦ (lt_succ j).not_ge (h.ge.trans (succ_le i hj)))

theorem singleton_mem (i : active I) : {addr i} ∈ span (tails I) := by
  have he : tail i.val ∆ tail (succ i) = {addr i} := by
    ext t
    cases t with
    | top => simp [mem_symmDiff, top_mem_tail, addr]
    | coe a =>
      have h : succ i ≤ a ↔ i.val < a := ⟨(lt_succ i).trans_le, succ_le i⟩
      simp only [mem_symmDiff, mem_tail, h, mem_singleton_iff, addr, WithTop.coe_inj]
      exact ⟨fun hv ↦ (hv.resolve_right fun ht ↦ ht.2 ht.1.le).elim fun ha hn ↦
        le_antisymm (le_of_not_gt hn) ha, fun he ↦ Or.inl ⟨he.ge, he.not_gt⟩⟩
  rw [← he]
  exact span_difference _ (point i.val).mem _ (point (succ i)).mem

/-- A single positive bit. -/
def single (i : active I) : Space I := ⟨{addr i}, singleton_mem i⟩

end TopologyByExample.OrdinalTail
