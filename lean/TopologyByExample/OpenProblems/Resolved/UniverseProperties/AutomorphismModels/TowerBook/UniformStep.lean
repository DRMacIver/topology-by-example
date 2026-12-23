/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.UniformTerms
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Step

/-!
# Uniform formulas for one step of the construction of a tower

The notions which occur in one step of the construction of a tower are given by one formula in all
transitive models which contain a fixed model `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms.Unif

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Functions of a model and an assignment. -/
abbrev UFun (β : Type) := Set ZFSet.{u} → (ℕ → ZFSet.{u}) → β

theorem part_sterm {α : Type} [Coded α] {y : UFun (Set (ℕ × ℕ))} (hy : STerm M y)
    (k : ℕ) : STerm M (fun N ρ ↦ part α k (y N ρ)) :=
  .setOf (Term.mem (.prodMk (.const k) (Term.enc (.var 0))) hy.shift)

variable {g g' : UFun (Set (ℕ × ℕ × ℕ))} {k n j : UFun ℕ}
  {i i' : UFun Idx}

theorem stream_dom (hg : STerm M g) (hk : Term M k) (hn : Term M n) :
    UPred M (fun N ρ ↦ n N ρ ∈ (stream (g N ρ) (k N ρ)).1) := by
  have h : UPred M (fun N ρ ↦ ∃ l : ℕ, k N ρ = l + 1 ∧ (l, 0, n N ρ) ∈ g N ρ) :=
    ex_coded (.and (Term.eq hk.shift (Term.succ (.var 0)))
      (Term.mem (.prodMk (.var 0) (.prodMk (.const 0) hn.shift)) hg.shift))
  refine h.of_iff fun N _ _ ρ _ ↦ ?_
  cases k N ρ with
  | zero => exact ⟨fun ⟨l, h, _⟩ ↦ (Nat.succ_ne_zero l h.symm).elim, fun h ↦ h.elim⟩
  | succ k => exact ⟨fun ⟨l, h, h'⟩ ↦ by cases h; exact h', fun h ↦ ⟨k, rfl, h⟩⟩

theorem stream_val (hg : STerm M g) (hk : Term M k) (hn : Term M n) :
    UPred M (fun N ρ ↦ n N ρ ∈ (stream (g N ρ) (k N ρ)).2) := by
  have h : UPred M (fun N ρ ↦ ∃ l : ℕ, k N ρ = l + 1 ∧ (l, 1, n N ρ) ∈ g N ρ ∧
      (l, 0, n N ρ) ∈ g N ρ) :=
    ex_coded (.and (Term.eq hk.shift (Term.succ (.var 0)))
      (.and (Term.mem (.prodMk (.var 0) (.prodMk (.const 1) hn.shift)) hg.shift)
        (Term.mem (.prodMk (.var 0) (.prodMk (.const 0) hn.shift)) hg.shift)))
  refine h.of_iff fun N _ _ ρ _ ↦ ?_
  cases k N ρ with
  | zero => exact ⟨fun ⟨l, h, _⟩ ↦ (Nat.succ_ne_zero l h.symm).elim, fun h ↦ h.elim⟩
  | succ k => exact ⟨fun ⟨l, h, h'⟩ ↦ by cases h; exact h', fun h ↦ ⟨k, rfl, h⟩⟩

theorem cond_dom (hg : STerm M g) (hi : Term M i) (hn : Term M n) :
    UPred M (fun N ρ ↦ n N ρ ∈ (cond (stream (g N ρ)) (i N ρ)).1) := by
  have h : UPred M (fun N ρ ↦ ¬ (n N ρ ∈ (stream (g N ρ) (i N ρ).1).1 ↔ n N ρ ∈ (i N ρ).2.1)) :=
    .not (.iff (stream_dom hg hi.fst hn) (Term.finMem hn hi.snd.fst))
  exact h

theorem cond_val (hg : STerm M g) (hi : Term M i) (hn : Term M n) :
    UPred M (fun N ρ ↦ n N ρ ∈ (cond (stream (g N ρ)) (i N ρ)).2) := by
  have h : UPred M (fun N ρ ↦ ¬ (n N ρ ∈ (stream (g N ρ) (i N ρ).1).1 ↔ n N ρ ∈ (i N ρ).2.1) ∧
      ¬ (n N ρ ∈ (stream (g N ρ) (i N ρ).1).2 ↔ n N ρ ∈ (i N ρ).2.2)) :=
    .and (.not (.iff (stream_dom hg hi.fst hn) (Term.finMem hn hi.snd.fst)))
      (.not (.iff (stream_val hg hi.fst hn) (Term.finMem hn hi.snd.snd)))
  exact h

theorem cond_extends (hg : STerm M g) (hi : Term M i) (hg' : STerm M g') (hi' : Term M i') :
    UPred M (fun N ρ ↦
      Extends (cond (stream (g N ρ)) (i N ρ)) (cond (stream (g' N ρ)) (i' N ρ))) := by
  have h : UPred M (fun N ρ ↦
      (∀ n, n ∈ (cond (stream (g' N ρ)) (i' N ρ)).1 → n ∈ (cond (stream (g N ρ)) (i N ρ)).1) ∧
      ∀ n, n ∈ (cond (stream (g' N ρ)) (i' N ρ)).1 →
        (n ∈ (cond (stream (g N ρ)) (i N ρ)).2 ↔ n ∈ (cond (stream (g' N ρ)) (i' N ρ)).2)) :=
    .and (all_coded (.imp (cond_dom hg'.shift hi'.shift (.var 0))
      (cond_dom hg.shift hi.shift (.var 0))))
      (all_coded (.imp (cond_dom hg'.shift hi'.shift (.var 0))
        (.iff (cond_val hg.shift hi.shift (.var 0))
          (cond_val hg'.shift hi'.shift (.var 0)))))
  exact h

theorem cond_fits (hg : STerm M g) (hi : Term M i) {S : UFun (Set ℕ)}
    (hS : STerm M S) : UPred M (fun N ρ ↦ Fits (cond (stream (g N ρ)) (i N ρ)) (S N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∀ n, n ∈ (cond (stream (g N ρ)) (i N ρ)).1 →
      (n ∈ S N ρ ↔ n ∈ (cond (stream (g N ρ)) (i N ρ)).2)) :=
    all_coded (.imp (cond_dom hg.shift hi.shift (.var 0))
      (.iff (Term.mem (.var 0) hS.shift) (cond_val hg.shift hi.shift (.var 0))))
  exact h

theorem below_def (hg : STerm M g) (hk : Term M k) (hn : Term M n) :
    UPred M (fun N ρ ↦ Below (stream (g N ρ) (k N ρ)) (stream (g N ρ) (n N ρ))) := by
  have h : UPred M (fun N ρ ↦ ∃ m : ℕ, ∀ l : ℕ, m ≤ l → l ∈ (stream (g N ρ) (k N ρ)).1 →
      l ∈ (stream (g N ρ) (n N ρ)).1 ∧
        (l ∈ (stream (g N ρ) (k N ρ)).2 ↔ l ∈ (stream (g N ρ) (n N ρ)).2)) :=
    ex_coded (all_coded (.imp (Term.le (.var 1) (.var 0))
      (.imp (stream_dom hg.shift.shift hk.shift.shift (.var 0))
        (.and (stream_dom hg.shift.shift hn.shift.shift (.var 0))
          (.iff (stream_val hg.shift.shift hk.shift.shift (.var 0))
            (stream_val hg.shift.shift hn.shift.shift (.var 0)))))))
  exact h.of_iff fun N _ _ ρ _ ↦ eventually_atTop.symm

theorem isTower_def (hg : STerm M g) :
    UPred M (fun N ρ ↦ IsTower (range (stream (g N ρ)))) := by
  have h : UPred M (fun N ρ ↦ ∀ k l : ℕ, Below (stream (g N ρ) k) (stream (g N ρ) l) ∨
      Below (stream (g N ρ) l) (stream (g N ρ) k)) :=
    all_coded (all_coded (.or (below_def hg.shift.shift (.var 1) (.var 0))
      (below_def hg.shift.shift (.var 0) (.var 1))))
  refine h.of_iff fun N _ _ ρ _ ↦ ⟨fun h ↦ ⟨⟨0, rfl⟩, ?_⟩,
    fun h k l ↦ h.linear _ ⟨k, rfl⟩ _ ⟨l, rfl⟩⟩
  rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
  exact h k l

theorem codes_def (hg : STerm M g) {S : UFun (Set ℕ)} (hS : STerm M S) :
    UPred M (fun N ρ ↦ Codes (S N ρ) (range (stream (g N ρ)))) := by
  have h : UPred M (fun N ρ ↦ ∀ k : ℕ, ∃ m : ℕ, ∀ l : ℕ, m ≤ l →
      l ∈ (stream (g N ρ) k).1 → (l ∈ S N ρ ↔ l ∈ (stream (g N ρ) k).2)) :=
    have h2 := hg.shift.shift.shift
    all_coded (ex_coded (all_coded (.imp (Term.le (.var 1) (.var 0))
      (.imp (stream_dom h2 (.var 2) (.var 0))
        (.iff (Term.mem (.var 0) hS.shift.shift.shift)
          (stream_val h2 (.var 2) (.var 0)))))))
  refine h.of_iff fun N _ _ ρ _ ↦ ⟨fun h ↦ ?_, fun h k ↦ eventually_atTop.mp (h _ ⟨k, rfl⟩)⟩
  rintro _ ⟨k, rfl⟩
  exact eventually_atTop.mpr (h k)

theorem nameOf_yes {y : UFun (Set (ℕ × ℕ))} (hy : STerm M y) (hg : STerm M g)
    (hi : Term M i) (hj : Term M j) :
    UPred M (fun N ρ ↦ (nameOf (y N ρ)).yes (cond (stream (g N ρ)) (i N ρ)) (j N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∃ i' : Idx, (i', j N ρ) ∈ part (Idx × ℕ) 1 (y N ρ) ∧
      Extends (cond (stream (g N ρ)) (i N ρ)) (cond (stream (part (ℕ × ℕ × ℕ) 0 (y N ρ))) i')) :=
    ex_coded (.and (Term.mem (.prodMk (.var 0) hj.shift) (part_sterm hy.shift 1))
      (cond_extends hg.shift hi.shift (part_sterm hy.shift 0) (.var 0)))
  exact h

theorem nameOf_no {y : UFun (Set (ℕ × ℕ))} (hy : STerm M y) (hg : STerm M g)
    (hi : Term M i) (hj : Term M j) :
    UPred M (fun N ρ ↦ (nameOf (y N ρ)).no (cond (stream (g N ρ)) (i N ρ)) (j N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∃ i' : Idx, (i', j N ρ) ∈ part (Idx × ℕ) 2 (y N ρ) ∧
      Extends (cond (stream (g N ρ)) (i N ρ)) (cond (stream (part (ℕ × ℕ × ℕ) 0 (y N ρ))) i')) :=
    ex_coded (.and (Term.mem (.prodMk (.var 0) hj.shift) (part_sterm hy.shift 2))
      (cond_extends hg.shift hi.shift (part_sterm hy.shift 0) (.var 0)))
  exact h

theorem valid_def {y : UFun (Set (ℕ × ℕ))} (hg : STerm M g) (hy : STerm M y) :
    UPred M (fun N ρ ↦ Valid (g N ρ) (y N ρ)) := by
  have hg' := hg.shift.shift
  have hy' := hy.shift.shift
  exact .and (all_coded (all_coded (.imp (nameOf_yes hy' hg' (.var 1) (.var 0))
    (nameOf_no hy' hg' (.var 1) (.var 0)).not)))
    (all_coded (all_coded (ex_coded (.and (cond_extends hg'.shift (.var 0) hg'.shift
      (.var 1)) (.or (nameOf_yes hy'.shift hg'.shift (.var 0) (.var 2))
        (nameOf_no hy'.shift hg'.shift (.var 0) (.var 2)))))))

/-- The values of the names given by codes are definable. -/
theorem val_sterm {y : UFun (Set (ℕ × ℕ))} (hg : STerm M g) (hy : STerm M y)
    {S : UFun (Set ℕ)} (hS : STerm M S) :
    STerm M (fun N ρ ↦ (nameOf (y N ρ)).val (towerPoset (range (stream (g N ρ)))) (S N ρ)) := by
  have h : STerm M (fun N ρ ↦ {j : ℕ | ∃ i : Idx, Fits (cond (stream (g N ρ)) i) (S N ρ) ∧
      (nameOf (y N ρ)).yes (cond (stream (g N ρ)) i) j}) :=
    .setOf (ex_coded (.and (cond_fits hg.shift.shift (.var 0) hS.shift.shift)
      (nameOf_yes hy.shift.shift hg.shift.shift (.var 0) (.var 1))))
  convert h using 2 with N ρ
  ext j
  exact exists_cond_iff (stream_sub _)

end TopologyByExample.TrivialAutomorphisms.Unif
