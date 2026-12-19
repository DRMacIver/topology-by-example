/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionLightFactor
public import TopologyByExample.Theorems.DispersionLightDimension
public import TopologyByExample.Theorems.MooreFactor
import all TopologyByExample.Theorems.MooreFactor

/-!
# Homotopy groups from light factorisation

A map from a cube or a Moore space to a T₁ space with countable contact
sets and countable dispersion factors through a compact Hausdorff space of
dimension at most one. The connected boundary of a cube stays in one fibre
and the base of the Moore space retains the degree relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

variable {X : Type*} [TopologicalSpace X] [HasCountableDispersionSet X]

/-- The light factorisation sends a cube boundary to a point. -/
theorem aspherical_of_contacts [T1Space X] (h : CountableContacts X) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    obtain ⟨Y, t, hk, ht, p, q, -, -, hl, he⟩ := factorization_of_contacts h f.val
    have := dimension q hl
    have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
    obtain ⟨⟨a, ha⟩, hc⟩ := boundary_connected hn
    have hs : p '' Cube.boundary (Fin n) ⊆ q ⁻¹' {x} := by
      rintro _ ⟨b, hb, rfl⟩
      exact (DFunLike.congr_fun he b).trans (f.property b hb)
    have hu := hl x _ hs (hc.image p p.continuous.continuousOn)
    let g : GenLoop (Fin n) Y (p a) := ⟨p, fun b hb ↦
      hu (mem_image_of_mem p hb) (mem_image_of_mem p ha)⟩
    have h := aspherical.out (p a) n hn
    have hh : GenLoop.Homotopic g GenLoop.const := Quotient.exact (h.elim ⟦g⟧ ⟦GenLoop.const⟧)
    have hx : q (p a) = x := hs (mem_image_of_mem p ha)
    change p.HomotopicRel (ContinuousMap.const _ (p a)) (Cube.boundary _) at hh
    have hq := hh.comp_continuousMap q
    rw [he, ContinuousMap.comp_const, hx] at hq
    exact hq
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

/-- The light factorisation lifts any torsion relation to a compact curve. -/
theorem torsionFree_of_contacts [T1Space X] (hc : CountableContacts X) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x a n hn h ↦ ?_⟩
  obtain ⟨f, ⟨g, he, y, ⟨H⟩⟩, hf⟩ := loopPower x a n (Nat.pos_of_ne_zero hn) h
  have : NeZero n := ⟨hn⟩
  have hπ := proj_quotient n
  have : CompactSpace (Cone n) := hπ.surjective.compactSpace (proj n).continuous
  have hdesc : FactorsThrough H.toContinuousMap (proj n) := by
    refine descends n _ (fun z ↦ (H.apply_one z).trans (H.apply_one 1).symm) ?_
    intro z w e
    exact (H.apply_zero z).trans ((he z).trans
      ((congrArg f e).trans ((he w).symm.trans (H.apply_zero w).symm)))
  let F := hπ.lift H.toContinuousMap hdesc
  obtain ⟨Y, t, hk, ht, p, q, -, -, hl, hF⟩ := factorization_of_contacts hc F
  have := dimension q hl
  have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hq ↦ (isCompact_range hq).isClosed⟩
  let r : C(Circle, Circle) := ⟨(· ^ n), continuous_pow n⟩
  have hr : IsQuotientMap r := (Circle.isQuotientCoveringMap_npow n).toIsQuotientMap
  let b : C(Circle, Y) := ⟨fun z ↦ p (proj n (0, z)),
    p.continuous.comp ((proj n).continuous.comp (continuous_const.prodMk continuous_id))⟩
  have hb : FactorsThrough b r := by
    intro z w e
    change z ^ n = w ^ n at e
    exact congrArg p (Subtype.ext (by rw [proj_base, proj_base, e]))
  let i := hr.lift b hb
  have hi (z : Circle) : b z = i (z ^ n) := (DFunLike.congr_fun (hr.lift_comp b hb) z).symm
  have hfi : q.comp i = f := by
    apply ContinuousMap.ext
    intro w
    obtain ⟨z, rfl⟩ := hr.surjective w
    change q (i (z ^ n)) = f (z ^ n)
    rw [← hi]
    exact (DFunLike.congr_fun hF (proj n (0, z))).trans
      ((DFunLike.congr_fun (hπ.lift_comp H.toContinuousMap hdesc) (0, z)).trans
        ((H.apply_zero z).trans (he z)))
  have hnull : b.Nullhomotopic :=
    ⟨p (proj n (1, 1)), ⟨⟨p.comp (proj n), fun _ ↦ rfl, fun z ↦ congrArg p (proj_top n z)⟩⟩⟩
  apply hf
  rw [← hfi]
  exact (nullhomotopic_of_power n hn i b hi hnull).comp_right q

/-- Countable dispersion makes a hereditarily paracompact T₁ space aspherical. -/
theorem aspherical_of_dispersion [HereditarilyParacompactSpace X] [T1Space X] :
    AsphericalSpace X :=
  aspherical_of_contacts contacts_of_dispersion

/-- Countable dispersion rules out fundamental group torsion in a hereditarily
paracompact T₁ space. -/
theorem torsionFree_of_dispersion [HereditarilyParacompactSpace X] [T1Space X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_contacts contacts_of_dispersion

/-- Countable dispersion makes a locally Hausdorff space aspherical. -/
theorem aspherical_of_locallyHausdorff [LocallyHausdorffSpace X] : AsphericalSpace X := by
  have := LocallyHausdorffSpace.t1 (X := X)
  exact aspherical_of_contacts contacts_of_locallyHausdorff

/-- Countable dispersion rules out fundamental group torsion in a locally Hausdorff space. -/
theorem torsionFree_of_locallyHausdorff [LocallyHausdorffSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  have := LocallyHausdorffSpace.t1 (X := X)
  exact torsionFree_of_contacts contacts_of_locallyHausdorff

end TopologyByExample.MonotoneLight
