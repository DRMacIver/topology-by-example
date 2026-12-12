/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group.Tightness

/-!
# Why countable tightness fails in the square

For each ordinal take the pair of generators given by the two standard basis vectors
at that row. High rows of sufficiently large degree meet every basic neighborhood of
the origin. A single test at a column above any countable selection of rows excludes
every selected pair, since each color has at least one nonzero coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- The pair of generators in row `α`. -/
def rowPair (α : Ω) : Rows × Rows :=
  (Finsupp.single α (1, 0), Finsupp.single α (0, 1))

theorem rowPair_injective : Function.Injective rowPair := by
  intro α β h
  exact Finsupp.single_left_injective (b := ((1, 0) : Row)) (by decide) (congrArg Prod.fst h)

theorem single_mem_basic {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ basic d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ
    rw [test_single, weight, ite_eq_right (not_lt.mpr (hF β hβ))]
    simp [dot]

theorem not_tight_square (hc : RowPattern d c) :
    letI := (rowBasis d c).topology
    ¬ CountablyTightSpace (Rows × Rows) := by
  let := (rowBasis d c).topology
  have h := (rowBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (range rowPair) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    exact ⟨rowPair α,
      ⟨single_mem_basic ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_basic ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩, mem_range_self α⟩
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ := ht.out _ _ hcl
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hcount.preimage rowPair_injective)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (basic d c 0 {β} : Set Rows) ∈ rowBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (basic d c 0 {β}, basic d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨α, rfl⟩ := hC hpC
  have hlt : α < β := (hγ hpC).trans_lt hβ
  have h₁ : test c β (Finsupp.single α (1, 0)) = 0 := hp.2 _ (Finset.mem_singleton_self _)
  have h₂ : test c β (Finsupp.single α (0, 1)) = 0 := hq.2 _ (Finset.mem_singleton_self _)
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa [test_single, weight, hlt, dot] using h₁
  · simpa [test_single, weight, hlt, dot] using h₂

/-- A coloring with the row degree property gives the required Hausdorff topological
group. We use multiplicative notation only at the interface with the question. -/
theorem comfort_of_rowPattern (hc : RowPattern d c) :
    TopologicalGroups.ComfortCountablyTightGroupNonCountablyTightSquare := by
  let := (rowBasis d c).topology
  have : IsTopologicalAddGroup Rows := (rowBasis d c).isTopologicalAddGroup
  exact ⟨Multiplicative Rows, inferInstance, inferInstance, inferInstance, rowBasis_t2 d c,
    rows_countablyTight hc, not_tight_square hc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
