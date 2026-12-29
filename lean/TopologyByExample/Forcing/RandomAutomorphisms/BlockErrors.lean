/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.RealCodes
public import TopologyByExample.Forcing.RandomAutomorphisms.Compare
import all TopologyByExample.Forcing.RandomAutomorphisms.PointLifting

/-!
# Finite codes and errors for a block of events

On a finite block, all truth tables needed to represent a sequence over another
sequence of events can be coded by a single natural number. Over an event model,
the acceptable codes for a given error bound and the pairs of codes with small
mutual error are given by reals of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller MeasureTheory

namespace Block

variable {U : Set ZFSet.{u}} [TransitiveModel U]
  {Ω : Type*} {J : ℕ → Finset ℕ} {e A : ℕ → Set Ω}

/-- Read the truth table at a given index from the code of a finite collection. -/
def table (v k : ℕ) : Test :=
  least {t : Test | Coded.enc (k, t) ∈ (Coded.dec v : Finset ℕ)}

/-- The sequence given by the finite collection of truth tables coded by `v`. -/
def row (e : ℕ → Set Ω) (v k : ℕ) : Set Ω := combo e (table v k)

theorem evTerm {v k : (ℕ → ZFSet.{u}) → ℕ} (hv : Term U v) (hk : Term U k) :
    EvTerm U e fun ρ ↦ row e (v ρ) (k ρ) :=
  EvTerm.combo (Term.least (.setOf
    (Term.finMem (hk.shift.prodMk (.ofDef (.var 0))).enc (Term.dec hv.shift))))

private def pack (J : ℕ → Finset ℕ) (t : ℕ → Test) (j : ℕ) : ℕ :=
  Coded.enc ((J j).image fun k ↦ Coded.enc (k, t k))

