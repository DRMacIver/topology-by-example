/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointHomeoTransfers
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Operators.CofinitePointDouble

/-!
# Symmetries and retracts of a double cofinite extension

Exchanging the two points and extending a fixed-point-free homeomorphism
over both of them yields a fixed-point-free homeomorphism. Identifying
the two points gives a retraction onto either open patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint.Double

local notation "E" => CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- Exchange the two cofinite points and leave every old point fixed. -/
def exchange : E (E X) → E (E X)
  | point => base point
  | base point => point
  | base (base x) => base (base x)

omit [TopologicalSpace X] in
/-- Two exchanges cancel. -/
theorem exchange_involutive : Involutive (exchange (X := X)) := by
  rintro (_ | _ | x) <;> rfl

/-- Interchanging the two extra points preserves the topology. -/
theorem continuous_exchange : Continuous (exchange (X := X)) := by
  rw [continuous_def]
  intro U hu
  refine ⟨⟨hu.1.1, fun h ↦ ?_⟩, fun h ↦ ?_⟩
  · exact (hu.2 h).preimage (exchange_involutive.injective.comp base_injective).injOn
  · have hf : Uᶜ.Finite := by
      apply (((hu.1.2 h).image base).insert point).subset
      rintro (_ | x) hx
      · exact mem_insert _ _
      exact mem_insert_of_mem _ ⟨x, hx, rfl⟩
    exact hf.preimage exchange_involutive.injective.injOn

/-- The homeomorphism interchanging the two extra points. -/
def swap : E (E X) ≃ₜ E (E X) where
  toFun := exchange
  invFun := exchange
  left_inv := exchange_involutive
  right_inv := exchange_involutive
  continuous_toFun := continuous_exchange
  continuous_invFun := continuous_exchange

/-- A fixed-point-free homeomorphism on the old part can exchange the extra points. -/
theorem reflects_homeomorphismFixedPointProperty (h : HomeomorphismFixedPointProperty (E (E X))) :
    HomeomorphismFixedPointProperty X := by
  constructor
  intro f
  obtain ⟨x, hx⟩ := h.out ((extendHomeo (extendHomeo f)).trans swap)
  rcases x with _ | _ | x
  · cases hx
  · cases hx
  exact ⟨x, base_injective (base_injective hx)⟩

/-- A homogeneous base gives at most two orbits in the double extension. -/
theorem finite_orbits [Nonempty X] [h : HomogeneousSpace X] :
    FinitelyManyOrbitsSpace (E (E X)) := by
  let x := Classical.arbitrary X
  let rep : Bool → E (E X) := fun b ↦ if b then point else base (base x)
  constructor
  apply Finite.of_surjective (Quotient.mk (homeoOrbitSetoid (E (E X))) ∘ rep)
  intro z
  induction z using Quotient.inductionOn with
  | _ y =>
    rcases y with _ | _ | y
    · exact ⟨true, rfl⟩
    · exact ⟨true, Quotient.sound (show ∃ e : E (E X) ≃ₜ E (E X), e point = base point from
        ⟨swap, rfl⟩)⟩
    obtain ⟨e, he⟩ := h.out x y
    refine ⟨false, Quotient.sound ?_⟩
    exact ⟨extendHomeo (extendHomeo e), congrArg base (congrArg base he)⟩

/-- The two extra points have cofinite neighbourhoods, unlike some old point. -/
theorem not_homogeneous [T2Space X] [Infinite X] : ¬HomogeneousSpace (E (E X)) := by
  intro h
  have aux (U : Set X) (ho : IsOpen U) (hx : U.Nonempty) : Uᶜ.Finite := by
    obtain ⟨x, hx⟩ := hx
    let i := (base : E X → E (E X)) ∘ base
    have hi : IsOpenEmbedding i := openEmbedding.comp openEmbedding
    obtain ⟨e, he⟩ := h.out point (i x)
    have he' := (hi.isOpenMap _ ho).preimage e.continuous
    have hf : (e ⁻¹' (i '' U))ᶜ.Finite := he'.2 (by
      rw [mem_preimage, he]
      exact mem_image_of_mem _ hx)
    apply (hf.preimage (e.symm.injective.comp hi.injective).injOn).subset
    intro y hy hm
    change e (e.symm (i y)) ∈ i '' U at hm
    rw [e.apply_symm_apply] at hm
    obtain ⟨z, hz, hzy⟩ := hm
    exact hy ((hi.injective hzy) ▸ hz)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  have hf := (aux U hu ⟨x, hx⟩).union (aux V hv ⟨y, hy⟩)
  exact infinite_univ (hf.subset fun z _ ↦ or_iff_not_imp_left.mpr fun hz hv ↦
    disjoint_left.mp hd (not_not.mp hz) hv)

/-- Collapsing the outer point onto the inner point. -/
def retract : E (E X) → E X
  | point => point
  | base x => x

/-- The inner patch is a nonclosed retract when the base is infinite. -/
theorem not_closedRetracts [Infinite X] : ¬ClosedRetracts (E (E X)) := by
  intro h
  have hc : Continuous (retract (X := X)) := by
    refine continuous_def.mpr fun U hu ↦ ⟨hu, fun hp ↦ ?_⟩
    apply ((hu.2 hp).image base).subset
    rintro (_ | x) hx
    · exact (hx hp).elim
    exact ⟨x, hx, rfl⟩
  have hf : (range (base : E X → E (E X))).Finite := by
    have hh := h.out (range base) (base ∘ retract) (openEmbedding.continuous.comp hc)
      (fun x ↦ mem_range_self (retract x)) (by rintro _ ⟨x, rfl⟩; rfl)
    have h' := hh.isOpen_compl.2 (show point ∉ range (base : E X → E (E X)) by
      rintro ⟨y, hy⟩
      cases hy)
    simpa only [compl_compl] using h'
  have : Infinite (E X) := Infinite.of_injective base base_injective
  exact (infinite_range_of_injective base_injective) hf

end TopologyByExample.CofinitePoint.Double
