/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Theorems.IsolatedFibres
public import Mathlib.Topology.Order.IsLocallyClosed
public import Mathlib.Data.Nat.Pairing

/-!
# Replacing the grid of the compactified fan by stars

Each grid point carries a one-point compactification of a sum of half-open
intervals, with a different cardinality at each point. Leave the vertex and
infinity unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

open OnePoint Cardinal

namespace TopologyByExample.DistinctStarFan

open SequentialFan

/-- The original compactified fan. -/
abbrev Base := OnePoint SequentialFan

/-- The isolated grid points. -/
abbrev grid (m n : ℕ) : Base := (pt m n : SequentialFan)

/-- Begin with the reals, then take successive power sets. -/
def Labels : ℕ → Type
  | 0 => ℝ
  | n + 1 => Set (Labels n)

instance (n : ℕ) : Nonempty (Labels n) := by
  cases n with
  | zero => exact ⟨(0 : ℝ)⟩
  | succ n => exact ⟨(∅ : Set (Labels n))⟩

/-- Each star is the one-point compactification of its open rays. -/
abbrev Star (n : ℕ) := OnePoint (WithDiscreteTopology (Labels n) × Ioc (0 : ℝ) 1)

theorem labels_strict : StrictMono fun n ↦ #(Labels n) := by
  apply strictMono_nat_of_lt_succ
  intro n
  change #(Labels n) < #(Set (Labels n))
  rw [mk_set]
  exact Cardinal.cantor _

theorem continuum_le_labels (n : ℕ) : 𝔠 ≤ #(Labels n) := by
  rw [← mk_real]
  exact labels_strict.monotone (Nat.zero_le n)

theorem star_card (n : ℕ) : #(Star n) = #(Labels n) := by
  have h := aleph0_le_continuum.trans (continuum_le_labels n)
  change #(Option (WithDiscreteTopology (Labels n) × Ioc (0 : ℝ) 1)) = _
  rw [mk_option, mk_prod, lift_id, lift_id, mk_Ioc_real zero_lt_one,
    mk_congr (WithTopology.equiv (Labels n) ⊥),
    mul_eq_left h (continuum_le_labels n) (ne_of_gt (aleph0_pos.trans_le aleph0_le_continuum)),
    add_one_eq h]

private theorem starT2 (n : ℕ) : T2Space (Star n) := by
  have : LocallyCompactSpace (Ioc (0 : ℝ) 1) := isLocallyClosed_Ioc.locallyCompactSpace
  infer_instance

private theorem starFrechet (n : ℕ) : FrechetUrysohnSpace (Star n) := by
  have : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology (Labels n))) :=
    FortSpaces.frechetUrysohnSpace
  exact frechetUrysohnSpace_onePoint_prod_Ioc

/-- The two exceptional fibres are singletons. -/
def bundle : Option (Option (ℕ × ℕ)) → Σ Y : Type, TopologicalSpace Y
  | none => ⟨Unit, inferInstance⟩
  | Option.some none => ⟨Unit, inferInstance⟩
  | Option.some (Option.some (m, n)) => ⟨Star (Nat.pair m n), inferInstance⟩

/-- Fibre at each index of the compactified fan. -/
def Fibre (x : Base) := (bundle x).1

instance (x : Base) : TopologicalSpace (Fibre x) := (bundle x).2

/-- The compactified fan with its isolated points replaced by distinct stars. -/
abbrev Space := IsolatedFibres Fibre

private theorem cases_base {P : Base → Prop} (h₁ : P ∞) (h₂ : P vertex)
    (h₃ : ∀ m n, P (grid m n)) (x : Base) : P x := by
  induction x using OnePoint.rec with
  | infty => exact h₁
  | coe a =>
    rcases eq_vertex_or_exists_pt a with rfl | ⟨m, n, rfl⟩
    · exact h₂
    exact h₃ m n

instance (x : Base) : Nonempty (Fibre x) := by
  induction x using cases_base
  · exact ⟨()⟩
  · exact ⟨()⟩
  · exact ⟨∞⟩

instance (x : Base) : CompactSpace (Fibre x) := by
  induction x using cases_base with
  | h₁ => exact inferInstanceAs (CompactSpace Unit)
  | h₂ => exact inferInstanceAs (CompactSpace Unit)
  | h₃ m n => exact inferInstanceAs (CompactSpace (Star (Nat.pair m n)))

instance (x : Base) : T2Space (Fibre x) := by
  induction x using cases_base with
  | h₁ => exact inferInstanceAs (T2Space Unit)
  | h₂ => exact inferInstanceAs (T2Space Unit)
  | h₃ m n => exact starT2 (Nat.pair m n)

instance (x : Base) : FrechetUrysohnSpace (Fibre x) := by
  induction x using cases_base with
  | h₁ => exact inferInstanceAs (FrechetUrysohnSpace Unit)
  | h₂ => exact inferInstanceAs (FrechetUrysohnSpace Unit)
  | h₃ m n => exact starFrechet (Nat.pair m n)

instance (x : Base) : PreconnectedSpace (Fibre x) := by
  induction x using cases_base with
  | h₁ => exact inferInstanceAs (PreconnectedSpace Unit)
  | h₂ => exact inferInstanceAs (PreconnectedSpace Unit)
  | h₃ m n =>
    exact preconnectedSpace_onePoint_prod_Ioc (X := WithDiscreteTopology (Labels (Nat.pair m n)))

theorem open_grid (m n : ℕ) : IsOpen ({grid m n} : Set Base) := by
  change IsOpen ({((pt m n : SequentialFan) : OnePoint SequentialFan)} : Set Base)
  rw [← Set.image_singleton]
  exact OnePoint.isOpen_image_coe.mpr (isOpen_singleton_pt m n)

theorem singleton_ends (x : Base) (hx : ¬IsOpen ({x} : Set Base)) : Subsingleton (Fibre x) := by
  induction x using cases_base with
  | h₁ => exact inferInstanceAs (Subsingleton Unit)
  | h₂ => exact inferInstanceAs (Subsingleton Unit)
  | h₃ m n => exact (hx (open_grid m n)).elim

theorem index_of_card {m n : ℕ} {x : Base} (h : #(Fibre (grid m n)) = #(Fibre x)) :
    x = grid m n := by
  have hh : 1 < #(Fibre (grid m n)) := by
    change 1 < #(Star (Nat.pair m n))
    rw [star_card]
    exact one_lt_aleph0.trans_le (aleph0_le_continuum.trans (continuum_le_labels _))
  induction x using cases_base with
  | h₁ =>
    rw [h] at hh
    exact (hh.ne' mk_unit).elim
  | h₂ =>
    rw [h] at hh
    exact (hh.ne' mk_unit).elim
  | h₃ a b =>
    change #(Star (Nat.pair m n)) = #(Star (Nat.pair a b)) at h
    rw [star_card, star_card] at h
    have h' := congrArg Nat.unpair (labels_strict.injective h)
    rw [Nat.unpair_pair, Nat.unpair_pair] at h'
    cases h'
    rfl

end TopologyByExample.DistinctStarFan
