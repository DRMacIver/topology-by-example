/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Series
public import TopologyByExample.Forcing.Capture.Mixed.Climb.Table
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Tables
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Models

/-!
# Internal tables of orders, models and tails

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

/-- The tail of a tower is definable given its first member. -/
theorem def_rest (ht : T ∈ V) (hf : F ∈ V) :
    Definable2 V fun j y ↦ y = rest T (apply F j) := by
  have hd : Definable2 V fun j y ↦ ∀ x ∈ V,
      x ∈ y ↔ x ∈ T ∧ (x = apply F j ∨ apply F j ∈ x) := by
    zfdef [apply_def (V := V), apply_internal]
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun N ↦ ?_, fun h N _ ↦ ?_⟩
  · rw [rest, ZFSet.mem_sep]
    exact ⟨fun hn ↦ (h _ (trans (hρ 1) hn)).mp hn, fun hh ↦ (h _ (trans ht hh.1)).mpr hh⟩
  rw [show ρ 1 = rest T (apply F (ρ 0)) from h, rest, ZFSet.mem_sep]

namespace Walk

variable (w : Walk Λ X)

/-- The list of orders is available in the smaller universe. -/
theorem orders : Series w.world.carrier fun n ↦ record (w.near n) := by
  have h := (w.s.ladder.series.transfer (show M.carrier ⊆ w.world.carrier from
    subset_genericExtension _ w.here.one_mem)).lookup ((Λ.previous_name w.index).value w.here)
  have he (n) := (Λ.previous_value (Λ.empty w.here) (w.s.ladder.mem n)).trans
    (Λ.old_live w.here (w.rung n) (w.small n)).code
  exact (funext he : _ = fun n ↦ record (w.near n)) ▸ h

/-- The sets of conditions are available separately. -/
theorem carriers : Series w.world.carrier fun n ↦ (w.near n).P := by
  obtain ⟨F, hf, -, -, he⟩ := w.orders.graph
  have hd : Definable2 w.world.carrier fun k x ↦
      Read w.world.carrier (apply F k) fun B _ _ ↦ x = B := by
    unfold Read triple
    zfdef [apply_def (V := w.world.carrier), apply_internal]
  exact series_of_def hd (fun n ↦ (w.near n).P_mem) fun n x _ ↦ by rw [he, read_record]

/-- All lifts at the supremum can be evaluated together. -/
theorem views : Listed w.world.carrier w.T fun K _ ↦ Λ.view w.here K := by
  have hd : Definable2 M.carrier fun K y ↦ y = genericSubmodelName (Λ.hor w.index) K := by
    have hp := (Λ.hor w.index).P_mem
    have ho := (Λ.hor w.index).one_mem
    have hn : Definable2 M.carrier IsName := CaptureCanonical.definable TreePoset.Uniform.isName
    have h : Definable2 M.carrier (ModelName (Λ.hor w.index).P (Λ.hor w.index).one) := by
      unfold ModelName
      zfdef [hn]
    exact h.of_iff fun _ _ ↦ modelName_iff
  obtain ⟨f, hf, he⟩ := listed w.s.chain.mem hd
    (F := fun K _ ↦ genericSubmodelName (Λ.hor w.index) K)
    (fun K hk ↦ genericSubmodelName_mem _ (trans w.s.chain.mem hk)) (fun _ _ _ _ ↦ Iff.rfl)
  have ht := pack_name (Λ.top w.index) w.s.chain.mem hf fun K hk ↦ by
    rw [he K hk]
    exact isName_genericSubmodelName _ _
  refine ⟨_, ht.value w.here, fun K hk ↦ ?_⟩
  rw [values_apply (Λ.empty w.here) hk, he K hk]
  rfl

/-- The lifted models at the supremum form an internal sequence. -/
theorem heads : Series w.world.carrier fun n ↦ Λ.view w.here (w.s.ν n) := by
  obtain ⟨f, hf, he⟩ := w.views
  have hw : M.carrier ⊆ w.world.carrier := subset_genericExtension _ w.here.one_mem
  have h := (w.s.sequence.transfer hw).lookup hf
  exact (funext (fun n ↦ he _ (w.s.member n)) :
    (fun n ↦ apply f (w.s.ν n)) = fun n ↦ Λ.view w.here (w.s.ν n)) ▸ h

/-- Tails read with the local generic of each rung. -/
theorem tails : Series w.world.carrier w.localTail := by
  obtain ⟨I, hi, he, F, hf, hh⟩ := w.s.ladder.series.reindex
    (w.s.ladder.injective w.s.ordinal) w.s.sequence
  have hd : I ⊆ Λ.δ := by
    intro j hj
    obtain ⟨n, rfl⟩ := (he _).mp hj
    exact w.rung n
  have hs : I ⊆ w.endCut := by
    intro j hj
    obtain ⟨n, rfl⟩ := (he _).mp hj
    exact w.s.ladder.mem n
  have hv (j) (hj : j ∈ I) : IsChain M.carrier w.θ (rest w.T (apply F j)) := by
    obtain ⟨n, rfl⟩ := (he _).mp hj
    rw [hh]
    exact w.s.tail_chain n
  obtain ⟨f, hf', he'⟩ := listed_families w.here hi hd hs
    (def_rest w.s.chain.mem hf) (fun j hj ↦ (hv j hj).mem) (fun j hj ↦ (hv j hj).countable)
  have hu := (w.s.ladder.series.transfer (show M.carrier ⊆ w.world.carrier from
    subset_genericExtension _ w.here.one_mem)).lookup hf'
  have eq (n) : apply f (w.s.η n) = w.localTail n := by
    rw [he' _ ((he _).mpr ⟨n, rfl⟩)]
    dsimp only
    rw [hh, (Λ.cut (w.rung n) w.index (w.small n)).part_part]
  exact (funext eq : _ = w.localTail) ▸ hu

end Walk

end TopologyByExample.Forcing.CaptureMixed
