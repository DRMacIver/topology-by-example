/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Hull
public import TopologyByExample.Forcing.SplittingLimit.Build.Pages

/-!
# Scheduling splits and additions to the register

Each closed set at a countable level is coded by the countable set of basic
cylinders it misses. At the scheduled time add the closure of its unique lifts
and its constant request. A separate reading of the code chooses a point to split.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H H' R Q Q' J J' F C s c : ZFSet.{u}}

/-- Read a closed set by a list of cylinders it misses. -/
def decode (H b C : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∀ U ∈ C, ¬ Hits x U) (apply H b)

/-- The entry requested at this stage has the required protection at its own rank. -/
def Listed (V : Set ZFSet.{u}) [TransitiveModel V] (H J a c : ZFSet.{u}) : Prop :=
  fst c ∈ a → Perfect V (fst c) (decode H (fst c) (snd c)) →
    ∃ j ∈ J, fst j = a ∧ Protects V H a (fst c) (decode H (fst c) (snd c)) (snd j)

/-- The first reading of a code asks for two distinct lifts. -/
def SplitTask (H a c : ZFSet.{u}) : Prop :=
  fst c ∈ a → snd c ∈ apply H (fst c) →
    Fork (apply H (insert a a)) (fst c) (snd c)

theorem decode_mem (hh : H ∈ V) (hb : b ∈ V) (hc : C ∈ V) : decode H b C ∈ V :=
  sep_mem_of_definable (by zfdef) (apply_mem hh hb)

theorem decode_congr (C : ZFSet.{u}) (he : apply H' b = apply H b) :
    decode H' b C = decode H b C := by rw [decode, decode, he]

theorem exists_decode (hb : b ∈ V) (hf : F ∈ V) (hc : Closed V b F)
    (hk : Closed V b (apply H b)) (hs : F ⊆ apply H b) :
    ∃ C ∈ powersetIn V (basic V b), decode H b C = F := by
  let C := ZFSet.sep (fun U ↦ ∀ x ∈ F, ¬ Hits x U) (basic V b)
  have hm : C ∈ V := sep_mem_of_definable (by zfdef) (basic_mem hb)
  refine ⟨C, (mem_powersetIn (basic_mem hb)).mpr ⟨hm, ZFSet.sep_subset⟩, ?_⟩
  ext x
  rw [decode, ZFSet.mem_sep]
  refine ⟨fun h ↦ hc.2 x (hk.1 h.1) ?_, fun h ↦
    ⟨hs h, fun _ hu ↦ (ZFSet.mem_sep.mp hu).2 x h⟩⟩
  intro U hu hh
  by_contra he
  exact h.2 U (ZFSet.mem_sep.mpr ⟨hu, fun _ h h' ↦ he ⟨_, h, h'⟩⟩) hh

theorem pick_split (h : Frame V a H) (c : ZFSet.{u}) :
    ∃ s ∈ apply H a, ∀ H', (∀ b ∈ insert a a, apply H' b = apply H b) →
      Fork (apply H' (insert a a)) a s → SplitTask H' a c := by
  by_cases hh : fst c ∈ a ∧ snd c ∈ apply H (fst c)
  · obtain ⟨s, hs, he⟩ := h.project (before_last hh.1) hh.2
    refine ⟨s, hs, fun _ _ hf _ _ ↦ ?_⟩
    rw [← he]
    exact hf.lower (h.ord.subset_of_mem hh.1)
  obtain ⟨s, hs⟩ := h.nonempty
  exact ⟨s, hs, fun _ he _ hb hx ↦
    (hh ⟨hb, (he _ (before_last hb)) ▸ hx⟩).elim⟩

theorem Register.extend (h : Register V a H Q J) (hs : Q ⊆ Q')
    (he : ∀ b ∈ insert a a, apply H' b = apply H b) : Register V (insert a a) H' Q' J :=
  ⟨h.mem, fun j hj ↦ (h.plate j hj).mono (subset_insert_self _)
    (fun b hb ↦ (he b (before_last hb)).symm) hs, h.unique⟩

theorem Register.addPlate (h : Register V a H Q J) (ha : a ∈ V) (hf : F ∈ V)
    (hs : F ⊆ apply H a) (hp : Perfect V a F) :
    Register V (insert a a) H (Q ∪ {fixed V a F F}) (insert (ZFSet.pair a F) J) := by
  have hold := h.extend (Q' := Q ∪ {fixed V a F F})
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) (H' := H) (fun _ _ ↦ rfl)
  have hne : ∀ i ∈ J, fst i ≠ fst (ZFSet.pair a F) := by
    intro i hi he
    rw [fst_pair] at he
    exact ZFSet.mem_irrefl a (he ▸ (h.plate i hi).rank)
  refine ⟨insert_mem (pair_mem ha hf) h.mem, fun j hj ↦ ?_, fun i hi j hj he ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · rw [Plate, fst_pair, snd_pair]
      exact ⟨rfl, last a, hs, hp, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
    exact hold.plate _ hj
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi <;>
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · rfl
  · exact (hne _ hj he.symm).elim
  · exact (hne _ hi he).elim
  exact h.unique _ hi _ hj he

theorem log_plate (h : Working V a H Q R) (hr : Register V a H Q J) (hc : c ∈ V) :
    ∃ N J', Addition V a H R N ∧ Register V (insert a a) H (Q ∪ N) J' ∧
      J ⊆ J' ∧ (∀ j ∈ J', fst j ∈ a → j ∈ J) ∧ Listed V H J' a c := by
  by_cases ht : fst c ∈ a ∧ Perfect V (fst c) (decode H (fst c) (snd c))
  · let D := decode H (fst c) (snd c)
    let E := hull V H a (fst c) D
    have hb := before_last ht.1
    have hd := decode_mem h.frame.mem (fst_mem hc) (snd_mem hc)
    have he := hull_mem h.frame hb hd
    have hp := hull_perfect h.frame hb hd ZFSet.sep_subset ht.2
    have hf := fixed_fresh h he ZFSet.sep_subset hp
    refine ⟨_, _, .one (fixed_mem h.frame.am he he) hf,
      hr.addPlate h.frame.am he ZFSet.sep_subset hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun j hj hl ↦ ?_, fun _ _ ↦ ⟨ZFSet.pair a E, ZFSet.mem_insert _ _, fst_pair, ?_⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · rw [fst_pair] at hl
        exact (ZFSet.mem_irrefl _ hl).elim
      exact hj
    rw [snd_pair]
    exact protects_hull
  exact ⟨∅, J, .empty, hr.extend (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (fun _ _ ↦ rfl),
    fun _ h ↦ h, fun _ h _ ↦ h, fun hb hp ↦ (ht ⟨hb, hp⟩).elim⟩

end TopologyByExample.Forcing.SplittingLimit.Build
