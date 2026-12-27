/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Closure
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Least closed sets and induction

Finitely many elements of the union of an increasing sequence belong to a
common stage. Thus the union of the stages is closed under the operation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K U A B E x f : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Closure under an operation inside the given domain. -/
def Closed (K U : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (A : ZFSet.{u}) : Prop :=
  K ⊆ A ∧ A ⊆ U ∧ ∀ E, Small A E → ∀ y ∈ U, R E y → y ∈ A

/-- Closure accompanied by an unrestricted induction principle. -/
structure Build (K U : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (A : ZFSet.{u}) : Prop where
  closed : Closed K U R A
  ind : ∀ P : ZFSet.{u} → Prop, (∀ x ∈ K, P x) →
    (∀ E, Small A E → (∀ y ∈ E, P y) → ∀ x ∈ U, R E x → P x) → ∀ x ∈ A, P x

/-- The induction principle implies minimality. -/
theorem Build.le (h : Build K U R A) (hB : Closed K U R B) : A ⊆ B := by
  exact fun _ hx ↦ h.ind (fun x ↦ x ∈ B) (fun _ h ↦ hB.1 h) (fun _ he ih ↦
    hB.2.2 _ ⟨he.1, fun _ h ↦ ih _ h⟩) _ hx

/-- Finitely many elements of the union lie together in some stage. -/
theorem common_stage {H : Set ZFSet.{u}} (hf : H.Finite)
    (h : ∀ x ∈ H, ∃ n : ℕ, x ∈ apply f (zfNat n))
    (hm : ∀ i j : ℕ, i ≤ j → apply f (zfNat i) ⊆ apply f (zfNat j)) :
    ∃ n : ℕ, ∀ x ∈ H, x ∈ apply f (zfNat n) := by
  induction H, hf using Set.Finite.induction_on with
  | empty => exact ⟨0, fun _ h ↦ h.elim⟩
  | @insert x H _ _ ih =>
    obtain ⟨i, hi⟩ := h x (Set.mem_insert x H)
    obtain ⟨j, hj⟩ := ih fun _ hy ↦ h _ (.inr hy)
    refine ⟨max i j, fun y hy ↦ ?_⟩
    rcases hy with rfl | hy
    · exact hm _ _ (le_max_left _ _) hi
    exact hm _ _ (le_max_right _ _) (hj _ hy)

/-- Build the least closed set. -/
theorem build (hu : U ∈ V) (hr : Definable2 V R) (ho : Operation U R)
    (hk : K ∈ V) (hs : K ⊆ U) :
    ∃ A ∈ V, Build K U R A ∧ (IsCountableIn V K → IsCountableIn V A) := by
  obtain ⟨f, hf, hff, h0, ht, hm, hc⟩ := stages hu hr ho hk hs
  let A := ZFSet.sUnion (ran f)
  have he (x) : x ∈ A ↔ ∃ n : ℕ, x ∈ apply f (zfNat n) := by
    unfold A
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨Y, hy, hx⟩
      obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hff).mp hy
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨i, hx⟩
    rintro ⟨n, hx⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff (zfNat_mem_omega n)⟩, hx⟩
  refine ⟨A, sUnion_mem (ran_mem hf), ⟨⟨fun x hx ↦ (he x).mpr ⟨0, h0.symm ▸ hx⟩,
    fun x hx ↦ ?_, fun E hE y hy hR ↦ ?_⟩, fun P base step x hx ↦ ?_⟩, hc⟩
  · obtain ⟨n, hn⟩ := (he _).mp hx
    exact ((mem_powersetIn hu).mp (apply_mem_codomain hff (zfNat_mem_omega n))).2 hn
  · obtain ⟨n, hn⟩ := common_stage hE.1 (fun _ h ↦ (he _).mp (hE.2 h)) hm
    exact (he y).mpr ⟨n+1, (ht n _).mpr (.inr ⟨hy, E, ⟨hE.1, fun _ h ↦ hn _ h⟩, hR⟩)⟩
  obtain ⟨n, hn⟩ := (he _).mp hx
  clear hx
  induction n generalizing x with
  | zero => exact base _ (h0 ▸ hn)
  | succ n ih =>
    rcases (ht n x).mp hn with h | ⟨hy, E, hE, hR⟩
    · exact ih _ h
    exact step E ⟨hE.1, fun _ h ↦ (he _).mpr ⟨_, hE.2 h⟩⟩ (fun _ h ↦ ih _ (hE.2 h))
      _ hy hR

end TopologyByExample.Forcing.CaptureFrame
