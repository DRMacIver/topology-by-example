/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.LocalGame
public import TopologyByExample.Theorems.ScottGames.ScottGame.Positive

/-!
# A compact coherent T₁ W-space

Take uncountably many convergent sequences. A nonempty open contains
all but finitely many entire rows of ordinary points. If it contains
any of the limit points, it contains all but finitely many of them.
It must still be open in each convergent sequence. The set of ordinary
points is open and witnesses failure of core-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.RowsT1

/-- Countably infinite rows indexed by countable ordinals, with one tip each. -/
inductive X where
  /-- An ordinary point in a row. -/
  | pt : OmegaOne → ℕ → X
  /-- The distinguished limit of one row. -/
  | tip : OmegaOne → X

open X

instance : Inhabited X := ⟨tip ⊥⟩

/-- The index of the row containing the point or tip. -/
def row : X → OmegaOne
  | pt i _ => i
  | tip i => i

/-- All points other than the tips. -/
def ordinary : Set X := {x | ∃ i n, x = pt i n}

/-- Openness conditions on full rows, the tip trace and rows below included tips. -/
def RowOpen (U : Set X) :=
  (U.Nonempty → ∀ᶠ i in cofinite, ∀ n, pt i n ∈ U) ∧
  ((∃ i, tip i ∈ U) → ∀ᶠ i in cofinite, tip i ∈ U) ∧
  ∀ i, tip i ∈ U → ∀ᶠ n in cofinite, pt i n ∈ U

instance : TopologicalSpace X where
  IsOpen := RowOpen
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ ↦ trivial, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun ⟨x, hx, hy⟩ ↦ ?_, fun ⟨i, hx, hy⟩ ↦ ?_, fun i h ↦ ?_⟩
    · exact ((hu.1 ⟨x, hx⟩).and (hv.1 ⟨x, hy⟩)).mono fun _ h n ↦ ⟨h.1 n, h.2 n⟩
    · exact (hu.2.1 ⟨i, hx⟩).and (hv.2.1 ⟨i, hy⟩)
    exact (hu.2.2 i h.1).and (hv.2.2 i h.2)
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨x, U, hu, hx⟩
      exact ((h _ hu).1 ⟨x, hx⟩).mono fun _ he n ↦ mem_sUnion_of_mem (he n) hu
    · rintro ⟨i, U, hu, hx⟩
      exact ((h _ hu).2.1 ⟨i, hx⟩).mono fun _ he ↦ mem_sUnion_of_mem he hu
    rintro i ⟨U, hu, hx⟩
    exact ((h _ hu).2.2 _ hx).mono fun _ he ↦ mem_sUnion_of_mem he hu

theorem open_ordinary : IsOpen ordinary := by
  refine ⟨fun _ ↦ Eventually.of_forall fun i n ↦ ⟨i, n, rfl⟩, ?_, ?_⟩
  · rintro ⟨i, j, n, e⟩
    cases e
  rintro i ⟨j, n, e⟩
  cases e

/-- Retain one ordinary point and omit everything else in a specified row. -/
def cut (i : OmegaOne) (x : X) : Set X := {z | z = x ∨ row z ≠ i}

theorem open_cut (i : OmegaOne) (x : X) (h : x ≠ tip i) : IsOpen (cut i x) := by
  refine ⟨fun _ ↦ (eventually_cofinite_ne i).mono fun _ he _ ↦ Or.inr he,
    fun _ ↦ (eventually_cofinite_ne i).mono fun _ he ↦ Or.inr he, fun j hj ↦ ?_⟩
  have h' : j ≠ i := by
    rintro rfl
    exact h (Or.resolve_right hj (by simp [row])).symm
  exact Eventually.of_forall fun _ ↦ Or.inr h'

instance : T1Space X where
  t1 x := by
    apply isOpen_compl_iff.mp
    refine ⟨fun _ ↦ (eventually_cofinite_ne (row x)).mono fun _ he _ h ↦
      he (congrArg row h), fun _ ↦ (eventually_cofinite_ne (row x)).mono fun _ he h ↦
      he (congrArg row h), fun i _ ↦ ?_⟩
    cases x with
    | tip _ => exact Eventually.of_forall fun _ h ↦ X.noConfusion h
    | pt _ m => exact (eventually_cofinite_ne m).mono fun _ he h ↦ he (pt.inj h).2

theorem many (U : ℕ → Set X) (hu : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty) :
    ∃ i, ∀ n m, pt i m ∈ U n := by
  have h := countable_iUnion fun n ↦ (eventually_cofinite.mp ((hu n).1 (hn n))).countable
  by_contra! he
  apply not_countable_univ (h.mono ?_)
  intro i _
  obtain ⟨n, m, hm⟩ := he i
  exact mem_iUnion.mpr ⟨n, fun hc ↦ hm (hc m)⟩

instance : BaireSpace X := by
  constructor
  intro U hu hd
  apply dense_iff_inter_open.mpr
  intro V hv hn
  obtain ⟨i, hi⟩ := many (fun n ↦ V ∩ U n) (fun n ↦ hv.inter (hu n))
    (fun n ↦ dense_iff_inter_open.mp (hd n) V hv hn)
  exact ⟨_, (hi 0 0).1, mem_iInter.mpr fun n ↦ (hi n 0).2⟩

theorem not_first : ¬FirstCountableTopology X := by
  intro h
  obtain ⟨U, hu⟩ := exists_antitone_basis (𝓝 (tip ⊥))
  obtain ⟨i, hi⟩ := many (fun n ↦ interior (U n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ ⟨_, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩)
  obtain ⟨n, hn⟩ := hu.mem_iff.mp
    (isClosed_singleton.isOpen_compl.mem_nhds (show tip ⊥ ∈ ({pt i 0} : Set X)ᶜ by simp))
  exact hn (interior_subset (hi n 0)) rfl

end TopologyByExample.ScottGame.RowsT1
