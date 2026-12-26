/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Series

/-!
# Recording families along an increasing sequence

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

omit [TransitiveModel V] in
/-- A strictly increasing sequence of ordinals has no repetitions. -/
theorem Ladder.injective (h : Ladder V σ η) (ho : σ.IsOrdinal) :
    Function.Injective η := by
  have hv {m n : ℕ} (hl : m < n) : η m ∈ η n := by
    induction n, hl using Nat.le_induction with
    | base => exact h.step m
    | succ n _ ih => exact (ho.mem (h.mem _)).mem_trans ih (h.step n)
  intro m n he
  rcases lt_trichotomy m n with h | h | h
  · exact (ZFSet.mem_irrefl _ (show η n ∈ η n by simpa [he] using hv h)).elim
  · exact h
  exact (ZFSet.mem_irrefl _ (show η m ∈ η m by simpa [he] using hv h)).elim

/-- A table may be indexed by the cuts themselves. -/
theorem Series.reindex (h : Series V η) (hu : Function.Injective η) (hv : Series V ν) :
    ∃ I ∈ V, (∀ i, i ∈ I ↔ ∃ n, i = η n) ∧ ∃ F ∈ V, ∀ n, apply F (η n) = ν n := by
  obtain ⟨A, ha, he⟩ := h
  obtain ⟨B, hb, hfn, hdom, he'⟩ := hv.graph
  have hi (i) : i ∈ ran A ↔ ∃ n, i = η n := by
    rw [mem_ran]
    constructor
    · rintro ⟨a, hh⟩
      obtain ⟨n, hn⟩ := (he _).mp hh
      exact ⟨_, (ZFSet.pair_inj.mp hn).2⟩
    rintro ⟨n, rfl⟩
    exact ⟨_, (he _).mpr ⟨n, rfl⟩⟩
  have hd : Definable2 V fun i y ↦
      ∃ k ∈ ZFSet.omega, ZFSet.pair k i ∈ A ∧ y = apply B k := by
    have hw : ZFSet.omega.{u} ∈ V := omega_mem
    zfdef [apply_def (V := V), apply_internal]
  obtain ⟨F, hf, -, hh⟩ := exists_selector_of_definable (ran_mem ha) (ran_mem hb) hd
    fun i h ↦ by
      obtain ⟨n, rfl⟩ := (hi i).mp h
      have hi' : zfNat n ∈ dom B := by rw [hdom]; exact zfNat_mem_omega _
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hfn hi'⟩, _, zfNat_mem_omega n,
        (he _).mpr ⟨n, rfl⟩, rfl⟩
  refine ⟨_, ran_mem ha, hi, _, hf, fun n ↦ ?_⟩
  obtain ⟨k, -, hk, hv⟩ := hh _ ((hi _).mpr ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := (he _).mp hk
  obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hm
  rwa [he', ← hu he] at hv

/-- Store all members of a definable ternary relation within a product. -/
theorem store_triples (ha : A ∈ V) (hb : B ∈ V)
    {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} (hs : ∀ n x y, E n x y → x ∈ A ∧ y ∈ B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R)
    (he : ∀ n, ∀ x ∈ A, ∀ y ∈ B, R (zfNat n) x y ↔ E n x y) :
    CaptureFlow.Stored V E := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hv : Definable2 V fun k z ↦ ∃ x ∈ A, ∃ y ∈ B, z = ZFSet.pair x y ∧ R k x y := by
    zfdef [hd]
  refine ⟨_, pairSep_mem hv hw (prod_mem ha hb), fun n x y ↦ ?_⟩
  rw [triple, Filling.pair_mem_pairSep, and_iff_right (zfNat_mem_omega n)]
  constructor
  · rintro ⟨-, u, hu, v, hv, h, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact (he _ _ hu _ hv).mp hr
  intro e
  obtain ⟨hx, hy⟩ := hs n x y e
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, _, hx, _, hy, rfl, (he _ _ hx _ hy).mpr e⟩

end TopologyByExample.Forcing.CaptureMixed
