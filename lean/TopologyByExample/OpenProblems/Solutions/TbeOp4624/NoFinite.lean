/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4624.Grid
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Finite families of disjoint refinements cannot cover all the cubes

The first `r` pairs of coordinate strips force partitions separating opposite faces in the
`r`-dimensional component. The intersection of these partitions gives a point missed by
all `r` refining families.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

private abbrev SumCube := Σ n : ℕ, Cube n

private def coord (k : ℕ) (x : SumCube) : ℝ :=
  if h : k < x.1 then x.2 ⟨k, h⟩ else 0

private theorem continuous_coord (k : ℕ) : Continuous (coord k) := by
  apply continuous_sigma
  intro n
  by_cases h : k < n
  · simpa [coord, h, Function.comp_def] using
      continuous_subtypeVal.comp (continuous_apply (⟨k, h⟩ : Fin n) (A := fun _ => unitInterval))
  · simpa [coord, h] using (continuous_const : Continuous (fun _ : Cube n => (0 : ℝ)))

private def leftStrip (k : ℕ) : Set SumCube := {x | coord k x < 2 / 3}
private def rightStrip (k : ℕ) : Set SumCube := {x | 1 / 3 < coord k x}

private def strips (k : ℕ) : Set (Set SumCube) := {leftStrip k, rightStrip k}

private theorem strips_cover (k : ℕ) :
    (∀ U ∈ strips k, IsOpen U) ∧ ⋃₀ strips k = univ ∧ (strips k).Finite ∧
      (strips k).ncard ≤ 2 := by
  refine ⟨?_, eq_univ_of_forall fun x => ?_, (finite_singleton _).insert _, ?_⟩
  · rintro U (rfl | h)
    · exact isOpen_lt (continuous_coord k) continuous_const
    · obtain rfl := mem_singleton_iff.mp h
      exact isOpen_lt continuous_const (continuous_coord k)
  · by_cases h : coord k x < 2 / 3
    · exact mem_sUnion.mpr ⟨leftStrip k, by simp [strips], h⟩
    · exact mem_sUnion.mpr ⟨rightStrip k, by simp [strips], by
        change 1 / 3 < coord k x
        linarith⟩
  · by_cases h : leftStrip k = rightStrip k
    · simp [strips, h]
    · exact (ncard_pair h).le

private theorem separating_sides (k : ℕ) (F : Set (Set SumCube))
    (hF : ∀ V ∈ F, IsOpen V ∧ ∃ U ∈ strips k, V ⊆ U) (hd : F.PairwiseDisjoint id) :
    ∃ P Q : Set SumCube, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧
      {x | coord k x < 1 / 3} ⊆ P ∧ {x | 2 / 3 < coord k x} ⊆ Q ∧ ⋃₀ F ⊆ P ∪ Q := by
  classical
  let FL := {V ∈ F | V ⊆ leftStrip k}
  let FR := {V ∈ F | ¬ V ⊆ leftStrip k}
  let L := ⋃₀ FL
  let R := ⋃₀ FR
  have hL : IsOpen L := isOpen_sUnion fun V hV => (hF V hV.1).1
  have hR : IsOpen R := isOpen_sUnion fun V hV => (hF V hV.1).1
  have hLL : L ⊆ leftStrip k := by
    rintro x ⟨V, hV, hx⟩
    exact hV.2 hx
  have hRR : R ⊆ rightStrip k := by
    rintro x ⟨V, hV, hx⟩
    obtain ⟨U, hU, hsub⟩ := (hF V hV.1).2
    rcases (show U = leftStrip k ∨ U = rightStrip k by simpa [strips] using hU) with rfl | rfl
    · exact False.elim (hV.2 hsub)
    · exact hsub hx
  have hLR : Disjoint L R := by
    apply disjoint_left.mpr
    rintro x ⟨V, hV, hxV⟩ ⟨W, hW, hxW⟩
    exact disjoint_left.mp (hd hV.1 hW.1 (fun he => hW.2 (he ▸ hV.2))) hxV hxW
  let P := {x | coord k x < 1 / 3} ∪ L
  let Q := {x | 2 / 3 < coord k x} ∪ R
  refine ⟨P, Q, (isOpen_lt (continuous_coord k) continuous_const).union hL,
    (isOpen_lt continuous_const (continuous_coord k)).union hR, ?_,
    subset_union_left, subset_union_left, ?_⟩
  · apply disjoint_left.mpr
    intro x hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · change coord k x < 1 / 3 at hx
      change 2 / 3 < coord k x at hy
      linarith
    · exact lt_asymm (show coord k x < 1 / 3 from hx) (hRR hy)
    · exact lt_asymm (show 2 / 3 < coord k x from hy) (hLL hx)
    · exact disjoint_left.mp hLR hx hy
  · rintro x ⟨V, hV, hx⟩
    by_cases h : V ⊆ leftStrip k
    · exact .inl (.inr ⟨V, ⟨hV, h⟩, hx⟩)
    · exact .inr (.inr ⟨V, ⟨hV, h⟩, hx⟩)

/-- No finite initial sequence of disjoint refinements of the coordinate strip covers
can cover the topological sum of all finite cubes. -/
theorem not_smc : ¬ QagtPartQ1.IsSMCSpace 2 (Σ n : ℕ, Cube n) := by
  rintro ⟨_, _, h⟩
  obtain ⟨r, F, hF, hc⟩ := h strips strips_cover
  choose P Q hP hQ hd hl hr hcov using fun i : Fin r =>
    separating_sides i.val (F i) (hF i).1 (hF i).2
  let e := Sigma.mk (β := Cube) r
  let L (i : Fin r) := (e ⁻¹' (P i ∪ Q i))ᶜ
  have hpart (i : Fin r) :
      IsPartitionBetween (L i) {x | x i = 0} {x | x i = 1} := by
    refine ⟨((hP i).union (hQ i) |>.preimage continuous_sigmaMk).isClosed_compl,
      e ⁻¹' P i, e ⁻¹' Q i, (hP i).preimage continuous_sigmaMk,
      (hQ i).preimage continuous_sigmaMk, (hd i).preimage e, ?_, ?_, by simp [L]⟩
    · intro x hx
      apply hl i
      change coord i.val (e x) < 1 / 3
      have hx' : x i = 0 := hx
      simp [e, coord, i.isLt, hx']
    · intro x hx
      apply hr i
      change 2 / 3 < coord i.val (e x)
      have hx' : x i = 1 := hx
      norm_num [e, coord, i.isLt, hx']
  obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter r L hpart
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ (e x)))
  exact (mem_iInter.mp hx i) (hcov i hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp4624
