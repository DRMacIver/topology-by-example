/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Layout

/-!
# Reading the vertical system at later cuts

A sequence of earlier orders with complete inclusions can be read
in any later horizontal extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- The order and its complete suborders, in a universe in which the
name of the order can already be interpreted. -/
structure Live (L : Layout M) (G : Set ZFSet.{u}) (i : ZFSet.{u}) (P : ForcingPoset V) :
    Prop extends CaptureStages.Stage P i where
  /-- Interpretation of the current name. -/
  code : val G (L.code i) = record P
  /-- Interpretations of earlier names. -/
  before : ∀ j ∈ i, ∃ Q : ForcingPoset V, val G (L.code j) = record Q ∧ Cut Q P

/-- A live order has complete embeddings from all the preceding ones. -/
theorem Live.cut (h : L.Live G i P) (hj : j ∈ i) (he : val G (L.code j) = record Q) :
    Cut Q P := by
  obtain ⟨A, ha, hc⟩ := h.before j hj
  rwa [record_inj (he.symm.trans ha)]

/-- Transport a live order into a larger universe. -/
theorem Live.transfer (h : L.Live G i P) (hw : V ⊆ W)
    (hv : ∀ j, j ∈ insert i i → val G (L.code j) = val J (L.code j)) :
    L.Live J i (later P hw) := by
  refine ⟨⟨h.normal, h.top, h.labels⟩, (hv i (ZFSet.mem_insert i i)).symm.trans h.code, ?_⟩
  intro j hj
  obtain ⟨Q, he, hc⟩ := h.before j hj
  exact ⟨later Q hw, (hv j (ZFSet.mem_insert_of_mem i hj)).symm.trans he, hc.later hw⟩

/-- Liveness for every horizontal generic at a cut. -/
def Valid (L : Layout M) {i} (hi : i ∈ L.δ) :=
  ∀ G, ∀ hg : IsGeneric (L.hor hi) G, ∃ P : ForcingPoset (L.world hg).carrier, L.Live G i P

/-- The horizontal generic can be restricted to an earlier cut. -/
theorem Valid.transfer {hi : i ∈ L.δ} (h : L.Valid hi) {hj : j ∈ L.δ} (hij : i ⊆ j)
    (hg : IsGeneric (L.hor hj) G) : ∃ P : ForcingPoset (L.world hg).carrier, L.Live G i P := by
  have c := L.cut hi hj hij
  obtain ⟨P, hp⟩ := h _ (c.generic hg)
  refine ⟨_, hp.transfer (W := (L.world hg).carrier) (c.extension G) ?_⟩
  intro k hk
  have hko := (ZFSet.isOrdinal_succ (L.ord.mem hi)).mem hk
  have hs := (hko.subset_iff_eq_or_mem (L.ord.mem hi)).mpr (ZFSet.mem_insert_iff.mp hk)
  have hki := hko.mem_of_subset_of_mem L.ord hs hi
  rw [← L.value hki hi hs (part (L.hor hi) G), (L.cut hki hi hs).part_part,
    L.value hki hj (fun _ h ↦ hij (hs h))]

/-- The earlier table reinterpreted in this generic extension. -/
abbrev previousNames (L : Layout M) (i : ZFSet.{u}) :=
  pack i (table L.recipe L.horizontal L.patterns i)

/-- The sequence name is a name for the horizontal forcing up to this cut. -/
theorem previous_name (L : Layout M) (hi : i ∈ L.δ) : Name (L.hor hi) (L.previousNames i) := by
  have hv := trans L.mem hi
  refine pack_name (L.top hi) hv (table_mem _ _ _ hv) fun j hj ↦ ?_
  rw [table_apply _ _ _ hj]
  have h := L.ord.mem_trans hj hi
  exact (CaptureStages.lift (G := ∅) (L.cut h hi ((L.ord.mem hi).subset_of_mem hj))
    (L.name h).isName).1

/-- Reading an entry out of the interpreted sequence. -/
theorem previous_value (L : Layout M) (hg : ∅ ∈ G) (hj : j ∈ i) :
    apply (val G (L.previousNames i)) j = val G (L.code j) := by
  rw [previousNames, values_apply hg hj, table_apply _ _ _ hj]

/-- Assembling the earlier live entries as a line. -/
theorem line (L : Layout M) {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hs : ∀ j ∈ i, ∃ P : ForcingPoset (L.world hg).carrier, L.Live G j P) :
    Line (L.world hg).carrier i (val G (L.previousNames i)) where
  ord := L.ord.mem hi
  mem := (L.previous_name hi).value hg
  fn := values_fn (L.empty hg)
  dom_eq := values_dom (L.empty hg)
  entry := by
    intro j hj
    obtain ⟨_, h⟩ := hs j hj
    exact ⟨_, (L.previous_value (L.empty hg) hj).trans h.code, h.toStage⟩
  chain := by
    intro j k hj hk hjk P Q hp hq
    rw [L.previous_value (L.empty hg) hj] at hp
    rw [L.previous_value (L.empty hg) hk] at hq
    rcases (((L.ord.mem hi).mem hj).subset_iff_eq_or_mem ((L.ord.mem hi).mem hk)).mp hjk with
      rfl | h
    · rw [record_inj (hp.symm.trans hq)]
      exact .refl _
    obtain ⟨R, hr⟩ := hs k hk
    rw [record_inj (hq.symm.trans hr.code)]
    exact hr.cut h hp

end Layout

end TopologyByExample.Forcing.CaptureMixed
