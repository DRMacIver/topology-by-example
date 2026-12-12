/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Interface

/-!
# A Boolean group with a degree filtration and linear tests

At each countable ordinal put a copy of the two-dimensional binary vector space. A test
at `β` adds the dot products of the earlier rows with their colors in column `β`. A basic
neighborhood of zero requires finitely many tests to vanish, and requires all rows of
degree below a given threshold to vanish simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

/-- A row value. -/
abbrev Row := ZMod 2 × ZMod 2

/-- The three available colors. -/
abbrev Color := {v : Row // v ≠ 0}

instance : Nonempty Color := ⟨⟨(1, 0), by decide⟩⟩

/-- Finite sums of rows, with pointwise addition. -/
abbrev Rows := Ω →₀ Row

/-- Dot product with a fixed vector, as an additive map. -/
def dot (w : Row) : Row →+ ZMod 2 where
  toFun v := v.1 * w.1 + v.2 * w.2
  map_zero' := by simp
  map_add' x y := by simp [add_mul, add_add_add_comm]

/-- A nonzero row can give either bit even when the color must be nonzero. -/
theorem exists_color : ∀ v : Row, v ≠ 0 → ∀ b : ZMod 2, ∃ w : Color, dot w.val v = b := by
  decide

variable (d : Ω → ℕ) (c : Ω → Ω → Color)

/-- A column sees only earlier rows. -/
def weight (α β : Ω) : Row := if α < β then (c α β).val else 0

/-- The linear test at a column. -/
def test (β : Ω) : Rows →+ ZMod 2 :=
  Finsupp.liftAddHom fun α ↦ dot (weight c α β)

theorem test_single (α β : Ω) (v : Row) :
    test c β (Finsupp.single α v) = dot (weight c α β) v :=
  Finsupp.liftAddHom_apply_single _ _ _

/-- Basic subgroups of the degree and test topology. -/
def basic (n : ℕ) (F : Finset Ω) : AddSubgroup Rows where
  carrier := {x | (∀ α ∈ x.support, n ≤ d α) ∧ ∀ β ∈ F, test c β x = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    constructor
    · intro α hα
      rcases Finset.mem_union.mp (Finsupp.support_add hα) with h | h
      · exact hx.1 α h
      · exact hy.1 α h
    · intro β hβ
      rw [map_add, hx.2 β hβ, hy.2 β hβ, zero_add]
  neg_mem' := by
    intro x hx
    constructor
    · simpa only [Finsupp.support_neg] using hx.1
    · intro β hβ
      rw [map_neg, hx.2 β hβ, neg_zero]

theorem basic_le {n m : ℕ} {E F : Finset Ω} (hm : n ≤ m) (hF : E ⊆ F) :
    basic d c m F ≤ basic d c n E :=
  fun _ hx ↦ ⟨fun α hα ↦ hm.trans (hx.1 α hα), fun β hβ ↦ hx.2 β (hF hβ)⟩

/-- The filter basis consisting of all the basic subgroups. -/
@[instance_reducible] def rowBasis : AddGroupFilterBasis Rows := by
  refine addGroupFilterBasisOfComm
    {U | ∃ n F, U = (basic d c n F : Set Rows)}
    ⟨_, 0, ∅, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨n, E, rfl⟩ ⟨m, F, rfl⟩
    refine ⟨_, ⟨max n m, E ∪ F, rfl⟩, fun x hx ↦ ⟨?_, ?_⟩⟩
    · exact basic_le d c (le_max_left _ _) Finset.subset_union_left hx
    · exact basic_le d c (le_max_right _ _) Finset.subset_union_right hx
  · rintro _ ⟨n, F, rfl⟩
    exact (basic d c n F).zero_mem
  · rintro _ ⟨n, F, rfl⟩
    refine ⟨_, ⟨n, F, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (basic d c n F).add_mem hx hy
  · rintro _ ⟨n, F, rfl⟩
    exact ⟨_, ⟨n, F, rfl⟩, fun _ hx ↦ (basic d c n F).neg_mem hx⟩

theorem rowBasis_t2 : @T2Space Rows (rowBasis d c).topology := by
  let := (rowBasis d c).topology
  refine ((rowBasis d c).t2Space_iff_sInter_subset rfl).mpr ?_
  intro x hx
  change x = 0
  apply Finsupp.ext
  intro α
  have h : x ∈ basic d c (d α + 1) ∅ :=
    mem_sInter.mp hx _ ⟨d α + 1, ∅, rfl⟩
  exact Finsupp.notMem_support_iff.mp (fun hα ↦ Nat.not_succ_le_self _ (h.1 α hα))

theorem zero_mem_closure_iff (A : Set Rows) :
    letI := (rowBasis d c).topology
    (0 : Rows) ∈ closure A ↔ ∀ n F, ∃ x ∈ A, x ∈ basic d c n F := by
  let := (rowBasis d c).topology
  rw [mem_closure_iff_frequently, (rowBasis d c).nhds_zero_hasBasis.frequently_iff]
  constructor
  · intro h n F
    obtain ⟨x, hx, hA⟩ := h _ ⟨n, F, rfl⟩
    exact ⟨x, hA, hx⟩
  · rintro h _ ⟨n, F, rfl⟩
    obtain ⟨x, hA, hx⟩ := h n F
    exact ⟨x, hx, hA⟩

/-- The rows supported strictly below a given countable ordinal form a countable set. -/
theorem countable_below (δ : Ω) :
    {x : Rows | ∀ α ∈ x.support, α < δ}.Countable := by
  let : Countable {x : Ω // x < δ} := (OmegaOne.countable_Iio δ).to_subtype
  refine countable_of_injective_of_countable_image
    (f := Finsupp.subtypeDomain (· < δ)) ?_ (to_countable _)
  exact fun _ hx _ hy ↦ (Finsupp.subtypeDomain_eq_iff hx hy).mp

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
