/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Tree

/-!
# Bounded formulas for Miller trees

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace PureDelta0

/-- Appending to a finite sequence is a bounded operation. This
formula also works on arbitrary sets by using the domain of the graph. -/
theorem isSnoc (t k v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ v = snoc (ρ t) (ρ k)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ v,
      ρ v = insert p (ρ t) ∧ ∃ d i, p = ZFSet.pair d i ∧ i = ρ k ∧
        (∀ a ∈ d, a ∈ dom (ρ t)) ∧ (∀ a ∈ dom (ρ t), a ∈ d)) :=
    bex v ((isInsert 0 (t + 1) (v + 1)).and (bex_pair 0
      ((eq 0 (k + 3)).and ((ball 1 (mem_dom 0 (t + 4))).and (ball_dom (t + 3) (mem 0 2))))))
  refine h.of_iff fun ρ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, -, hp, d, i, rfl, rfl, h1, h2⟩
    have hd := ZFSet.ext fun a ↦ ⟨h1 a, h2 a⟩
    rwa [hd] at hp
  · intro he
    refine ⟨ZFSet.pair (dom (ρ t)) (ρ k), ?_, he, _, _, rfl, rfl, fun _ h ↦ h, fun _ h ↦ h⟩
    rw [he]
    exact ZFSet.mem_insert _ _

/-- Membership of an immediate successor in a tree. -/
theorem snoc_mem (T t k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    snoc (ρ t) (ρ k) ∈ ρ T) :=
  (bex T (isSnoc (t + 1) (k + 1) 0)).of_iff fun ρ ↦ by
    change (∃ v ∈ ρ T, v = snoc (ρ t) (ρ k)) ↔ _
    simp

/-- Unbounded branching with a variable for the natural numbers. -/
theorem millerSplit (w T t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ n ∈ ρ w, ∃ k ∈ ρ w, n ∈ k ∧ snoc (ρ t) k ∈ ρ T) :=
  ball w (bex (w + 1) ((mem 1 0).and (snoc_mem (T + 2) (t + 2) 0)))

/-- The stem test with a variable for the natural numbers. -/
theorem millerStem (w T s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ s ∈ ρ T ∧ (∀ t ∈ ρ T, t ⊆ ρ s ∨ ρ s ⊆ t) ∧
      ∀ n ∈ ρ w, ∃ k ∈ ρ w, n ∈ k ∧ snoc (ρ s) k ∈ ρ T) :=
  (mem s T).and ((ball T ((subset 0 (s + 1)).or (subset (s + 1) 0))).and (millerSplit w T s))

end PureDelta0

/-- Definability of unbounded branching. -/
theorem DefinablePred.millerSplit (T t : ℕ) : DefinablePred M (fun ρ ↦
    MillerSplit (ρ T) (ρ t)) :=
  ((PureDelta0.millerSplit 0 (T + 1) (t + 1)).toDefinablePred (M := M)).spec omega_mem

/-- Definability of the Miller stem. -/
theorem DefinablePred.millerStem (T t : ℕ) : DefinablePred M (fun ρ ↦
    IsMillerStem (ρ T) (ρ t)) :=
  ((PureDelta0.millerStem 0 (T + 1) (t + 1)).toDefinablePred (M := M)).spec omega_mem

/-- Miller shape with the empty set, full tree and naturals as parameters. -/
def MillerShapeOn (T e F w : ZFSet.{u}) : Prop :=
  e ∈ T ∧ (∀ t ∈ T, ∀ v ∈ F, v ⊆ t → v ∈ T) ∧
    (∀ t ∈ T, ∃ v ∈ T, t ⊆ v ∧ ∀ n ∈ w, ∃ k ∈ w, n ∈ k ∧ snoc v k ∈ T) ∧
    (∀ t ∈ T, ∀ i ∈ w, ∀ j ∈ w, i ≠ j → snoc t i ∈ T → snoc t j ∈ T →
      ∀ n ∈ w, ∃ k ∈ w, n ∈ k ∧ snoc t k ∈ T)

theorem PureDelta0.millerShape : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerShapeOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  open PureDelta0 in
    exact (mem 1 0).and ((ball 0 (ball 3 ((subset 0 1).imp (mem 0 2)))).and
      ((ball 0 (bex 1 ((subset 1 0).and (millerSplit 5 2 0)))).and
        (ball 0 (ball 4 (ball 5 ((eq 1 0).not.imp ((snoc_mem 3 2 1).imp
          ((snoc_mem 3 2 0).imp (millerSplit 6 3 2)))))))))

/-- Definability of the structural requirements on a Miller tree. -/
theorem definable_millerShape : Definable1 M MillerShape := by
  exact PureDelta0.millerShape.toDefinable1 [∅, finSeqs ZFSet.omega, ZFSet.omega] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl)
    · exact empty_mem M
    · exact finSeqs_mem_of_mem omega_mem
    · exact omega_mem)

end TopologyByExample.Forcing
