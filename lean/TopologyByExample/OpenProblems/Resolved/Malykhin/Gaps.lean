/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Marks
import TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Avoiding exceptional changes of mark

Never allow a previously used number to acquire a mark. At a stem
where the possible new marked values form a small set forbid those
as well. Both prescriptions can be carried by one assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {W : ZFSet.{u}}

/-- The successors carrying their own marks. -/
def Diag (W s k : ZFSet.{u}) : Prop := ZFSet.pair (snoc s k) k ∈ W

/-- The assignment eliminating exceptional changes. -/
def block (I W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s k ↦
    (¬ Positive I (Diag W s)) ∧ Diag W s k ∨ ∃ j ∈ ran s, Avoid.Gap W s k j)
    natSeqs ZFSet.omega

theorem mem_block : ZFSet.pair s k ∈ block I W ↔
    s ∈ natSeqs ∧ k ∈ ZFSet.omega ∧
      ((¬ Positive I (Diag W s)) ∧ Diag W s k ∨ ∃ j ∈ ran s, Avoid.Gap W s k j) :=
  pair_mem_pairSep

namespace Run

variable (g : Run V I O R e H)

include g

theorem old_gaps (hm : Marks R O (assignments V I) e Y p W) (hs : s ∈ natSeqs.{u}) :
    ¬ Positive I fun k ↦ ∃ j ∈ ran s, Avoid.Gap W s k j := by
  obtain ⟨m, hm', hb⟩ := exists_bound_ran hs
  suffices ∀ i ∈ ZFSet.omega.{u}, ¬ Positive I fun k ↦ ∃ j ∈ i, Avoid.Gap W s k j from
    fun h ↦ this m hm' (positive_mono h fun _ _ ⟨j, hj, hg⟩ ↦ ⟨j, hb _ hj, hg⟩)
  intro i hi
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  induction n with
  | zero =>
    exact fun h ↦ h ⟨∅, g.ideal.2.2.1 _ ZFSet.omega_zero,
      fun _ _ ⟨j, hj, _⟩ ↦ (ZFSet.notMem_empty _ hj).elim⟩
  | succ n ih =>
    intro h
    apply ih (zfNat_mem_omega n)
    refine positive_mono (split_positive g.ideal h
      (g.small_gap hm hs (zfNat_mem_omega n))) ?_
    rintro k _ ⟨⟨j, hj, hg⟩, hn⟩
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · exact (hn hg).elim
    exact ⟨j, hj, hg⟩

theorem block_mem (hw : W ∈ V) (hm : Marks R O (assignments V I) e Y p W) :
    block I W ∈ assignments V I := by
  have hi := g.imem
  refine mem_assignments.mpr ⟨?_, Filling.pairSep_subset, fun s hs h ↦ ?_⟩
  · refine pairSep_mem ?_ natSeqs_mem omega_mem
    unfold Positive Diag Avoid.Gap snoc
    zfdef
  · have h' := split_positive g.ideal h (g.old_gaps hm hs)
    have h₀ (k) (h : ZFSet.pair s k ∈ block I W ∧
        ¬ ∃ j ∈ ran s, Avoid.Gap W s k j) :=
      (mem_block.mp h.1).2.2.resolve_right h.2
    obtain ⟨k, -, -, hk⟩ := positive_often g.ideal h' ∅ ZFSet.omega_zero
    exact (h₀ k hk).1 (positive_mono h' fun j _ hj ↦ (h₀ j hj).2)

end Run

/-- A marked number appearing beyond a condition that carries the
assignment must come from a positive diagonal. -/
theorem marked_extension (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u})
    (hst : s ⊆ t) (hb : ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, s ⊆ u →
      snoc u k ⊆ t → ZFSet.pair u k ∉ block I W)
    (hj : j ∈ ran t) (hjs : j ∉ ran s) (hm : ZFSet.pair t j ∈ W) :
    ∃ u ∈ natSeqs.{u}, s ⊆ u ∧ snoc u j ⊆ t ∧ Positive I (Diag W u) := by
  induction ht using finSeqs_induction with
  | h0 =>
    obtain ⟨_, h⟩ := mem_ran.mp hj
    exact (ZFSet.notMem_empty _ h).elim
  | hs t ht k hk ih =>
    rcases (subset_snoc_iff hs ht hk).mp hst with rfl | hst'
    · exact (hjs hj).elim
    have hfree := hb t ht k hk hst' subset_rfl
    by_cases he : j = k
    · subst j
      exact ⟨t, ht, hst', subset_rfl, fun h ↦
        hfree (mem_block.mpr ⟨ht, hk, .inl ⟨not_not.mpr h, hm⟩⟩)⟩
    obtain ⟨x, hx⟩ := mem_ran.mp hj
    have hj' : j ∈ ran t := mem_ran.mpr ⟨x, (mem_snoc.mp hx).resolve_left fun h ↦
      he (ZFSet.pair_inj.mp h).2⟩
    have hm' : ZFSet.pair t j ∈ W := by
      by_contra h
      exact hfree (mem_block.mpr ⟨ht, hk, .inr ⟨j, hj', hm, h⟩⟩)
    obtain ⟨u, hu, hsu, hut, hp⟩ := ih hst'
      (fun _ hu _ hv hs hl ↦ hb _ hu _ hv hs (hl.trans (subset_snoc _ _))) hj' hm'
    exact ⟨u, hu, hsu, hut.trans (subset_snoc _ _), hp⟩

end TopologyByExample.Forcing.Malykhin
