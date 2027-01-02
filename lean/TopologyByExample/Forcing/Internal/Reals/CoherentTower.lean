/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.CoherentStep
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Building coherent involutions along a tower

At each countable stage, if an infinite subset of the new support is almost
disjoint from all the earlier supports, arrange that the involution both moves
and fixes infinitely many points on such a set. The sequence of choices belongs
to the model by definable recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

/-- A new part of the support is available. -/
@[expose] def HasSpare (M : Set ZFSet.{u}) [TransitiveModel M] (A ξ : ZFSet.{u}) : Prop :=
  ∃ r ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega r ∧ Spare A ξ r

/-- The involution leaves both fixed and moving points arbitrarily late in a
new part of the support, whenever such a part is available. -/
@[expose] def MovesAndFixes (M : Set ZFSet.{u}) [TransitiveModel M] (A ξ p : ZFSet.{u}) : Prop :=
  HasSpare M A ξ → ∃ r ∈ powersetIn M ZFSet.omega, Spare A ξ r ∧
    (∃ᶠ i in atOmega, i ∈ r ∧ apply p i = i) ∧ ∃ᶠ i in atOmega, i ∈ r ∧ apply p i ≠ i

/-- Involutions on the complements of the rows of `A`, coherent modulo finite sets. -/
structure Coherent (M : Set ZFSet.{u}) [TransitiveModel M] (A T : ZFSet.{u}) : Prop where
  /-- The whole sequence belongs to the model. -/
  mem : T ∈ M
  /-- Each stage gives a self-map of ω. -/
  func : ZFSet.IsFunc (aleph1In M) (omegaFunsIn M) T
  /-- Each involution fixes its corresponding tower member. -/
  supported : ∀ ξ ∈ aleph1In M, Supported A ξ (apply T ξ)
  /-- The maps eventually agree on the support of the earlier one. -/
  agrees : ∀ ξ ∈ aleph1In M, ∀ η ∈ ξ, Agrees A η (apply T η) (apply T ξ)
  /-- Whenever possible, some spare set has infinitely many moved and fixed points. -/
  moves : ∀ ξ ∈ aleph1In M, MovesAndFixes M A ξ (apply T ξ)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A ξ T p : ZFSet.{u}}

private def Next (M : Set ZFSet.{u}) [TransitiveModel M] (A ξ T p : ZFSet.{u}) : Prop :=
  Supported A ξ p ∧ (∀ η ∈ ξ, Agrees A η (apply T η) p) ∧ MovesAndFixes M A ξ p

private theorem next_def (hA : A ∈ M) : Definable3 M (Next M A) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hw
  unfold Next Supported Involution Agrees MovesAndFixes HasSpare Spare IsInfiniteSubOmega
  simp only [eventually_atOmega, frequently_atOmega]
  zfdef

private theorem identity_exists (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ p ∈ omegaFunsIn M, Involution p ∧ ∀ i ∈ ZFSet.omega, apply p i = i := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨p, hp, hpf, hp'⟩ := exists_selector_of_definable hw hw
    (P := fun i j ↦ j = i) (by zfdef) fun i hi ↦ ⟨i, hi, rfl⟩
  exact ⟨_, mem_omegaFunsIn.mpr ⟨hp, hpf⟩, fun i hi ↦ by rw [hp' _ hi, hp' _ hi], hp'⟩

private theorem exists_next (hAM : A ∈ M) (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A)
    (hξ : ξ ∈ aleph1In M) (hT : T ∈ M) (hTf : ZFSet.IsFunc ξ (omegaFunsIn M) T)
    (ht : ∀ η ∈ ξ, Supported A η (apply T η))
    (ha : ∀ η ∈ ξ, ∀ β ∈ η, Agrees A β (apply T β) (apply T η)) :
    ∃ p ∈ omegaFunsIn M, Next M A ξ T p := by
  by_cases h : HasSpare M A ξ
  · obtain ⟨r, hr, hi, hsp⟩ := h
    have hrM := ((mem_powersetIn omega_mem).mp hr).1
    obtain ⟨s, hs, hinv, hfix, hf, hm⟩ := exists_involution hrM hi
    obtain ⟨p, hp, hp', hcoh, he⟩ := extend hAM hA hξ hT hTf ht ha hrM hsp hs hinv hfix
    refine ⟨p, hp, hp', hcoh, fun _ ↦ ⟨r, hr, hsp, hf.mono ?_, hm.mono ?_⟩⟩
    · exact fun i h ↦ ⟨h.1, (he i h.1 (hi.1 h.1)).trans h.2⟩
    · exact fun i h ↦ ⟨h.1, fun h' ↦ h.2 ((he i h.1 (hi.1 h.1)).symm.trans h')⟩
  obtain ⟨s, hs, hinv, hid⟩ := identity_exists M
  have hsp : Spare A ξ ∅ :=
    ⟨fun i hi ↦ (ZFSet.notMem_empty _ hi).elim,
      fun _ _ ↦ .of_forall fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
  obtain ⟨p, hp, hp', hcoh, -⟩ := extend hAM hA hξ hT hTf ht ha (empty_mem M) hsp hs hinv
    fun i hi _ ↦ hid i hi
  exact ⟨p, hp, hp', hcoh, fun h' ↦ (h h').elim⟩

/-- Definable recursion gives the whole sequence of involutions in the model. -/
theorem exists_coherent (hAM : A ∈ M) (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A) :
    ∃ T, Coherent M A T := by
  obtain ⟨p, hp, -⟩ := identity_exists M
  obtain ⟨T, hT, hTf, hrec⟩ := exists_recursion_of_definable aleph1In_mem isOrdinal_aleph1In
    omegaFunsIn_mem hp (next_def hAM)
  have he {ξ η} (hξ : ξ ∈ aleph1In M) (hη : η ∈ ξ) :
      apply (restrict T ξ) η = apply T η :=
    apply_restrict (isFunction_of_isFunc hTf)
      ((dom_eq_of_isFunc hTf).symm ▸ isOrdinal_aleph1In.isTransitive _ hξ hη) hη
  have key (ξ) (hξ : ξ ∈ aleph1In M) : Next M A ξ T (apply T ξ) := by
    induction ξ using ZFSet.inductionOn with
    | h ξ ih =>
      have hsub := isOrdinal_aleph1In.isTransitive _ hξ
      have hprev {η} (hη : η ∈ ξ) := ih η hη (hsub hη)
      have hext := exists_next hAM hA hξ (restrict_mem hT (trans aleph1In_mem hξ))
        (isFunc_restrict_of_subset hTf hsub) (fun η hη ↦ by
          rw [he hξ hη]
          exact (hprev hη).1) (fun η hη β hβ ↦ by
          rw [he hξ hη, he hξ ((isOrdinal_aleph1In.mem hξ).isTransitive _ hη hβ)]
          exact (hprev hη).2.1 β hβ)
      obtain ⟨ht, ha, hm⟩ := hrec ξ hξ hext
      exact ⟨ht, fun η hη ↦ he hξ hη ▸ ha η hη, hm⟩
  exact ⟨T, hT, hTf, fun ξ hξ ↦ (key ξ hξ).1, fun ξ hξ ↦ (key ξ hξ).2.1,
    fun ξ hξ ↦ (key ξ hξ).2.2⟩

end TopologyByExample.Forcing.Internal.Tr
