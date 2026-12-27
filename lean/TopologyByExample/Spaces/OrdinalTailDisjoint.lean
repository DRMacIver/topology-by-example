/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailDegree
public import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# Realcompactness from small disjoint open refinements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {X : Type} [TopologicalSpace X] [T35Space X] [h : UltraparacompactSpace X]

theorem realcompact_of_disjoint (hX : lindelofDegree X ≤ 2 ^ 𝔠) : RealcompactSpace X := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  have he (x : X) : ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ U ∉ F := by
    have hh := hn x
    rw [le_nhds_iff] at hh
    push Not at hh
    exact hh
  choose U hx ho hu using he
  have h1 : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨x, rfl⟩; exact ho x
  have h2 : ⋃₀ range U = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨U x, mem_range_self x, hx x⟩
  obtain ⟨V, hv, hd⟩ := h.refineCover _ h1 h2
  have hc (x : X) : ∃ i : V 0, x ∈ i.val := by
    obtain ⟨v, hm, hxv⟩ := Refinements.member (hv 0).cover x
    exact ⟨⟨v, hm⟩, hxv⟩
  obtain ⟨S, hs, hh⟩ := coverBound_iff.mpr ((le_max_right _ _).trans hX)
    (fun i : V 0 ↦ i.val) (fun i ↦ (hv 0).isOpen _ i.property) hc
  choose i hi he using hh
  let : TopologicalSpace S := ⊥
  have : DiscreteTopology S := ⟨rfl⟩
  have : RealcompactSpace S :=
    realcompactSpace_iff_belowMeasurable_of_discrete.mpr (BelowMeasurable.two_continuum hs)
  let f (x : X) : S := ⟨i x, hi x⟩
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro W _
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    filter_upwards [((hv 0).isOpen _ (i x).property).mem_nhds (he x)] with y hy
    have heq : f y = f x := Subtype.ext (Subtype.ext
      (hd y ⟨(i y).property, he y⟩ ⟨(i x).property, hy⟩))
    exact mem_preimage.mpr (heq.symm ▸ mem_preimage.mp hx)
  obtain ⟨a, ha⟩ := hF.exists_tendsto_of_realcompactSpace hf
  obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv 0).refines _ a.val.property
  apply hu x
  refine mem_of_superset (ha ((isOpen_discrete {a}).mem_nhds (mem_singleton a))) ?_
  intro y hy
  have heq : f y = a := hy
  apply hs
  rw [← heq]
  exact he y

end TopologyByExample.OrdinalTail
