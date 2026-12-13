/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications

/-!
# TBE-OP-4941: open homeomorphism orbits pass to a summand

We prove `TransferSumReflectsOpenOrbits`: if every `Homeo(X ⊕ Y)`-orbit is open, then every
`Homeo(X)`-orbit is open. More generally, a clopen subspace `C` of a space `Z` with open orbits
has open orbits. Orbits of `Z` partition `Z`, so each is clopen. If `x, y ∈ C` lie in one
`Z`-orbit, some homeomorphism of `C` sends `x` to `y`: when a clopen set separates `x` from a
point of `D = C ∩ orbit(x)`, an involution that exchanges two disjoint clopen pieces of `C` by
an ambient homeomorphism (directly, or composed through a third point) does it; otherwise every
clopen set meeting `D` contains `D`, an ambient homeomorphism taking `x` to `y` maps `D` onto
itself, and it is used on `D` and the identity elsewhere. This removes the summand-invariance
hypothesis of `HomeoGroups.sum_openOrbits_reflects_of_inv`. The argument is elementary.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4941

variable {X : Type*} [TopologicalSpace X] {C : Set X}

/-- On a clopen invariant subset use the given homeomorphism, and elsewhere use the identity. -/
private theorem localize (h : X ≃ₜ X) {D : Set X} (hD : IsClopen D) (hDC : D ⊆ C)
    (hinv : ∀ t, t ∈ D ↔ h t ∈ D) {x y : C} (hx : ↑x ∈ D) (hxy : h x = y) :
    ∃ k : C ≃ₜ C, k x = y := by
  classical
  have hsym t : h.symm t ∈ D ↔ t ∈ D := by simpa using hinv (h.symm t)
  let k : X ≃ₜ X :=
    { toFun := D.piecewise h id
      invFun := D.piecewise h.symm id
      left_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, (hinv t).1]
      right_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, hsym]
      continuous_toFun := h.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id
      continuous_invFun := h.symm.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id }
  have hC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ D.piecewise h id t ∈ C
    by_cases ht : t ∈ D
    · simp [piecewise, ht, hDC ht, hDC ((hinv t).1 ht)]
    · simp [piecewise, ht]
  exact ⟨k.subtype hC, Subtype.ext (by change D.piecewise h id x = ↑y; simp [piecewise, hx, hxy])⟩

/-- An ambient motion between clopen-separated points can be performed inside the patch. -/
private theorem exchange (hC : IsClopen C) {x y : C} (h : X ≃ₜ X) (hxy : h x = y)
    {S : Set X} (hS : IsClopen S) (hx : ↑x ∈ S) (hy : ↑y ∉ S) :
    ∃ k : C ≃ₜ C, k x = y := by
  classical
  let U := (C ∩ S) ∩ h ⁻¹' (C ∩ Sᶜ)
  let V := h.symm ⁻¹' U
  have hU : IsClopen U := (hC.inter hS).inter ((hC.inter hS.compl).preimage h.continuous)
  have hV : IsClopen V := hU.preimage h.symm.continuous
  have hxU : ↑x ∈ U := ⟨⟨x.property, hx⟩, by simpa [hxy] using And.intro y.property hy⟩
  have hUV (t : X) (ht : t ∈ V) : t ∈ C ∩ Sᶜ := by
    have H : h (h.symm t) ∈ C ∩ Sᶜ := ht.2
    simpa using H
  have disj (t : X) (ht : t ∈ V) : t ∉ U := fun hu ↦ (hUV t ht).2 hu.1.2
  have move (t : X) (ht : t ∈ U) : h t ∈ V := by simpa [V] using ht
  let f := U.piecewise h (V.piecewise h.symm id)
  have cont : Continuous f := h.continuous.piecewise (by simp [hU.frontier_eq])
    (h.symm.continuous.piecewise (by simp [hV.frontier_eq]) continuous_id)
  have invol (t : X) : f (f t) = t := by
    by_cases hu : t ∈ U
    · simp [f, piecewise, hu, disj _ (move _ hu), move _ hu]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, hv']
    · simp [f, piecewise, hu, hv]
  let k : X ≃ₜ X := ⟨⟨f, f, invol, invol⟩, cont, cont⟩
  have invC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ f t ∈ C
    by_cases hu : t ∈ U
    · simp [f, hu, hu.1.1, (hUV _ (move _ hu)).1]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, (hUV _ hv).1, hv'.1.1]
    · simp [f, piecewise, hu, hv]
  exact ⟨k.subtype invC, Subtype.ext (by change f x = ↑y; simp [f, hxU, hxy])⟩