private theorem realFun_pack {t : ℕ → Test} (hJ : RealFun U J) (ht : RealFun U t) :
    RealFun U (pack J t) := by
  have hp : Term U (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  refine STerm.real (.setOf (hp.snd.eq (Term.enc (α := Finset ℕ) (.finset ?_))))
  simp only [Finset.mem_image]
  have hn (i : ℕ) : Term U (fun ρ ↦ de ℕ (ρ i)) := .ofDef (.var i)
  exact ex_coded (.and (Term.finMem (hn 0) (Term.app hJ hp.fst.shift.shift))
    (((hn 0).prodMk (Term.app ht (hn 0))).enc.eq (hn 1)))

private theorem table_pack (t : ℕ → Test) {j k : ℕ} (hk : k ∈ J j) :
    table (pack J t j) k = t k := by
  let S := {s : Test | Coded.enc (k, s) ∈ (Coded.dec (pack J t j) : Finset ℕ)}
  have h : t k ∈ S := by
    simp only [S, Set.mem_ofPred_eq, pack, Coded.dec_enc, Finset.mem_image]
    exact ⟨_, hk, rfl⟩
  have h' := least_mem (S := S) ⟨_, h⟩
  change Coded.enc (k, table (pack J t j) k) ∈ (Coded.dec (pack J t j) : Finset ℕ) at h'
  rw [pack, Coded.dec_enc, Finset.mem_image] at h'
  obtain ⟨l, -, hl⟩ := h'
  have he := congrArg (Coded.dec (α := ℕ × Test)) hl
  rw [Coded.dec_enc, Coded.dec_enc, Prod.mk.injEq] at he
  obtain ⟨rfl, h'⟩ := he
  exact h'.symm

/-- Blockwise representation gives the same errors against every sequence. -/
theorem exists_codes (hJ : RealFun U J) (hA : A ∈ gen U e) :
    ∃ u : ℕ → ℕ, RealFun U u ∧ ∀ j B, differ (J j) (row e (u j)) B = differ (J j) A B := by
  obtain ⟨t, ht, rfl⟩ := hA
  refine ⟨pack J t, realFun_pack hJ ht, fun j B ↦ differ_congr ?_ fun _ _ ↦ rfl⟩
  intro k hk
  rw [row, table_pack t hk]

variable [MeasurableSpace Ω] {μ : Measure Ω} {E : EventModel U μ}

/-- The codes for which the error against `A` is at most `1/q`. -/
def good (μ : Measure Ω) (J : ℕ → Finset ℕ) (e A : ℕ → Set Ω) (q : ℕ) : Set (ℕ × ℕ) :=
  {p | q * μ.real (differ (J p.1) (row e p.2) A) ≤ 1}

/-- The pairs of codes for which the mutual error is at most `2/q`. -/
def near (μ : Measure Ω) (J : ℕ → Finset ℕ) (e : ℕ → Set Ω) (q : ℕ) : Set (ℕ × ℕ × ℕ) :=
  {p | q * μ.real (differ (J p.1) (row e p.2.1) (row e p.2.2)) ≤ 2}

theorem real_good (hJ : RealFun U J) (he : e ∈ E.seqs) (hA : A ∈ E.seqs) (q : ℕ) :
    Real U (good μ J e A q) := by
  obtain ⟨d, hd, hd1, hd2⟩ := E.exists_common he hA
  have hp : Term U (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h := EvTerm.differ (A := fun k ρ ↦ row e (de (ℕ × ℕ) (ρ 0)).2 k) (B := fun k _ ↦ A k)
    (Term.app hJ hp.fst) (hd1 _ (evTerm hp.snd.shift (.ofDef (.var 0))))
    (hd2 _ (EvTerm.base (.ofDef (.var 0))))
  exact STerm.real (.setOf ((E.lt_measure hd h (.const 1) (.const q)).not.of_iff
    fun _ _ ↦ by simp))

theorem real_near (hJ : RealFun U J) (he : e ∈ E.seqs) (q : ℕ) :
    Real U (near μ J e q) := by
  have hp : Term U (fun ρ ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h := EvTerm.differ (A := fun k ρ ↦ row e (de (ℕ × ℕ × ℕ) (ρ 0)).2.1 k)
    (B := fun k ρ ↦ row e (de (ℕ × ℕ × ℕ) (ρ 0)).2.2 k)
    (Term.app hJ hp.fst) (evTerm hp.snd.fst.shift (.ofDef (.var 0)))
    (evTerm hp.snd.snd.shift (.ofDef (.var 0)))
  exact STerm.real (.setOf ((E.lt_measure he h (.const 2) (.const q)).not.of_iff
    fun _ _ ↦ by simp))

variable [IsFiniteMeasure μ] {q j v w : ℕ}

theorem diameter (hv : (j, v) ∈ good μ J e A q) (hw : (j, w) ∈ good μ J e A q) :
    (j, v, w) ∈ near μ J e q := by
  simp only [good, near, Set.mem_ofPred_eq] at *
  have h := mul_le_mul_of_nonneg_left
    (differ_le (μ := μ) (J j) (row e v) A (row e w)) (Nat.cast_nonneg (α := ℝ) q)
  rw [mul_add, differ_comm _ A] at h
  exact h.trans ((add_le_add hv hw).trans (by norm_num))

theorem approx (hv : (j, v) ∈ good μ J e A (3 * q)) (hw : (j, v, w) ∈ near μ J e (3 * q)) :
    (j, w) ∈ good μ J e A q := by
  simp only [good, near, Set.mem_ofPred_eq, Nat.cast_mul, Nat.cast_ofNat, mul_assoc] at *
  have h := mul_le_mul_of_nonneg_left
    (differ_le (μ := μ) (J j) (row e w) (row e v) A) (Nat.cast_nonneg (α := ℝ) q)
  rw [mul_add, differ_comm _ (row e w) (row e v)] at h
  linarith

end Block

end TopologyByExample.RandomAutomorphisms
