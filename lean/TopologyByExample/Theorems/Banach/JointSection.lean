/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.JointQuotient

/-!
# Continuous sections for closed subgroup quotients

A family of simultaneous values parameterized by the target gives
a continuous section as soon as its first coordinate is continuous.
No multiplicativity of that family is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.JointClosure

universe u v w z

open TopologicalSpace

variable {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  {G : Type v} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {D : Type w} [Group D] (a : D →* H) (b : D →* G)

/-- A continuous section of a homomorphism suffices for openness.
Normalize the section by translating its value at the identity. -/
theorem open_of_section (f : H →* G) (s : G → H) (hs : Continuous s)
    (hr : LeftInverse f s) : IsOpenMap f := by
  let r (x : G) := s x / s 1
  have hc : Continuous r := hs.div' continuous_const
  refine IsTopologicalGroup.isOpenMap_iff_nhds_one.mpr ?_
  intro V hv
  have h : r ⁻¹' (f ⁻¹' V) ∈ 𝓝 1 :=
    hc.continuousAt.preimage_mem_nhds (by simpa only [r, div_self'] using mem_map.mp hv)
  apply mem_of_superset h
  intro x hx
  simpa only [mem_preimage, r, map_div, hr x, hr 1, div_one] using hx

variable [IsCompletelyMetrizableSpace H] [IsCompletelyMetrizableSpace G]

/-- The subgroup quotient inherits a continuous section from simultaneous lifts. -/
theorem quotient_with_section (h : ControlsAtOne a b) (c : G → D) (hc : Continuous (a ∘ c))
    (hr : LeftInverse b c) :
    ∃ (S : Subgroup H) (p : S →* G) (s : G → S),
      IsClosed (S : Set H) ∧ Continuous p ∧ IsOpenMap p ∧ Continuous s ∧ LeftInverse p s := by
  have : IsCompletelyMetrizableSpace (joint a b) :=
    (closed a b).isCompletelyMetrizableSpace
  have he := embedding a b h
  let j : G → joint a b := point a b ∘ c
  have hj : Continuous j := he.continuous_iff.mpr hc
  obtain ⟨e, ce, oe⟩ := range_equivalence _ he
  have ci : Continuous e.symm := e.toEquiv.continuous_symm_iff.mpr oe
  let s := e.symm ∘ j
  let p := (second a b).comp e.toMonoidHom
  have hs : Continuous s := ci.comp hj
  have hp : LeftInverse p s := by
    intro g
    change second a b (e (e.symm (j g))) = g
    rw [e.apply_symm_apply]
    exact hr g
  exact ⟨(first a b).range, p, s, (closedEmbedding_of_embedding _ he).isClosed_range,
    (continuous_second a b).comp ce, open_of_section p s hs hp, hs, hp⟩

end TopologyByExample.Banach.JointClosure
