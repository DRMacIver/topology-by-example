/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Periodic homeomorphisms on strongly locally homogeneous spaces

Suppose a strongly locally homogeneous T₁ space has infinitely many orbits.
Assign a different orbit to each positive integer n. On that orbit we may delay a
point's return for at least n steps unless the representative is isolated.
The orbits are open, so these choices combine into one homeomorphism. A period m
would force both representatives numbered m and m + 1 to be isolated. But any two
isolated points can be interchanged by a homeomorphism, contradicting the choice
of distinct orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem same_orbit_of_isolated [T1Space X] {a b : X}
    (ha : IsOpen ({a} : Set X)) (hb : IsOpen ({b} : Set X)) :
    ∃ e : X ≃ₜ X, e a = b := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases h : x ∈ ({a, b} : Set X)
    · have ho : IsOpen ({x} : Set X) := by
        rcases h with rfl | h
        · exact ha
        exact (show x = b from h).symm ▸ hb
      apply (continuous_const (y := Equiv.swap a b x)).continuousAt.congr
      filter_upwards [ho.mem_nhds (mem_singleton x)] with y hy
      rw [show y = x from hy]
    apply continuous_id.continuousAt.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds h]
      with y hy
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr h))).symm
  exact ⟨⟨Equiv.swap a b, hc, by simpa using hc⟩, Equiv.swap_apply_left _ _⟩

/-- A strongly locally homogeneous T₁ space with a torsion homeomorphism group
has only finitely many homeomorphism orbits. -/
theorem finitelyManyOrbits_of_slh_torsion [T1Space X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : FinitelyManyOrbitsSpace X := by
  classical
  let Q := Quotient (homeoOrbitSetoid X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  have : OpenOrbitsSpace X := slh_openOrbits
  have ho (x : X) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = {y | ∃ h : X ≃ₜ X, h x = y} :=
      Set.ext fun _ ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have hq (g : X ≃ₜ X) (x : X) : q (g x) = q x := Eq.symm (Quotient.sound ⟨g, rfl⟩)
  have hc (f : Q → X ≃ₜ X) : Continuous (fun x ↦ f (q x) x) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    apply (f (q x)).continuous.continuousAt.congr
    filter_upwards [(ho x).mem_nhds (show x ∈ {y | q y = q x} from rfl)] with y hy
    rw [show q y = q x from hy]
  constructor
  by_contra hfin
  have : Infinite Q := ⟨hfin⟩
  let a := Infinite.natEmbedding Q
  let N := invFun a
  have hN (n : ℕ) : N (a n) = n := leftInverse_invFun a.injective n
  have step (u : Q) : ∃ f : X ≃ₜ X, ∀ m : ℕ, 0 < m → m ≤ N u →
      f^[m] u.out = u.out → IsOpen ({u.out} : Set X) := by
    by_cases hu : IsOpen ({u.out} : Set X)
    · exact ⟨Homeomorph.refl X, fun _ _ _ _ ↦ hu⟩
    obtain ⟨f, _, hr⟩ := exists_local_nonreturn u.out hu univ Filter.univ_mem (N u)
    exact ⟨f, fun m hm hle he ↦ (hr m hm hle he).elim⟩
  choose f hf using step
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hq, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hq, Homeomorph.apply_symm_apply]
      continuous_toFun := hc f
      continuous_invFun := hc (fun u ↦ (f u).symm) }
  have same (u : Q) (i : ℕ) : e^[i] u.out = (f u)^[i] u.out := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', iterate_succ_apply']
      change f (q (e^[i] u.out)) (e^[i] u.out) = _
      have eq : q (e^[i] u.out) = u := by
        rw [ih]
        clear ih
        induction i with
        | zero => exact Quotient.out_eq u
        | succ j hj => rw [iterate_succ_apply', hq, hj]
      rw [eq, ih]
  obtain ⟨m, hm, he⟩ := TorsionHomeomorphismGroup.out e
  have iso (n : ℕ) (hn : m ≤ n) : IsOpen ({(a n).out} : Set X) :=
    hf (a n) m hm (by rwa [hN]) ((same (a n) m).symm.trans (congrFun he _))
  have eq : q (a m).out = q (a (m + 1)).out :=
    Quotient.sound (same_orbit_of_isolated (iso m le_rfl) (iso (m + 1) (Nat.le_succ m)))
  have h : a m = a (m + 1) :=
    (Quotient.out_eq (a m)).symm.trans (eq.trans (Quotient.out_eq (a (m + 1))))
  exact Nat.ne_of_lt (Nat.lt_succ_self m) (a.injective h)

end TopologyByExample.HomeoGroups
