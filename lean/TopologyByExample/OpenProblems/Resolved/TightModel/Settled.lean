/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Widths

/-!
# Deciding the earlier incidences

A label node can be taken so long that all the relevant positive
labels are decided. First handle a single row, then use a common
extension for all rows indexed below the prescribed height.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable (I₀ : Index V D.allRows)

/-- All relevant memberships on one row have been decided. -/
def Settled (δ z t : ZFSet.{u}) :=
  ∀ y ∈ ran z, ∀ i ∈ δ, i ∈ D.I → D.Hit y t i ∨ D.Miss t y i

/-- The incidence decisions required of a node at height δ. -/
def CompleteAt (δ t : ZFSet.{u}) :=
  δ ⊆ dom t ∧ ∀ z ∈ I₀.cut δ, D.Settled δ z t

/-- The test on a single row is definable. -/
theorem settled_def : Definable3 V D.Settled := by
  have ht := D.tree
  have hi := D.opens
  have hr := D.incidences
  unfold Settled Miss Hit
  zfdef [def_range (V := V)]
  exact fun _ ha ↦ ran_mem ha

/-- The requirement on a node is definable. -/
theorem complete_def : Definable2 V (D.CompleteAt I₀) := by
  unfold CompleteAt
  zfdef [D.settled_def, I₀.def_cut]
  exact fun _ ha ↦ I₀.cut_mem ha

/-- A row from the common space has some level. -/
theorem some_level (hz : z ∈ D.allRows) : ∃ β ∈ aleph1In V, z ∈ D.rows β := by
  obtain ⟨hv, β, hb, hf⟩ := D.reading.mem_codes.mp hz
  exact ⟨β, hb, (mem_funsIn (level_mem D.tree hb) D.names).mpr ⟨hv, hf⟩⟩

/-- Decisions persist. -/
theorem settled_up (hz : z ∈ D.allRows) (ht : t ∈ D.T) (hs : s ∈ D.T)
    (hts : t ⊆ s) (h : D.Settled δ z t) : D.Settled δ z s := by
  obtain ⟨β, hb, hz⟩ := D.some_level hz
  intro y hy i hi hi'
  exact (h y hy i hi hi').imp (D.up _ ht _ hs hts i hi' y (D.values hz hb hy))
    fun h ↦ D.miss_up h hts

/-- Decide the memberships on one row. -/
theorem settle (hδ : δ ∈ aleph1In V) (hz : z ∈ D.allRows) (ht : t ∈ D.T) :
    ∃ s ∈ D.T, t ⊆ s ∧ D.Settled δ z s := by
  obtain ⟨β, hb, hz⟩ := D.some_level hz
  have hr := ran_mem (trans (D.rows_mem hb) hz)
  have hd := trans aleph1In_mem hδ
  let P (p t : ZFSet.{u}) := right p ∈ D.I ∧ D.Hit (left p) t (right p)
  have hi := D.opens
  have hR := D.incidences
  have hp : Definable2 V P := by
    unfold P Hit
    zfdef [Kit.fst_def (V := V), Kit.snd_def (V := V)]
    all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ ha ↦ (closed ha).2
  obtain ⟨s, hs, hts, hh⟩ := D.souslin.exists_settling D.tree (prod_mem hr hd)
    (isCountableIn_prod hr hd (D.count_values hz hb) (isCountableIn_of_mem_aleph1In hδ))
    hp (fun p h y hy u hu hyu h' ↦ ⟨h'.1, D.up y hy u hu hyu _ h'.1 _
      (D.values hz hb (of_prod h).1) h'.2⟩) ht
  refine ⟨s, hs, hts, fun y hy i hi hi' ↦ ?_⟩
  have h := hh _ (ZFSet.pair_mem_prod.mpr ⟨hy, hi⟩)
  simp only [P, left_pair, right_pair, hi', true_and] at h
  exact h

/-- A single label node can decide all previous incidences. -/
theorem complete (hδ : δ ∈ aleph1In V) (ht : t ∈ D.T) :
    ∃ s ∈ D.T, t ⊆ s ∧ D.CompleteAt I₀ δ s := by
  have hv := trans aleph1In_mem hδ
  obtain ⟨u, hu, htu, w, hw, hwu⟩ := D.longer ht hδ
  have hle : δ ⊆ dom u := (ZFSet.mem_sep.mp hw).2 ▸ dom_sub hwu
  have hd : Definable2 V (D.Settled δ) := by zfdef [D.settled_def]
  obtain ⟨s, hs, hus, hh⟩ := D.souslin.exists_common D.tree (I₀.cut_mem hv) (I₀.count hδ) hd
    (fun _ h _ hy _ hu ↦ D.settled_up (ZFSet.mem_sep.mp h).1 hy hu)
    (fun _ h _ hx ↦ D.settle hδ (ZFSet.mem_sep.mp h).1 hx) hu
  exact ⟨s, hs, fun _ h ↦ hus (htu h), fun _ h ↦ dom_sub hus (hle h), hh⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
