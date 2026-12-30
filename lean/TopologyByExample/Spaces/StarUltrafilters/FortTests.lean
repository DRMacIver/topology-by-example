/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StarUltrafilters.FortCover
public import TopologyByExample.Theorems.StarUltrafilters.CozeroProjection

/-!
# Cozero sets and the point at infinity in the Fort space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Function

/-- The isolated point of the Fort space with the given label. -/
def label (j : Labels) : Target := j

theorem label_open (j) : IsOpen ({label j} : Set Target) := by
  rw [show ({label j} : Set Target) = label '' {j} from (image_singleton ..).symm]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

/-- Countable sets of isolated points are cozero sets. -/
theorem label_cozero (u : ℕ → Labels) : IsCozero (range (label ∘ u)) := by
  classical
  let S (n) : Set Target := {label (u n)}
  have eq : range (label ∘ u) = ⋃₀ range S := by
    ext k
    simp only [sUnion_range, mem_range, mem_iUnion, S, mem_singleton_iff, comp_apply, eq_comm]
  rw [eq]
  refine isCozero_sUnion (countable_range _) ?_
  rintro _ ⟨n, rfl⟩
  have h : IsClopen (S n) := ⟨isClosed_singleton, label_open _⟩
  refine ⟨(S n).indicator (fun _ ↦ 1), h.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ S n <;> simp [hx]

theorem label_accumulates {u : ℕ → Labels} (hu : Injective u) :
    (OnePoint.infty : Target) ∈ closure (range (label ∘ u)) := by
  apply mem_closure_iff.mpr
  intro U ho hi
  have h := (finite_outside ho hi).preimage
    ((OnePoint.coe_injective.comp hu : Injective (label ∘ u)).injOn)
  obtain ⟨n, hn⟩ := h.exists_notMem
  exact ⟨_, not_not.mp hn, mem_range_self n⟩

theorem target_not_complemented : ¬ CozeroComplementedSpace Target := by
  intro h
  let u := Infinite.natEmbedding Labels
  let U := range (label ∘ u)
  obtain ⟨V, hv, hd, he⟩ := h.out U (label_cozero u)
  have hn : (OnePoint.infty : Target) ∉ V := by
    intro hi
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp (label_accumulates u.injective) V hv.isOpen hi
    exact disjoint_left.mp hd hx' hx
  have hc : V.Countable := by
    obtain ⟨f, hf, hf'⟩ := hv
    have hg : IsGδ Vᶜ := hf' ▸ isClosed_singleton.isGδ.preimage hf
    simpa using countable_outside hg hn
  have ht : (Set.univ : Set Labels) ⊆ label ⁻¹' (U ∪ V) := by
    intro j _
    obtain ⟨x, rfl, hx⟩ := dense_iff_inter_open.mp he _ (label_open j)
      (singleton_nonempty (label j))
    exact hx
  exact not_countable_univ ((((countable_range (label ∘ u)).union hc).preimage
    (show Injective label from OnePoint.coe_injective)).mono ht)

theorem target_not_f : ¬ FSpace Target := by
  intro h
  let e := Infinite.natEmbedding Labels
  let u (n : ℕ) := e (2*n)
  let v (n : ℕ) := e (2*n+1)
  have hu : Injective u := fun a b h ↦ by
    have : 2*a = 2*b := e.injective h
    omega
  have hv : Injective v := fun a b h ↦ by
    have : 2*a+1 = 2*b+1 := e.injective h
    omega
  have hd : Disjoint (range (label ∘ u)) (range (label ∘ v)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨n, rfl⟩ ⟨m, he⟩
    have hj : 2*m+1 = 2*n := e.injective (OnePoint.coe_injective he)
    omega
  have rep (w : ℕ → Labels) : ∃ g : C(Target, ℝ), {x | g x ≠ 0} = range (label ∘ w) := by
    obtain ⟨g, hg, he⟩ := label_cozero w
    refine ⟨⟨g, hg⟩, ?_⟩
    change (g ⁻¹' {0})ᶜ = _
    rw [he, compl_compl]
  obtain ⟨a, ha⟩ := rep u
  obtain ⟨b, hb⟩ := rep v
  rw [← ha, ← hb] at hd
  have h' := h.out a b hd
  rw [ha, hb] at h'
  exact disjoint_left.mp h' (label_accumulates hu) (label_accumulates hv)

end

end TopologyByExample.StarUltrafilters
