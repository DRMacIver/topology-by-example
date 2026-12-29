/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ArensCopies.Directed
import TopologyByExample.Theorems.SemimetrizableProperties
import TopologyByExample.Theorems.TinyBundle007
import Mathlib.Tactic

/-!
# Choosing rows for Arens' space

A sequential non-Fréchet space admits two successive levels of
sequential limits with no diagonal converging to the ultimate limit.
Make the rows disjoint by avoiding compact sets. Under CH the directed
family argument for symmetrizable spaces then lets us rule out every
convergent diagonal by trimming each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ArensCopies

open Develop RearrangementNumber

variable {X : Type} [TopologicalSpace X]

/-- A countable decreasing system testing openness gives sequentiality. -/
public theorem sequential [Symmetrizable X] : SequentialSpace X := by
  obtain ⟨B, _, _, ha, _, ho⟩ := Symmetrizable.out (X := X)
  refine ⟨fun A hs ↦ isOpen_compl_iff.mp ((ho _).mpr fun x hx ↦ ?_)⟩
  by_contra! h
  choose f hf hm using fun n ↦ not_subset.mp (h n)
  apply hx
  refine hs (x := f) (fun n ↦ not_not.mp (hm n)) (tendsto_nhds.mpr fun U hu hxu ↦ ?_)
  obtain ⟨k, hk⟩ := (ho _).mp hu x hxu
  filter_upwards [eventually_ge_atTop k] with n hn using hk (ha x hn (hf n))

private theorem approach [T1Space X] (A : Set X) (x : X) (hx : x ∈ seqClosure A)
    (ho : x ∉ A) : ∃ y : ℕ → X, Tendsto y atTop (𝓝 x) ∧ Injective y ∧ ∀ n, y n ∈ A := by
  obtain ⟨y, hy, ht⟩ := hx
  have hi : (range y).Infinite := by
    intro hf
    obtain ⟨n, rfl⟩ := hf.isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun i ↦ mem_range_self i)
    exact ho (hy n)
  obtain ⟨f, hf, hinj⟩ := SelectionPrinciples.exists_strictMono_injective_subsequence hi
  exact ⟨y ∘ f, ht.comp hf.tendsto_atTop, hinj, fun i ↦ hy _⟩

variable [T2Space X]

private theorem array [SequentialSpace X] (h : ¬ FrechetUrysohnSpace X) :
    ∃ (A : Set X) (x : X) (y : ℕ → X),
      x ∉ seqClosure A ∧ Tendsto y atTop (𝓝 x) ∧ Injective y ∧
        ∀ i, y i ∈ seqClosure A \ A := by
  obtain ⟨A, hA⟩ : ∃ A : Set X, ¬ IsSeqClosed (seqClosure A) := by
    by_contra! h'
    exact h ⟨fun A ↦ closure_minimal subset_seqClosure (h' A).isClosed⟩
  unfold IsSeqClosed at hA
  push Not at hA
  obtain ⟨z, x, hz, ht, hx⟩ := hA
  have hy : x ∈ seqClosure (seqClosure A \ A) := by
    by_cases hb : ∃ᶠ i in atTop, z i ∈ A
    · obtain ⟨f, hf, hm⟩ := extraction_of_frequently_atTop hb
      exact (hx ⟨z ∘ f, hm, ht.comp hf.tendsto_atTop⟩).elim
    obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hb)
    exact ⟨fun i ↦ z (i + N), fun i ↦ ⟨hz _, hN _ (Nat.le_add_left _ _)⟩,
      ht.comp (tendsto_add_atTop_nat N)⟩
  obtain ⟨y, h⟩ := approach _ x hy (fun h ↦ hx h.1)
  exact ⟨A, x, y, hx, h⟩

private theorem separate (A : Set X) (y : ℕ → X) (hi : Injective y)
    (hy : ∀ i, y i ∈ seqClosure A \ A) :
    ∃ z : ℕ → ℕ → X, (∀ i, Tendsto (z i) atTop (𝓝 (y i))) ∧
      (∀ i j, z i j ∈ A) ∧ ∀ i j k l, z i j = z k l → i = k ∧ j = l := by
  choose r hr hj hm using fun i ↦ approach A _ (hy i).1 (hy i).2
  let C (i : ℕ) := insert (y i) (range (r i))
  have hc (i) : IsClosed (C i) := (hr i).isCompact_insert_range.isClosed
  have out (i : ℕ) : y i ∉ ⋃ j ∈ Iio i, C j := by
    intro h
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
    rcases h with he | ⟨k, hk⟩
    · exact (show j < i from hj).ne (hi he).symm
    exact (hy i).2 (hk ▸ hm j k)
  choose n hn using fun i ↦ eventually_atTop.mp ((hr i).eventually
    (((finite_Iio i).isClosed_biUnion fun j _ ↦ hc j).isOpen_compl.mem_nhds (out i)))
  refine ⟨fun i j ↦ r i (j + n i), fun i ↦ (hr i).comp (tendsto_add_atTop_nat _),
    fun _ _ ↦ hm _ _, ?_⟩
  intro i j k l he
  rcases lt_trichotomy i k with h | rfl | h
  · exact (hn k _ (Nat.le_add_left _ l) (mem_iUnion₂.mpr
      ⟨i, h, Or.inr ⟨_, he⟩⟩)).elim
  · exact ⟨rfl, Nat.add_right_cancel (hj i he)⟩
  exact (hn i _ (Nat.le_add_left _ j) (mem_iUnion₂.mpr
    ⟨k, h, Or.inr ⟨_, he.symm⟩⟩)).elim

