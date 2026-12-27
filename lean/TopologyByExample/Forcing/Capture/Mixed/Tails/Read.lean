/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Tails.Test
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Tables

/-!
# Uniform access to the traces of all model sets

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

open NoNewReals (names mem_names)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

namespace Walk

variable (w : Walk Λ X)

/-- A relation on a model and a condition for membership in the
visible part of the model. -/
theorem seen_test :
    ∃ R, Definable2 w.world.carrier R ∧
      ∀ K ∈ w.T, ∀ x, R K x ↔ x ∈ w.seen K := by
  obtain ⟨F, hf, he⟩ := w.views
  refine ⟨fun K x ↦ x ∈ w.P.P ∧ x ∈ apply F K, ?_, fun K hk x ↦ ?_⟩
  · have := w.P.P_mem
    zfdef [apply_def (V := w.world.carrier), apply_internal]
  dsimp only
  rw [he _ hk, w.visible hk, ZFSet.mem_inter]

/-- Membership in a late model set on the visible domain, uniformly
in the model and the name of the set. -/
theorem reads :
    ∃ R, Definable3 w.world.carrier R ∧
      ∀ K ∈ w.T, ∀ b ∈ names (Λ.hor w.hi) K, ∀ x ∈ w.seen K,
        R K b x ↔ x ∈ val w.G b := by
  let P := Λ.hor w.index
  let Q := Λ.hor w.hi
  let B := names P (ZFSet.sUnion w.T)
  have hb : B ∈ w.world.carrier := w.ground (name_set P (sUnion_mem w.s.chain.mem))
  have hG : genericSet P (part P w.G) ∈ w.world.carrier :=
    genericSet_mem_genericExtension _ w.here.toIsFilter
  obtain ⟨E, he, he'⟩ := CSIter.valuation_graph hG (fun _ ↦ mem_genericSet w.here.subset) hb
  obtain ⟨F, hf, hf'⟩ := w.membership
  let R (K b x : ZFSet.{u}) := ∃ a ∈ B, a ∈ K ∧ ZFSet.pair a x ∈ E ∧ ZFSet.pair a b ∈ F
  refine ⟨R, by unfold R; zfdef, fun K hk b hb' x hx ↦ ?_⟩
  have good {a} (ha : a ∈ B) (hak : a ∈ K) :
      a ∈ names Q K ∧ val (part P w.G) a = val w.G a := by
    obtain ⟨hn, hv⟩ := CaptureStages.lift (G := w.G) (Λ.cut w.index w.hi w.s.le)
      (mem_names.mp ha).2
    exact ⟨mem_names.mpr ⟨hak, hn⟩, hv⟩
  constructor
  · rintro ⟨a, ha, hak, hax, hab⟩
    rw [(he' _ ha _).mp hax, (good ha hak).2]
    exact (hf' K hk a (good ha hak).1 b hb').mp hab
  rw [w.visible hk] at hx
  obtain ⟨a, hak, hn, rfl⟩ :=
    (mem_genericSubmodel_iff _ w.here.one_mem).mp (ZFSet.mem_inter.mp hx).2
  have ha : a ∈ B := mem_names.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hk, hak⟩, hn⟩
  intro h
  rw [(good ha hak).2] at h
  exact ⟨_, ha, hak, (he' _ ha _).mpr rfl, (hf' K hk a (good ha hak).1 b hb').mpr h⟩

/-- The domain of names for each model is definable in the earlier universe. -/
theorem name_test :
    ∃ R, Definable2 w.world.carrier R ∧
      ∀ K ∈ w.T, ∀ b, R K b ↔ b ∈ names (Λ.hor w.hi) K := by
  let B := names (Λ.hor w.hi) (ZFSet.sUnion w.T)
  have hb : B ∈ w.world.carrier := w.ground (name_set _ (sUnion_mem w.s.chain.mem))
  refine ⟨fun K b ↦ b ∈ B ∧ b ∈ K, by zfdef, fun K hk b ↦ ?_⟩
  exact ⟨fun ⟨h, h'⟩ ↦ mem_names.mpr ⟨h', (mem_names.mp h).2⟩,
    fun h ↦ ⟨mem_names.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hk, (mem_names.mp h).1⟩,
      (mem_names.mp h).2⟩, (mem_names.mp h).1⟩⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
