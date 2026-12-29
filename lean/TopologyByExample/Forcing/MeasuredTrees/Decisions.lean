/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Readers

/-!
# Arithmetic decisions on a sequence of readers

A bounded definition of a sequence of conditions in an elementary
submodel gives arithmetic formulas for its masses and all decisions.
The values can satisfy any constraint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {S : ℕ → ℕ → Prop} (K : Rows N (measured hV) S)

theorem ar_sequence (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {r : ℕ → ZFSet.{u}} (hr : ∀ i, r i ∈ (measured hV).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j))
    (he : ∀ i, ∀ p ∈ (measured hV).P, R (zfNat i) p ↔ p = r i)
    : (ArR (reals N) fun p : ℕ × Str ↦ mass (r p.1) p.2) ∧
      Ar (reals N) fun p : ℕ × Str × ℕ × ℕ × ℕ ↦
        K.Decides (r p.1) p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2 := by
  have hA := h.arithClosed
  have hne := h.nonempty
  have h1 {i : ℕ} {G : ZFSet.{u} → Prop} :
      (∃ p ∈ (measured hV).P, R (zfNat i) p ∧ G p) ↔ G (r i) := by
    exact ⟨fun ⟨p, hp, h, hg⟩ ↦ (he _ _ hp).mp h ▸ hg,
      fun hg ↦ ⟨_, hr i, (he _ _ (hr i)).mpr rfl, hg⟩⟩
  have hM := ar_two h (R := fun i j ↦ ∃ p ∈ (measured hV).P, R i p ∧ j ∈ p)
    (by bdef hne [hR _ _])
  have hA' := ArR.sequence hA (C := fun i ↦ nums (r i)) (hM.of_iff fun _ ↦ h1)
    fun i ↦ ((mem_measured hV).mp (hr i)).2.2
  obtain ⟨B, hB, eB⟩ := K.bounded_decides h hp
  have h2 := ar_of_bdef h (R := fun i t e m a ↦ ∃ p ∈ (measured hV).P, R i p ∧ B p t e m a)
    (by bdef hne [hR _ _, hB _ _ _ _ _])
  obtain ⟨Z, hZ, eZ⟩ : ∃ Z : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Z ∧
      ∀ i t e m a, K.Decides (r i) t e m a ↔ ∃ j, str j = t ∧ Z (i, j, e, m, a) := by
    refine ⟨_, h2, fun i t e m a ↦ ?_⟩
    simp only [h1, eB _ (hr _)]
    exact ⟨fun h ↦ ⟨_, str_num t, by rwa [str_num]⟩, fun ⟨_, e, h⟩ ↦ e ▸ h⟩
  refine ⟨hA', ?_⟩
  simp only [eZ]
  arith hA [hZ, primrec_str]

end TopologyByExample.MeasuredTrees.Rows
