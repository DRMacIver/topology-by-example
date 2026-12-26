/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Interval.Successor
public import TopologyByExample.Forcing.Capture.Mixed.Flow.Fusion

/-!
# Internal sequences and tables along a ladder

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

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}

/-- Construct an internal sequence by giving the graph through
a functional formula on the natural numbers. -/
theorem series_of_def {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (hm : ∀ n, η n ∈ V) (he : ∀ n, ∀ y ∈ V, R (zfNat n) y ↔ y = η n) :
    Series V η := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨Y, hy, hh⟩ := collection_of_definable hd hw fun k hk ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, hm n, (he _ _ (hm n)).mpr rfl⟩
  have hv (n) : η n ∈ Y := by
    obtain ⟨y, hy', h⟩ := hh _ (zfNat_mem_omega n)
    exact (he n y (trans hy hy')).mp h ▸ hy'
  refine ⟨_, pairSep_mem hd hw hy, fun z ↦ ?_⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨k, hk, y, hY, rfl, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨n, by rw [(he _ y (trans hy hY)).mp h]⟩
  rintro ⟨n, rfl⟩
  exact ⟨_, zfNat_mem_omega n, _, hv n, rfl, (he n _ (hm n)).mpr rfl⟩

/-- Each entry belongs to the same universe. -/
theorem Series.entry (h : Series V η) (n : ℕ) : η n ∈ V := by
  obtain ⟨F, hf, -, -, he⟩ := h.graph
  rw [← he]
  exact apply_mem hf (zfNat_mem n)

/-- Evaluate an internal table on an internal sequence. -/
theorem Series.lookup (h : Series V η) (hf : F ∈ V) :
    Series V fun n ↦ apply F (η n) := by
  obtain ⟨A, ha, -, -, he⟩ := h.graph
  have hd : Definable2 V fun k y ↦ y = apply F (apply A k) := by
    zfdef [apply_def (V := V), apply_internal]
  exact series_of_def hd (fun n ↦ apply_mem hf (h.entry n)) fun n y _ ↦ by rw [he]

/-- Read both coordinates of a sequence of ordered pairs. -/
theorem Series.split (h : Series V fun n ↦ ZFSet.pair (η n) (ν n))
    (ha : A ∈ V) (hb : B ∈ V) (hx : ∀ n, η n ∈ A) (hy : ∀ n, ν n ∈ B) :
    Series V η ∧ Series V ν := by
  obtain ⟨F, hf, -, -, he⟩ := h.graph
  have hd : Definable2 V fun k x ↦ ∃ y ∈ B, apply F k = ZFSet.pair x y := by
    zfdef [apply_def (V := V), apply_internal]
  have hd' : Definable2 V fun k y ↦ ∃ x ∈ A, apply F k = ZFSet.pair x y := by
    zfdef [apply_def (V := V), apply_internal]
  refine ⟨series_of_def hd (fun n ↦ trans ha (hx n)) fun n x _ ↦ ?_,
    series_of_def hd' (fun n ↦ trans hb (hy n)) fun n y _ ↦ ?_⟩
  · rw [he]
    exact ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.pair_inj.mp h).1.symm, by rintro rfl; exact ⟨_, hy n, rfl⟩⟩
  rw [he]
  exact ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.pair_inj.mp h).2.symm, by rintro rfl; exact ⟨_, hx n, rfl⟩⟩

end TopologyByExample.Forcing.CaptureMixed
