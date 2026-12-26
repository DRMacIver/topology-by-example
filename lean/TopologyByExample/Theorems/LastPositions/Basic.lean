/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle002
public import Mathlib.Topology.ClopenBox
public import Mathlib.Data.Nat.Pairing

/-!
# Finite patterns of last positions in Cantor space

Arrange the coordinates in countably many rows. Each label prescribes the
last true coordinate in one row. A family of closed constraints preserves
the pattern property when every nonempty basic patch of finite supports
still realizes all but finitely many labels on unused rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LastPositions

open ScaleSets

/-- The ambient Cantor space. -/
abbrev C := ℕ → Bool

/-- The countable set of finite supports. -/
abbrev D : Set C := finiteSupport

/-- Row of a coordinate. -/
def row (q : ℕ) := q.unpair.1

/-- Coordinates with a specified last true position on a row. -/
def label (q : ℕ) : Set C :=
  {x | x q = true ∧ ∀ k, q < k → row k = row q → x k = false}

/-- Specifying a last true position gives a closed condition. -/
theorem closed_label (q : ℕ) : IsClosed (label q) := by
  have he : label q = {x : C | x q = true} ∩
      ⋂ k, ⋂ (_ : q < k), ⋂ (_ : row k = row q), {x : C | x k = false} := by
    ext x
    simp [label]
  rw [he]
  refine (isClosed_eq (continuous_apply _) continuous_const).inter ?_
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply _) continuous_const

/-- A point realizes at most one label in each row. -/
theorem unique_label {x : C} {p q : ℕ} (hp : x ∈ label p) (hq : x ∈ label q)
    (hr : row p = row q) : p = q := by
  rcases lt_trichotomy p q with h | h | h
  · exact Bool.noConfusion (hq.1.symm.trans (hp.2 q h hr.symm))
  · exact h
  · exact Bool.noConfusion (hp.1.symm.trans (hq.2 p h hr))

/-- A sequence of closed constraints. -/
abbrev Test := ℕ → Set C

/-- A test holds beyond a specified cutoff. -/
def tail (o : Test) (N : ℕ) : Set C := {x | ∀ n ≥ N, x ∈ o n}

/-- Tests imposed on the countable core are eventually satisfied there. -/
def Valid (G : Set Test) : Prop :=
  ∀ o ∈ G, (∀ n, IsClosed (o n)) ∧ ∀ x ∈ D, ∀ᶠ n in atTop, x ∈ o n

/-- A point eligible to be added after imposing a family of tests. -/
def Eligible (G : Set Test) (x : C) : Prop :=
  ∀ o ∈ G, ∀ᶠ n in atTop, x ∈ o n

/-- Basic closed sets are finite intersections of clopens and test tails. -/
inductive Patch (G : Set Test) : Set C → Prop
  | clopen {A} (h : IsClopen A) : Patch G A
  | cut {A o} (h : Patch G A) (ho : o ∈ G) (N : ℕ) : Patch G (A ∩ tail o N)
  | restrict {A U} (h : Patch G A) (hu : IsClopen U) : Patch G (A ∩ U)

/-- A patch with prescribed labels. -/
def zone (A : Set C) (s : Finset ℕ) : Set C := {x | x ∈ A ∧ ∀ q ∈ s, x ∈ label q}

/-- Trace of a labelled patch on the countable core. -/
def core (A : Set C) (s : Finset ℕ) := D ∩ zone A s

/-- The row of the requested label remains free. -/
def Fresh (s : Finset ℕ) (q : ℕ) := ∀ i ∈ s, row i ≠ row q

/-- A set realizes a label. -/
def Hits (A : Set C) (q : ℕ) := ∃ x ∈ A, x ∈ label q

/-- Each nonempty patch of the core realizes all but finitely many free labels. -/
def Rich (G : Set Test) : Prop :=
  ∀ A, Patch G A → ∀ s, (core A s).Nonempty →
    ∀ᶠ q in atTop, Fresh s q → Hits (core A s) q

variable {G H : Set Test} {A : Set C}

/-- A basic patch remains basic when more tests are added. -/
theorem Patch.mono (h : Patch G A) (hsub : G ⊆ H) : Patch H A := by
  induction h with
  | clopen h => exact .clopen h
  | cut _ ho N ih => exact .cut ih (hsub ho) N
  | restrict _ hu ih => exact .restrict ih hu

