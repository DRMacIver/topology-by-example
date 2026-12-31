/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cone
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Extending homeomorphisms across cones

A homeomorphism of compact bases extends across the corresponding cones.
The separate parameter for the apex allows either base to be empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

open scoped unitInterval

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Two continuous parametrizations of Hausdorff spaces by a common
compact space define a homeomorphism if their fibres agree. -/
theorem homeomorph_of_parameters [CompactSpace Z] [T2Space X] [T2Space Y]
    (f : Z → X) (g : Z → Y) (hf : Continuous f) (hg : Continuous g)
    (ho : Surjective f) (hp : Surjective g)
    (he : ∀ z w, f z = f w ↔ g z = g w) :
    ∃ e : X ≃ₜ Y, ∀ z, e (f z) = g z := by
  let u : X → Y := g ∘ surjInv ho
  have hu (z : Z) : u (f z) = g z := (he _ _).mp (surjInv_eq ho _)
  have hq := hf.isClosedMap.isQuotientMap hf ho
  have hc : Continuous u := hq.continuous_iff.mpr (hg.congr fun z ↦ (hu z).symm)
  have hb : Bijective u := by
    constructor
    · intro x y
      obtain ⟨z, rfl⟩ := ho x
      obtain ⟨w, rfl⟩ := ho y
      rw [hu, hu]
      exact (he z w).mpr
    · intro y
      obtain ⟨z, rfl⟩ := hp y
      exact ⟨f z, hu z⟩
  have : CompactSpace X := ho.compactSpace hf
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective u hb) hc, hu⟩

private def param (c : X) (h : I × Z → X) : Unit ⊕ (I × Z) → X :=
  Sum.elim (fun _ ↦ c) h

omit [TopologicalSpace X] [TopologicalSpace Z] in
private theorem param_eq (c : X) (h : I × Z → X) (h₀ : ∀ z, h (0, z) = c)
    (hc : ∀ t z, t ≠ 0 → h (t, z) ≠ c)
    (hi : ∀ t u x y, t ≠ 0 → u ≠ 0 → h (t, x) = h (u, y) → t = u ∧ x = y)
    (p q : Unit ⊕ (I × Z)) :
    param c h p = param c h q ↔
      p = q ∨ (Sum.elim (fun _ ↦ (0 : I)) Prod.fst p = 0 ∧
        Sum.elim (fun _ ↦ (0 : I)) Prod.fst q = 0) := by
  have hz (t) (x) : h (t, x) = c ↔ t = 0 :=
    ⟨fun e ↦ by_contra fun hn ↦ hc t x hn e, fun e ↦ e.symm ▸ h₀ x⟩
  rcases p with _ | ⟨t, x⟩ <;> rcases q with _ | ⟨u, y⟩
  · simp [param]
  · simp [param, eq_comm (a := c), hz]
  · simp [param, hz]
  · simp only [param, Sum.elim_inr, Sum.inr.injEq, Prod.mk.injEq]
    constructor
    · intro e
      by_cases ht : t = 0
      · exact Or.inr ⟨ht, (hz u y).mp (e.symm.trans ((hz t x).mpr ht))⟩
      have hu : u ≠ 0 := fun hu ↦ ht ((hz t x).mp (e.trans ((hz u y).mpr hu)))
      exact Or.inl (hi t u x y ht hu e)
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · rfl
      · rw [h₀, h₀]

/-- Extend a base homeomorphism to the cones over compact bases. -/
theorem IsCone.extend [T2Space X] [T2Space Y] {s : Set X} {t : Set Y} [CompactSpace s]
    (hs : IsCone s) (ht : IsCone t) (b : s ≃ₜ t) :
    ∃ e : X ≃ₜ Y, ∀ x : s, e x.val = (b x).val := by
  obtain ⟨c, h, hh, h₀, h₁, hc, hi, ho⟩ := hs
  obtain ⟨d, k, hk, k₀, k₁, kd, ki, ko⟩ := ht
  let g : I × s → Y := fun p ↦ k (p.1, b p.2)
  have hg : Continuous g := hk.comp (continuous_fst.prodMk (b.continuous.comp continuous_snd))
  have sh : Surjective (param c h) := by
    intro x
    rcases ho x with rfl | ⟨u, z, rfl⟩
    · exact ⟨.inl (), rfl⟩
    · exact ⟨.inr (u, z), rfl⟩
  have sg : Surjective (param d g) := by
    intro y
    rcases ko y with rfl | ⟨u, z, rfl⟩
    · exact ⟨.inl (), rfl⟩
    · exact ⟨.inr (u, b.symm z), by simp [param, g]⟩
  have eq (p q) : param c h p = param c h q ↔ param d g p = param d g q := by
    refine (param_eq c h h₀ hc hi p q).trans
      (param_eq d g (fun _ ↦ k₀ _) (fun u _ ↦ kd u _) ?_ p q).symm
    intro u v x y hu hv e
    exact (ki u v (b x) (b y) hu hv e).imp_right (fun hxy ↦ b.injective hxy)
  obtain ⟨e, he⟩ := homeomorph_of_parameters (param c h) (param d g)
    (continuous_sum_dom.mpr ⟨continuous_const, hh⟩)
    (continuous_sum_dom.mpr ⟨continuous_const, hg⟩) sh sg eq
  refine ⟨e, fun x ↦ ?_⟩
  have hx : e (h (1, x)) = k (1, b x) := he (.inr (1, x))
  rwa [h₁, k₁] at hx

end TopologyByExample.PL
