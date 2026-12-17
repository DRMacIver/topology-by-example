/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Spaces.CWWildWedge
import Mathlib.Tactic.Lemma

/-!
# Attaching the oscillating cylinder at a vertex

The contraction to the bottom left vertex is relative to this vertex.
It gives a pointed deformation retraction of the wedge onto its first summand.
The attachment preserves H-space structures and reflects them when the first
summand is a compact homogeneous CW-complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open CWComplexes WedgeAt

/-- The basepoint of the oscillating cylinder. -/
abbrev origin : OscillatingCylinder := base teeth 0

private def ontoBase : C(OscillatingCylinder, OscillatingCylinder) :=
  ⟨fun p ↦ base teeth (proj p), continuous_base.comp continuous_proj⟩

private def contractBase :
    (ContinuousMap.const OscillatingCylinder origin).HomotopyRel ontoBase {origin} where
  toFun z := base teeth (z.1 * proj z.2)
  continuous_toFun :=
    continuous_base.comp (continuous_fst.mul (continuous_proj.comp continuous_snd))
  map_zero_left p := by rw [zero_mul]; rfl
  map_one_left p := by rw [one_mul]; rfl
  prop' := by
    intro t p hp
    change p = origin at hp
    subst p
    change base teeth (t * 0) = origin
    rw [mul_zero]

private def contractSheet :
    ontoBase.HomotopyRel (ContinuousMap.id OscillatingCylinder) {origin} where
  toFun z := scale z.1 z.2
  continuous_toFun := continuous_scale
  map_zero_left := scale_zero
  map_one_left := scale_one
  prop' := by
    intro t p hp
    change p = origin at hp
    subst p
    change scale t (base teeth 0) = base teeth 0
    apply Subtype.ext
    simp [scale, base, ht, coord, proj]

private def H := contractBase.trans contractSheet

variable {X : Type} [TopologicalSpace X] {x : X}

/-- Attach an oscillating cylinder at the chosen point. -/
abbrev Attach (x : X) := WedgeAt X OscillatingCylinder x origin

private def inc (x : X) : C(X, Attach x) := ⟨inl, WedgeAt.continuous_inl⟩
private def ret (x : X) : C(Attach x, X) := ⟨retractLeft, continuous_retractLeft⟩

private def F (t : I) (z : Attach x) : Attach x := paste inl (fun p ↦ inr (H (t, p))) z

omit [TopologicalSpace X] in
private lemma F_inr (t : I) (p : OscillatingCylinder) :
    F t (inr p : Attach x) = inr (H (t, p)) := by
  apply paste_inr
  have he : H (t, origin) = origin := H.eq_snd t rfl
  rw [he, inl_base, inr_base]

private lemma continuous_F [T1Space X] : Continuous (fun z : I × Attach x ↦ F z.1 z.2) := by
  let A : Set (I × Attach x) := univ ×ˢ range inl
  let B : Set (I × Attach x) := univ ×ˢ range inr
  have ha : IsClosed A :=
    isClosed_univ.prod (isClosedEmbedding_inl isClosed_singleton).isClosed_range
  have hb : IsClosed B :=
    isClosed_univ.prod (isClosedEmbedding_inr isClosed_singleton).isClosed_range
  have hab : A ∪ B = univ := by
    unfold A B
    rw [← prod_union, WedgeAt.range_inl_union_range_inr, univ_prod_univ]
  rw [← continuousOn_univ, ← hab]
  refine ContinuousOn.union_of_isClosed ?_ ?_ ha hb
  · refine continuous_snd.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, u, rfl⟩
    exact paste_inl _ _ _
  · have hc : Continuous (fun z : I × Attach x ↦
        (inr (H (z.1, retractRight z.2)) : Attach x)) :=
      WedgeAt.continuous_inr.comp (H.continuous.comp
        (continuous_fst.prodMk (continuous_retractRight.comp continuous_snd)))
    refine hc.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, p, rfl⟩
    dsimp only
    rw [F_inr, retractRight_inr]

omit [TopologicalSpace X] in
private theorem parts (z : Attach x) : (∃ u, z = inl u) ∨ ∃ p, z = inr p := by
  have hz : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hz with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ⟨u, rfl⟩
  · exact Or.inr ⟨p, rfl⟩

