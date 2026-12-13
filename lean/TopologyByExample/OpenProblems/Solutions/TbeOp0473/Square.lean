/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Basic
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group

/-!
# An open family witnessing uncountable o-tightness in the square

The pairs of generators from TbeOp0326.Group lie in open rectangles fixing one row.
An upper test cannot annihilate both prescribed values in the same rectangle,
because the color has a nonzero coordinate and no other row can cancel its action.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open ArhangelskiiTkachenkoGroups1

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- The rectangle prescribing the two generators at a fixed row. -/
def rectangle (α : Ω) : Set (Rows × Rows) :=
  {x | x α = (1, 0)} ×ˢ {x | x α = (0, 1)}

theorem rectangle_open (d : Ω → ℕ) (c : Ω → Ω → Color) (α : Ω) :
    letI := (kernelBasis d c).topology
    IsOpen (rectangle α) := by
  let := (kernelBasis d c).topology
  have h (v : Row) : IsOpen {x : Rows | x α = v} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦
      ((kernelBasis d c).nhds_hasBasis x).mem_iff.mpr
        ⟨_, ⟨d α + 1, ∅, rfl⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    have he : z α = 0 := Finsupp.notMem_support_iff.mp
      fun ha ↦ Nat.not_succ_le_self _ (hz.1 α ha)
    change (x + z) α = v
    rw [Finsupp.add_apply, he, add_zero]
    exact hx
  exact (h _).prod (h _)

private theorem single_mem_kernel {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ rowKernel d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ γ
    by_cases he : α = γ
    · subst γ
      simp [weight, not_lt.mpr (hF β hβ), dot]
    rw [Finsupp.single_eq_of_ne (Ne.symm he), map_zero]

theorem not_o_tight_square (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ¬ IsCountablyOTight (Rows × Rows) := by
  let := (kernelBasis d c).topology
  have h := (kernelBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (⋃₀ range rectangle) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    refine ⟨rowPair α,
      ⟨single_mem_kernel ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_kernel ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩,
      mem_sUnion.mpr ⟨_, mem_range_self α, ?_⟩⟩
    simp [rectangle, rowPair]
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ :=
    ht (range rectangle) _ (by rintro _ ⟨α, rfl⟩; exact rectangle_open d c α) hcl
  choose i hi using fun U : C ↦ hC U.property
  have := hcount.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (rowKernel d c 0 {β} : Set Rows) ∈ kernelBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (rowKernel d c 0 {β}, rowKernel d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hpC
  let α := i ⟨U, hU⟩
  have hlt : α < β := (hγ (mem_range_self _)).trans_lt hβ
  have he : rectangle α = U := hi ⟨U, hU⟩
  rw [← he] at hu
  have h₁ : dot (weight c α β) (p.1 α) = 0 := hp.2 _ (Finset.mem_singleton_self _) α
  have h₂ : dot (weight c α β) (p.2 α) = 0 := hq.2 _ (Finset.mem_singleton_self _) α
  rw [show p.1 α = (1, 0) from hu.1] at h₁
  rw [show p.2 α = (0, 1) from hu.2] at h₂
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa [weight, hlt, dot] using h₁
  · simpa [weight, hlt, dot] using h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
