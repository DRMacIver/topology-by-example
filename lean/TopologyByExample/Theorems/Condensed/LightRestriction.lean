/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Light.TopComparison

/-!
# Restriction from compact Hausdorff to light profinite probes

The inclusion preserves finite coproducts, pullbacks and effective epimorphisms, so
restriction preserves coherent sheaves. A naturally equivalent small presheaf yields a
light condensed set without a universe increase.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Limits Opposite

namespace TopologyByExample.CondensedTopology.Ordinary

universe u v w

variable {A : Type w} [Category.{v} A]

/-- Restricting a condensed object to light profinite probes preserves descent. -/
theorem isSheaf_lightRestriction (X : Condensed.{u} A) :
    Presheaf.IsSheaf (coherentTopology LightProfinite.{u})
      (lightProfiniteToCompHaus.op ⋙ X.obj) := by
  have h := X.property
  rw [Presheaf.isSheaf_iff_preservesFiniteProducts_and_equalizerCondition] at h ⊢
  have := h.1
  have := preservesFiniteProducts_op lightProfiniteToCompHaus.{u}
  have : lightProfiniteToCompHaus.{u}.PreservesEffectiveEpis :=
    ⟨fun {_ _} f hf ↦ ((CompHaus.effectiveEpi_tfae _).out 1 3).mpr
      ((LightProfinite.effectiveEpi_iff_surjective f).mp hf)⟩
  exact ⟨inferInstance, @regularTopology.equalizerCondition_precomp_of_preservesPullback
    _ _ _ _ _ _ X.obj lightProfiniteToCompHaus (fun {_ _} _ _ ↦ inferInstance) inferInstance h.2⟩

/-- Restriction to light profinite probes with the original coefficient category. -/
def lightRestriction (A : Type w) [Category.{v} A] :
    Condensed.{u} A ⥤ LightCondensed.{u} A where
  obj X := ⟨_, isSheaf_lightRestriction X⟩
  map f := ⟨Functor.whiskerLeft lightProfiniteToCompHaus.op f.hom⟩

/-- A small model for the restriction of an ordinary condensed set is a light condensed set. -/
def toLightOfEquiv (X : CondensedSet.{u}) (P : LightProfinite.{u}ᵒᵖ ⥤ Type u)
    (e : ∀ K : LightProfinite.{u}, P.obj (op K) ≃ X.obj.obj (op (lightProfiniteToCompHaus.obj K)))
    (h : ∀ {K L : LightProfinite.{u}} (f : K ⟶ L) (s : P.obj (op L)),
      e K (P.map f.op s) = X.obj.map (lightProfiniteToCompHaus.map f).op (e L s)) :
    LightCondSet.{u} where
  obj := P
  property := by
    rw [isSheaf_iff_isSheaf_of_type]
    exact (Presieve.isSheaf_iff_of_nat_equiv
      (P₂ := lightProfiniteToCompHaus.op ⋙ X.obj) (fun {K} ↦ e K) (@h)).mpr
      ((isSheaf_iff_isSheaf_of_type _ _).mp (isSheaf_lightRestriction X))

end TopologyByExample.CondensedTopology.Ordinary
