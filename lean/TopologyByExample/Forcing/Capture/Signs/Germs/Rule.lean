/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Presence
public import TopologyByExample.Forcing.Capture.Signs.Germs.Admissible
public import TopologyByExample.Forcing.Capture.Signs.Germs.Layer

/-!
# The simultaneous rule for all intervals

Use terminal variables, the supplied one-step tables, and composition
through a proper intermediate cut. In the composition rule the name
at that cut only needs to agree with the upper premise on an event
accepted by the intervening projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E A B H p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)

private theorem inter_def {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable3 V fun Y A B ↦ Y = A ∩ B := by
  refine CaptureVertices.definable_op₂ _ (fun _ ha _ hb ↦ inter_mem ha hb) ?_
  have h : Definable3 V fun z A B ↦ z ∈ A ∧ z ∈ B := by zfdef
  exact h.of_iff fun _ _ ↦ ZFSet.mem_inter.symm

/-- Direct transfer through a given one-step table, allowing a change of input code. -/
def Single (i j A p t : ZFSet.{u}) : Prop :=
  j = insert i i ∧ ∃ U ∈ M.carrier, ∃ V ∈ M.carrier,
    ZFSet.pair U V ∈ apply E i ∧ L.Agree j A U ∧ At V p t

/-- Graph of the slice operation. -/
def IsLayer (F B i j A : ZFSet.{u}) := F = L.layer B i j A

theorem def_isLayer : Def5 M.carrier L.IsLayer := L.def_layer

/-- Composition through a cut in the half-open interval. The two intermediate
relation variables are slices of the same set of premises. -/
def Compose (B i j A p t : ZFSet.{u}) : Prop :=
  ∃ k ∈ j, i ⊆ k ∧ ∃ H ∈ M.carrier, L.Valid k H ∧
    ∃ U ∈ M.carrier, L.IsLayer U B i k H ∧ At U p t ∧
    ∃ V ∈ M.carrier, L.IsLayer V B k j A ∧ C.CanMatch f i k (presence (H ∩ V)) p ∅

/-- The three ways of obtaining a new entry. -/
def Rule (B z : ZFSet.{u}) : Prop :=
  ∃ i ∈ M.carrier, ∃ j ∈ M.carrier, ∃ A ∈ M.carrier,
    ∃ p ∈ M.carrier, ∃ t ∈ M.carrier, z = fact i j A p t ∧
      ((t ∈ apply Y j ∧ C.CanMatch f i j A p t) ∨ L.Single i j A p t ∨ L.Compose B i j A p t)

theorem def_single : Def5 M.carrier L.Single := by
  have he := L.tables
  unfold Single
  bookdef [next_def (V := M.carrier), next_mem (V := M.carrier), apply_def (V := M.carrier),
    apply_internal (V := M.carrier), L.def_agree, def_at]

theorem def_rule : Definable2 M.carrier L.Rule := by
  have hy := L.alphabets
  have hi : ∀ A ∈ M.carrier, ∀ B ∈ M.carrier, A ∩ B ∈ M.carrier :=
    fun _ ha _ hb ↦ inter_mem ha hb
  unfold Rule fact Compose
  bookdef [L.def_single, L.def_isLayer, L.def_valid, C.canMatch_def K.book, def_at,
    apply_def (V := M.carrier), apply_internal (V := M.carrier),
    def_presence (V := M.carrier), presence_mem (V := M.carrier), inter_def, hi]

theorem rule_cases (h : L.Rule B (fact i j A p t)) :
    (t ∈ apply Y j ∧ C.CanMatch f i j A p t) ∨ L.Single i j A p t ∨ L.Compose B i j A p t := by
  obtain ⟨_, -, _, -, _, -, _, -, _, -, he, hh⟩ := h
  unfold fact at he
  simp only [ZFSet.pair_inj] at he
  obtain ⟨⟨rfl, rfl, rfl⟩, rfl, rfl⟩ := he
  exact hh

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
