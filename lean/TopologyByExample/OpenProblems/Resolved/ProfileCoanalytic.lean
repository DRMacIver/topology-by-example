/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSlalom
public import TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction
import Mathlib.Tactic

/-!
# Coanalytic families of mutually orthogonal selectors and sparse sets

Use every third bit of the output for coding arbitrary reals. The other
bits record the selector and the sparse set for the current list of sets.
The requirements, including orthogonality in both directions against
the earlier outputs, are Borel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter MeasureTheory TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileSlalom

noncomputable section

/-- The coding space. -/
abbrev Bits := ℕ → Bool

/-- Decode a subset of the levels. -/
def readRow (b : Bits) : Row := fun n ↦ (level n).filter fun i ↦ b i = true

/-- Bits reserved for the selector. -/
def pick (b : Bits) := readRow fun i ↦ b (3 * i)

/-- Bits reserved for the sparse set. -/
def omitRow (b : Bits) := readRow fun i ↦ b (3 * i + 1)

/-- Encode a set of naturals as a real. -/
def bits (X : Set ℕ) : Bits := by classical exact fun i ↦ decide (i ∈ X)

/-- Reading the bits restricts the set to each level. -/
theorem mem_read_bits {i : ℕ} {X : Set ℕ} {n : ℕ} :
    i ∈ readRow (bits X) n ↔ i ∈ level n ∧ i ∈ X := by
  classical
  simp [readRow, bits]

/-- Flatten a sequence of finite sets. -/
def flat (E : Row) : Set ℕ := ⋃ n, (E n : Set ℕ)

/-- Reading the flattened row recovers the original sets. -/
theorem read_flat {E : Row} (he : ∀ n, E n ⊆ level n) : readRow (bits (flat E)) = E := by
  ext n i
  rw [mem_read_bits]
  constructor
  · rintro ⟨hi, hx⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    rwa [level_unique hi (he m hm)]
  exact fun h ↦ ⟨he n h, mem_iUnion.mpr ⟨n, h⟩⟩

private abbrev Params := ℕ → Bits
private abbrev History := ℕ → Bool × Bits

private def Step (B : History) (p : Params) (x : Bits) :=
  (∀ n, (pick x n).card = 1) ∧ (∀ n, (omitRow x n).card ≤ n) ∧
  Apart (pick x) (omitRow x) ∧
  (∀ i, Small (readRow (p i)) → Apart (pick x) (readRow (p i))) ∧
  (∀ i, ¬Small (readRow (p i)) → ¬Small (fun n ↦ readRow (p i) n ∩ omitRow x n)) ∧
  (∀ i, (∀ n, (omitRow (B i).2 n).card ≤ n) → Apart (pick x) (omitRow (B i).2)) ∧
  ∀ i, (∀ n, (pick (B i).2 n).card = 1) → Apart (pick (B i).2) (omitRow x)

private theorem possible (B : History) (p : Params) (r : Bits) :
    ∃ x : Bits, Step B p x ∧ ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, x (k * n + m) = r n := by
  let H := fun i ↦ readRow (p i)
  obtain ⟨E, he, he', hf, hg⟩ := selector H (fun i ↦ omitRow (B i).2)
  obtain ⟨A, ha, ha', hh, hk, hl⟩ :=
    sparse H (fun i ↦ pick (B i).2) (fun _ _ ↦ Finset.filter_subset _ _) E he'
  let x (n : ℕ) := if n % 3 = 0 then bits (flat E) (n / 3)
    else if n % 3 = 1 then bits (flat A) (n / 3) else r (n / 3)
  have hx : pick x = E := by
    have h : (fun i ↦ x (3 * i)) = bits (flat E) := by
      ext i
      simp [x, show 3 * i / 3 = i by omega]
    rw [pick, h, read_flat he]
  have hy : omitRow x = A := by
    have h : (fun i ↦ x (3 * i + 1)) = bits (flat A) := by
      ext i
      simp only [x, show (3 * i + 1) % 3 = 1 by omega, show (3 * i + 1) / 3 = i by omega,
        one_ne_zero, ↓reduceIte]
    rw [omitRow, h, read_flat ha]
  refine ⟨x, ?_, 3, 2, by decide, fun n ↦ ?_⟩
  · rw [Step, hx, hy]
    exact ⟨he', ha', hh, hf, hk, hg, hl⟩
  simp only [x, show (3 * n + 2) % 3 = 2 by omega, show (3 * n + 2) / 3 = n by omega,
    OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, ↓reduceIte]

section Measurability

variable {T : Type} [MeasurableSpace T]

