/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLiftContraction
public import TopologyByExample.Theorems.MarkedSingularChains
import Mathlib.Tactic.TypeStar

/-!
# Vanishing in degrees above one for groups with partial lifts

For any one cycle in the orbit complex of degree at least two, first
lift the chain, then correct its boundary by an equivariant operator.
An approximate contracting homotopy suffices because the cycle is fixed
before we choose the partial lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.PartialLifts

open CWComplexes.CyclicChains

variable {G : Type*} [Group G]

private theorem descend {S T R B : Type*} [MulAction G S] [MulAction G T]
    (π : S → R) (ρ : T → B) (hs : Function.Surjective π)
    (horb : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a)
    (horb' : ∀ a b, ρ a = ρ b ↔ ∃ g : G, g • b = a)
    (F : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ)) (hf : ∀ g : G, ∀ z, F (translate g z) = translate g (F z))
    (z) (hz : project π z = 0) : project ρ (F z) = 0 := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  suffices ∀ w, project ρ (F w) = project ρ (F (project s (project π w))) by
    rw [this z, hz, map_zero, map_zero, map_zero]
  intro w
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | single a c =>
    obtain ⟨g, hg⟩ := (horb a (s (π a))).mp (h (π a)).symm
    have he : Finsupp.single a c = translate g (project s (project π (Finsupp.single a c))) := by
      simp only [translate, project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, hg]
    exact (congrArg (fun z ↦ project ρ (F z)) he).trans (by
      rw [hf, project_translate ρ horb'])

variable (A : ℕ → Type*) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (zero : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (acyc : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

include dd de zero acyc in
private theorem fillings (hl : PartialLifts G) (a₀ : A 0) (n : ℕ) :
    ∃ F : Finset G → (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A (n + 2) →₀ ℤ),
      (∀ s (g : G) z, F s (translate g z) = translate g (F s z)) ∧
      ∀ z, d n z = 0 → ∀ᶠ s in atTop, d (n + 1) (F s z) = z := by
  classical
  induction n with
  | zero =>
    obtain ⟨P, hp⟩ := base hl (d 0) (de 0) zero a₀
    let f (s : Finset G) := LinearMap.id - (P s).comp (d 0)
    have hf (z) : ∀ᶠ s in atTop, f s z ∈ LinearMap.range (d 1) := by
      filter_upwards [(hp (d 0 z) ((zero _).mp ⟨z, rfl⟩)).1] with s hs
      apply acyc
      simp only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, map_sub,
        hs, sub_self]
    have he (g : G) (z) : ∀ᶠ s in atTop, f s (translate g z) = translate g (f s z) := by
      filter_upwards [(hp (d 0 z) ((zero _).mp ⟨z, rfl⟩)).2 g] with s hs
      simp only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, de, hs, map_sub]
    obtain ⟨F, heq, hF⟩ := lift (d 1) (de 1) f hf he
    refine ⟨F, heq, fun z hz ↦ ?_⟩
    simpa only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply,
      hz, map_zero, sub_zero] using hF z
  | succ n ih =>
    obtain ⟨P, hP, hp⟩ := ih
    let f (s : Finset G) := LinearMap.id - (P s).comp (d (n + 1))
    have hf (z) : ∀ᶠ s in atTop, f s z ∈ LinearMap.range (d (n + 2)) := by
      filter_upwards [hp _ (dd n z)] with s hs
      apply acyc
      simp only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, map_sub,
        hs, sub_self]
    have he (g : G) (z) : ∀ᶠ s in atTop, f s (translate g z) = translate g (f s z) := by
      apply Eventually.of_forall
      intro s
      simp only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, de, hP, map_sub]
    obtain ⟨F, heq, hF⟩ := lift (d (n + 2)) (de (n + 2)) f hf he
    refine ⟨F, heq, fun z hz ↦ ?_⟩
    simpa only [f, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply,
      hz, map_zero, sub_zero] using hF z

include dd de zero acyc in
/-- A cycle in the orbit complex above degree one bounds, since its lift
has a boundary admitting a correction with zero projection. -/
theorem bounds (hl : PartialLifts G) (a₀ : A 0) {n : ℕ} {S T : Type*}
    (π : A (n + 1) → S) (ρ : A (n + 2) → T) (hs : Function.Surjective π)
    (horb : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a)
    (horb' : ∀ a b, ρ a = ρ b ↔ ∃ g : G, g • b = a)
    (z) (hz : project π (d (n + 1) z) = 0) :
    ∃ b, project ρ (d (n + 2) b) = project ρ z := by
  classical
  obtain ⟨P, hP, hp⟩ := fillings A d dd de zero acyc hl a₀ n
  obtain ⟨s, hs'⟩ := (hp _ (dd n z)).exists
  obtain ⟨b, hb⟩ := acyc (n + 1) (z - P s (d (n + 1) z)) (by rw [map_sub, hs', sub_self])
  exact ⟨b, by rw [hb, map_sub, descend π ρ hs horb horb' (P s) (hP s) _ hz, sub_zero]⟩

end TopologyByExample.PartialLifts
