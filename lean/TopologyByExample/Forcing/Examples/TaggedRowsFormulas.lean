/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsFrame
public import TopologyByExample.Forcing.Examples.ThinBranchBounded

/-!
# Bounded formulas for marked entries in a matrix

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open PureDelta0

theorem assignment_def (Z q b i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Assign (ρ Z) (ρ q) (ρ b) (ρ i)) := by
  apply (bex Z (bex 0 (bex 0
    ((isPair (q + 3) 0 2).and (isPair (b + 3) (i + 3) 0))))).of_iff
  intro ρ
  change (∃ z ∈ ρ Z, ∃ u ∈ z, ∃ v ∈ u, z = ZFSet.pair (ρ q) v ∧
    v = ZFSet.pair (ρ b) (ρ i)) ↔ _
  constructor
  · rintro ⟨z, hz, _, _, v, _, rfl, rfl⟩
    exact hz
  intro h
  exact ⟨_, h, {ρ q, ZFSet.pair (ρ b) (ρ i)}, ZFSet.mem_pair.mpr (Or.inr rfl),
    _, ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl⟩

theorem increasing_def (I D P L B : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Increasing (ρ I) (ρ D) (ρ P) (ρ L) (ρ B)) :=
  ball P (ball (P + 1) ((pair_mem 1 0 (L + 2)).imp (ball (D + 2) (ball (I + 3)
    ((assignment_def (B + 4) 2 1 0).imp (assignment_def (B + 4) 3 1 0))))))

theorem compatible_def (P L q p : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Compatible (ρ P) (ρ L) (ρ q) (ρ p)) :=
  bex P ((pair_mem 0 (q + 1) (L + 1)).and (pair_mem 0 (p + 1) (L + 1)))

theorem controlled_def (I P L Z q R S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Controlled (ρ I) (ρ P) (ρ L) (ρ Z) (ρ q) (ρ R) (ρ S)) :=
  ball P ((pair_mem 0 (q + 1) (L + 1)).imp (ball (R + 1) (ball (I + 2)
    ((assignment_def (Z + 3) 2 1 0).imp (mem 0 (S + 3))))))

theorem unique_def (C U P K : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    ∀ p ∈ ρ P, ∀ j ∈ ρ C, ∀ x ∈ ρ U, ∀ y ∈ ρ U,
      Assign (ρ K) p j x → Assign (ρ K) p j y → x = y) :=
  ball P (ball (C + 1) (ball (U + 2) (ball (U + 3)
    ((assignment_def (K + 4) 3 2 1).imp
      ((assignment_def (K + 4) 3 2 0).imp (PureDelta0.eq 1 0))))))

theorem bound_inter_def (I D P B : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    ∀ d ∈ ρ D, ∀ e ∈ ρ D, d ≠ e → ∃ a ∈ ρ I, ∀ p ∈ ρ P, ∀ i ∈ ρ I,
      Assign (ρ B) p d i → Assign (ρ B) p e i → i ∈ a) :=
  ball D (ball (D + 1) ((PureDelta0.eq 1 0).not.imp (bex (I + 2)
    (ball (P + 3) (ball (I + 4) ((assignment_def (B + 5) 1 4 0).imp
      ((assignment_def (B + 5) 1 3 0).imp (mem 0 2))))))))

end TopologyByExample.Forcing.TaggedRows
