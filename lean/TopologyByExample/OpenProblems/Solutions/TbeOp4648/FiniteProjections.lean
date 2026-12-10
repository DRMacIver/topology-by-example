/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4648.PoleGraph
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic

/-!
# Uniformly separated partitions of the pole graph

After any finite set of coordinates has been fixed, the coordinate functions extend over
a connected domain obtained by removing finitely many points of the plane. Its dense
subset cannot split into two sets uniformly separated in those coordinates.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

private theorem finite_coordinates {S : Set ℂ} {E : Set (PoleSpace S × PoleSpace S)}
    (hE : E ∈ uniformity (PoleSpace S)) :
    ∃ I : Set (Index S), I.Finite ∧ ∃ r : I → ℝ, (∀ i, 0 < r i) ∧
      ∀ x y : PoleSpace S, (∀ i : I, dist (x.val i.val) (y.val i.val) < r i) → (x, y) ∈ E := by
  rw [uniformity_setCoe, Filter.mem_comap] at hE
  obtain ⟨U, hU, hUE⟩ := hE
  rw [Pi.uniformity, Filter.mem_iInf] at hU
  obtain ⟨I, hI, V, hV, rfl⟩ := hU
  have h (i : I) := (Metric.uniformity_basis_dist.comap
    (fun p : (Index S → ℂ) × (Index S → ℂ) ↦ (p.1 i.val, p.2 i.val))).mem_iff.mp (hV i)
  choose r hr hrV using h
  exact ⟨I, hI, r, hr, fun x y hxy ↦ hUE (mem_iInter.mpr fun i ↦ hrV i (hxy i))⟩

private theorem partition_of_dense {A D I : Type*} [TopologicalSpace D] [PreconnectedSpace D]
    [Finite I] (u : A → D) (hu : DenseRange u) (g : I → D → ℂ) (hg : ∀ i, Continuous (g i))
    (r : I → ℝ) (hr : ∀ i, 0 < r i) (P : Set A)
    (hcrit : ∀ x y, (∀ i, dist (g i (u x)) (g i (u y)) < r i) → (x ∈ P ↔ y ∈ P)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  let L := closure (u '' P)
  let R := closure (u '' Pᶜ)
  have hcov : L ∪ R = univ := by
    rw [show L ∪ R = closure (u '' (P ∪ Pᶜ)) by rw [image_union, closure_union]]
    rw [union_compl_self, image_univ, hu.closure_range]
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro z hzL hzR
    let W := ⋂ i : I, {v : D | dist (g i v) (g i z) < r i / 2}
    have hW : IsOpen W := isOpen_iInter_of_finite fun i ↦
      isOpen_lt ((hg i).dist continuous_const) continuous_const
    have hzW : z ∈ W := mem_iInter.mpr fun i ↦ by simpa using half_pos (hr i)
    obtain ⟨_, hxW, x, hxP, rfl⟩ := mem_closure_iff.mp hzL W hW hzW
    obtain ⟨_, hyW, y, hyP, rfl⟩ := mem_closure_iff.mp hzR W hW hzW
    apply hyP ((hcrit x y ?_).mp hxP)
    intro i
    have hx : dist (g i (u x)) (g i z) < r i / 2 := mem_iInter.mp hxW i
    have hy : dist (g i (u y)) (g i z) < r i / 2 := mem_iInter.mp hyW i
    rw [dist_comm] at hy
    linarith [dist_triangle (g i (u x)) (g i z) (g i (u y))]
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := D)) L R isClosed_closure isClosed_closure hcov.ge hdis
  intro x y hx
  by_contra hy
  have hxL : u x ∈ L := subset_closure (mem_image_of_mem u hx)
  have hyR : u y ∈ R := subset_closure (mem_image_of_mem u hy)
  rcases hside with h | h
  · exact hdis.notMem_of_mem_left (h (mem_univ (u y))) hyR
  · exact hdis.notMem_of_mem_left hxL (h (mem_univ (u x)))

/-- Every partition into two uniformly separated sets in the pole graph is trivial. -/
theorem pole_uniform_partition {S : Set ℂ} (hS : Dense S) (P : Set (PoleSpace S))
    (hE : {p : PoleSpace S × PoleSpace S | p.1 ∈ P ↔ p.2 ∈ P} ∈ uniformity (PoleSpace S)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  obtain ⟨I, hI, r, hr, hcrit⟩ := finite_coordinates hE
  let U : Set ℂ := Subtype.val '' ((some : ↥(Sᶜ) → Index S) ⁻¹' I)
  have hfin : U.Finite := (hI.preimage (fun _ _ _ _ he ↦ Option.some.inj he)).image Subtype.val
  have hconn : IsConnected Uᶜ := hfin.countable.isConnected_compl_of_one_lt_rank
    (by rw [Complex.rank_real_complex]; norm_num)
  let D := ↥(Uᶜ)
  let : ConnectedSpace D := isConnected_iff_connectedSpace.mp hconn
  let : Fintype I := hI.fintype
  have hSU : S ⊆ Uᶜ := by
    rintro z hz ⟨a, _, rfl⟩
    exact a.property hz
  let u : S → D := fun x ↦ ⟨x.val, hSU x.property⟩
  have hu : DenseRange u := by
    intro z
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply hS z.val |> fun hz ↦ closure_mono ?_ hz
    rintro x hx
    exact ⟨u ⟨x, hx⟩, mem_range_self _, rfl⟩
  let g (i : I) (z : D) := coord S z.val i.val
  have hg (i : I) : Continuous (g i) := by
    obtain ⟨i, hi⟩ := i
    cases i with
    | none => exact continuous_subtypeVal
    | some a =>
      apply (continuous_subtypeVal.sub continuous_const).inv₀
      intro z
      apply sub_ne_zero.mpr
      rintro he
      exact z.property ⟨a, hi, he.symm⟩
  rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
  exact partition_of_dense u hu g hg r hr (polePoint ⁻¹' P)
    (fun a b hab ↦ hcrit (polePoint a) (polePoint b) hab) x y

end TopologyByExample.OpenProblems.Solutions.TbeOp4648
