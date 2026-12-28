/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetOpen.Boundary

/-!
# Open homogeneity of the Sierpiński carpet

Collapse the outer boundary to a nonperipheral point by a continuous open surjection
with nontrivial fibres. Every other fibre has at most one peripheral point.
Combining this map with ternary folds and homeomorphisms matching nonperipheral
points gives the requested open homogeneity.

The theorem is due to Seaquist, who obtained monotone open homogeneity. See also
J. R. Prajs, *Continuous decompositions of Peano plane continua into pseudo-arcs*,
Fund. Math. 158 (1998), Corollary 24. The argument here uses direct approximations
of the open map and matching of square holes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetOpen

open Metric CarpetPlane CarpetPolygon CarpetHoles CarpetMatching OpenApproximation

/-- A fixed nonperipheral point, the destination of the outer boundary. -/
def mark : carpet := ⟨p, p_mem⟩

/-- An open self-surjection with controlled values on the peripheral points. -/
structure Collapse where
  /-- The self-map of the carpet. -/
  map : carpet → carpet
  continuous : Continuous map
  openMap : IsOpenMap map
  onto : Surjective map
  fibre : ∀ y, (map ⁻¹' {y}).Nontrivial
  boundary : ∀ x : carpet, x.val ∈ outer.rim → map x = mark
  separate : ∀ x y : carpet, peripheral x.val → peripheral y.val →
    map x = map y → map x ≠ mark → x = y

/-- The limiting map of an annular matching gives the required collapse. -/
theorem exists_collapse : Nonempty Collapse := by
  obtain ⟨C⟩ := exists_sequence
  obtain ⟨f, hc, ho, hs, hn, he⟩ := C.limiting
  let g := C.β.symm ∘ f ∘ C.α
  have hg (x : carpet) : C.β (g x) = f (C.α x) := C.β.apply_symm_apply _
  refine ⟨⟨g, C.β.symm.continuous.comp (hc.comp C.α.continuous),
    C.β.symm.isOpenMap.comp (ho.comp C.α.isOpenMap),
    C.β.symm.surjective.comp (hs.comp C.α.surjective), ?_, ?_, ?_⟩⟩
  · intro y
    obtain ⟨x, hx, z, hz, hxz⟩ := hn (C.β y)
    have hv (a : C.source) (ha : a ∈ f ⁻¹' {C.β y}) : C.α.symm a ∈ g ⁻¹' {y} := by
      change g (C.α.symm a) = y
      apply C.β.injective
      rw [hg, C.α.apply_symm_apply]
      exact ha
    exact ⟨_, hv _ hx, _, hv _ hz, fun h ↦ hxz (C.α.symm.injective h)⟩
  · intro x hx
    exact C.β.injective ((hg x).trans
      (Subtype.ext ((he.outer_value hx).trans C.beta_mark.symm)))
  · intro x y hx hy h h'
    apply he.separate hx hy
    · rw [← hg, ← hg, h]
    · intro e
      exact h' (C.β.injective ((hg x).trans (Subtype.ext (e.trans C.beta_mark.symm))))

namespace Collapse

variable (C : Collapse)

/-- Every fibre except possibly the one over the distinguished point contains
a nonperipheral point. -/
theorem ordinary {y : carpet} (hy : y ≠ mark) :
    ∃ x : carpet, ¬peripheral x.val ∧ C.map x = y := by
  obtain ⟨x, hx, z, hz, hne⟩ := C.fibre y
  change C.map x = y at hx
  change C.map z = y at hz
  by_cases h : peripheral x.val
  · exact ⟨z, fun h' ↦ hne (C.separate x z h h' (hx.trans hz.symm) (hx ▸ hy)), hz⟩
  exact ⟨x, h, hx⟩

theorem reaches (x : carpet) : Reaches x (C.map x) :=
  ⟨C.map, C.continuous, C.openMap, C.onto, rfl⟩

include C

theorem to_mark (x : carpet) : Reaches x mark := by
  by_cases hx : peripheral x.val
  · obtain ⟨y, hr, hy⟩ := to_outer x hx
    exact hr.trans ((C.boundary y hy) ▸ C.reaches y)
  obtain ⟨g, hg⟩ := transitive x mark hx p_ordinary
  exact Reaches.via_homeo g hg

theorem from_mark (y : carpet) : Reaches mark y := by
  by_cases hy : y = mark
  · rw [hy]
    exact Reaches.refl _
  obtain ⟨x, hx, he⟩ := C.ordinary hy
  obtain ⟨g, hg⟩ := transitive mark x p_ordinary hx
  exact (Reaches.via_homeo g hg).trans (he ▸ C.reaches x)

end Collapse

/-- The Sierpiński carpet is homogeneous under continuous open surjections. -/
theorem open_homogeneous (x y : carpet) :
    ∃ f : carpet → carpet, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧ f x = y := by
  obtain ⟨C⟩ := exists_collapse
  exact (C.to_mark x).trans (C.from_mark y)

end TopologyByExample.CarpetOpen
