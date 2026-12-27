/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Small
public import TopologyByExample.Theorems.DiamondCovers.Partition

/-!
# A σ-compact partition under submetacompactness

A countably paracompact, submetacompact, locally relatively compact space
of small density admits a clopen partition into σ-compact spaces under
diamond for stationary systems. No pointwise cardinal restriction is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

open DiamondMetaLindelof

variable [CountablyParacompactSpace X] [SubmetacompactSpace X]
  [hl : LocallyRelativelyCompactSpace X]

/-- Index the small refinement of the cover by relatively compact opens.
Submetacompactness produces the sequence of refinements used on the boundary. -/
theorem cover_submeta_dense (h : DiamondForStationarySystems) {d : Stage → X}
    (hd : DenseRange d) : Nonempty (Cover X) := by
  let A := {U : Set X | IsOpen U ∧ IsCompact (closure U)}
  have hcov : ⋃₀ A = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, ho, hx, hc⟩ := hl.exists_isOpen_isCompact_closure x
    exact ⟨v, ⟨ho, hc⟩, hx⟩
  obtain ⟨B, hb, hB⟩ := small_refinement (A := A) h hd (fun _ h ↦ h.1) hcov
  obtain ⟨e⟩ : Nonempty (B ↪ Stage) := by
    rw [← lift_mk_le', stages]
    simpa using hB
  let v (a : Stage) := ⋃ i : {i : B // e i = a}, i.val.val
  have ho (a) : IsOpen (v a) := isOpen_iUnion fun i ↦ hb.isOpen _ i.val.property
  have hc (x : X) : ∃ a, x ∈ v a := by
    obtain ⟨w, hw, hx⟩ := Refinements.member hb.cover x
    let i : B := ⟨w, hw⟩
    exact ⟨e i, mem_iUnion.mpr ⟨⟨i, rfl⟩, hx⟩⟩
  refine ⟨v, ho, fun a ↦ ?_, hc, regroup ho hc⟩
  by_cases ha : ∃ i, e i = a
  · obtain ⟨i, rfl⟩ := ha
    obtain ⟨u, hu, hs⟩ := hb.refines i i.property
    refine hu.2.of_isClosed_subset isClosed_closure (closure_mono ?_)
    refine iUnion_subset fun j ↦ ?_
    rw [e.injective j.property]
    exact hs
  · have he : v a = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
      obtain ⟨i, -⟩ := mem_iUnion.mp hx
      exact ha ⟨i.val, i.property⟩
    simp [he]

/-- The clopen partition when the covering assumption is submetacompactness. -/
theorem partition_submeta (h : DiamondForStationarySystems) (hs : Cardinals.density X ≤ 𝔠) :
    ∃ f : X → Stage, IsLocallyConstant f ∧ ∀ a, IsSigmaCompact {x | f x = a} := by
  rcases isEmpty_or_nonempty X with he | he
  · refine ⟨he.elim, IsLocallyConstant.iff_isOpen_fiber_apply.mpr (fun x ↦ he.elim x), ?_⟩
    exact fun _ ↦ (Set.toFinite _).isCompact.isSigmaCompact
  obtain ⟨D, hd, hd'⟩ := Cardinals.exists_dense_mk_le_density X
  have hch : (𝔠 : Cardinal.{u}) ≤ ℵ₁ := by
    simpa using lift_le_aleph_one.{0, u}.mpr (ch_of_guesses (guesses_of_stat h))
  have : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨e⟩ : Nonempty (D ↪ Stage) := by
    rw [← lift_mk_le', stages]
    simpa using hd'.trans (hs.trans hch)
  have hdense : DenseRange (fun a ↦ (Function.invFun e a : D) : Stage → X) := by
    refine hd.mono fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩
    simp only [Function.leftInverse_invFun e.injective _]
  obtain ⟨V⟩ := cover_submeta_dense h hdense
  exact V.partition (guesses_of_stat h)

end TopologyByExample.DiamondCovers
