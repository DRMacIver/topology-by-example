/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Tails.Master
public import TopologyByExample.Forcing.Capture.Mixed.Tails.Read
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Scheme

/-!
# Recording the requirements for models passed in one step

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

/-- Masterhood is uniformly definable on the smaller order. -/
theorem master_test :
    ∃ R, Definable2 w.world.carrier R ∧
      ∀ K ∈ w.T, ∀ y ∈ w.P.P, R K y ↔ IsNGenericIn w.full.carrier w.Q (Λ.view w.hg K) y := by
  obtain ⟨A, ha, ha'⟩ := w.seen_test
  obtain ⟨B, hb, hb'⟩ := w.reads
  obtain ⟨C, hc, hc'⟩ := w.name_test
  let R (K y : ZFSet.{u}) := ∀ b ∈ K, C K b →
    (∀ p ∈ w.P.P, A K p → ∃ q ∈ w.P.P, A K q ∧ B K b q ∧ w.P.Le q p) →
    ∀ r ∈ w.P.P, w.P.Le r y → ∃ x ∈ w.P.P, A K x ∧ B K b x ∧ w.P.Compat r x
  refine ⟨R, ?_, fun K hk y hy ↦ ?_⟩
  · have := w.P.P_mem
    unfold R
    zfdef [ha, hb, hc, definable_le w.P, def_compat w.P]
  rw [w.test hk hy]
  unfold R
  simp only [ha' _ hk, hc' _ hk]
  refine forall_congr' fun b ↦ forall_congr' fun _ ↦ forall_congr' fun hn ↦ ?_
  refine imp_congr ?_ ?_
  · refine forall_congr' fun p ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun hq ↦ ?_
    exact and_congr (hb' _ hk b hn q hq) Iff.rfl
  refine forall_congr' fun r ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    exists_congr fun x ↦ and_congr_right fun _ ↦ and_congr_right fun hx ↦ ?_
  exact and_congr (hb' _ hk b hn x hx) Iff.rfl

/-- The models that are left behind on advancing to the next rung. -/
def passed (n : ℕ) := w.s.tail n ∩ w.s.ν (n+1)

/-- Require the new label to be a master for that entire segment. -/
def finish (n : ℕ) (y : ZFSet.{u}) :=
  ∀ K ∈ w.passed n, IsNGenericIn w.full.carrier w.Q (Λ.view w.hg K) y

/-- These requirements can be used in the fusion scheme. -/
theorem internal : w.InternalTask w.finish := by
  obtain ⟨R, hr, he⟩ := w.master_test
  obtain ⟨F, hf, -, -, hv⟩ := (w.s.sequence.transfer w.ground).graph
  let U (k y : ZFSet.{u}) := ∃ l ∈ ZFSet.omega, l = insert k k ∧
    ∀ K ∈ w.T, (K = apply F k ∨ apply F k ∈ K) → K ∈ apply F l → R K y
  refine ⟨U, ?_, fun n y hy ↦ ?_⟩
  · have := w.ground w.s.chain.mem
    have hw : ZFSet.omega.{u} ∈ w.world.carrier := omega_mem
    unfold U
    zfdef [hr, apply_def (V := w.world.carrier), apply_internal]
  have hs : zfNat (n + 1) = insert (zfNat n) (zfNat n) := rfl
  constructor
  · rintro ⟨l, _, hl, hu⟩ K hk
    rw [← hs] at hl
    subst l
    simp only [hv] at hu
    obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hk
    obtain ⟨hc, hd⟩ := ZFSet.mem_sep.mp ha
    exact (he K hc y hy).mp (hu K hc hd hb)
  intro h
  refine ⟨_, zfNat_mem_omega (n+1), hs, ?_⟩
  simp only [hv]
  exact fun K hk ha hb ↦ (he K hk y hy).mpr
    (h K (ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hk, ha⟩, hb⟩))

end Walk

end TopologyByExample.Forcing.CaptureMixed
