/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Presentation

/-!
# Closing a countable model under array operations

Only individual children and witnesses for the occurrence of
tables are required. No model closure under sequences is used.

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

/-- The finite collection of closure requirements for the arrays. -/
structure Ready (K : ZFSet.{u}) : Prop where
  /-- The bound function belongs to the model. -/
  bounds : B.b ∈ K
  /-- All children of an array in the model are in the model. -/
  kids : ∀ x ∈ B.raw, x ∈ K → ∀ y, B.J.Kid B.alphabet x y → y ∈ K
  /-- Every table occurring in the model occurs at the root of some such array. -/
  cover : ∀ p ∈ B.U, p ∈ K → ∃ x ∈ B.raw, x ∈ K ∧ tab x = p
  /-- There is at least one array in the model. -/
  inhabited : ∃ x ∈ B.raw, x ∈ K

/-- Any letter can occur at the root of an array. -/
theorem constant (hl : l ∈ B.L) (hp : p ∈ B.U) :
    ∃ x ∈ B.raw, lab x = l ∧ tab x = p := by
  have ha := ZFSet.pair_mem_prod.mpr ⟨hl, hp⟩
  have hv := trans B.letters ha
  obtain ⟨x, hx, hf, he⟩ := Singular.select_rel omega_mem B.letters
    (R := fun _ y ↦ y = ZFSet.pair l p) (by zfdef) (fun _ _ ↦ ⟨_, ha, rfl⟩)
  refine ⟨x, (mem_funsIn omega_mem B.letters).mpr ⟨hx, hf⟩, ?_⟩
  unfold lab tab
  rw [he _ _ (CohenSymmetry.graph hf ZFSet.omega_zero), left_pair, right_pair]
  exact ⟨rfl, rfl⟩

/-- The operation of taking children can be included in the tag. -/
theorem tagged_kids : Tagged V (fun K ↦
    ∀ x ∈ B.raw, x ∈ K → ∀ y, B.J.Kid B.alphabet x y → y ∈ K) := by
  have hr := B.raw_mem
  let R (a y : ZFSet.{u}) := ∃ x ∈ B.raw, ∃ n ∈ ZFSet.omega,
    a = ZFSet.pair x n ∧ y ∈ B.raw ∧ B.J.Child x n y
  have hd : Definable2 V R := by unfold R; zfdef [B.J.def_child]
  apply (Tagged.witness (prod_mem hr omega_mem) hd).imp
  rintro θ K N h x hx hk y ⟨hy, n, hn, he⟩
  have hnk := N.countable_subset (N.omega_mem hk) isCountableIn_omega hn
  obtain ⟨z, hz, _, _, _, _, hp, hz', he'⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩)
    (N.pair hk hnk) ⟨y, trans hr hy, x, hx, n, hn, rfl, hy, he⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  rwa [B.J.unique B.letters hy hz' he he']

/-- A single parameter suffices for the array requirements. -/
theorem tagged_ready (hl : l ∈ B.L) (hp : p ∈ B.U) : Tagged V B.Ready := by
  have hr := B.raw_mem
  have hd : Definable2 V (fun p x ↦ x ∈ B.raw ∧ p = tab x) := by zfdef [tab_def (V := V)]
  have h := ((Tagged.has B.bounds).both B.tagged_kids).both
    (Tagged.witness B.codes hd)
  apply (h.both (Tagged.has (trans B.codes hp))).imp
  rintro θ K _ ⟨⟨⟨hb, hk⟩, hw⟩, hm⟩
  have hc (q) (hq : q ∈ B.U) (hm' : q ∈ K) : ∃ x ∈ B.raw, x ∈ K ∧ tab x = q := by
    obtain ⟨x, hx, _, he⟩ := B.constant hl hq
    obtain ⟨y, hy, hy', he'⟩ := hw _ hq hm' ⟨_, trans hr hx, hx, he.symm⟩
    exact ⟨y, hy', hy, he'.symm⟩
  obtain ⟨x, hx, hx', _⟩ := hc p hp hm
  exact ⟨hb, hk, hc, x, hx, hx'⟩

/-- Individual entries of an array in the model are in the model. -/
theorem letter_model (N : Model V θ K) (hx : x ∈ B.raw) (hk : x ∈ K)
    (hn : n ∈ ZFSet.omega) : left (apply x n) ∈ K ∧ right (apply x n) ∈ K := by
  have hnk := N.countable_subset (N.omega_mem hk) isCountableIn_omega hn
  have hy := Chart.Filters.table_entry N hk (Slots.func B.letters hx) hn hnk
  exact N.unpair ((of_prod (B.letter hx hn)).2.2 ▸ hy :
    ZFSet.pair (left (apply x n)) (right (apply x n)) ∈ K)

/-- Both parts of a tagged token in the model are in the model. -/
theorem parts_model (N : Model V θ K) (hx : x ∈ B.tagged t) (hk : x ∈ K) :
    t ∈ K ∧ right x ∈ K :=
  N.unpair ((B.read hx).2 ▸ hk : ZFSet.pair t (right x) ∈ K)

end Kit

end TopologyByExample.Forcing.LevelSelection
