/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Reflection
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Binary coordinates and open tests

A test specifies a finite set of bits and the values of these bits. A promise is a family
of tests which must cover the rows. We require density of a promise beyond each initial
segment that ends before the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Left projection. -/
def left (p : ZFSet.{u}) := sUnion (dom {p})

/-- Right projection. -/
def right (p : ZFSet.{u}) := sUnion (ran {p})

/-- The set of bits at which row x has value one. -/
def line (m x : ZFSet.{u}) := ran (restrict m {x})

/-- Each column has countably many bits. -/
def bits (A : ZFSet.{u}) := prod A omega

/-- All finite tests on A. Only the values on the first component matter. -/
def tests (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :=
  prod (finSubsetsIn M (bits A)) (finSubsetsIn M (bits A))

/-- Agreement of two assignments on a set of bits. -/
def EqOn (s r v : ZFSet.{u}) : Prop := ∀ b ∈ s, (b ∈ r ↔ b ∈ v)

/-- The assignment r passes the test u. -/
def Hits (r u : ZFSet.{u}) := EqOn (left u) r (right u)

/-- Test u is compatible with row r below d and test e from d on. -/
def Fits (d r e u : ZFSet.{u}) : Prop :=
  ∀ b ∈ left u, (b ∈ bits d → (b ∈ r ↔ b ∈ right u)) ∧
    (b ∉ bits d → b ∈ left e → (b ∈ right e ↔ b ∈ right u))

/-- A promise covers a row and is dense over all its prefixes ending before y. -/
def Sound (M : Set ZFSet.{u}) [TransitiveModel M] (A y r C : ZFSet.{u}) : Prop :=
  (∃ u ∈ C, Hits r u) ∧ ∀ d ∈ A, d ⊆ y → ∀ e ∈ tests M A, ∃ u ∈ C, Fits d r e u

variable {x y m A B r u e v q s t : ZFSet.{u}}

@[simp] theorem left_pair (x y : ZFSet.{u}) : left (pair x y) = x := by
  have h : dom {pair x y} = {x} := by
    ext a
    simp [mem_dom, pair_inj]
  rw [left, h, sUnion_singleton]

@[simp] theorem right_pair (x y : ZFSet.{u}) : right (pair x y) = y := by
  have h : ran {pair x y} = {y} := by
    ext a
    simp [mem_ran, pair_inj]
  rw [right, h, sUnion_singleton]

theorem left_mem (hx : x ∈ M) : left x ∈ M := sUnion_mem (dom_mem (singleton_mem hx))
theorem right_mem (hx : x ∈ M) : right x ∈ M := sUnion_mem (ran_mem (singleton_mem hx))

theorem line_mem (hm : m ∈ M) (hx : x ∈ M) : line m x ∈ M :=
  ran_mem (restrict_mem hm (singleton_mem hx))

@[simp] theorem mem_line : y ∈ line m x ↔ pair x y ∈ m := by
  simp [line, mem_ran, pair_mem_restrict]

theorem bits_mem (ha : A ∈ M) : bits A ∈ M := prod_mem ha omega_mem

theorem tests_mem (ha : A ∈ M) : tests M A ∈ M :=
  prod_mem (finSubsetsIn_mem (bits_mem ha)) (finSubsetsIn_mem (bits_mem ha))

theorem bits_count (ha : A ∈ M) (hc : IsCountableIn M A) : IsCountableIn M (bits A) :=
  isCountableIn_prod ha omega_mem hc isCountableIn_omega

theorem tests_count (ha : A ∈ M) (hc : IsCountableIn M A) : IsCountableIn M (tests M A) :=
  have h := isCountableIn_finSubsetsIn (bits_mem ha) (bits_count ha hc)
  isCountableIn_prod (finSubsetsIn_mem (bits_mem ha)) (finSubsetsIn_mem (bits_mem ha)) h h

@[simp] theorem pair_mem_bits : pair x y ∈ bits A ↔ x ∈ A ∧ y ∈ omega := pair_mem_prod

theorem bits_mono (h : A ⊆ B) : bits A ⊆ bits B := by
  intro b hb
  obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp hb
  exact pair_mem_bits.mpr ⟨h hj, hn⟩

theorem tests_mono (ha : A ∈ M) (hb : B ∈ M) (h : A ⊆ B) : tests M A ⊆ tests M B := by
  have H : finSubsetsIn M (bits A) ⊆ finSubsetsIn M (bits B) := by
    intro s hs
    obtain ⟨hm, hi, hf⟩ := (mem_finSubsetsIn (bits_mem ha)).mp hs
    exact (mem_finSubsetsIn (bits_mem hb)).mpr ⟨hm, hi.trans (bits_mono h), hf⟩
  intro b he
  obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp he
  exact pair_mem_prod.mpr ⟨H hj, H hn⟩

theorem test_parts (hu : u ∈ tests M A) :
    left u ∈ finSubsetsIn M (bits A) ∧ right u ∈ finSubsetsIn M (bits A) := by
  obtain ⟨s, hs, t, ht, rfl⟩ := mem_prod.mp hu
  rw [left_pair, right_pair]
  exact ⟨hs, ht⟩

theorem test_sub (ha : A ∈ M) (hu : u ∈ tests M A) : left u ⊆ bits A :=
  ((mem_finSubsetsIn (bits_mem ha)).mp (test_parts hu).1).2.1

theorem empty_test (ha : A ∈ M) : pair ∅ ∅ ∈ tests M A :=
  pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn (bits_mem ha), empty_mem_finSubsetsIn (bits_mem ha)⟩

theorem EqOn.refl (s r : ZFSet.{u}) : EqOn s r r := fun _ _ ↦ .rfl
theorem EqOn.symm (h : EqOn s r v) : EqOn s v r := fun _ hb ↦ (h _ hb).symm
theorem EqOn.trans (h : EqOn s r v) (h' : EqOn s v q) : EqOn s r q :=
  fun _ hb ↦ (h _ hb).trans (h' _ hb)
theorem EqOn.mono (h : EqOn s r v) (hs : t ⊆ s) : EqOn t r v := fun _ hb ↦ h _ (hs hb)

theorem Hits.of_eq (h : Hits r u) (he : EqOn (left u) v r) : Hits v u := he.trans h

theorem Fits.of_eq {d : ZFSet.{u}} (h : Fits d r e u) (he : EqOn (left u) v r) :
    Fits d v e u :=
  fun _ hb ↦ ⟨fun hd ↦ (he _ hb).trans ((h _ hb).1 hd), (h _ hb).2⟩

end TopologyByExample.Forcing.CoverRows
