/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Taper
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Cone presentations of compact spaces

To work with a concrete cone model, give a parametrization that identifies
exactly the zero end. Radial contraction works on the whole cone and also
after deleting any point at height one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

/-- A continuous surjection exhibiting a space as a cone with a specified
apex. The map is a quotient map when the base is compact and the target
Hausdorff. -/
structure ConeMap (K : Type*) [TopologicalSpace K] {X : Type*} [TopologicalSpace X]
    (v : X) where
  /-- Radial parametrization. -/
  point : I × K → X
  /-- The parametrization is continuous jointly in both variables. -/
  continuous : Continuous point
  /-- Every point arises this way. -/
  onto : Surjective point
  /-- The apex is exactly the zero end. -/
  apex : ∀ z, point z = v ↔ z.1 = 0
  /-- Each nonzero radius and direction is unique. -/
  unique : ∀ z w, point z = point w → z.1 ≠ 0 → z = w

namespace ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] {v : X} (c : ConeMap K v)

include c in
/-- A cone with a distinguished apex has a nonempty base. -/
theorem nonempty : Nonempty K := by
  obtain ⟨z, -⟩ := c.onto v
  exact ⟨z.2⟩

/-- The relation defining the quotient. -/
theorem eq_iff (z w : I × K) :
    c.point z = c.point w ↔ z = w ∨ z.1 = 0 ∧ w.1 = 0 := by
  constructor
  · intro he
    by_cases hz : z.1 = 0
    · exact .inr ⟨hz, (c.apex _).mp (he.symm.trans ((c.apex _).mpr hz))⟩
    · exact .inl (c.unique _ _ he hz)
  · rintro (rfl | ⟨hz, hw⟩)
    · rfl
    · exact ((c.apex _).mpr hz).trans ((c.apex _).mpr hw).symm

variable [CompactSpace K] [T2Space X]

/-- Multiplication of radii descends to a continuous scaling of the cone. -/
theorem scaling : ∃ s : I × X → X, Continuous s ∧
    ∀ (t : I) z, s (t, c.point z) = c.point (t * z.1, z.2) := by
  let f := fun z : I × I × K ↦ (z.1, c.point z.2)
  let g := fun z : I × I × K ↦ c.point (z.1 * z.2.1, z.2.2)
  have hf : Continuous f := continuous_fst.prodMk (c.continuous.comp continuous_snd)
  have hs : Surjective f := by
    rintro ⟨t, x⟩
    obtain ⟨z, rfl⟩ := c.onto x
    exact ⟨(t, z), rfl⟩
  have hg : Continuous g := c.continuous.comp
    (((continuous_fst.subtypeVal.mul continuous_snd.fst.subtypeVal).subtype_mk _).prodMk
      continuous_snd.snd)
  have he (a b : I × I × K) (h : f a = f b) : g a = g b := by
    rcases a with ⟨s, z⟩
    rcases b with ⟨t, w⟩
    change (s, c.point z) = (t, c.point w) at h
    obtain ⟨rfl, hzw⟩ := Prod.mk.inj h
    rcases (c.eq_iff _ _).mp hzw with rfl | ⟨hz, hw⟩
    · rfl
    · exact (c.eq_iff _ _).mpr (.inr ⟨(congrArg (s * ·) hz).trans (mul_zero _),
        (congrArg (s * ·) hw).trans (mul_zero _)⟩)
  obtain ⟨s, hc, hk⟩ := descend hf hs hg he
  exact ⟨s, hc, fun t z ↦ hk (t, z)⟩

/-- Subspaces containing all levels below the top contract to the apex. -/
theorem contractible_subspace (U : Set X)
    (hu : ∀ z, z.1 < 1 → c.point z ∈ U) : ContractibleSpace U := by
  obtain ⟨k⟩ := c.nonempty
  have hv : v ∈ U := ((c.apex (0, k)).mpr rfl) ▸ hu (0, k) zero_lt_one
  obtain ⟨s, hc, he⟩ := c.scaling
  have h1 (x : X) : s (1, x) = x := by
    obtain ⟨z, rfl⟩ := c.onto x
    rw [he, one_mul]
  have h0 (x : X) : s (0, x) = v := by
    obtain ⟨z, rfl⟩ := c.onto x
    rw [he, zero_mul]
    exact (c.apex _).mpr rfl
  have hm (z : I × U) : s (unitInterval.symm z.1, z.2.val) ∈ U := by
    by_cases hz : z.1 = 0
    · rw [hz, unitInterval.symm_zero, h1]
      exact z.2.property
    obtain ⟨w, hw⟩ := c.onto z.2.val
    rw [← hw, he]
    apply hu
    have ht : unitInterval.symm z.1 < 1 :=
      (unitInterval.strictAnti_symm (lt_of_le_of_ne (bot_le : (0 : I) ≤ z.1)
        (Ne.symm hz))).trans_eq unitInterval.symm_zero
    exact lt_of_le_of_lt unitInterval.mul_le_left ht
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨v, hv⟩, ⟨{
    toFun := fun z ↦ ⟨_, hm z⟩
    continuous_toFun := (hc.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      continuous_snd.subtypeVal)).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext ?_
    map_one_left := fun x ↦ Subtype.ext ?_ }⟩⟩
  · exact (congrArg (fun t ↦ s (t, x.val)) unitInterval.symm_zero).trans (h1 x.val)
  · exact (congrArg (fun t ↦ s (t, x.val)) unitInterval.symm_one).trans (h0 x.val)

include c in
/-- A cone contracts to the apex. -/
theorem contractible : ContractibleSpace X :=
  (Homeomorph.Set.univ X).contractibleSpace_iff.mp
    (c.contractible_subspace univ fun _ _ ↦ mem_univ _)

/-- Deleting a point on the base leaves a contractible space. -/
theorem delete_base (k : K) : ContractibleSpace (↥({c.point (1, k)}ᶜ : Set X)) := by
  refine c.contractible_subspace _ fun z hz he ↦ ?_
  rcases (c.eq_iff _ _).mp he with rfl | ⟨-, h⟩
  · exact lt_irrefl _ hz
  · exact one_ne_zero h

end ConeMap

end TopologyByExample.ConeSquare
