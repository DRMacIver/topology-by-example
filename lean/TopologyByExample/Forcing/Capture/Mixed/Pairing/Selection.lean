/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Statements

/-!
# Selecting the locations before choosing the models

Form a table on the set of all indices at which a location can
be forced. We include the table and its domain in both models.
It is then enough to prove the existence of a location at the
first of the two distinguished indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The data chosen at an index and the statement they force. -/
def Entry (Λ : Layout M) {κ : ZFSet.{u}} (hκ : κ ∈ Λ.δ) (f p i x : ZFSet.{u}) :=
  ∃ q ∈ (Λ.hor hκ).P, ∃ a ∈ i, ∃ b ∈ κ, ∃ τ ∈ M.carrier,
    x = ZFSet.pair q (triple a b τ) ∧ (Λ.hor hκ).Le q p ∧
    (Read M.carrier (apply Λ.E a) fun B _ _ ↦ IsName B τ) ∧
    location.Forced M.carrier (Λ.hor hκ).P (Λ.hor hκ).le q f (orders Λ κ) τ
      (check ∅ (triple i a b))

/-- The location data can be chosen in the ground model. -/
theorem def_entry {hκ : κ ∈ Λ.δ} (hf : Name (Λ.hor hκ) f) (hp : p ∈ (Λ.hor hκ).P) :
    Definable2 M.carrier (Entry Λ hκ f p) := by
  have hB := (Λ.hor hκ).P_mem
  have hL := (Λ.hor hκ).le_mem
  have ho := (orders_name hκ).mem
  have hh := hf.mem
  have hv := trans Λ.mem hκ
  have he := Λ.horizontal
  have hn : Definable2 M.carrier IsName := CaptureCanonical.definable TreePoset.Uniform.isName
  have hu := trans hB hp
  have hck : Definable2 M.carrier (fun y x ↦ y = check ∅ x) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hc : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ h ↦ check_mem (empty_mem _) h
  unfold Entry Read triple
  zfdef [hn, definable_le (Λ.hor hκ),
    apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  refine location.forced_term ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> zfdef [hck, hc]

/-- Select one witness for each index which admits one. -/
theorem selection {hκ : κ ∈ Λ.δ} (hf : Name (Λ.hor hκ) f) (hp : p ∈ (Λ.hor hκ).P) :
    ∃ I ∈ M.carrier, ∃ F ∈ M.carrier,
      (∀ i ∈ κ, (∃ x ∈ M.carrier, Entry Λ hκ f p i x) → i ∈ I) ∧
      ∀ i ∈ I, Entry Λ hκ f p i (apply F i) := by
  have hd := def_entry hf hp
  let I := ZFSet.sep (fun i ↦ ∃ x ∈ M.carrier, Entry Λ hκ f p i x) κ
  have hi : I ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) (trans Λ.mem hκ)
  obtain ⟨F, hF, hv⟩ := choose_table hi hd fun _ hi ↦ (ZFSet.mem_sep.mp hi).2
  exact ⟨_, hi, _, hF, fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h, h'⟩, hv⟩

/-- Location interpreted at a generic. -/
structure Located {Λ : Layout M} {κ : ZFSet.{u}} {hκ : κ ∈ Λ.δ} {G : Set ZFSet.{u}}
    (hg : IsGeneric (Λ.hor hκ) G) (hi : i ∈ κ) (ha : a ∈ κ) (hb : b ∈ κ)
    (f τ : ZFSet.{u}) : Prop where
  name : Name (Λ.hor (Λ.ord.mem_trans ha hκ)) τ
  witness : val G τ ∈ (earlier hg ha).P
  target : apply (val G f) i ∈ (earlier hg hb).P
  reduces : Reduces (earlier hg hi) (Λ.order hg) (val G τ) (apply (val G f) i)

/-- Unpacking an entry and evaluating every assertion. -/
theorem entry_read {hκ : κ ∈ Λ.δ} (hf : Name (Λ.hor hκ) f) (hi : i ∈ κ)
    (hh : Entry Λ hκ f p i (ZFSet.pair q (triple a b τ))) :
    (Λ.hor hκ).Le q p ∧ a ∈ i ∧ ∃ hb : b ∈ κ,
      ∀ G, ∀ hg : IsGeneric (Λ.hor hκ) G, q ∈ G →
        ∃ ha : a ∈ κ, Located hg hi ha hb f τ := by
  obtain ⟨q', hq, a', ha, b', hb, τ', ht, he, hl, hn, hr⟩ := hh
  simp only [triple, ZFSet.pair_inj] at he
  obtain ⟨rfl, rfl, rfl, rfl⟩ := he
  have ho := Λ.ord.mem hκ
  have ha' := ho.mem_trans ha hi
  have ha₀ := Λ.ord.mem_trans ha' hκ
  rw [Λ.read ha₀, read_record] at hn
  have hn' : Name (Λ.hor hκ) τ :=
    ⟨ht, (CaptureStages.lift (G := ∅) (Λ.cut ha₀ hκ (ho.subset_of_mem ha')) hn).1⟩
  have hv := trans Λ.mem hκ
  have hm := check_name (Λ.top hκ) (triple_mem (trans hv hi) (trans hv ha') (trans hv hb))
  refine ⟨hl, ha, hb, fun _ hg hq' ↦ ?_⟩
  obtain ⟨hw, hu, h⟩ := (location_iff hg hi ha' hb).mp
    ((location.forced_iff hf (orders_name hκ) hn' hm hq).mp hr _ hg hq')
  exact ⟨_, ⟨ht, hn⟩, hw, hu, h⟩

end TopologyByExample.Forcing.CapturePairing
