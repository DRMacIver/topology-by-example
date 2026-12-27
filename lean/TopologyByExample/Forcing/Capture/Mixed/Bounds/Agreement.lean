/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Generic
public import TopologyByExample.Forcing.NoNewReals.Codes
public import TopologyByExample.Forcing.NoNewReals.Transfer

/-!
# Truth on a countable elementary model from an earlier cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open NoNewReals (names mem_names)

variable {P Q : ForcingPoset M.carrier}

/-- Every condition of the full order belonging to the model is
already present at this cut. -/
structure Supports (P Q : ForcingPoset M.carrier) (θ K : ZFSet.{u}) : Prop where
  /-- Complete suborder. -/
  cut : Cut P Q
  /-- The whole forcing is ccc. -/
  ccc : HasCCC M.carrier Q
  /-- The model has the full forcing data. -/
  knows : Knows Q θ K
  /-- Model conditions are in the suborder. -/
  bound : ∀ q ∈ Q.P, q ∈ K → q ∈ P.P

/-- The collection of names from a model is a ground set. -/
theorem name_set (Q : ForcingPoset M.carrier) (hk : K ∈ M.carrier) :
    names Q K ∈ M.carrier :=
  sep_mem_of_definable (definable1_isName Q.P_mem) hk

namespace Supports

variable (s : Supports P Q θ K) (hg : IsGeneric Q G)
include s hg

/-- Every dense set in the model has a common witness in two generics
with the same projection. -/
theorem common (_hj : IsGeneric Q J) (he : part P J = part P G)
    (hd : D ∈ K) (hs : D ⊆ Q.P) (hv : Q.IsDense D) : ∃ u ∈ D, u ∈ G ∧ u ∈ J := by
  have h := s.knows
  obtain ⟨q, hq, hh⟩ := generic_meets_dense_inter_submodel Q h.elem.1 (h.toModel.trans hd)
    hd hs hv (ccc_master s.ccc h.toModel h.points h.order Q.one_mem_P) hg hg.one_mem
  obtain ⟨hdq, hkq⟩ := ZFSet.mem_inter.mp hh
  have hu : q ∈ part P J := he.symm ▸ (mem_part.mpr ⟨s.bound q (hs hdq) hkq, hq⟩ : q ∈ part P G)
  exact ⟨_, hdq, hq, (mem_part.mp hu).2⟩

/-- Atomic membership for model names is independent of the tail generic. -/
theorem agree (hj : IsGeneric Q J) (he : part P J = part P G)
    (ha : a ∈ names Q K) (hb : b ∈ names Q K) :
    val G a ∈ val G b ↔ val J a ∈ val J b := by
  have h := s.knows
  obtain ⟨ha', hn⟩ := mem_names.mp ha
  obtain ⟨hb', hn'⟩ := mem_names.mp hb
  exact NoNewReals.transfer h.toModel h.points h.order h.pow hg hj
    (fun _ hd hs hv ↦ s.common hg hj he hd hs hv) (PureDelta0.mem 0 1) [a, b]
    (by simp [ha', hb']) (by simp [hn, hn'])

/-- Truth can thus be tested by searching the quotient for a single
condition forcing the statement. -/
theorem test (ha : a ∈ names Q K) (hb : b ∈ names Q K) :
    val G a ∈ val G b ↔ ∃ q ∈ residual P Q (part P G), ForcesMem Q q a b := by
  obtain ⟨ha', hn⟩ := mem_names.mp ha
  obtain ⟨hb', hn'⟩ := mem_names.mp hb
  have hm := s.knows.toModel
  constructor
  · intro ht
    obtain ⟨q, hq, hf⟩ := (truth_mem hg (hm.trans ha') (hm.trans hb') hn hn').mp ht
    exact ⟨_, quotient_points s.cut _ ▸ (quotient_generic s.cut hg).subset hq, hf⟩
  rintro ⟨q, hq, hf⟩
  obtain ⟨hq', h⟩ := (mem_residual (s.cut.generic hg)).mp hq
  obtain ⟨J, hj, hqj, he⟩ := s.cut.extend (s.cut.generic hg) hq' h
  exact (s.agree hg hj he ha hb).mpr
    ((truth_mem hj (hm.trans ha') (hm.trans hb') hn hn').mpr ⟨_, hqj, hf⟩)

end Supports

end TopologyByExample.Forcing.CaptureMixed