/-- Data for the two levels of an injective convergent array. -/
public structure Rows (X : Type) [TopologicalSpace X] where
  /-- Ultimate limit. -/
  x : X
  /-- Row limits. -/
  y : ℕ → X
  /-- Isolated terms. -/
  z : ℕ → ℕ → X
  /-- The row limits converge to the ultimate limit. -/
  lim : Tendsto y atTop (𝓝 x)
  /-- Each row converges to its stated limit. -/
  row : ∀ i, Tendsto (z i) atTop (𝓝 (y i))
  /-- Distinct row limits. -/
  dist : Injective y
  /-- Distinct isolated terms. -/
  inj : ∀ i j k l, z i j = z k l → i = k ∧ j = l
  /-- The ultimate limit is distinct from all row limits. -/
  xy : ∀ i, x ≠ y i
  /-- The ultimate limit is distinct from all isolated terms. -/
  xz : ∀ i j, x ≠ z i j
  /-- Row limits are distinct from isolated terms. -/
  yz : ∀ i j k, y i ≠ z j k
  /-- No sequence of terms with row numbers tending to infinity converges. -/
  escape : ∀ i j : ℕ → ℕ, Tendsto i atTop atTop →
    ∀ w : X, ¬ Tendsto (fun n ↦ z (i n) (j n)) atTop (𝓝 w)


/-- The two successive levels of convergence can be thinned to have no
convergent diagonal, under the continuum hypothesis. -/
public theorem rows [RegularSpace X] [Symmetrizable X] (ch : Cardinal.continuum.{0} = ℵ₁)
    (h : ¬ FirstCountableTopology X) : Nonempty (Rows X) := by
  classical
  have : SequentialSpace X := sequential
  have hn : ¬ FrechetUrysohnSpace X := by
    intro hf
    have : Semi X := SatD.frechet_t2_symmetrizable_semi
    exact h semi_first
  obtain ⟨A, x, y, hx, ht, hi, hy⟩ := array hn
  obtain ⟨z, hz, ha, hj⟩ := separate A y hi hy
  let E (b : ℕ → ℕ) := {w | ∃ i j : ℕ → ℕ, Tendsto i atTop atTop ∧
    (∀ᶠ n in atTop, b (i n) ≤ j n) ∧ Tendsto (fun n ↦ z (i n) (j n)) atTop (𝓝 w)}
  have hm (b d : ℕ → ℕ) (h : EventuallyLE b d) : E d ⊆ E b := by
    rintro w ⟨i, j, hi, hd, hw⟩
    refine ⟨i, j, hi, ?_, hw⟩
    filter_upwards [hi.eventually h, hd] with n hn hle using hn.trans hle
  have hmiss (b) : x ∉ E b := by
    rintro ⟨i, j, _, _, he⟩
    exact hx ⟨_, fun n ↦ ha (i n) (j n), he⟩
  have near (U : Set X) (hu : U ∈ 𝓝 x) : ∃ b, E b ⊆ U := by
    obtain ⟨V, hV, hv, hs⟩ := exists_mem_nhds_isClosed_subset hu
    have hb (a : ℕ) : ∃ k : ℕ, ∀ l ≥ k, y a ∈ interior V → z a l ∈ V := by
      by_cases h : y a ∈ interior V
      · obtain ⟨k, hk⟩ := eventually_atTop.mp ((hz a).eventually
          (mem_interior_iff_mem_nhds.mp h))
        exact ⟨k, fun l hl _ ↦ hk l hl⟩
      exact ⟨0, fun _ _ h' ↦ (h h').elim⟩
    choose b hb using hb
    refine ⟨b, ?_⟩
    rintro w ⟨i, j, hi, hle, hw⟩
    apply hs
    refine hv.mem_of_tendsto hw ?_
    filter_upwards [hle, (ht.comp hi).eventually (interior_mem_nhds.mpr hV)]
      with n hn hy using hb _ _ hn hy
  obtain ⟨b, hb⟩ := vanishing ch x E hm hmiss near
  refine ⟨⟨x, y, fun i j ↦ z i (j + b i), ht, fun i ↦ (hz i).comp (tendsto_add_atTop_nat _),
    hi, ?_, fun i h ↦ hx (h.symm ▸ (hy i).1), ?_, ?_, ?_⟩⟩
  · intro i j k l h
    obtain ⟨rfl, he⟩ := hj _ _ _ _ h
    exact ⟨rfl, Nat.add_right_cancel he⟩
  · exact fun i j h ↦ hx (subset_seqClosure (h.symm ▸ ha i (j + b i)))
  · exact fun i j k h ↦ (hy i).2 (h.symm ▸ ha j (k + b j))
  intro i j ht w hw
  have h : w ∈ E b := ⟨i, fun n ↦ j n + b (i n), ht,
    Eventually.of_forall fun n ↦ Nat.le_add_left _ _, hw⟩
  rw [hb] at h
  exact h

end TopologyByExample.OpenProblems.Resolved.ArensCopies
