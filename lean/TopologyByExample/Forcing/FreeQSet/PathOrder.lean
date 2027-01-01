/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.BinaryAll
public import TopologyByExample.Forcing.Constructible.DefinablePowersetDefinable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A shared order on tuples of binary strings

Applying length followed by lexicographic order twice gives a well-order
belonging to every transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A R : ZFSet.{u}}

private theorem of_relation {r : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : ∀ x ∈ A, ¬ r x x)
    (ht : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, r x y → r y z → r x z)
    (hc : ∀ x ∈ A, ∀ y ∈ A, r x y ∨ x = y ∨ r y x)
    (hw : WellFounded fun x y : {z : ZFSet.{u} // z ∈ A} ↦ r x.val y.val) :
    IsStrictWellOrder A (ZFSet.pairSep r A A) := by
  refine ⟨fun p hp ↦ ?_, fun x hx h ↦ hi x hx (pair_mem_pairSep.mp h).2.2,
    fun x hx y hy z hz h h' ↦ pair_mem_pairSep.mpr ⟨hx, hz,
      ht x hx y hy z hz (pair_mem_pairSep.mp h).2.2 (pair_mem_pairSep.mp h').2.2⟩,
    fun x hx y hy ↦ ?_, Subrelation.wf (fun h ↦ (pair_mem_pairSep.mp h).2.2) hw⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  rcases hc x hx y hy with h | h | h
  · exact .inl (pair_mem_pairSep.mpr ⟨hx, hy, h⟩)
  · exact .inr (.inl h)
  exact .inr (.inr (pair_mem_pairSep.mpr ⟨hy, hx, h⟩))

private theorem seqOrder_mem (ha : A ∈ V) (hr : R ∈ V) :
    ZFSet.pairSep (LexFinSeqLt ZFSet.omega A R) (finSeqs A) (finSeqs A) ∈ V := by
  have hf : Definable2 V (LexFinSeqLt ZFSet.omega A R) :=
    ((pureDelta0_lexFinSeqLt 2 3 4 0 1).toDefinable2 (M := V) [ZFSet.omega, A, R]
      (by simp [omega_mem, ha, hr])).of_iff fun _ _ ↦ Iff.rfl
  exact pairSep_mem hf (finSeqs_mem_of_mem ha) (finSeqs_mem_of_mem ha)

private theorem seqOrder (ha : A ∈ V) (ha' : A ∈ W) (hr : R ∈ V) (hr' : R ∈ W)
    (h : IsStrictWellOrder A R) :
    ∃ L ∈ V, L ∈ W ∧ IsStrictWellOrder (finSeqs A) L := by
  refine ⟨_, seqOrder_mem ha hr, seqOrder_mem ha' hr', of_relation
    (fun _ _ ↦ lexFinSeqLt_irrefl h) (fun _ _ _ _ _ _ ↦ lexFinSeqLt_trans h)
    (fun _ hx _ hy ↦ lexFinSeqLt_trichotomous h hx hy) (wellFounded_lexFinSeqLt h)⟩

/-- The two models can use the same well-order on the nodes. -/
theorem tuple_order (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] :
    ∃ L ∈ V, L ∈ W ∧ IsStrictWellOrder (finSeqs rndBinSeqs) L := by
  have h : ZFSet.IsOrdinal (zfNat.{u} 2) := isOrdinal_omega.mem (zfNat_mem_omega 2)
  have hv : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hw : zfNat.{u} 2 ∈ W := trans omega_mem (zfNat_mem_omega 2)
  have ho : IsStrictWellOrder (zfNat.{u} 2)
      (ZFSet.pairSep (· ∈ ·) (zfNat 2) (zfNat 2)) :=
    of_relation (fun x _ ↦ ZFSet.mem_irrefl x)
      (fun _ _ _ _ _ hz ↦ (h.mem hz).isTransitive.mem_trans)
      (fun _ hx _ hy ↦ (h.mem hx).mem_trichotomous (h.mem hy))
      (InvImage.wf Subtype.val ZFSet.mem_wf)
  obtain ⟨L, hL, hL', h₁⟩ := seqOrder hv hw
    (pairSep_mem (by zfdef) hv hv) (pairSep_mem (by zfdef) hw hw) ho
  exact seqOrder rndBinSeqs_mem rndBinSeqs_mem hL hL' h₁

end TopologyByExample.Forcing.FreeQSet
