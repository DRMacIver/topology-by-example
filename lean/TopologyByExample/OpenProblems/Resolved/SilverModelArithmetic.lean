/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.MeasuredModel.SetsOfNumbers
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Counting initial segments inside a transitive model

Arithmetic closure suffices for recursion along the integers, using a finite
list of successive values as a witness. In particular, the number of bits of
a real below a given place is computed inside the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {𝒩 : Set (Set ℕ)} {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Evaluate a graph at a pair. -/
def At (f : ℕ → ℕ) (p : ℕ × ℕ) : Prop := f p.1 = p.2

/-- A graph represented by an arithmetical set of pairs. -/
def Graph (𝒩 : Set (Set ℕ)) (f : ℕ → ℕ) := Ar 𝒩 (At f)

/-- Witness recursion by a list of values up to and including the argument. -/
theorem graph_rec (hA : ArithClosed 𝒩) {f : ℕ → ℕ}
    {R : ℕ → ℕ → ℕ → Prop} (hr : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2)
    (he : ∀ i b, R i (f i) b ↔ f (i+1) = b) : Graph 𝒩 f := by
  have h : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ l : List ℕ, l[0]? = some (f 0) ∧
      l[p.1]? = some p.2 ∧ ∀ i : ℕ, i < p.1 → ∃ a b : ℕ, l[i]? = some a ∧
        l[i+1]? = some b ∧ R i a b := by
    arith hA
    refine hr.comp hA (f := fun p : ((((ℕ × ℕ) × List ℕ) × ℕ) × ℕ) × ℕ ↦ (p.1.1.2, p.1.2, p.2)) ?_
    arith hA
  refine h.of_iff fun ⟨n, v⟩ ↦ ?_
  dsimp only [At]
  constructor
  · rintro ⟨l, h0, hv, hs⟩
    have hl (i) (hi : i ≤ n) : l[i]? = some (f i) := by
      induction i with
      | zero => exact h0
      | succ i ih =>
        obtain ⟨a, b, ha, hb, hab⟩ := hs i hi
        have e := Option.some.inj (ha.symm.trans (ih (by omega)))
        subst a
        rwa [(he i b).mp hab]
    exact Option.some.inj ((hl n le_rfl).symm.trans hv)
  rintro rfl
  let l := List.ofFn (fun i : Fin (n+1) ↦ f i)
  have hl (i) (hi : i ≤ n) : l[i]? = some (f i) := by
    rw [List.getElem?_eq_getElem (by simp [l, hi])]
    exact congrArg some (List.getElem_ofFn ..)
  exact ⟨l, hl 0 (Nat.zero_le n), hl n le_rfl, fun i hi ↦
    ⟨_, _, hl i hi.le, hl (i+1) hi, (he _ _).mpr rfl⟩⟩

/-- The number of members of a set strictly below a given place. -/
def tally (S : Set ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => open Classical in if k ∈ S then tally S k + 1 else tally S k

/-- Each step adds one exactly at members. -/
theorem tally_step {S : Set ℕ} (k : ℕ) :
    tally S (k+1) = open Classical in if k ∈ S then tally S k + 1 else tally S k := by
  rw [tally]

/-- Counts are arithmetical in the set being counted. -/
theorem graph_tally (hA : ArithClosed 𝒩) {S : Set ℕ} (hs : Ar 𝒩 (· ∈ S)) :
    Graph 𝒩 (tally S) := by
  refine graph_rec hA (R := fun i a b ↦ (i ∈ S ∧ a + 1 = b) ∨ (¬ i ∈ S ∧ a = b))
    (by arith hA [hs]) fun i b ↦ ?_
  by_cases hi : i ∈ S <;> simp [tally_step, hi]

/-- A binary relation on naturals definable over a model gives an arithmetical parameter. -/
theorem ar_pair {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P) :
    Ar (reals M) fun p : ℕ × ℕ ↦ P (zfNat p.1) (zfNat p.2) := by
  open Encodable in
    have hA := arithClosed_reals (V := M)
    have ht : triples.{u} (fun a b c ↦ encode (a,b) = c) ∈ M := triples_mem (by arith hA)
    have hr : {n : ℕ | ∃ p : ℕ × ℕ, encode p = n ∧ P (zfNat p.1) (zfNat p.2)} ∈
        reals M := by
      refine mem_reals (P := fun x ↦ ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
        pair (pair i j) x ∈ triples.{u} (fun a b c ↦ encode (a,b) = c) ∧ P i j)
        (by zfdef [hd]) fun n ↦ ?_
      constructor
      · rintro ⟨a, ha, b, hb, h, hp⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hb
        exact ⟨(i, j), triple_mem.mp h, hp⟩
      rintro ⟨⟨i,j⟩, e, h⟩
      exact ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega j, triple_mem.mpr e, h⟩
    refine ((RandomGuess.ar_mem hr).comp hA (f := fun p : ℕ × ℕ ↦ encode p)
      Primrec.encode).of_iff fun p ↦ ?_
    exact ⟨fun ⟨_, e, h⟩ ↦ encode_injective e ▸ h, fun h ↦ ⟨p, rfl, h⟩⟩

end TopologyByExample.OpenProblems.Resolved.Silver
