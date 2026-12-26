/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ArrayModel

/-!
# An array representing the countable model

At the model height, install the chosen label above exactly
the arrays from the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

/-- The test a proposed master label has to pass. -/
structure Offers (K l : ZFSet.{u}) : Prop where
  /-- The label belongs to the label space. -/
  label : l ∈ B.L
  /-- It is an allowed label. -/
  good : l ∈ B.good
  /-- It is at the model height. -/
  height : left l = Model.height V K
  /-- All the demands from the submodel are met. -/
  passes : ∀ p ∈ B.U, p ∈ K → B.pass l p

variable (ht : t ∈ V)

/-- A token for the model with the prescribed label. -/
structure Crown (K l m : ZFSet.{u}) : Prop where
  /-- Validity in the actual deck. -/
  token : m ∈ (B.deck ht).X
  /-- It carries the chosen label. -/
  label : (B.deck ht).label m = l
  /-- Its height is the height of the model. -/
  height : (B.deck ht).ht m = Model.height V K
  /-- Its children are the tagged arrays in the model. -/
  kids : ∀ a, a ∈ (B.copies ht).kids m ↔ a ∈ B.tagged t ∧ a ∈ K

/-- Install a master label above the arrays in the model. -/
theorem crown (N : Model V θ K) (hk : t ∈ K) (hr : B.Ready K) (ho : B.Offers K l) :
    ∃ m, B.Crown ht K l m := by
  obtain ⟨b, hb, hbk⟩ := hr.inhabited
  have hy := inter_mem N.elem.1 B.raw_mem
  have hc := isCountableIn_of_subset hy N.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) N.elem.2.1
  obtain ⟨x, hx, he, hd⟩ := B.J.graft B.letters
    (ZFSet.pair_mem_prod.mpr ⟨ho.label, B.table hb⟩) hy hc
    (ZFSet.mem_inter.mpr ⟨hbk, hb⟩) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  have hl : lab x = l := by rw [lab, he, left_pair]
  have hv : B.Valid x := by
    unfold Valid
    rw [hl]
    exact ⟨ho.good, fun a ha h ↦ ho.passes _ (B.table ha)
      (B.letter_model N ha (ZFSet.mem_inter.mp ((hd _).mp h)).1 ZFSet.omega_zero).2⟩
  have ht' : ZFSet.pair t x ∈ (B.deck ht).X := B.token t hx hv
  have h' : (B.deck ht).label (ZFSet.pair t x) = l := by
    rw [B.deck_label ht ht', right_pair, hl]
  refine ⟨_, ht', h', (B.ht_eq ht ht').trans ((congrArg left h').trans ho.height), fun a ↦ ?_⟩
  change B.Kid t (ZFSet.pair t x) a ↔ _
  unfold Kid
  rw [right_pair, hd]
  constructor
  · rintro ⟨_, ha, h⟩
    have h' := N.pair hk (ZFSet.mem_inter.mp h).1
    exact ⟨ha, (B.read ha).2.symm ▸ h'⟩
  rintro ⟨ha, hak⟩
  exact ⟨hx, ha, ZFSet.mem_inter.mpr ⟨(B.parts_model N ha hak).2, (B.read ha).1⟩⟩

namespace Crown

variable {B ht} (C : B.Crown ht K l m)
include C

/-- A crown represents the model as required by the abstract comparison argument. -/
theorem represents (N : Model V θ K) (hr : B.Ready K) : (B.copies ht).Represents K m := by
  refine ⟨C.token, fun a ha ↦ ((C.kids a).mp ha).2, ?_, ?_⟩
  · intro x hk hx
    have h := B.to_tagged hx
    refine ⟨(C.kids _).mpr ⟨h, hk⟩, ?_⟩
    intro y hy
    obtain ⟨htk, h'⟩ := B.parts_model N h hk
    have hyk := hr.kids _ (B.read h).1 h' _ hy.2.2
    have hm := N.pair htk hyk
    exact (C.kids _).mpr ⟨hy.2.1, (B.read hy.2.1).2.symm ▸ hm⟩
  intro x hk hx
  have h := B.to_tagged hx
  have hl := B.label (B.read h).1
  have hlk := (B.letter_model N (B.read h).1 (B.parts_model N h hk).2 ZFSet.omega_zero).1
  have hb := Chart.Filters.table_entry N hr.bounds B.limit hl hlk
  have hbk := ZFSet.mem_inter.mpr ⟨hb, apply_mem_codomain B.limit hl⟩
  rw [C.height, B.deck_height ht hx, B.deck_bound, B.deck_label ht hx]
  exact ⟨((isOrdinal_aleph1In.mem (B.count _ hl)).mem_of_subset_of_mem
    (isOrdinal_aleph1In.mem N.height_mem) (B.high _ hl) hbk), hbk⟩

/-- A higher compatible token meets the demands from all tables in K. -/
theorem imposes (N : Model V θ K) (hr : B.Ready K) (hk : t ∈ K)
    (hy : y ∈ (B.deck ht).X) (hl : Model.height V K ⊆ (B.deck ht).ht y)
    (h : (B.deck ht).Link m y) (hp : p ∈ B.U) (hpk : p ∈ K) :
    B.pass ((B.deck ht).label y) p := by
  obtain ⟨a, ha, hak, he⟩ := hr.cover _ hp hpk
  have h' := B.impose ht C.token hy (C.height.symm ▸ hl) h
    ((C.kids _).mpr ⟨B.tag t ha, N.pair hk hak⟩)
  rwa [right_pair, he] at h'

end Crown

end Kit

end TopologyByExample.Forcing.LevelSelection
