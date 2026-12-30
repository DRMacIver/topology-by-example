/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndiscreteHomeomorphisms
import TopologyByExample.Operators.ProductTransfers
import all TopologyByExample.Theorems.IndiscreteHomeomorphisms
import Mathlib.Topology.Separation.Basic
import Mathlib.Tactic.TypeStar

/-!
# Controlling the support of a homeomorphism up to indistinguishability

A homeomorphism which moves points outside an open set only within their
indistinguishability classes can be made the identity there. This allows
strong local homogeneity to descend under finite indiscrete thickening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndiscreteHomeo

universe u
variable {X : Type u} [TopologicalSpace X]

/-- Changing a bijection pointwise within indistinguishability classes preserves
the homeomorphism property in both directions. -/
private theorem realize (g : X ≃ₜ X) (f : X ≃ X) (h : ∀ x, Inseparable (f x) (g x)) :
    ∃ k : X ≃ₜ X, ∀ x, k x = f x := by
  have hinv (x : X) : Inseparable (f.symm x) (g.symm x) := by
    have he := (h (f.symm x)).map g.symm.continuous
    rw [f.apply_symm_apply, g.symm_apply_apply] at he
    exact he.symm
  exact ⟨⟨f, (continuous_congr_of_inseparable h).mpr g.continuous,
    (continuous_congr_of_inseparable hinv).mpr g.symm.continuous⟩, fun _ ↦ rfl⟩

/-- Keep the original action on an open set and fix every point of its complement. -/
private theorem trim (g : X ≃ₜ X) {U : Set X} (hU : IsOpen U)
    (hout : ∀ x, x ∉ U → Inseparable (g x) x) :
    ∃ k : X ≃ₜ X, (∀ x ∈ U, k x = g x) ∧ ∀ x, x ∉ U → k x = x := by
  classical
  have hiff (x : X) : g x ∈ U ↔ x ∈ U := by
    constructor
    · exact fun hx ↦ by_contra fun hn ↦ hn (((hout x hn).mem_open_iff hU).mp hx)
    · intro hx
      by_contra hn
      have he := (hout (g x) hn).map g.symm.continuous
      rw [g.symm_apply_apply, g.symm_apply_apply] at he
      exact hn ((he.mem_open_iff hU).mpr hx)
  have hinv (x : X) : g.symm x ∈ U ↔ x ∈ U := by
    simpa only [g.apply_symm_apply] using (hiff (g.symm x)).symm
  let f : X ≃ X :=
    { toFun := fun x ↦ if x ∈ U then g x else x
      invFun := fun x ↦ if x ∈ U then g.symm x else x
      left_inv := by
        intro x
        by_cases hx : x ∈ U <;> simp [hx, hiff]
      right_inv := by
        intro x
        by_cases hx : x ∈ U <;> simp [hx, hinv] }
  have hf (x : X) : f x = if x ∈ U then g x else x := rfl
  obtain ⟨k, hk⟩ := realize g f (fun x ↦ by
    rw [hf]
    split
    · exact .refl _
    · next hn => exact (hout x hn).symm)
  exact ⟨k, fun x hx ↦ by rw [hk, hf, ite_eq_left hx],
    fun x hx ↦ by rw [hk, hf, ite_eq_right hx]⟩

/-- Arrange an exact target within its indistinguishability class, keeping the support. -/
private theorem correctTarget (g : X ≃ₜ X) {U : Set X} (hU : IsOpen U)
    {a b : X} (hb : b ∈ U) (hab : Inseparable (g a) b)
    (hout : ∀ x, x ∉ U → Inseparable (g x) x) :
    ∃ k : X ≃ₜ X, k a = b ∧ ∀ x, x ∉ U → k x = x := by
  classical
  have ha := (hab.mem_open_iff hU).mpr hb
  have hs (z : X) : Inseparable (Equiv.swap (g a) b z) z := by
    by_cases hz : z = g a
    · rw [hz, Equiv.swap_apply_left]
      exact hab.symm
    by_cases hz' : z = b
    · rw [hz', Equiv.swap_apply_right]
      exact hab
    rw [Equiv.swap_apply_of_ne_of_ne hz hz']
  obtain ⟨s, hswap⟩ := realize (Homeomorph.refl X) (Equiv.swap (g a) b) hs
  obtain ⟨k, hk, hfix⟩ := trim g hU hout
  have ha' : a ∈ U := by
    by_contra hn
    exact hn (((hout a hn).mem_open_iff hU).mp ha)
  refine ⟨k.trans s, by rw [Homeomorph.trans_apply, hk a ha', hswap, Equiv.swap_apply_left], ?_⟩
  intro x hx
  rw [Homeomorph.trans_apply, hfix x hx, hswap,
    Equiv.swap_apply_of_ne_of_ne (fun he : x = g a ↦ hx (he.symm ▸ ha))
      (fun he : x = b ↦ hx (he.symm ▸ hb))]

/-- Multiplying by a nonempty indiscrete space preserves and reflects R₁. -/
theorem r1_prod_iff {I : Type*} [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I] :
    R1Space (X × I) ↔ R1Space X := by
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty I›
    exact (isInducing_prodMkLeft i).r1Space
  · intro h
    exact isInducing_fst_of_indiscreteTopology.r1Space

/-- Strong local homogeneity descends through an inducing surjection whose
homeomorphisms are shadowed on the base up to indistinguishability. -/
theorem stronglyLocallyHomogeneous_of_shadows {Y : Type*} [TopologicalSpace Y] {p : Y → X}
    (hp : IsInducing p) (hs : Function.Surjective p)
    (shadow : Shadows p)
    [StronglyLocallyHomogeneousSpace Y] : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨y, rfl⟩ := hs x
  obtain ⟨V, hVo, hy, hVW, move⟩ :=
    StronglyLocallyHomogeneousSpace.out y (p ⁻¹' W) (hW.preimage hp.continuous) hx
  obtain ⟨U, hUo, rfl⟩ := hp.isOpen_iff.mp hVo
  refine ⟨U, hUo, hy, ?_, ?_⟩
  · intro z hz
    obtain ⟨t, rfl⟩ := hs z
    exact hVW hz
  intro a ha b hb
  obtain ⟨s, rfl⟩ := hs a
  obtain ⟨t, rfl⟩ := hs b
  obtain ⟨h, hst, hfix⟩ := move s ha t hb
  obtain ⟨g, hg⟩ := shadow h
  refine correctTarget g hUo hb (by rw [← hst]; exact hg s) ?_
  intro z hz
  obtain ⟨w, rfl⟩ := hs z
  simpa only [hfix w hz] using hg w

/-- Strong local homogeneity descends through a nonempty finite indiscrete factor. -/
theorem stronglyLocallyHomogeneous_of_finite_prod {I : Type u} [TopologicalSpace I]
    [IndiscreteTopology I] [Finite I] [Nonempty I] [StronglyLocallyHomogeneousSpace (X × I)] :
    StronglyLocallyHomogeneousSpace X :=
  stronglyLocallyHomogeneous_of_shadows (p := Prod.fst (β := I))
    isInducing_fst_of_indiscreteTopology Prod.fst_surjective shadows_finite

end TopologyByExample.IndiscreteHomeo
