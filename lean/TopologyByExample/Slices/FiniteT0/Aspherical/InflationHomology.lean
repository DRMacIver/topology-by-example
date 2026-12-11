/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RepresentationTheory.Homological.GroupHomology.Basic

/-!
# Rational homology ignores a finite direct factor

Inflating a rational representation of a group to its product with a finite
group preserves projectivity by averaging. Coinvariants of the inflated
representation agree with those of the original representation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Representation

namespace TopologyByExample

universe u

variable {G F : Type u} [Group G] [Group F]

private theorem inflation_projective [Finite F] (P : Rep.{u} ℚ G) [Projective P] :
    Projective (Rep.res (MonoidHom.fst G F) P) where
  factors {E B} f e he := by
    classical
    let : Fintype F := Fintype.ofFinite F
    let ι : G →* G × F := MonoidHom.inl G F
    let E₀ := Rep.res ι E
    let B₀ := Rep.res ι B
    let e₀ : E₀ ⟶ B₀ := Rep.resMap ι e
    let f₀ : P ⟶ B₀ := Rep.ofHom ⟨f.hom.toLinearMap, fun g ↦ f.hom.isIntertwining' (g, 1)⟩
    let : Epi e₀ := (Rep.epi_iff_surjective e₀).2 ((Rep.epi_iff_surjective e).1 he)
    obtain ⟨l, hl⟩ := Projective.factors f₀ e₀
    have heval (x : P) : e.hom (l.hom x) = f.hom x := by
      exact DFunLike.congr_fun (congrArg (fun m : P ⟶ B₀ ↦ m.hom) hl) x
    have hlG (g : G) (x : P) : l.hom (P.ρ g x) = E.ρ (g, 1) (l.hom x) :=
      Rep.hom_comm_apply l g x
    let avg : P →ₗ[ℚ] E :=
      (Fintype.card F : ℚ)⁻¹ • ∑ a : F, (E.ρ (1, a)).comp l.hom.toLinearMap
    have havg (x : P) : avg x = (Fintype.card F : ℚ)⁻¹ • ∑ a : F, E.ρ (1, a) (l.hom x) := by
      simp [avg, LinearMap.sum_apply]
    have hmix (a b : G × F) (y : E) : E.ρ a (E.ρ b y) = E.ρ (a * b) y := by
      rw [map_mul]
      rfl
    have havgρ (z : G × F) (x : P) : avg (P.ρ z.1 x) = E.ρ z (avg x) := by
      rw [havg, havg, map_smul, map_sum]
      congr 1
      simp only [hlG, hmix, Prod.mul_def, one_mul, mul_one]
      exact (Equiv.sum_comp (Equiv.mulLeft z.2) (fun a : F ↦ E.ρ (z.1, a) (l.hom x))).symm
    let L : Rep.res (MonoidHom.fst G F) P ⟶ E :=
      Rep.ofHom ⟨avg, fun g ↦ LinearMap.ext (havgρ g)⟩
    refine ⟨L, Rep.hom_ext (Representation.IntertwiningMap.ext ?_)⟩
    apply LinearMap.ext
    intro x
    change e.hom (avg x) = f.hom x
    rw [havg, map_smul, map_sum]
    have hf (a : F) : B.ρ (1, a) (f.hom x) = f.hom x := by
      have h := (Rep.hom_comm_apply f (1, a) x).symm
      change B.ρ (1, a) (f.hom x) = f.hom (P.ρ 1 x) at h
      simpa only [map_one, one_apply_eq_self] using h
    simp only [Rep.hom_comm_apply e, heval, hf,
      Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ,
      smul_smul]
    have hcard : (Fintype.card F : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    rw [inv_mul_cancel₀ hcard, one_smul]

local instance inflation_preservesProjective [Finite F] :
    (Rep.resFunctor.{u} (k := ℚ) (MonoidHom.fst G F)).PreservesProjectiveObjects :=
  ⟨fun _h ↦ inflation_projective _⟩

/-- A rational projective resolution inflates across projection away from a finite direct factor. -/
def inflateRationalResolution [Finite F] {V : Type u} [AddCommGroup V] [Module ℚ V]
    (P : ProjectiveResolution (Rep.trivial ℚ G V)) :
    ProjectiveResolution (Rep.trivial ℚ (G × F) V) := by
  exact (Rep.resFunctor (MonoidHom.fst G F)).mapProjectiveResolution P

private def inflationCoinvariantsHom (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) ⟶
      (Rep.coinvariantsFunctor ℚ G).obj P :=
  ModuleCat.ofHom (Representation.Coinvariants.lift _
    (Representation.Coinvariants.mk P.ρ) fun g ↦
      LinearMap.ext fun x ↦ Representation.Coinvariants.mk_self_apply _ g.1 x)

private def inflationCoinvariantsInv (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ G).obj P ⟶
      (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) :=
  ModuleCat.ofHom (Representation.Coinvariants.lift _
    (Representation.Coinvariants.mk (Rep.res (MonoidHom.fst G F) P).ρ) fun g ↦
      LinearMap.ext fun x ↦ Representation.Coinvariants.mk_self_apply _ (g, 1) x)

private def inflationCoinvariantsIso (P : Rep.{u} ℚ G) :
    (Rep.coinvariantsFunctor ℚ (G × F)).obj (Rep.res (MonoidHom.fst G F) P) ≅
      (Rep.coinvariantsFunctor ℚ G).obj P where
  hom := inflationCoinvariantsHom P
  inv := inflationCoinvariantsInv P
  hom_inv_id := by
    apply Rep.coinvariantsFunctor_hom_ext
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl
  inv_hom_id := by
    apply Rep.coinvariantsFunctor_hom_ext
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

/-- Taking coinvariants after inflation to a product gives the same functor as taking
coinvariants for the original group. -/
def inflationCoinvariantsNatIso :
    Rep.resFunctor (MonoidHom.fst G F) ⋙ Rep.coinvariantsFunctor ℚ (G × F) ≅
      Rep.coinvariantsFunctor ℚ G := by
  refine NatIso.ofComponents (fun P ↦ inflationCoinvariantsIso (F := F) P) (fun f ↦ ?_)
  apply Rep.coinvariantsFunctor_hom_ext
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

/-- The inflated rational resolution has the same coinvariant homology in each degree. -/
def inflateRationalResolutionHomologyIso [Finite F] {V : Type u}
    [AddCommGroup V] [Module ℚ V] (P : ProjectiveResolution (Rep.trivial ℚ G V)) (n : ℕ) :
    (((Rep.coinvariantsFunctor ℚ (G × F)).mapHomologicalComplex _).obj
      (inflateRationalResolution (F := F) P).complex).homology n ≅
      (((Rep.coinvariantsFunctor ℚ G).mapHomologicalComplex _).obj P.complex).homology n :=
  HomologicalComplex.homologyMapIso
    ((Functor.mapHomologicalComplexCompIso inflationCoinvariantsNatIso (ComplexShape.down ℕ)).app
      P.complex) n

end TopologyByExample
