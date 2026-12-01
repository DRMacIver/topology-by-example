/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRecurrentIndex

/-!
# Simultaneous bounds for the low-cofinality coordinates

At a fixed finite aleph bound, only finitely many uncountable cofinalities
occur. One cofinal parameter for each such class suffices to exceed a countable
family of coordinatewise lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Coordinates whose endpoint cofinality is at most the specified finite aleph. -/
def LowCofinality (n : ℕ) (t : Ambient) (k : ℕ) : Prop :=
  (ordinal (t k)).cof ≤ Cardinal.aleph (n + 1)

/-- Choose the finite cofinality class of a low-cofinality coordinate. -/
def cofinalityClass (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (k : ℕ)
    (hk : LowCofinality n t k) : Fin (n + 1) :=
  ⟨(exists_finite_aleph_index (ht k) n hk).choose,
    Nat.lt_succ_of_le (exists_finite_aleph_index (ht k) n hk).choose_spec.1⟩

/-- The chosen class has exactly the coordinate's cofinality. -/
theorem cofinalityClass_spec (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (k : ℕ) (hk : LowCofinality n t k) :
    (ordinal (t k)).cof = Cardinal.aleph ((cofinalityClass n t ht k hk).val + 1) :=
  (exists_finite_aleph_index (ht k) n hk).choose_spec.2

/-- A cofinal coordinate sequence in the indicated class; zero if the class does not match. -/
def coordinateSequence (t : Ambient) (k i : ℕ) : Index i → Ordinal.{0} :=
  if h : (ordinal (t k)).cof = Cardinal.aleph (i + 1) then
    (exists_cofinal_index_map h).choose else fun _ ↦ 0

/-- A matching coordinate sequence stays below its endpoint. -/
theorem coordinateSequence_lt (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1)) (a : Index i) :
    coordinateSequence t k i a < ordinal (t k) := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.2.1 a

/-- Matching coordinate sequences are increasing. -/
theorem coordinateSequence_strictMono (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1)) :
    StrictMono (coordinateSequence t k i) := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.1

/-- Matching coordinate sequences are strictly cofinal. -/
theorem exists_lt_coordinateSequence (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1))
    {b : Ordinal.{0}} (hb : b < ordinal (t k)) :
    ∃ a, b < coordinateSequence t k i a := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.2.2 b hb

/-- One finite tuple of cofinal indices exceeds all the low-coordinate lower bounds. -/
theorem exists_cofinalityTuple_above (n : ℕ) (t lower : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (hlower : ∀ k, lower k < t k) :
    ∃ r : CofinalityTuple n, ∀ k (hk : LowCofinality n t k),
      ordinal (lower k) < coordinateSequence t k
        (cofinalityClass n t ht k hk).val (r (cofinalityClass n t ht k hk)) := by
  classical
  have choice_exists (i : Fin (n + 1)) (k : ℕ) :
      ∃ a : Index i.val,
        (ordinal (t k)).cof = Cardinal.aleph (i.val + 1) →
          ordinal (lower k) < coordinateSequence t k i.val a := by
    by_cases hi : (ordinal (t k)).cof = Cardinal.aleph (i.val + 1)
    · obtain ⟨a, ha⟩ := exists_lt_coordinateSequence t k i.val hi
        (ordinal_lt_ordinal.2 (hlower k))
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨Classical.choice inferInstance, fun h ↦ False.elim (hi h)⟩
  choose a ha using choice_exists
  have upper_exists (i : Fin (n + 1)) : ∃ b : Index i.val, ∀ k, a i k < b := by
    exact exists_index_above (by simp) (a i)
  choose r hr using upper_exists
  refine ⟨r, fun k hk ↦ ?_⟩
  let i := cofinalityClass n t ht k hk
  have hi : (ordinal (t k)).cof = Cardinal.aleph (i.val + 1) :=
    cofinalityClass_spec n t ht k hk
  exact (ha i k hi).trans (coordinateSequence_strictMono t k i.val hi (hr i k))

end TopologyByExample.RudinDowker
