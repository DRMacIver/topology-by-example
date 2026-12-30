/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Demands
public import TopologyByExample.Theorems.UltrafilterRows.Clopens
public import Mathlib.Data.Nat.Pairing

/-!
# Realizing the prescribed rows without an ordinary convergent sequence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

/-- Select a full array converging jointly, even when different rows
must lie in different sets. -/
theorem select {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
    (x : X) (A : ℕ → Set X) (ha : ∀ i, x ∈ closure (A i)) :
    ∃ g : ℕ × ℕ → X, Tendsto g cofinite (𝓝 x) ∧ ∀ p, g p ∈ A p.1 := by
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  have h : ∀ p : ℕ × ℕ, (V (Nat.pairEquiv p) ∩ A p.1).Nonempty :=
    fun p ↦ mem_closure_iff_nhds.mp (ha p.1) _ (hv.mem _)
  choose g hg using h
  refine ⟨g, tendsto_def.mpr fun U hu ↦ ?_, fun p ↦ (hg p).2⟩
  obtain ⟨n, hn⟩ := hv.mem_iff.mp hu
  have ht : Tendsto Nat.pairEquiv cofinite atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact Nat.pairEquiv.injective.tendsto_cofinite
  filter_upwards [ht.eventually (eventually_ge_atTop n)] with p hp
  exact hn (hv.antitone hp (hg p).1)

/-- A row for each member of the countable list, with repetitions
allowed. -/
def sets (x : Points) : ℕ → Set Points := (listing x).choose

theorem sets_mem (x : Points) (i : ℕ) : sets x i ∈ demands x := by
  rw [(listing x).choose_spec]
  exact mem_range_self i

theorem choose_rows (x : Points) :
    ∃ g : ℕ × ℕ → Points, Tendsto g cofinite (𝓝 x) ∧ ∀ p, g p ∈ sets x p.1 :=
  select x (sets x) fun i ↦ (demands_spec (sets_mem x i)).1

/-- The arrays defining the refined topology. -/
def rows (x : Points) : ℕ × ℕ → Points := (choose_rows x).choose

theorem approaches (x : Points) : Tendsto (rows x) cofinite (𝓝 x) :=
  (choose_rows x).choose_spec.1

theorem rows_mem (x : Points) (p : ℕ × ℕ) : rows x p ∈ sets x p.1 :=
  (choose_rows x).choose_spec.2 p

theorem earlier : Earlier rows := by
  have h : ∀ {y x : Points}, (y ≠ x ∧ ∃ p, rows x p = y) →
      x ∉ seed ∧ (y ∈ seed ∨ rank y < rank x) := by
    rintro _ x ⟨he, p, rfl⟩
    exact (demands_spec (sets_mem x p.1)).2 _ (rows_mem x p) he
  refine WellFounded.intro fun x ↦ ?_
  induction x using (InvImage.wf rank wellFounded_lt).induction with
  | h x ih =>
    refine Acc.intro x fun y hy ↦ ?_
    rcases (h hy).2 with hs | hr
    · exact Acc.intro y fun _ hz ↦ ((h hz).1 hs).elim
    exact ih y hr

theorem meets {x : Points} {A : Set Points} (h : A ∈ demands x) :
    (coord rows).symm x ∈ closure (coord rows ⁻¹' A) := by
  obtain ⟨i, rfl⟩ := (show A ∈ range (sets x) from (listing x).choose_spec ▸ h)
  exact hit rows x i _ fun n ↦ rows_mem x (i, n)

end

end TopologyByExample.UltrafilterRows