private def deform [T1Space X] (x u : X) :
    ((inc x).comp (ret x)).HomotopyRel (ContinuousMap.id (Attach x)) {inc x u} where
  toFun z := F z.1 z.2
  continuous_toFun := continuous_F
  map_zero_left z := by
    change F 0 z = inl (retractLeft z)
    rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
    · simp [F]
    rw [F_inr, H.apply_zero, retractLeft_inr, inl_base]
    exact inr_base
  map_one_left z := by
    change F 1 z = z
    rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
    · simp [F]
    rw [F_inr, H.apply_one]; rfl
  prop' := by
    intro t z hz
    rw [show z = inc x u from hz]
    change F t (inl u) = inl (retractLeft (inl u))
    simp [F]

/-- Collapse the attached cylinder. -/
def attachEquiv [T1Space X] (x : X) : ContinuousMap.HomotopyEquiv (Attach x) X where
  toFun := ret x
  invFun := inc x
  left_inv := ⟨(deform x x).toHomotopy⟩
  right_inv := by
    have h : (ret x).comp (inc x) = ContinuousMap.id X := ContinuousMap.ext retractLeft_inl
    rw [h]

/-- A multiplication lifts along the pointed deformation retraction. -/
theorem attach_hSpace [T1Space X] (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (Attach x) := by
  obtain ⟨m⟩ := h.out
  exact hSpace_of_pointed_domination m (inc x) (ret x) _ rfl (retractLeft_inl m.e)
    (deform x m.e).symm

/-- The attachment reflects H-space structures on compact homogeneous complexes. -/
theorem attach_noHSpace [hc : CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (h : ¬AdmitsHSpaceStructure X) : ¬AdmitsHSpaceStructure (Attach x) := by
  have := hc.t2
  intro ha
  apply h
  refine hSpace_of_fiber_paths (ret x) (inc x) retractLeft_inl ?_ ha
  intro z
  let D := deform x x
  refine ⟨⟨fun t ↦ D (t, z), by fun_prop⟩, D.map_zero_left z, D.map_one_left z, ?_⟩
  intro t
  change retractLeft (F t z) = retractLeft z
  rcases parts z with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · simp [F]
  rw [F_inr, retractLeft_inr, retractLeft_inr]

/-- Attaching at a vertex of a compact CW-complex yields a CW-complex. -/
theorem attach_cw [h : CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    CWComplexSpace (Attach (GraphStick.point X)) := by
  have := h.t2
  obtain ⟨b, v, hv⟩ := cwVertex teeth_zero teeth_one
  unfold Attach origin
  rw [← hv]
  exact wedge_cw (Classical.choice h.cw) b
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X))) v

/-- The two compact summands cover the wedge. -/
theorem attach_compact [CompactSpace X] : CompactSpace (Attach x) := by
  rw [← isCompact_univ_iff, ← WedgeAt.range_inl_union_range_inr]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

/-- The two connected summands meet at the gluing point. -/
theorem attach_connected [PreconnectedSpace X] : PreconnectedSpace (Attach x) := by
  have := OscillatingCylinder.contractible
  exact WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩

/-- A continuous fixed-point-free self-map extends via the retraction. -/
theorem attach_noFpp (h : ¬FixedPointProperty X) : ¬FixedPointProperty (Attach x) :=
  fun ha ↦ h (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp ha).1

/-- Finiteness of the fundamental group is invariant under this attachment. -/
theorem attach_finite_iff [T1Space X] :
    FiniteFundamentalGroupSpace (Attach x) ↔ FiniteFundamentalGroupSpace X := by
  constructor
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out ((attachEquiv x).symm z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv (attachEquiv x).symm z).injective⟩
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (attachEquiv x z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv (attachEquiv x) z).injective⟩

variable [T1Space X] [PreconnectedSpace X] [Nontrivial X]

/-- Every homeomorphism fixes the common vertex. -/
theorem attach_hfpp (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    HomeomorphismFixedPointProperty (Attach x) := by
  have := OscillatingCylinder.contractible
  exact ⟨fun h ↦ ⟨glue, fixes hx oscillating_no_cut h⟩⟩

/-- Distinct orbits of the cylinder remain distinct. -/
theorem attach_infinite (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    ¬FinitelyManyOrbitsSpace (Attach x) := by
  have := OscillatingCylinder.contractible
  exact wedge_infinite_orbits hx oscillating_no_cut OscillatingCylinder.infinite_orbits

end TopologyByExample.Wild
