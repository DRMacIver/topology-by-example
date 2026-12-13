/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Code
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Bounding the large inductive dimension by a finite decomposition

Every subspace of a countable power of a discrete space has large inductive
dimension at most zero. For a metrizable space covered by finitely many
such pieces, a separating neighborhood can be chosen with frontier missing
the first piece. Induction gives a finite bound on the large inductive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

open PiNat in
/-- The cylinders about a closed set that fit inside a prescribed open
neighborhood have clopen union, since two intersecting cylinders are nested. -/
theorem ind_zero_of_embedding {X D : Type} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] {f : X → ℕ → D} (hf : IsEmbedding f) : LargeInductiveDimLe 0 X := by
  let B (x : X) (n : ℕ) := f ⁻¹' cylinder (f x) n
  have ho (x : X) (n : ℕ) : IsOpen (B x n) :=
    (isOpen_cylinder (fun _ ↦ D) (f x) n).preimage hf.continuous
  have hs (x : X) (n : ℕ) : x ∈ B x n := self_mem_cylinder _ _
  have hb {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) : ∃ n, B x n ⊆ U := by
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
    obtain ⟨_, ⟨y, n, rfl⟩, hy, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ D).exists_subset_of_mem_open (mem_preimage.mp hx) hV
    rw [← mem_cylinder_iff_eq.mp hy] at hsub
    exact ⟨n, preimage_mono hsub⟩
  have nested {x y z : X} {m n : ℕ} (h : m ≤ n) (hx : z ∈ B x m) (hy : z ∈ B y n) :
      y ∈ B x m := by
    intro i hi
    exact (hy i (hi.trans_le h)).symm.trans (hx i hi)
  intro F U hF hU hFU
  let V : Set X := {x | ∃ y ∈ F, ∃ n, B y n ⊆ U ∧ x ∈ B y n}
  have hFV : F ⊆ V := by
    intro y hy
    obtain ⟨n, hn⟩ := hb hU (hFU hy)
    exact ⟨y, hy, n, hn, hs y n⟩
  have hV : IsOpen V := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro x ⟨y, hy, n, hn, hx⟩
    exact ⟨B y n, fun _ hz ↦ ⟨y, hy, n, hn, hz⟩, ho y n, hx⟩
  have hc : IsOpen Vᶜ := by
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨m, hm⟩ := hb hF.isOpen_compl (show x ∈ Fᶜ from fun h ↦ hx (hFV h))
    refine ⟨B x m, ?_, ho x m, hs x m⟩
    rintro z hz ⟨y, hy, n, hn, hz'⟩
    rcases le_total m n with h | h
    · exact hm (nested h hz hz') hy
    · exact hx ⟨y, hy, n, hn, nested h hz' hz⟩
  refine ⟨V, hV, hFV, ?_, (show IsClopen V from ⟨isOpen_compl_iff.mp hc, hV⟩).frontier_eq⟩
  rintro x ⟨y, _, n, hn, hx⟩
  exact hn hx

private theorem avoid_piece {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (S : Set X) (hS : LargeInductiveDimLe 0 S)
    {F U : Set X} (hF : IsClosed F) (hU : IsOpen U) (hFU : F ⊆ U) :
    ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ Disjoint (frontier V) S := by
  obtain ⟨W, hW, hFW, hWU⟩ := normal_exists_closure_subset hF hU hFU
  obtain ⟨C, hC, hWC, hCU, hfr⟩ := hS
    (Subtype.val ⁻¹' closure W) (Subtype.val ⁻¹' U)
    (isClosed_closure.preimage continuous_subtypeVal)
    (hU.preimage continuous_subtypeVal) (preimage_mono hWU)
  have hCc := (isClopen_of_frontier_eq_empty hC hfr).isClosed
  -- The two sides are relatively closed in S, so they have disjoint open
  -- neighborhoods in the ambient completely normal space.
  have hsep : SeparatedNhds (Subtype.val '' C : Set X) (Subtype.val '' Cᶜ) := by
    apply separatedNhds_iff_disjoint.mpr
    apply completely_normal
    · apply disjoint_left.mpr
      rintro _ hx ⟨x, hx', rfl⟩
      exact hx' (hCc.closure_subset (closure_subtype.mpr hx))
    · apply disjoint_right.mpr
      rintro _ hx ⟨x, hx', rfl⟩
      exact hC.isClosed_compl.closure_subset (closure_subtype.mpr hx) hx'
  obtain ⟨A, B, hA, hB, hCA, hCB, hd⟩ := hsep
  let V := W ∪ (A ∩ U)
  have hV : IsOpen V := hW.union (hA.inter hU)
  refine ⟨V, hV, hFW.trans subset_union_left,
    union_subset (subset_closure.trans hWU) inter_subset_right, disjoint_left.mpr ?_⟩
  intro x hx hxS
  let y : S := ⟨x, hxS⟩
  by_cases hy : y ∈ C
  · exact hx.2 (hV.interior_eq.symm ▸
      (show x ∈ V from Or.inr ⟨hCA ⟨y, hy, rfl⟩, hCU hy⟩))
  · have hxB : x ∈ B ∩ (closure W)ᶜ := ⟨hCB ⟨y, hy, rfl⟩, fun hw ↦ hy (hWC hw)⟩
    obtain ⟨z, ⟨hzB, hzW⟩, hzV⟩ := mem_closure_iff.mp hx.1 _
      (hB.inter isClosed_closure.isOpen_compl) hxB
    exact disjoint_left.mp hd (hzV.resolve_left fun hz ↦ hzW (subset_closure hz)).1 hzB

/-- A cover of a metrizable space by `n + 1` hereditarily strongly
zero-dimensional pieces yields `Ind ≤ n`. -/
theorem ind_of_fin_cover {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    {n : ℕ} (S : Fin n → Set X) (hcov : ∀ x, ∃ i, x ∈ S i)
    (hdim : ∀ i (T : Set X), T ⊆ S i → LargeInductiveDimLe 0 T) :
    LargeInductiveDimLe (n - 1) X := by
  induction n generalizing X with
  | zero =>
    have : IsEmpty X := ⟨fun x ↦ (hcov x).elim fun i _ ↦ Fin.elim0 i⟩
    exact largeInductiveDimLe_of_isEmpty _ X
  | succ n ih =>
    cases n with
    | zero =>
      have h : (univ : Set X) ⊆ S 0 := by
        intro x _
        obtain ⟨i, hi⟩ := hcov x
        exact Fin.eq_zero i ▸ hi
      exact largeInductiveDimLe_of_homeomorph (Homeomorph.Set.univ X) (hdim 0 univ h)
    | succ n =>
      intro F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, hd⟩ := avoid_piece (S 0) (hdim 0 _ Subset.rfl) hF hU hFU
      refine ⟨V, hV, hFV, hVU, ih (X := frontier V)
        (fun i ↦ Subtype.val ⁻¹' S i.succ) ?_ ?_⟩
      · intro x
        obtain ⟨i, hi⟩ := hcov x.val
        cases i using Fin.cases with
        | zero => exact (disjoint_left.mp hd x.property hi).elim
        | succ i => exact ⟨i, hi⟩
      · intro i T hT
        apply (largeInductiveDimLe_subspace_iff (frontier V) T).mpr
        apply hdim i.succ
        rintro _ ⟨x, hx, rfl⟩
        exact hT hx

/-- An upper bound on large inductive dimension from a cover by coded spaces. -/
theorem CodedCover.ind_le {X : Type} [TopologicalSpace X] [MetrizableSpace X] {m : ℕ}
    (h : CodedCover X m) : LargeInductiveDimLe (m - 1) X := by
  obtain ⟨S, hcov, hcode⟩ := h
  refine ind_of_fin_cover S hcov fun i T hT ↦ ?_
  obtain ⟨D, _, _, f, hf⟩ := hcode i
  exact ind_zero_of_embedding (hf.comp (IsEmbedding.inclusion hT))

end TopologyByExample.OpenProblems.DimensionGap
