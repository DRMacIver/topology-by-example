/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionFill
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Integral homology of aspherical spaces with isomorphic fundamental groups

The marked chains of both spaces give free resolutions over the same group.
An equivariant comparison in each direction descends to ordinary integral
homology. On cycles the composites differ from the identity only by
boundaries and differences of translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Copies

open CWComplexes CWComplexes.CyclicChains

universe u

namespace Comparison

variable (G : Type u) [Group G]
  (A : ℕ → Type u) [∀ n, MulAction G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (n : ℕ)

private abbrev cycles : Submodule ℤ (A (n + 1) →₀ ℤ) :=
  (rels (⊤ : Subgroup G) (A n)).comap (d n)

private abbrev trivialChains : Submodule ℤ (A (n + 1) →₀ ℤ) :=
  rels (⊤ : Subgroup G) (A (n + 1)) ⊔ LinearMap.range (d (n + 1))

private theorem presentation {X : Type u} [TopologicalSpace X]
    (π : ∀ m, A m → SheetCover.Simplex X m)
    (onto : ∀ m, Function.Surjective (π m))
    (orb : ∀ m a b, π m a = π m b ↔ ∃ g : G, g • b = a)
    (proj : ∀ m z, concreteBoundary ℤ X m (project (π (m + 1)) z) = project (π m) (d m z)) :
    ∃ p : cycles G A d n →ₗ[ℤ] SingularHomology ℤ X (n + 1),
      Function.Surjective p ∧ ∀ z, p z = 0 ↔ z.val ∈ trivialChains G A d n := by
  have ker (m) (z : A m →₀ ℤ) : project (π m) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (A m) :=
    project_eq_zero_iff (π m) (onto m) (fun a b ↦ by simpa using orb m a b) z
  let Z := cycles G A d n
  let P : Z →ₗ[ℤ] concreteZSucc ℤ X n :=
    ((project (π (n + 1))).comp Z.subtype).codRestrict _ fun z ↦ by
      change concreteBoundary ℤ X n (project (π (n + 1)) z.val) = 0
      rw [proj, ker]
      exact z.property
  have hs : Function.Surjective P := by
    intro w
    obtain ⟨z, hz⟩ := project_surjective _ (onto (n + 1)) w.val
    refine ⟨⟨z, ?_⟩, Subtype.ext hz⟩
    change d n z ∈ rels (⊤ : Subgroup G) (A n)
    rw [← ker, ← proj, hz]
    exact w.property
  let E := (singularHomologySuccEquivConcrete ℤ X n).symm
  let Q := (concreteBSucc ℤ X n).mkQ
  refine ⟨E.toLinearMap.comp (Q.comp P),
    E.surjective.comp ((concreteBSucc ℤ X n).mkQ_surjective.comp hs), fun z ↦ ?_⟩
  change E (Q (P z)) = 0 ↔ _
  rw [map_eq_zero_iff _ E.injective]
  change Submodule.Quotient.mk (P z) = (0 : ConcreteHSucc ℤ X n) ↔ _
  rw [← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero]
  change project (π (n + 1)) z.val ∈ LinearMap.range _ ↔ _
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨w, rfl⟩ := project_surjective _ (onto (n + 2)) v
    refine Submodule.mem_sup.mpr
      ⟨z.val - d (n + 1) w, ?_, _, ⟨w, rfl⟩, sub_add_cancel _ _⟩
    rw [← ker, map_sub, ← proj, hv, sub_self]
  · intro hz
    obtain ⟨r, hr, _, ⟨w, rfl⟩, hw⟩ := Submodule.mem_sup.mp hz
    refine ⟨project (π (n + 2)) w, ?_⟩
    rw [proj, ← hw, map_add, (ker _ _).mpr hr, zero_add]

variable {M N : Type u} [AddCommGroup M] [Module ℤ M] [AddCommGroup N] [Module ℤ N]

private theorem induced
    (B : ℕ → Type u) [∀ m, MulAction G (B m)]
    (b : ∀ m, (B (m + 1) →₀ ℤ) →ₗ[ℤ] (B m →₀ ℤ))
    (p : cycles G A d n →ₗ[ℤ] M) (q : cycles G B b n →ₗ[ℤ] N)
    (hs : Function.Surjective p)
    (hp : ∀ z, p z = 0 ↔ z.val ∈ trivialChains G A d n)
    (hq : ∀ z, q z = 0 ↔ z.val ∈ trivialChains G B b n)
    (f : ∀ m, (A m →₀ ℤ) →ₗ[ℤ] (B m →₀ ℤ))
    (fe : ∀ m (g : G) z, f m (translate g z) = translate g (f m z))
    (fc : ∀ m z, b m (f (m + 1) z) = f m (d m z)) :
    ∃ F : M →ₗ[ℤ] N, ∀ z, ∃ w, w.val = f (n + 1) z.val ∧ F (p z) = q w := by
  let T : cycles G A d n →ₗ[ℤ] cycles G B b n :=
    ((f (n + 1)).comp (cycles G A d n).subtype).codRestrict _ fun z ↦ by
      change b n (f (n + 1) z.val) ∈ rels (⊤ : Subgroup G) (B n)
      rw [fc]
      exact map_rels _ (fe n) z.property
  have h : LinearMap.ker p ≤ LinearMap.ker (q.comp T) := by
    intro z hz
    apply (hq (T z)).mpr
    obtain ⟨r, hr, _, ⟨w, rfl⟩, hzw⟩ := Submodule.mem_sup.mp ((hp z).mp hz)
    change f (n + 1) z.val ∈ trivialChains G B b n
    rw [← hzw, map_add, ← fc]
    exact Submodule.mem_sup.mpr ⟨_, map_rels _ (fe (n + 1)) hr, _, ⟨_, rfl⟩, rfl⟩
  exact ⟨p.liftOfSurjective hs ⟨_, h⟩,
    fun z ↦ ⟨T z, rfl, LinearMap.equivOfSurjective_apply hs h⟩⟩

private theorem fixed [∀ m, IsCancelSMul G (A m)]
    (dd : ∀ m z, d m (d (m + 1) z) = 0)
    (de : ∀ m (g : G) z, d m (translate g z) = translate g (d m z))
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (hp : ∀ m z, d m z = 0 → z ∈ LinearMap.range (d (m + 1)))
    (p : cycles G A d n →ₗ[ℤ] M)
    (hk : ∀ z, p z = 0 ↔ z.val ∈ trivialChains G A d n)
    (T : ChainMap A d)
    (he : ∀ m (g : G) z, T.app m (translate g z) = translate g (T.app m z))
    (z w : cycles G A d n) (hw : w.val = T.app (n + 1) z.val) : p w = p z := by
  rw [← sub_eq_zero, ← map_sub, hk, Submodule.coe_sub, hw]
  let H := (⊤ : Subgroup G)
  exact compare_mod A d dd de h0 hp H H H.subtype (fun t ↦ t.property)
    T (identity A d) (fun m t ↦ he m t) (fun _ _ _ ↦ rfl) n z.val z.property

end Comparison

open Comparison

/-- The integral singular homology of a path connected aspherical space in every
degree is determined up to linear isomorphism by its fundamental group. -/
public theorem asphericalComparison {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [AsphericalSpace X] [AsphericalSpace Y]
    (x : X) (y : Y) (e : FundamentalGroup X x ≃* FundamentalGroup Y y) (n : ℕ) :
    Nonempty (SingularHomology ℤ X n ≃ₗ[ℤ] SingularHomology ℤ Y n) := by
  cases n with
  | zero =>
    exact ⟨(pathConnectedSingularHomologyZeroEquiv ℤ (X := X)).trans
      (pathConnectedSingularHomologyZeroEquiv ℤ (X := Y)).symm⟩
  | succ n =>
    let G := FundamentalGroup X x
    apply AveragedCones.of_marked_chains x (MulEquiv.refl G)
    intro A _ _ d dd de h0 hp π onto orb proj
    apply AveragedCones.of_marked_chains y e
    intro B _ _ b bb be k0 kp ρ onto' orb' proj'
    obtain ⟨p, ps, pk⟩ := presentation G A d n π onto orb proj
    obtain ⟨q, qs, qk⟩ := presentation G B b n ρ onto' orb' proj'
    obtain ⟨a, -⟩ := onto 0 (ContinuousMap.const _ x)
    obtain ⟨c, -⟩ := onto' 0 (ContinuousMap.const _ y)
    obtain ⟨f, fa, fe, fc⟩ := resolution_map A d dd de h0 B b be k0 kp c
    obtain ⟨g, ga, ge, gc⟩ := resolution_map B b bb be k0 A d de h0 hp a
    obtain ⟨F, hF⟩ := induced G A d n B b p q ps pk qk f fe fc
    obtain ⟨L, hL⟩ := induced G B b n A d q p qs qk pk g ge gc
    refine ⟨LinearEquiv.ofLinearMap F L ?_ ?_⟩
    · apply LinearMap.ext
      intro u
      obtain ⟨z, rfl⟩ := qs u
      obtain ⟨w, hw, hl⟩ := hL z
      obtain ⟨v, hv, hf⟩ := hF w
      rw [LinearMap.comp_apply, hl, hf, LinearMap.id_apply]
      let T : ChainMap B b := {
        app m := (f m).comp (g m)
        aug r := (fa _).trans (ga r)
        comm m r := by simp only [LinearMap.comp_apply, fc, gc] }
      exact fixed G B b n bb be k0 kp q qk T
        (by simp only [T, LinearMap.comp_apply, fe, ge, implies_true]) z v (by rw [hv, hw]; rfl)
    · apply LinearMap.ext
      intro u
      obtain ⟨z, rfl⟩ := ps u
      obtain ⟨w, hw, hf⟩ := hF z
      obtain ⟨v, hv, hl⟩ := hL w
      rw [LinearMap.comp_apply, hf, hl, LinearMap.id_apply]
      let T : ChainMap A d := {
        app m := (g m).comp (f m)
        aug r := (ga _).trans (fa r)
        comm m r := by simp only [LinearMap.comp_apply, gc, fc] }
      exact fixed G A d n dd de h0 hp p pk T
        (by simp only [T, LinearMap.comp_apply, fe, ge, implies_true]) z v (by rw [hv, hw]; rfl)

end TopologyByExample.Copies
