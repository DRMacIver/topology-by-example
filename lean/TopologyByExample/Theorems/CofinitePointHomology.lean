/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.LeafBundle021

/-!
# First homology after adjoining a cofinite point

An open path connected ordered chart with an interior point in a T₁ space gives
nonzero first homology of the extension. Replacing that point by the new point
preserves path connectedness and makes the intersection with the original chart
nonconvex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CofinitePoint

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Replacing a single point of an embedded path connected subspace by
the cofinite point keeps the resulting subspace path connected. -/
theorem isPathConnected_replace [PathConnectedSpace Y] [T1Space Y]
    {f : Y → X} (hf : IsEmbedding f) (p : Y) :
    IsPathConnected (insert point (base '' (f '' ({p} : Set Y)ᶜ))) := by
  classical
  let g (y : Y) := if y = p then (point : CofinitePoint X) else base (f y)
  have hg : Continuous g := by
    apply continuous_def.mpr
    intro U hu
    by_cases hp : point ∈ U
    · apply isClosed_compl_iff.mp
      apply Set.Finite.isClosed
      refine ((hu.2 hp).preimage (base_injective.comp hf.injective).injOn).subset ?_
      intro y hy
      by_cases h : y = p
      · exact (hy (by simpa [g, h] using hp)).elim
      simpa [g, h] using hy
    have he : g ⁻¹' U = f ⁻¹' (base ⁻¹' U) ∩ {p}ᶜ := by
      ext y
      by_cases h : y = p <;> simp [g, h, hp]
    rw [he]
    exact (hu.1.preimage hf.continuous).inter isOpen_compl_singleton
  have he : range g = insert point (base '' (f '' ({p} : Set Y)ᶜ)) := by
    ext z
    constructor
    · rintro ⟨y, rfl⟩
      by_cases h : y = p
      · exact .inl (ite_eq_left h)
      exact .inr ⟨_, ⟨y, h, rfl⟩, (ite_eq_right h).symm⟩
    rintro (rfl | ⟨_, ⟨y, h, rfl⟩, rfl⟩)
    · exact ⟨p, ite_eq_left rfl⟩
    exact ⟨y, ite_eq_right h⟩
  exact he ▸ isPathConnected_range hg

private theorem orderTopology_lift [LinearOrder Y] [OrderTopology Y] (e : X ≃ₜ Y) :
    let _ := LinearOrder.lift' e e.injective
    OrderTopology X := by
  let o := LinearOrder.lift' e e.injective
  refine (congrArg (fun τ ↦ @OrderTopology X τ o.toPreorder) e.isInducing.eq_induced).mpr ?_
  apply induced_orderTopology' e (fun {_ _} ↦ Iff.rfl)
  · intro a x h
    refine ⟨e.symm x, ?_, le_of_eq (e.apply_symm_apply x).symm⟩
    change e (e.symm x) < e a
    rwa [e.apply_symm_apply]
  intro a x h
  refine ⟨e.symm x, ?_, le_of_eq (e.apply_symm_apply x)⟩
  change e a < e (e.symm x)
  rwa [e.apply_symm_apply]

/-- An open path connected ordered chart with three distinct points forces
nontrivial first homology in the cofinite-point extension. -/
theorem not_trivialFirstHomology_of_chart [T1Space X] [LinearOrder Y] [OrderTopology Y]
    [PathConnectedSpace Y] {f : Y → X} (hf : IsOpenEmbedding f)
    {a b c : Y} (hab : a < b) (hbc : b < c) :
    ¬TrivialFirstHomologySpace (CofinitePoint X) := by
  intro h
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr ‹_›
  let V := range (base ∘ f)
  have hv := openEmbedding.comp hf
  let e : Y ≃ₜ V := hv.isEmbedding.toHomeomorph
  let : LinearOrder V := LinearOrder.lift' e.symm e.symm.injective
  have : OrderTopology V := orderTopology_lift e.symm
  have : PathConnectedSpace V := e.pathConnectedSpace
  let U := insert point (base '' (f '' ({b} : Set Y)ᶜ))
  have hu : IsPathConnected U := isPathConnected_replace hf.isEmbedding b
  have hc : OrdConnected ((Subtype.val : V → CofinitePoint X) ⁻¹' U) :=
    OrderedContraction.chart_convex hu hv.isOpen_range
  have hmem (y : Y) (hy : y ≠ b) : e y ∈ (Subtype.val : V → CofinitePoint X) ⁻¹' U :=
    .inr ⟨f y, ⟨y, hy, rfl⟩, rfl⟩
  have hmid : e b ∈ Icc (e a) (e c) := by
    change e.symm (e a) ≤ e.symm (e b) ∧ e.symm (e b) ≤ e.symm (e c)
    simpa only [e.symm_apply_apply] using And.intro hab.le hbc.le
  have hb : base (f b) ∈ U := hc.out (hmem a hab.ne) (hmem c hbc.ne') hmid
  obtain ⟨_, ⟨y, hy, rfl⟩, he⟩ := (mem_insert_iff.mp hb).resolve_left (by simp)
  exact hy (hf.injective (base_injective he))

end TopologyByExample.CofinitePoint
