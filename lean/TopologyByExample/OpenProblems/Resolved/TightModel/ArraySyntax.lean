/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Kit

/-!
# Ground sets of valid arrays

Validity uses the root label together with the root tables
of the child arrays.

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

/-- Definability of the first component. -/
theorem fst_def : Definable2 V (fun z p ↦ z = left p) := def_part true

/-- Definability of the second component. -/
theorem snd_def : Definable2 V (fun z p ↦ z = right p) := def_part false

/-- Definability of the root label. -/
theorem lab_def : Definable2 V (fun z p ↦ z = lab p) := by
  unfold lab
  zfdef [fst_def (V := V), Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Definability of the root table. -/
theorem tab_def : Definable2 V (fun z p ↦ z = tab p) := by
  unfold tab
  zfdef [snd_def (V := V), Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Agreement of arrays can be tested in the ground model. -/
theorem same_def : Definable3 V B.Same := by
  unfold Same
  zfdef [B.def_rel, fst_def (V := V), snd_def (V := V), Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed ha).2

/-- Definability of validity. -/
theorem valid_def : Definable1 V B.Valid := by
  have hr := B.raw_mem
  have hg := B.allowed
  unfold Valid
  zfdef [B.def_pass, B.J.def_kid B.letters, lab_def (V := V), tab_def (V := V)]
  all_goals first
    | exact fun _ ha ↦ (closed (apply_mem ha (TransitiveModel.empty_mem (M := V)))).1
    | exact fun _ ha ↦ (closed (apply_mem ha (TransitiveModel.empty_mem (M := V)))).2

/-- The set of arrays carrying a common tag. -/
abbrev tagged (t : ZFSet.{u}) := ZFSet.prod {t} B.raw

/-- Read the common tag. -/
theorem read (hx : x ∈ B.tagged t) : right x ∈ B.raw ∧ x = ZFSet.pair t (right x) := by
  obtain ⟨ha, hb, he⟩ := of_prod hx
  exact ⟨hb, by rwa [ZFSet.mem_singleton.mp ha] at he⟩

/-- Tag an array. -/
theorem tag (t : ZFSet.{u}) (hx : x ∈ B.raw) : ZFSet.pair t x ∈ B.tagged t :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hx⟩

/-- The actual token space for this tag. -/
def tokens (t : ZFSet.{u}) := ZFSet.sep (fun x ↦ B.Valid (right x)) (B.tagged t)

/-- The tagged arrays belong to the model. -/
theorem tagged_mem (ht : t ∈ V) : B.tagged t ∈ V :=
  prod_mem (singleton_mem ht) B.raw_mem

/-- The valid tokens belong to the model. -/
theorem tokens_mem (ht : t ∈ V) : B.tokens t ∈ V := by
  apply sep_mem_of_definable _ (B.tagged_mem ht)
  zfdef [B.valid_def, snd_def (V := V)]
  exact fun _ ha ↦ (closed ha).2

/-- Construct a token. -/
theorem token (t : ZFSet.{u}) (hx : x ∈ B.raw) (hv : B.Valid x) :
    ZFSet.pair t x ∈ B.tokens t :=
  ZFSet.mem_sep.mpr ⟨B.tag t hx, by rwa [right_pair]⟩

/-- Decode a valid token. -/
theorem decode (hx : x ∈ B.tokens t) :
    right x ∈ B.raw ∧ B.Valid (right x) ∧ x = ZFSet.pair t (right x) := by
  obtain ⟨h, hv⟩ := ZFSet.mem_sep.mp hx
  exact ⟨(B.read h).1, hv, (B.read h).2⟩

end Kit

end TopologyByExample.Forcing.LevelSelection