private abbrev orbit (x : X) : Set X := {y | ∃ h : X ≃ₜ X, h x = y}

private theorem orbit_clopen [OpenOrbitsSpace X] (x : X) : IsClopen (orbit x) := by
  refine ⟨isOpen_compl_iff.mp ?_, OpenOrbitsSpace.out x⟩
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
  rintro z ⟨h, rfl⟩ ⟨g, hg⟩
  exact hy ⟨g.trans h.symm, by simp [hg]⟩

/-- The part of an ambient orbit in a clopen patch lies in a single orbit of the patch. -/
private theorem restrictOrbit [OpenOrbitsSpace X] (hC : IsClopen C) (x y : C)
    (hy : ↑y ∈ orbit (x : X)) : ∃ k : C ≃ₜ C, k x = y := by
  classical
  let D := C ∩ orbit (x : X)
  have hD : IsClopen D := hC.inter (orbit_clopen _)
  have hxD : ↑x ∈ D := ⟨x.property, Homeomorph.refl X, rfl⟩
  have hyD : ↑y ∈ D := ⟨y.property, hy⟩
  obtain ⟨h, hxy⟩ := hy
  by_cases split : ∃ (S : Set X) (z : X), IsClopen S ∧ z ∈ D ∧ ↑x ∈ S ∧ z ∉ S
  · obtain ⟨S, z, hS, hzD, hxS, hzS⟩ := split
    by_cases hyS : ↑y ∈ S
    · obtain ⟨g, hg⟩ := hzD.2
      let z' : C := ⟨z, hzD.1⟩
      obtain ⟨a, ha⟩ := exchange (x := x) (y := z') hC g hg hS hxS hzS
      obtain ⟨b, hb⟩ := exchange (x := y) (y := z') hC (h.symm.trans g)
        (by simp [← hxy, hg, z']) hS hyS hzS
      exact ⟨a.trans b.symm, by simp [ha, ← hb]⟩
    · exact exchange hC h hxy hS hxS hyS
  · have all_mem {S : Set X} (hs : IsClopen S) (hxS : ↑x ∈ S) : D ⊆ S := by
      intro z hz
      by_contra h
      exact split ⟨S, z, hs, hz, hxS, h⟩
    have same {S : Set X} (hs : IsClopen S) (hyS : ↑y ∈ S) : ↑x ∈ S := by
      by_contra hxS
      exact (all_mem hs.compl hxS hyD) hyS
    have forward : D ⊆ h ⁻¹' D := all_mem (hD.preimage h.continuous) (by simpa [hxy] using hyD)
    have backward : D ⊆ h.symm ⁻¹' D := all_mem (hD.preimage h.symm.continuous)
      (same (hD.preimage h.symm.continuous) (by simpa [← hxy] using hxD))
    exact localize h hD inter_subset_left
      (fun t ↦ ⟨fun ht ↦ forward ht, fun ht ↦ by simpa using backward ht⟩) hxD hxy

private theorem clopen_openOrbits [OpenOrbitsSpace X] (hC : IsClopen C) : OpenOrbitsSpace C := by
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr fun y ⟨h, hxy⟩ ↦ ?_⟩
  have ho := (orbit_clopen (y : X)).isOpen.preimage (continuous_subtypeVal (p := (· ∈ C)))
  refine Filter.mem_of_superset (ho.mem_nhds (x := y) ⟨Homeomorph.refl X, rfl⟩) ?_
  intro z hz
  obtain ⟨k, hk⟩ := restrictOrbit hC y z hz
  exact ⟨h.trans k, by simp [hxy, hk]⟩

/-- Open homeomorphism orbits of a topological sum reflect to its left summand. -/
theorem proved : FrontierMined.TransferSumReflectsOpenOrbits := by
  intro X Y _ _ _
  exact (Homeomorph.openOrbitsSpace_iff (IsOpenEmbedding.inl (Y := Y)).isEmbedding.toHomeomorph).mpr
    (clopen_openOrbits isClopen_range_inl)

end TopologyByExample.OpenProblems.Solutions.TbeOp4941