private def BPred (p : T → Prop) := MeasurableSet {t | p t}

private theorem bAll {p : T → ℕ → Prop} (hp : ∀ n, BPred (fun x ↦ p x n)) :
    BPred (fun x ↦ ∀ n, p x n) := by
  have he : {x | ∀ n, p x n} = ⋂ n, {x | p x n} := by ext; simp
  unfold BPred
  rw [he]
  exact MeasurableSet.iInter hp

private theorem bEx {p : T → ℕ → Prop} (hp : ∀ n, BPred (fun x ↦ p x n)) :
    BPred (fun x ↦ ∃ n, p x n) := by
  have he : {x | ∃ n, p x n} = ⋃ n, {x | p x n} := by ext; simp
  unfold BPred
  rw [he]
  exact MeasurableSet.iUnion hp

private theorem bAnd {p q : T → Prop} (hp : BPred p) (hq : BPred q) :
    BPred (fun x ↦ p x ∧ q x) := MeasurableSet.inter hp hq

private theorem bImp {p q : T → Prop} (hp : BPred p) (hq : BPred q) :
    BPred (fun x ↦ p x → q x) := by
  have he : {x | p x → q x} = {x | p x}ᶜ ∪ {x | q x} := by ext; simp [imp_iff_not_or]
  unfold BPred
  rw [he]
  exact MeasurableSet.union (MeasurableSet.compl hp) hq

private theorem bNot {p : T → Prop} (hp : BPred p) : BPred (fun x ↦ ¬ p x) :=
  MeasurableSet.compl hp

private theorem bEventually {p : T → ℕ → Prop} (hp : ∀ n, BPred (fun x ↦ p x n)) :
    BPred (fun x ↦ ∀ᶠ n in atTop, p x n) := by
  simp_rw [eventually_atTop]
  apply bEx
  intro i
  apply bAll
  intro j
  apply bImp _ (hp j)
  by_cases h : j ≥ i <;> simp [BPred, h]

variable [TopologicalSpace T] [OpensMeasurableSpace T]

private theorem bDiscrete {Y : Type} [TopologicalSpace Y] [DiscreteTopology Y]
    {f : T → Y} (hf : Continuous f) (p : Y → Prop) : BPred (fun x ↦ p (f x)) :=
  ((isOpen_discrete {y | p y}).preimage hf).measurableSet

/-- Finite sets of naturals code the discrete rows of a slalom. -/
local instance rowTopology : TopologicalSpace (Finset ℕ) := ⊥
local instance : DiscreteTopology (Finset ℕ) := ⟨rfl⟩

omit [MeasurableSpace T] [OpensMeasurableSpace T] in
private theorem contRow {f : T → Bits} (hf : Continuous f) (n : ℕ) :
    Continuous (fun x ↦ readRow (f x) n) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  have h (i : ℕ) : ∀ᶠ y in 𝓝 x, f y i = f x i :=
    ((continuous_apply i).comp hf).continuousAt.eventually
      ((isOpen_discrete {f x i}).eventually_mem rfl)
  apply (continuousAt_const (y := readRow (f x) n)).congr_of_eventuallyEq
  filter_upwards [(level n).finite_toSet.eventually_all.mpr fun i _ ↦ h i] with y hy
  exact Finset.filter_congr fun i hi ↦ by rw [hy i hi]

private theorem bSmall {F : T → Row} (hf : ∀ n, Continuous (fun x ↦ F x n)) :
    BPred (fun x ↦ Small (F x)) :=
  bEx fun k ↦ bAll fun n ↦ bDiscrete (hf n) (fun s ↦ s.card ≤ k)

private theorem bApart {F G : T → Row} (hf : ∀ n, Continuous (fun x ↦ F x n))
    (hg : ∀ n, Continuous (fun x ↦ G x n)) :
    BPred (fun x ↦ Apart (F x) (G x)) :=
  bEventually fun n ↦ bDiscrete ((hf n).prodMk (hg n)) (fun s ↦ Disjoint s.1 s.2)

private abbrev Triple := History × Params × Bits

