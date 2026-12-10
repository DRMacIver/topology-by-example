/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ProperFsigma.Kernel

/-!
# Coding countable unions of closed sets in Baire space

A row of bits specifies open basis elements whose union is the complement of a closed set.
A sequence of rows codes a countable union of such sets.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

/-- The common parameter and section space. -/
abbrev Baire := ℕ → ℕ

/-- The chosen countable open basis of Baire space. -/
noncomputable abbrev Basic := countableBasis Baire

/-- A code marking countably many families of basic open sets. -/
abbrev Bits := ℕ → Basic → Bool

/-- The closed set specified by one row of a code. -/
def Row (b : Bits) (n : ℕ) (x : Baire) : Prop := ∀ U : Basic, b n U = true → x ∉ U.val

/-- The Fσ set specified by all rows of a code. -/
def eval (b : Bits) : Set Baire := {x | ∃ n, Row b n x}

theorem closed_row (n : ℕ) : IsClosed {z : Bits × Baire | Row z.1 n z.2} := by
  have he : {z : Bits × Baire | Row z.1 n z.2} =
      ⋂ U : Basic, {z | z.1 n U ≠ true} ∪ {z | z.2 ∉ U.val} := by
    ext z
    simp only [mem_ofPred_eq, mem_iInter, mem_union, Row]
    grind
  rw [he]
  apply isClosed_iInter
  intro U
  have hf : Continuous (fun z : Bits × Baire => z.1 n U) :=
    (continuous_apply U).comp ((continuous_apply n).comp continuous_fst)
  exact ((isOpen_discrete ({true} : Set Bool)).preimage hf).isClosed_compl.union
    ((isOpen_of_mem_countableBasis U.property).preimage continuous_snd).isClosed_compl

/-- Every sequence of closed sets can be represented by a single code. -/
theorem code_for (F : ℕ → Set Baire) (hF : ∀ n, IsClosed (F n)) :
    ∃ b : Bits, ∀ n x, Row b n x ↔ x ∈ F n := by
  classical
  refine ⟨fun n U ↦ decide (U.val ⊆ (F n)ᶜ), ?_⟩
  intro n x
  constructor
  · intro h
    by_contra hx
    obtain ⟨U,hU,hxU,hs⟩ := (isBasis_countableBasis Baire).isOpen_iff.mp
      (hF n).isOpen_compl x hx
    exact h ⟨U,hU⟩ (decide_eq_true hs) hxU
  · intro h U hU hx
    exact of_decide_eq_true hU hx h

/-- A code together with two sequences of points in Baire space. -/
abbrev Witness := Bits × (ℕ → Baire) × (ℕ → Baire)

/-- One countable family of tests for two sequences having the same closure. -/
def Hits (p : ℕ → Baire) (U : Basic) : Prop := ∃ n, p n ∈ U.val

theorem hits_iff_closures (p q : ℕ → Baire) :
    (∀ U, Hits p U ↔ Hits q U) ↔ closure (range p) = closure (range q) := by
  have hpq (a b : ℕ → Baire) (h : ∀ U, Hits a U → Hits b U) :
      closure (range a) ⊆ closure (range b) := by
    intro x hx
    apply (isBasis_countableBasis Baire).mem_closure_iff.mpr
    intro U hU hxU
    obtain ⟨_,hy, n,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp hx U hU hxU
    obtain ⟨k,hk⟩ := h ⟨U,hU⟩ ⟨n,hy⟩
    exact ⟨_, hk, mem_range_self k⟩
  have rev (a b : ℕ → Baire) (h : closure (range a) ⊆ closure (range b)) (U : Basic) :
      Hits a U → Hits b U := by
    rintro ⟨n,hn⟩
    obtain ⟨_,hy,k,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp
      (h (subset_closure (mem_range_self n))) U.val U.property hn
    exact ⟨k,hy⟩
  constructor
  · intro h
    exact Subset.antisymm (hpq p q fun U ↦ (h U).mp) (hpq q p fun U ↦ (h U).mpr)
  · intro h U
    exact ⟨rev p q h.le U, rev q p h.ge U⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma
