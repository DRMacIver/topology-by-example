/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Axiom
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite

/-!
# Amalgamating finite sets by avoiding a sparse relation

Suppose the sets of targets of a directed relation on `ω₁` are such that any set of targets,
each finite subset of which can be reached from a single source, is countable. For any ultrafilter
on the sources, only countably many targets are reached from almost every source. Applying this
to the positions in the petals of a Δ-system gives the amalgamation property for finite sets
avoiding the relation in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.FillingAxiom

private theorem exists_ultrafilter {m : ℕ} {a : OmegaOne → Fin m → OmegaOne} {E : Set OmegaOne}
    (hE : ¬ E.Countable) (ha : ∀ γ, {ξ ∈ E | ∃ i, a ξ i ≤ γ}.Countable) :
    ∃ U : Ultrafilter OmegaOne, ∀ γ, ∀ᶠ ξ in U, ξ ∈ E ∧ ∀ i, γ < a ξ i := by
  have h (γ : OmegaOne) : ∃ ξ ∈ E, ∀ i, γ < a ξ i := by
    by_contra! hn
    refine hE ((ha γ).mono ?_)
    intro ξ hξ
    exact ⟨hξ, hn ξ hξ⟩
  choose g hg hg' using h
  refine ⟨Ultrafilter.of (map g atTop), fun γ ↦ ?_⟩
  apply Eventually.filter_mono (Ultrafilter.of_le _)
  exact eventually_map.mpr ((eventually_ge_atTop γ).mono fun δ hδ ↦
    ⟨hg δ, fun i ↦ hδ.trans_lt (hg' δ i)⟩)

/-- If every family of targets with a common source for each finite subfamily is countable, then
finite homogeneous sets for any symmetric relation containing the pairs with no arrows in either
direction can be amalgamated. -/
theorem amalgam_of_sparse {R : OmegaOne → OmegaOne → Prop}
    (hR : ∀ x y, R x y → R y x) (B : OmegaOne → OmegaOne → Prop)
    (hB : ∀ A : Set OmegaOne,
      (∀ H : Finset OmegaOne, (∀ b ∈ H, b ∈ A) → ∃ x, ∀ b ∈ H, B x b) → A.Countable)
    (h : ∀ x y, ¬ B x y → ¬ B y x → R x y) : Amalgam R := by
  classical
  refine amalgam_of_petals hR fun m a n E hE ↦ ?_
  choose! U hU using fun v hv ↦ exists_ultrafilter (hE v hv).1 (hE v hv).2
  let A (v : ℕ) (i : Fin m) : Set OmegaOne := {y | ∀ᶠ ξ in U v, B (a ξ i) y}
  have hc (v : ℕ) (i : Fin m) : (A v i).Countable := by
    refine hB _ fun H hH ↦ ?_
    obtain ⟨ξ, hξ⟩ := ((eventually_all_finset H).mpr
      (show ∀ y ∈ H, ∀ᶠ ξ in U v, B (a ξ i) y from hH)).exists
    exact ⟨a ξ i, hξ⟩
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun v ↦ countable_iUnion (hc v))
  have hgood (v : ℕ) (hv : v < n) (x : OmegaOne) (hx : γ < x) (i : Fin m) :
      ∀ᶠ ξ in U v, R x (a ξ i) := by
    have hx' : ∀ᶠ ξ in U v, ¬ B (a ξ i) x :=
      Ultrafilter.eventually_not.mpr fun he ↦ hx.not_ge (hγ (mem_iUnion₂.mpr ⟨v, i, he⟩))
    have hc' : {y | B x y}.Countable := hB _ fun _ hs ↦ ⟨x, hs⟩
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hc'
    exact (hx'.and (hU v hv δ)).mono fun ξ hξ ↦
      h _ _ (fun he ↦ (hξ.2.2 i).not_ge (hδ he)) hξ.1
  have key (k : ℕ) (hk : k ≤ n) :
      ∃ ξ : ℕ → OmegaOne, (∀ v < k, ξ v ∈ E v ∧ ∀ i, γ < a (ξ v) i) ∧
        ∀ v w, v < w → w < k → ∀ i j, R (a (ξ v) i) (a (ξ w) j) := by
    induction k with
    | zero => exact ⟨fun _ ↦ ⊥, by simp, by simp⟩
    | succ k ih =>
      obtain ⟨ξ, hξ, hs⟩ := ih (by lia)
      have he : ∀ᶠ η in U k, ∀ v ∈ Iio k, ∀ i j, R (a (ξ v) i) (a η j) :=
        (eventually_all_finite (finite_Iio k)).mpr fun v hv ↦ eventually_all.mpr fun i ↦
          eventually_all.mpr (hgood k hk _ ((hξ v hv).2 i))
      obtain ⟨η, hη, he'⟩ := ((hU k hk γ).and he).exists
      refine ⟨Function.update ξ k η, fun v hv ↦ ?_, fun v w hvw hw i j ↦ ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
        · rw [Function.update_of_ne hv.ne]
          exact hξ v hv
        · rw [Function.update_self]
          exact hη
      · rw [Function.update_of_ne (show v ≠ k by lia)]
        rcases Nat.lt_succ_iff_lt_or_eq.mp hw with hw | rfl
        · rw [Function.update_of_ne hw.ne]
          exact hs v w hvw hw i j
        · rw [Function.update_self]
          exact he' v hvw i j
  obtain ⟨ξ, hξ, hs⟩ := key n le_rfl
  exact ⟨ξ, fun v hv ↦ (hξ v hv).1, hs⟩

end TopologyByExample.FillingAxiom
