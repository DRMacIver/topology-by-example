/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RowSyntax

/-!
# The formula for maximal families

Both the coordinate set and the cone are allowed to vary. All
references to finiteness and closedness are internal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- Uniform definability of closedness of a test. -/
theorem def_sealed : Definable3 V D.Sealed := by
  have ht := D.tree
  have hy := D.names
  have hp : Indices.pool V ∈ V := Indices.pool_mem
  unfold Sealed Closed Joint EventuallyIn fibre strings tuples
  simp only [ZFSet.mem_sep]
  zfdef [D.def_limit, def_projects (V := V), Deck.def_apply (V := V), def_funcs (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha _ hb ↦ funsIn_mem ha hb

/-- Uniform definability of the set of admissible tests. -/
theorem def_tests : Definable3 V (fun X W b ↦ X = D.tests W b) := by
  have ht := D.tree
  have hy := D.names
  have h : DefinablePred V (fun ρ ↦ ∀ F ∈ V, F ∈ ρ 0 ↔
      (∀ p ∈ F, ∃ t ∈ D.T, ∃ x ∈ D.tuples (ρ 1), p = ZFSet.pair t x) ∧
      D.Increasing (ρ 1) (ρ 2) F ∧ D.Sealed (ρ 1) (ρ 2) F) := by
    unfold Increasing tuples
    zfdef [D.def_sealed, def_funcs (V := V)]
    all_goals exact fun _ ha _ hb ↦ funsIn_mem ha hb
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (D.tests_mem (hv 1) (hv 2))]
  refine forall_congr' fun F ↦ forall_congr' fun hF ↦ ?_
  rw [tests, ZFSet.mem_sep, mem_powersetIn (prod_mem ht (funsIn_mem (hv 1) hy)),
    and_iff_right hF]
  have he : (∀ p ∈ F, ∃ t ∈ D.T, ∃ x ∈ D.tuples (ρ 1), p = ZFSet.pair t x) ↔
      F ⊆ ZFSet.prod D.T (D.tuples (ρ 1)) :=
    ⟨fun h _ hp ↦ ZFSet.mem_prod.mpr (h _ hp), fun h _ hp ↦ ZFSet.mem_prod.mp (h hp)⟩
  rw [he]

/-- Definability of the finite intersection requirement. -/
theorem def_safe : Definable3 V (fun W b H ↦
    Centered.Safe V (D.tests W b) (D.Frequent W b) H) := by
  have ht := D.tree
  have hy := D.names
  unfold Centered.Safe Frequent tuples Passes
  zfdef [D.def_tests, def_fin (V := V), def_funcs (V := V)]
  all_goals first
    | exact fun _ h ↦ b3FinSubsetsIn_mem h
    | exact fun _ ha _ hb ↦ D.tests_mem ha hb
    | exact fun _ ha _ hb ↦ funsIn_mem ha hb

/-- Inserting a single element is definable. -/
theorem def_insert : Definable3 V (fun Z x Y ↦ Z = insert x Y) := by
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔ w = ρ 1 ∨ w ∈ ρ 2) := by zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (insert_mem (hv 1) (hv 2))]
  simp only [ZFSet.mem_insert_iff]

/-- The full specification on an arbitrary level and cone. -/
theorem def_full : Definable3 V D.Full := by
  have h : DefinablePred V (fun ρ ↦ ρ 2 ⊆ D.tests (ρ 0) (ρ 1) ∧
      Centered.Safe V (D.tests (ρ 0) (ρ 1)) (D.Frequent (ρ 0) (ρ 1)) (ρ 2) ∧
      ∀ F ∈ D.tests (ρ 0) (ρ 1), Centered.Safe V (D.tests (ρ 0) (ρ 1))
        (D.Frequent (ρ 0) (ρ 1)) (insert F (ρ 2)) → F ∈ ρ 2) := by
    zfdef [D.def_safe, D.def_tests, def_insert (V := V)]
    all_goals first
      | exact fun _ ha _ hb ↦ D.tests_mem ha hb
      | exact fun _ ha _ hb ↦ insert_mem ha hb
  exact h.of_iff fun _ hv ↦
    ⟨fun ⟨hs, hf, hm⟩ ↦ ⟨hv 2, hs, hf, hm⟩, fun hh ↦ ⟨hh.sub, hh.safe, hh.max⟩⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
