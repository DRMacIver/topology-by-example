/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchFrame

/-!
# The bounded predicates in the forcing frame

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open PureDelta0

theorem ordered_def (P L t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Ordered (ρ P) (ρ L) (ρ t)) :=
  (mem t P).and ((ball L (bex (P + 1) (bex (P + 2) (isPair 1 0 2)))).and
    ((ball P (pair_mem 0 0 (L + 1))).and
      ((ball P (ball (P + 1) (ball (P + 2) ((pair_mem 2 1 (L + 3)).imp
        ((pair_mem 1 0 (L + 3)).imp (pair_mem 2 0 (L + 3))))))).and
        (ball P (pair_mem 0 (t + 1) (L + 1))))))

theorem dense_def (P L Q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Dense (ρ P) (ρ L) (ρ Q)) :=
  ball P (bex (Q + 1) (pair_mem 0 1 (L + 2)))

private theorem assign_def (Z q b i : ℕ) :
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

theorem missing_def (I D P L R Z p : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Missing (ρ I) (ρ D) (ρ P) (ρ L) (ρ R) (ρ Z) (ρ p)) :=
  bex D ((pair_mem (p + 1) 0 (R + 1)).and
    (ball (P + 1) ((pair_mem 0 (p + 2) (L + 2)).imp
      (ball (I + 2) (assign_def (Z + 3) 1 2 0).not))))

theorem repeated_def (I D P L Z p : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Repeated (ρ I) (ρ D) (ρ P) (ρ L) (ρ Z) (ρ p)) :=
  bex D (bex (D + 1) ((PureDelta0.eq 1 0).not.and
    (bex (I + 2) (bex (P + 3) (bex (P + 4)
      ((pair_mem (p + 5) 1 (L + 5)).and ((pair_mem (p + 5) 0 (L + 5)).and
        ((assign_def (Z + 5) 1 4 2).and (assign_def (Z + 5) 0 3 2)))))))))

theorem preserves_def (D P L R : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Preserves (ρ D) (ρ P) (ρ L) (ρ R)) :=
  ball P (ball (P + 1) ((pair_mem 1 0 (L + 2)).imp
    (ball (D + 2) ((pair_mem 1 0 (R + 3)).imp (pair_mem 2 0 (R + 3))))))

theorem descends_def (P L w f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Descends (ρ P) (ρ L) (ρ w) (ρ f)) :=
  ball w (ball (w + 1) ((isSucc 1 0).imp (ball (P + 2) (ball (P + 3)
    ((pair_mem 3 1 (f + 4)).imp ((pair_mem 2 0 (f + 4)).imp (pair_mem 0 1 (L + 4))))))))

theorem bound_def (P L w f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Bound (ρ P) (ρ L) (ρ w) (ρ f)) :=
  bex P (ball (w + 1) (ball (P + 2)
    ((pair_mem 1 0 (f + 3)).imp (pair_mem 2 0 (L + 3)))))

theorem respects_def (D P L R S A q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Respects (ρ D) (ρ P) (ρ L) (ρ R) (ρ S) (ρ A) (ρ q)) :=
  ball P ((pair_mem 0 (q + 1) (L + 1)).imp (ball (D + 1)
    ((pair_mem 1 0 (R + 2)).imp ((subset 0 (S + 2)).imp (mem 0 (A + 2))))))

end TopologyByExample.Forcing.ThinBranch
