/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Admissible

/-!
# Slices of a simultaneous relation of projections

Tag an entry with the two cuts of the interval and the input graph.
Take the downward closure in each slice, so arbitrary sets of rule
premises give open codes. Interpretation at a generic still only
requires a witness among the original premises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E A B p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)

/-- A conclusion about one interval and one input code. -/
def fact (i j A p t : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair i (ZFSet.pair j A)) (ZFSet.pair p t)

/-- Open code on an individual slice of an arbitrary set of facts. -/
def layer (_L : LabelPlan K o Y E) (B i j A : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ ∃ q ∈ C.augmentedP i, C.AugLe f i p q ∧ fact i j A q t ∈ B)
    (C.augmentedP i) (apply Y i)

theorem layer_mem (hb : B ∈ M.carrier) (hi : i ∈ M.carrier) (hj : j ∈ M.carrier)
    (ha : A ∈ M.carrier) : L.layer B i j A ∈ M.carrier := by
  refine pairSep_mem ?_ (C.augmentedP_internal _ hi) (apply_mem L.alphabets hi)
  have hp := C.augmentedP_internal _ hi
  unfold fact
  zfdef [C.augLe_def K.book]

theorem def_layer :
    Def5 M.carrier fun F B i j A ↦ F = L.layer B i j A := by
  have hy := L.alphabets
  have h : Def5 M.carrier fun F B i j A ↦ ∀ z ∈ M.carrier, z ∈ F ↔
      ∃ p ∈ C.augmentedP i, ∃ t ∈ apply Y i, z = ZFSet.pair p t ∧
        ∃ q ∈ C.augmentedP i, C.AugLe f i p q ∧ fact i j A q t ∈ B := by
    unfold fact
    bookdef [C.augmentedP_def, C.augmentedP_internal, apply_def (V := M.carrier),
      apply_internal (V := M.carrier), C.augLe_def K.book]
  unfold Def5 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = L.layer (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  rw [internal_ext (hρ 0) (L.layer_mem (hρ 1) (hρ 2) (hρ 3) (hρ 4))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

theorem at_layer (I : C.Iter f i) :
    At (L.layer B i j A) p t ↔ p ∈ I.augmented.P ∧ t ∈ apply Y i ∧
      ∃ q ∈ I.augmented.P, I.augmented.Le p q ∧ fact i j A q t ∈ B := by
  rw [At, layer, Filling.pair_mem_pairSep]
  simp only [I.augLe_iff]
  rfl

theorem layer_code (hb : B ∈ M.carrier) (I : C.Iter f i) (J : C.Iter f j)
    (ha : A ∈ M.carrier) : Code I.augmented (apply Y i) (L.layer B i j A) := by
  refine ⟨L.layer_mem hb I.mem J.mem ha, Filling.pairSep_subset, ?_⟩
  intro p q t h hp
  obtain ⟨-, ht, r, hr, hpr, he⟩ := (L.at_layer I).mp hp
  exact (L.at_layer I).mpr ⟨h.mem_left, ht, _, hr, h.trans hpr, he⟩

theorem happens_layer (I : C.Iter f i) (x : I.augmented.Generics) :
    Happens (L.layer B i j A) x.val t ↔ t ∈ apply Y i ∧ ∃ p ∈ x.val, fact i j A p t ∈ B := by
  constructor
  · rintro ⟨p, hp, he⟩
    obtain ⟨-, ht, q, hq, hle, h⟩ := (L.at_layer I).mp he
    exact ⟨ht, _, x.property.upward hp hq hle, h⟩
  rintro ⟨ht, p, hp, h⟩
  have hp' := x.property.subset hp
  exact ⟨_, hp, (L.at_layer I).mpr ⟨hp', ht, p, hp', .refl hp', h⟩⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