private theorem bStep : @MeasurableSet Triple (borel Triple)
    {x : Triple | Step x.1 x.2.1 x.2.2} := by
  let : MeasurableSpace Triple := borel _
  let : BorelSpace Triple := ⟨rfl⟩
  have he (n) : Continuous (fun x : Triple ↦ pick x.2.2 n) :=
    contRow (T := Triple) (f := fun x i ↦ x.2.2 (3 * i)) (by fun_prop) n
  have ha (n) : Continuous (fun x : Triple ↦ omitRow x.2.2 n) :=
    contRow (T := Triple) (f := fun x i ↦ x.2.2 (3 * i + 1)) (by fun_prop) n
  have he' (i n) : Continuous (fun x : Triple ↦ pick (x.1 i).2 n) :=
    contRow (T := Triple) (f := fun x j ↦ (x.1 i).2 (3 * j)) (by fun_prop) n
  have ha' (i n) : Continuous (fun x : Triple ↦ omitRow (x.1 i).2 n) :=
    contRow (T := Triple) (f := fun x j ↦ (x.1 i).2 (3 * j + 1)) (by fun_prop) n
  have hp (i n) : Continuous (fun x : Triple ↦ readRow (x.2.1 i) n) :=
    contRow (T := Triple) (f := fun x ↦ x.2.1 i) (by fun_prop) n
  change BPred (fun x : Triple ↦ Step x.1 x.2.1 x.2.2)
  unfold Step
  refine bAnd (bAll fun n ↦ bDiscrete (he n) (fun s ↦ s.card = 1)) ?_
  refine bAnd (bAll fun n ↦ bDiscrete (ha n) (fun s ↦ s.card ≤ n)) ?_
  refine bAnd (bApart he ha) ?_
  refine bAnd (bAll fun i ↦ bImp (bSmall (hp i)) (bApart he (hp i))) ?_
  refine bAnd (bAll fun i ↦ bImp (bNot (bSmall (hp i))) (bNot (bSmall ?_))) ?_
  · intro n
    exact (continuous_of_discreteTopology (f := fun p : Finset ℕ × Finset ℕ ↦ p.1 ∩ p.2)).comp
      ((hp i n).prodMk (ha n))
  refine bAnd (bAll fun i ↦ bImp (bAll fun n ↦ bDiscrete (ha' i n) (fun s ↦ s.card ≤ n))
    (bApart he (ha' i))) ?_
  exact bAll fun i ↦ bImp (bAll fun n ↦ bDiscrete (he' i n) (fun s ↦ s.card = 1))
    (bApart (he' i) ha)

end Measurability

/-- A coanalytic family of selectors and sparse sets meeting every request. -/
structure System (S : Set Bits) : Prop where
  /-- The output set is coanalytic. -/
  codes : AnalyticSet Sᶜ
  /-- A selector chooses one point per level. -/
  one : ∀ x ∈ S, ∀ n, (pick x n).card = 1
  /-- Every selector avoids every sparse set on all but finitely many levels. -/
  apart : ∀ x ∈ S, ∀ y ∈ S, Apart (pick x) (omitRow y)
  /-- All countable lists can be handled. -/
  handles : ∀ p : ℕ → Bits, ∃ x ∈ S,
    (∀ i, Small (readRow (p i)) → Apart (pick x) (readRow (p i))) ∧
    ∀ i, ¬ Small (readRow (p i)) → ¬ Small (fun n ↦ readRow (p i) n ∩ omitRow x n)

/-- Vidnyánszky induction supplies the system. -/
theorem exists_system (h : VidnyanszkyCoanalyticInduction) : ∃ S, System S := by
  have hu : ¬Countable Params := by
    intro hc
    obtain ⟨f, hf⟩ := exists_surjective_nat Params
    obtain ⟨n, hn⟩ := hf fun i j ↦ !f i i j
    have he := congrFun (congrFun hn n) 0
    cases hx : f n n 0 <;> simp [hx] at he
  let : PolishSpace Params := ⟨⟩
  let : MeasurableSpace Triple := borel _
  let : BorelSpace Triple := ⟨rfl⟩
  obtain ⟨S, ι, t, p, a, hs, hp, rfl, hstep⟩ := h Params hu _ bStep.compl.analyticSet possible
  choose B hb _ ht using hstep
  refine ⟨range a, hs, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (ht i).1
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    rcases lt_trichotomy i j with h | rfl | h
    · obtain ⟨n, hn⟩ := hb j i h
      have ht' := (ht j).2.2.2.2.2.2 n
      simp only [hn] at ht'
      exact ht' (ht i).1
    · exact (ht i).2.2.1
    obtain ⟨n, hn⟩ := hb i j h
    have ht' := (ht i).2.2.2.2.2.1 n
    simp only [hn] at ht'
    exact ht' (ht j).2.1
  intro q
  obtain ⟨i, rfl⟩ := hp q
  exact ⟨a i, mem_range_self _, (ht i).2.2.2.1, (ht i).2.2.2.2.1⟩

end

end TopologyByExample.OpenProblems.Resolved.ProfileSlalom
