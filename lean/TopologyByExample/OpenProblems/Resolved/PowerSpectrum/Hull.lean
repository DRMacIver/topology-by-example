/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Cube

/-!
# Countable certificates for elements of the cube

A vector belongs to the hull of a family of labels when a countable list of
null sequences on those labels forces a linear functional on that vector to
agree with evaluation on its base values. The hull contains every base vector
and is closed under the indicated limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

variable {B I : Type}

namespace Labels

variable (P : Labels I) (D : Set I)

/-- Countably many genuine null sequences with labels from `D`. -/
def Valid (E : Set (I × (ℕ → Cube B))) : Prop :=
  E.Countable ∧ ∀ z ∈ E, z.1 ∈ D ∧ Null (P.p z.1) z.2

/-- A linear functional meets the requirements in `E`. -/
def Meets (θ : Cube B →ₗ[Bit] Bit) (E : Set (I × (ℕ → Cube B))) : Prop :=
  ∀ z ∈ E, ∀ᶠ n in (P.p z.1 : Filter ℕ), θ (z.2 n) = 0

/-- A linear functional agrees at a given vector with the extension from its
base values. -/
def Agrees (θ : Cube B →ₗ[Bit] Bit) (x : Cube B) : Prop :=
  θ x = x (fun b ↦ θ (ev b))

/-- The subspace defined by countable certificates. -/
def hull (B : Type) : Submodule Bit (Cube B) where
  carrier := {x | ∃ E, P.Valid D E ∧ ∀ θ, P.Meets θ E → Agrees θ x}
  zero_mem' := ⟨∅, ⟨countable_empty, by simp⟩, fun θ _ ↦ by simp [Agrees]⟩
  add_mem' := by
    rintro x y ⟨E, hE, hx⟩ ⟨F, hF, hy⟩
    refine ⟨E ∪ F, ⟨hE.1.union hF.1, fun z h ↦ h.elim (hE.2 z) (hF.2 z)⟩, ?_⟩
    intro θ hθ
    have he := hx θ fun z hz ↦ hθ _ (.inl hz)
    have hf := hy θ fun z hz ↦ hθ _ (.inr hz)
    exact (map_add θ x y).trans (congrArg₂ (· + ·) he hf)
  smul_mem' := by
    rintro c x ⟨E, hE, hx⟩
    refine ⟨E, hE, fun θ hθ ↦ ?_⟩
    exact (map_smul θ c x).trans (congrArg (c • ·) (hx θ hθ))

theorem ev_mem (b : B) : ev b ∈ P.hull D B :=
  ⟨∅, ⟨countable_empty, by simp⟩, fun _ _ ↦ rfl⟩

theorem hull_mono {D F : Set I} (h : D ⊆ F) : P.hull D B ≤ P.hull F B := by
  rintro x ⟨E, hE, hx⟩
  exact ⟨E, ⟨hE.1, fun z hz ↦ ⟨h (hE.2 z hz).1, (hE.2 z hz).2⟩⟩, hx⟩

/-- Combine the certificates for countably many vectors. -/
theorem collect {s : ℕ → Cube B} (hs : ∀ n, s n ∈ P.hull D B) :
    ∃ E, P.Valid D E ∧ ∀ θ, P.Meets θ E → ∀ n, Agrees θ (s n) := by
  choose E hE hx using (show ∀ n, ∃ E, P.Valid D E ∧
    ∀ θ, P.Meets θ E → Agrees θ (s n) from hs)
  refine ⟨⋃ n, E n, ⟨countable_iUnion (fun n ↦ (hE n).1), ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact (hE n).2 z hn
  · exact fun θ hθ n ↦ hx n θ fun z hz ↦ hθ z (mem_iUnion.mpr ⟨n, hz⟩)

theorem ulim_mem {i : I} (hi : i ∈ D) {s : ℕ → Cube B}
    (hs : ∀ n, s n ∈ P.hull D B) : ulim (P.p i) s ∈ P.hull D B := by
  obtain ⟨E, hE, h⟩ := P.collect D hs
  let x := ulim (P.p i) s
  let u n := s n - x
  refine ⟨insert (i, u) E, ⟨hE.1.insert _, ?_⟩, ?_⟩
  · rintro z (rfl | hz)
    · refine ⟨hi, fun a ↦ ?_⟩
      filter_upwards [ulim_coord (P.p i) s a] with n hn
      exact sub_eq_zero.mpr hn
    · exact hE.2 z hz
  · intro θ hθ
    obtain ⟨n, hn, he⟩ := ((hθ (i, u) (mem_insert _ _)).and
      (ulim_coord (P.p i) s (fun b ↦ θ (ev b)))).exists
    change θ (s n - x) = 0 at hn
    rw [map_sub, sub_eq_zero] at hn
    exact hn.symm.trans ((h θ (fun z hz ↦ hθ z (mem_insert_of_mem _ hz)) n).trans he)

end Labels

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
