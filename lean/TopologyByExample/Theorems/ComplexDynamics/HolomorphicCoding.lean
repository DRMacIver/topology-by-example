/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SymbolicDynamics
public import TopologyByExample.Theorems.ComplexDynamics.StrictSchwarzPick
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Topology.Constructions

/-!
# Disjoint holomorphic inverse branches and the full shift

On a compact invariant set, a full family of finitely many disjoint inverse
branches gives a conjugacy with the shift if the branches extend holomorphically
to a disc domain and map that domain into a compact part of itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function TauCeti

namespace TopologyByExample

variable {K U C : Set ℂ} {p : ℂ → ℂ}

/-- In disc coordinates a holomorphic self-map with relatively compact range
strictly contracts the pseudo-hyperbolic expression on distinct pairs. -/
theorem strict_contraction_of_compact_range
    (hp : BijOn p U (ball 0 1)) (hd : DifferentiableOn ℂ p U)
    (hi : DifferentiableOn ℂ (invFunOn p U) (ball 0 1)) (hC : IsCompact C)
    (hCU : C ⊆ U) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g U) (hm : MapsTo g U C)
    {x y : ℂ} (hx : x ∈ U) (hy : y ∈ U) (hne : x ≠ y) :
    pseudoHyperbolicExpr (p (g x)) (p (g y)) < pseudoHyperbolicExpr (p x) (p y) := by
  obtain ⟨q, _, hq, h⟩ := exists_schwarzPick_factor
    (hC.image_of_continuousOn (hd.continuousOn.mono hCU))
    (image_nonempty.mpr ⟨g x, hm hx⟩) (hp.mapsTo.mono_left hCU).image_subset
  have hmap := hp.surjOn.mapsTo_invFunOn
  have hgc := hm.comp hmap
  have h₁ := h (p ∘ g ∘ invFunOn p U)
    (hd.comp (hg.comp hi hmap) (hgc.mono_right hCU))
    ((mapsTo_image p C).comp hgc) _ (hp.mapsTo hx) _ (hp.mapsTo hy)
  simp only [comp_apply, hp.injOn.leftInvOn_invFunOn hx, hp.injOn.leftInvOn_invFunOn hy] at h₁
  exact h₁.trans_lt (mul_lt_of_lt_one_left
    (pseudoHyperbolicExpr_pos (hp.mapsTo hx) (hp.mapsTo hy) (mt (hp.injOn hx hy) hne)) hq)

/-- A full family of inverse branches extending to relatively compact range
on a disc domain codes the dynamics on a nonempty compact invariant set. -/
theorem exists_homeomorph_shift_of_holomorphic_branches
    {A : Type*} [TopologicalSpace A] [T2Space A] [Finite A] {f : ℂ → ℂ}
    (hp : BijOn p U (ball 0 1)) (hd : DifferentiableOn ℂ p U)
    (hi : DifferentiableOn ℂ (invFunOn p U) (ball 0 1)) (hC : IsCompact C)
    (hCU : C ⊆ U) (hK : IsCompact K) (hne : K.Nonempty) (hKU : K ⊆ U)
    (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (g : A → ℂ → ℂ) (hg : ∀ a, DifferentiableOn ℂ (g a) U)
    (hgc : ∀ a, MapsTo (g a) U C) (hgK : ∀ a, MapsTo (g a) K K)
    (hr : ∀ a, LeftInvOn f (g a) K) (hu : ∀ x ∈ K, ∃! a, g a (f x) = x) :
    ∃ e : K ≃ₜ (ℕ → A), (∀ x n, e (hm.restrict f K K x) n = e x (n + 1)) ∧
      ∀ a x, e ((hgK a).restrict (g a) K K x) 0 = a := by
  let := isCompact_iff_compactSpace.mp hK
  let := hne.to_subtype
  let d : K → K → ℝ := fun x y ↦ pseudoHyperbolicExpr (p x) (p y)
  have hc : Continuous (fun x : K ↦ p x) :=
    hd.continuousOn.comp_continuous continuous_subtypeVal (fun x ↦ hKU x.property)
  refine SymbolicDynamics.exists_homeomorph_shift (d := d)
    ((hf.comp_continuous continuous_subtypeVal (fun x : K ↦ x.property)).subtype_mk _)
    (fun a ↦ (hgK a).restrict (g a) K K) ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · exact fun a ↦ ((hg a).continuousOn.comp_continuous continuous_subtypeVal
      (fun x : K ↦ hKU x.property)).subtype_mk _
  · exact fun a x ↦ Subtype.ext (hr a x.property)
  · intro x
    obtain ⟨a, ha, huniq⟩ := hu x x.property
    exact ⟨a, Subtype.ext ha, fun b hb ↦ huniq b (congrArg Subtype.val hb)⟩
  · exact continuousOn_pseudoHyperbolicExpr.comp_continuous
      ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))
      (fun z ↦ ⟨hp.mapsTo (hKU z.1.property), hp.mapsTo (hKU z.2.property)⟩)
  · exact fun _ ↦ pseudoHyperbolicExpr_self _
  · exact fun x y hxy ↦ pseudoHyperbolicExpr_pos (hp.mapsTo (hKU x.property))
      (hp.mapsTo (hKU y.property)) (fun h ↦ hxy (Subtype.ext
        (hp.injOn (hKU x.property) (hKU y.property) h)))
  · exact fun a x y hxy ↦ strict_contraction_of_compact_range hp hd hi hC hCU (hg a)
      (hgc a) (hKU x.property) (hKU y.property) (mt Subtype.ext hxy)

end TopologyByExample
