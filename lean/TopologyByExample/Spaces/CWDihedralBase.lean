/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# A projective plane bundle with a two-sheeted cover

On the product of a two-sphere and two projective planes, take the involution which
acts antipodally on the sphere and interchanges the projective factors. Since the
antipode has no fixed points the orbit projection is a covering map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWDihedral

open Metric Topology CWManifolds

/-- The unit two-sphere. -/
abbrev S := EuclSphere 2

/-- The real projective plane. -/
abbrev R := RealProjectivePlane

/-- The total space of the double cover. -/
abbrev E := S × R × R

/-- The group of order two. -/
abbrev G := Multiplicative (ZMod 2)

/-- The antipode of a point of the sphere. -/
def antipode (s : S) : S :=
  ⟨-s.val, by simp [mem_sphere_zero_iff_norm.mp s.property]⟩

/-- The antipode is the restriction of negation. -/
theorem continuous_antipode : Continuous antipode :=
  continuous_subtypeVal.neg.subtype_mk _

/-- The antipode is involutive. -/
theorem antipode_antipode (s : S) : antipode (antipode s) = s :=
  Subtype.ext (neg_neg s.val)

/-- No unit vector equals its negative. -/
theorem antipode_ne (s : S) : antipode s ≠ s := by
  intro h
  have h' : -s.val = s.val := congrArg Subtype.val h
  have hz : s.val = 0 := by
    ext i
    exact neg_eq_self.mp (show -s.val i = s.val i from congrArg (· i) h')
  have := mem_sphere_zero_iff_norm.mp s.property
  rw [hz, norm_zero] at this
  exact zero_ne_one this

/-- The involution interchanging the two projective factors. -/
def flipPair (e : E) : E := (antipode e.1, e.2.2, e.2.1)

/-- The antipode and interchange are both continuous. -/
theorem continuous_flipPair : Continuous flipPair :=
  (continuous_antipode.comp continuous_fst).prodMk
    (continuous_snd.snd.prodMk continuous_snd.fst)

/-- Applying both operations twice recovers the point. -/
theorem flipPair_flipPair (e : E) : flipPair (flipPair e) = e := by
  simp only [flipPair, antipode_antipode, Prod.mk.eta]

/-- The nonidentity element of the group. -/
def flip : G := Multiplicative.ofAdd 1

/-- The two elements of the group are distinct. -/
theorem flip_ne : flip ≠ 1 := by decide

/-- The nonidentity element squares to the identity. -/
theorem flip_mul_flip : flip * flip = 1 := by decide

/-- The group consists of the identity and the involution. -/
theorem casesG (g : G) : g = 1 ∨ g = flip := by
  have h : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  rcases h g.toAdd with h0 | h1
  · exact Or.inl (Multiplicative.toAdd.injective h0)
  · exact Or.inr (Multiplicative.toAdd.injective h1)

/-- The involution generates an action of the two-element group. -/
scoped instance action : MulAction G E where
  smul g e := if g = 1 then e else flipPair e
  one_smul e := ite_eq_left rfl
  mul_smul g h e := by
    change (if g * h = 1 then e else flipPair e) =
      if g = 1 then (if h = 1 then e else flipPair e)
      else flipPair (if h = 1 then e else flipPair e)
    rcases casesG g with rfl | rfl <;> rcases casesG h with rfl | rfl <;>
      simp [flip_mul_flip, flip_ne, flipPair_flipPair]

/-- The action of the nonidentity element. -/
theorem flip_smul (e : E) : flip • e = flipPair e := ite_eq_right flip_ne

scoped instance continuousAction : ContinuousConstSMul G E where
  continuous_const_smul g := by
    rcases casesG g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · simp only [flip_smul]
      exact continuous_flipPair

local instance : T2Space R := RealProjectivePlane.t2Space
local instance : CompactSpace R := RealProjectivePlane.compactSpace
local instance : PathConnectedSpace R :=
  ⟨RealProjectivePlane.nonempty, RealProjectivePlane.pathPreconnectedSpace.joined⟩
local instance : SimplyConnectedSpace S := sphere_simplyConnected

/-- The orbit space, a bundle over the projective plane. -/
abbrev B := Quotient (MulAction.orbitRel G E)

/-- The orbit projection. -/
def q : E → B := Quotient.mk _

/-- The action is free and its orbits are the fibres of the cover. -/
theorem cover : IsQuotientCoveringMap q G := by
  have : ProperlyDiscontinuousSMul G E := ⟨fun _ _ ↦ Set.toFinite _⟩
  have : IsCancelSMul G E := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e h
    rcases casesG g with rfl | rfl
    · rfl
    · rw [flip_smul] at h
      exact (antipode_ne e.1 (congrArg Prod.fst h)).elim
  exact isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

/-- Two points are identified precisely when equal or interchanged by the involution. -/
theorem q_eq (e e' : E) : q e = q e' ↔ e = e' ∨ e = (antipode e'.1, e'.2.2, e'.2.1) := by
  rw [cover.apply_eq_iff_mem_orbit]
  constructor
  · rintro ⟨g, h⟩
    rcases casesG g with rfl | rfl
    · exact Or.inl (h.symm.trans (one_smul G e'))
    · exact Or.inr (h.symm.trans (flip_smul e'))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul G _⟩
    · exact ⟨flip, flip_smul _⟩

/-- The orbit projection is continuous. -/
theorem continuous_q : Continuous q := cover.isCoveringMap.continuous

/-- The orbit relation is closed and the projection is open. -/
theorem t2 : T2Space B := by
  rw [t2Space_iff_of_isOpenQuotientMap cover.isOpenQuotientMap]
  simp_rw [q_eq]
  exact (isClosed_eq continuous_fst continuous_snd).union
    (isClosed_eq continuous_fst (continuous_flipPair.comp continuous_snd))

/-- The orbit space is a continuous image of a compact product. -/
theorem compact : CompactSpace B := cover.surjective.compactSpace continuous_q

/-- Paths upstairs project to paths between any two orbits. -/
theorem pathConnected : PathConnectedSpace B := cover.surjective.pathConnectedSpace continuous_q

/-- The orbit space is connected. -/
theorem connected : PreconnectedSpace B := by
  have := pathConnected
  infer_instance

end TopologyByExample.CWDihedral
