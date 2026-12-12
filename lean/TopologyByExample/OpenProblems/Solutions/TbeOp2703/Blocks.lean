/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTCardinal
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTHyper

/-!
# Metric components with stationary tails of attainable suprema

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Order PiNat Cardinal

private def pieces := Classical.choose exists_disjoint_stationary

private theorem pieces_spec : Pairwise (fun i j ↦ Disjoint (pieces i) (pieces j)) ∧
    (∀ i, IsStationary (pieces i)) ∧ ∀ i, pieces i ⊆ StarSet CTK :=
  Classical.choose_spec exists_disjoint_stationary

/-- Tail number i contains all stationary colors numbered at least i. -/
def tail (i : ℕ) : Set CTK := ⋃ j ≥ i, pieces (fun _ ↦ j)

/-- Each tail is stationary. -/
theorem tail_stationary (i : ℕ) : IsStationary (tail i) :=
  (pieces_spec.2.1 (fun _ ↦ i)).mono (subset_iUnion₂ (s := fun j _ ↦ pieces (fun _ ↦ j)) i le_rfl)

/-- The tails decrease. -/
theorem tail_anti {i j : ℕ} (h : i ≤ j) : tail j ⊆ tail i := by
  intro a ha
  obtain ⟨k, hk, hak⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨k, h.trans hk, hak⟩

/-- Each ordinal in a tail has a countable cofinal sequence in the strict-star sense. -/
theorem tail_star (i : ℕ) : tail i ⊆ StarSet CTK := by
  intro a ha
  obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp ha
  exact pieces_spec.2.2 _ hj

/-- The indices of tails containing a fixed ordinal are bounded. -/
theorem tail_bounded {a : CTK} {i : ℕ} (h : a ∈ tail i) : ∃ N : ℕ, ∀ j ≥ N, a ∉ tail j := by
  obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp h
  refine ⟨k + 1, fun j hj h' ↦ ?_⟩
  obtain ⟨l, hl, hal⟩ := mem_iUnion₂.mp h'
  have ne : (fun _ : ℕ ↦ k) ≠ (fun _ ↦ l) := fun e ↦ by have := congrFun e 0; omega
  exact Set.disjoint_left.mp (pieces_spec.1 ne) hk hal

/-- The ith component in the construction. -/
abbrev Block (i : ℕ) := ctSet (fun _ ↦ tail i)

/-- Each point has a strict supremum belonging to the corresponding tail. -/
theorem block_star {i : ℕ} (x : Block i) : ∃ a ∈ tail i, IsStar (fOf x.val) a := by
  obtain ⟨_, _, a, ha, hs⟩ := x.property
  exact ⟨a, ha, hs⟩

/-- All finite powers of each individual block are Baire. -/
theorem block_power_baire (i m : ℕ) : BaireSpace (Fin m → Block i) := by
  apply baireSpace_pow_ctSet aleph0_lt_cof_CTK mk_Iic_lt_cof
  · simp
  · exact fun _ ↦ tail_stationary i
  · exact fun _ ↦ tail_star i

/-- A point of the ith component can follow any prescribed finite prefix. -/
theorem extend_prefix (i : ℕ) (p : Amb CTK) (n : ℕ) :
    ∃ x : Block i, x.val ∈ cylinder p n := by
  obtain ⟨q, hq, hp⟩ := exists_mem_cylinder (A := fun _ ↦ tail i)
    (fun _ ↦ (tail_stationary i).isCofinal) (fun _ ↦ tail_star i) p n
  exact ⟨⟨q, hq⟩, hp⟩

instance (i : ℕ) : Nonempty (Block i) := by
  obtain ⟨x, _⟩ := extend_prefix i (fun _ ↦ ⟨0, Classical.arbitrary CTK⟩) 0
  exact ⟨x⟩

/-- A Vietoris test forcing the same new strict record value at every point of a closed set. -/
@[expose] def recordSet (i m : ℕ) (d : CTK) : Set (VietorisHyperspace (Block i)) :=
  {F | ∀ x ∈ F.val, fOf x.val m = d ∧ ∀ j < m, fOf x.val j < d}

/-- The simultaneous record test is open in the Vietoris topology. -/
theorem record_open (i m : ℕ) (d : CTK) : IsOpen (recordSet i m d) := by
  let A := {x : Block i | fOf x.val m = d ∧ ∀ j < m, fOf x.val j < d}
  apply isOpen_upper (U := A)
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have hn := ((isOpen_cylinder _ x.val (m + 1)).preimage continuous_subtypeVal).mem_nhds
    (self_mem_cylinder x.val (m + 1))
  apply mem_of_superset hn
  intro y hy
  change fOf y.val m = d ∧ ∀ j < m, fOf y.val j < d
  exact ⟨(congrArg Letter.fv (hy m (by omega))).trans hx.1,
    fun j hj ↦ lt_of_eq_of_lt (congrArg Letter.fv (hy j (by omega))) (hx.2 j hj)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

