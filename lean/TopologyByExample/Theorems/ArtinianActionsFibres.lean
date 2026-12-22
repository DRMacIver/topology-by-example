/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.FiberBounds
import Mathlib.Tactic.TypeStar

/-!
# Networks and homeomorphism groups of Alexandrov spaces

Choose a network member in the least neighbourhood of each point. Points
receiving the same member are topologically indistinguishable. Their
permutations act by homeomorphisms, so restrictions on the group give
cardinality bounds in terms of the network.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace FiniteOpens

private theorem finite_of_finite_classes (ho : Finite (Opens X))
    (hf : ∀ x : X, {y : X | Inseparable y x}.Finite) : Finite X := by
  let code (x : X) := {U : Opens X | x ∈ U}
  apply finite_univ_iff.mp
  apply Set.Finite.of_finite_fibers code (Set.toFinite _)
  rintro _ ⟨x, -, rfl⟩
  refine (hf x).subset fun y hy ↦ ?_
  have he : code y = code x := hy.2
  exact inseparable_iff_forall_isOpen.mpr fun U hU ↦ Set.ext_iff.mp he ⟨U, hU⟩

/-- With finitely many open sets and an abelian homeomorphism group the space is finite. -/
theorem finite_of_abelian [AbelianHomeomorphismGroup X] (ho : Finite (Opens X)) : Finite X :=
  finite_of_finite_classes ho fun x ↦
    finite_coe_iff.mp (HomeoGroups.finite_fiber_abelian (𝓝 x))

/-- With finitely many open sets and a torsion homeomorphism group the space is finite. -/
theorem finite_of_torsion [TorsionHomeomorphismGroup X] (ho : Finite (Opens X)) : Finite X :=
  finite_of_finite_classes ho fun x ↦
    finite_coe_iff.mp (HomeoGroups.finite_fiber_torsion (𝓝 x))

end FiniteOpens

namespace NetworkMultiplicity

variable [AlexandrovDiscrete X]

/-- On an Alexandrov space with countable indistinguishability classes, every infinite
upper bound on the size of a network also bounds the size of the space. -/
theorem alexandrov_bound {N : Set (Set X)} (hN : Cardinals.IsNetwork N)
    {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hs : #N ≤ κ)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ κ := by
  choose B hB hx hb using fun x : X ↦
    hN x (nhdsKer {x}) isOpen_nhdsKer (subset_nhdsKer (mem_singleton x))
  let f : X → N := fun x ↦ ⟨B x, hB x⟩
  have he {x y : X} (h : f y = f x) : Inseparable y x := by
    have heq : B y = B x := congrArg Subtype.val h
    exact (mem_nhdsKer_singleton.mp (hb x (heq ▸ hx y))).antisymm
      (mem_nhdsKer_singleton.mp (hb y (heq.symm ▸ hx x)))
  have hm : #X ≤ #N * κ := by
    apply mk_le_mk_mul_of_mk_preimage_le f
    intro b
    rcases (f ⁻¹' {b}).eq_empty_or_nonempty with h | ⟨x, hx'⟩
    · rw [h]
      exact (le_aleph0_iff_set_countable.mpr countable_empty).trans hk
    change f x = b at hx'
    refine (le_aleph0_iff_set_countable.mpr ((hf x).mono ?_)).trans hk
    exact fun y hy ↦ he ((show f y = b from hy).trans hx'.symm)
  exact hm.trans ((mul_le_mul' hs le_rfl).trans_eq (mul_eq_self hk))

private theorem countable_of_network [CountableNetwork X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Finite) : Countable X := by
  obtain ⟨N, hN, hn⟩ := CountableNetwork.out (X := X)
  exact mk_le_aleph0_iff.mp
    (alexandrov_bound hn le_rfl (le_aleph0_iff_set_countable.mpr hN) fun x ↦ (hf x).countable)

private theorem continuum_of_weight [WeightAtMostContinuum X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Finite) : #X ≤ 𝔠 := by
  obtain ⟨B, hb, hs⟩ := WeightAtMostContinuum.out (X := X)
  have hn : Cardinals.IsNetwork B := fun _ _ ho hx ↦ hb.exists_subset_of_mem_open hx ho
  exact alexandrov_bound hn aleph0_le_continuum hs fun x ↦ (hf x).countable

/-- A countable network suffices for countability under commutativity. -/
theorem alexandrov_countable_abelian [CountableNetwork X] [AbelianHomeomorphismGroup X] :
    Countable X :=
  countable_of_network fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_abelian (𝓝 x))

/-- A countable network suffices for countability under periodicity. -/
theorem alexandrov_countable_torsion [CountableNetwork X] [TorsionHomeomorphismGroup X] :
    Countable X :=
  countable_of_network fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_torsion (𝓝 x))

/-- A basis of size at most the continuum gives the same bound on the space under commutativity. -/
theorem alexandrov_weight_abelian [WeightAtMostContinuum X] [AbelianHomeomorphismGroup X] :
    #X ≤ 𝔠 :=
  continuum_of_weight fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_abelian (𝓝 x))

/-- A basis of size at most the continuum gives the same bound on the space under periodicity. -/
theorem alexandrov_weight_torsion [WeightAtMostContinuum X] [TorsionHomeomorphismGroup X] :
    #X ≤ 𝔠 :=
  continuum_of_weight fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_torsion (𝓝 x))

end NetworkMultiplicity

end TopologyByExample