/-- Basic patches defined by valid tests are closed. -/
theorem Patch.closed (h : Patch G A) (hv : Valid G) : IsClosed A := by
  induction h with
  | clopen h => exact h.isClosed
  | cut _ ho N ih =>
    apply ih.inter
    simp only [tail, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ (hv _ ho).1 n
  | restrict _ hu ih => exact ih.inter hu.isClosed

/-- Labelled patches defined by valid tests are closed. -/
theorem closed_zone (h : Patch G A) (hv : Valid G) (s : Finset ℕ) : IsClosed (zone A s) := by
  have he : zone A s = A ∩ ⋂ q ∈ s, label q := by ext x; simp [zone]
  rw [he]
  exact (h.closed hv).inter (isClosed_iInter fun q ↦ isClosed_iInter fun _ ↦ closed_label q)

/-- Countably many tests yield only countably many patches. -/
theorem countable_patches (hG : G.Countable) : {A | Patch G A}.Countable := by
  have : Countable (Clopens C) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let B : Set (Set C) := range (fun U : Clopens C ↦ (U : Set C)) ∪ ⋃ o ∈ G, range (tail o)
  have hb : B.Countable := (countable_range _).union (hG.biUnion fun o _ ↦ countable_range _)
  refine ((countable_ofPred_finite_subset hb).image (fun T ↦ ⋂₀ T)).mono ?_
  intro A hA
  change Patch G A at hA
  induction hA with
  | @clopen A h =>
    exact ⟨{A}, ⟨finite_singleton _, singleton_subset_iff.mpr
      (Or.inl ⟨⟨A, h⟩, rfl⟩)⟩, (sInter_singleton A)⟩
  | @cut A o _ ho N ih =>
    obtain ⟨T, ⟨ht, hs⟩, rfl⟩ := ih
    refine ⟨insert (tail o N) T, ⟨ht.insert _, insert_subset
      (Or.inr (mem_iUnion₂.mpr ⟨o, ho, mem_range_self N⟩)) hs⟩, ?_⟩
    exact (sInter_insert _ _).trans (inter_comm _ _)
  | @restrict A U _ hu ih =>
    obtain ⟨T, ⟨ht, hs⟩, rfl⟩ := ih
    exact ⟨insert U T, ⟨ht.insert _, insert_subset (Or.inl ⟨⟨U, hu⟩, rfl⟩) hs⟩,
      (sInter_insert _ _).trans (inter_comm _ _)⟩

/-- With no tests imposed, all but finitely many free labels are attainable. -/
theorem rich_empty : Rich ∅ := by
  intro A hA s hs
  have ho : IsOpen A := by
    clear hs
    induction hA with
    | clopen h => exact h.isOpen
    | cut _ ho _ _ => exact ho.elim
    | restrict _ hu ih => exact ih.inter hu.isOpen
  obtain ⟨x, hx, hxa, hxs⟩ := hs
  obtain ⟨_, ⟨z, N, rfl⟩, hz, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hxa ho
  filter_upwards [eventually_ge_atTop N] with q hq hfree
  let y : C := fun k ↦ if row k = row q ∧ q ≤ k then decide (k = q) else x k
  have hy (k) (hk : row k ≠ row q) : y k = x k := by simp [y, hk]
  refine ⟨y, ⟨?_, hsub ?_, ?_⟩, ?_⟩
  · apply (show (support x).Finite from hx).insert q |>.subset
    intro k hk
    change y k = true at hk
    by_cases e : k = q
    · exact Or.inl e
    unfold y at hk
    split at hk
    · simp [e] at hk
    exact Or.inr hk
  · intro k hk
    exact (show y k = x k by simp [y, (hk.trans_le hq).not_ge]).trans (hz k hk)
  · intro i hi
    have hn := hfree i hi
    exact ⟨(hy i hn).trans (hxs i hi).1, fun k hk he ↦
      (hy k (he ▸ hn)).trans ((hxs i hi).2 k hk he)⟩
  exact ⟨by simp [y], fun k hk he ↦ by simp [y, he, hk.le, hk.ne']⟩

end TopologyByExample.LastPositions
