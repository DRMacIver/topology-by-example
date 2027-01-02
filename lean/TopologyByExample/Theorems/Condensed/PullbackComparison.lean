/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
public import TopologyByExample.Theorems.Condensed.PullbackSections

/-!
# Pullbacks of spaces under ordinary condensation

The pullback of two continuous maps is the locus in the product on which they agree.
This description commutes with taking sections on each compact Hausdorff test space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Ordinary condensation identifies a topological fiber product with the corresponding
pullback of condensed sets. -/
def pullbackIso (f : C(X, Z)) (g : C(Y, Z)) :
    obj {p : X × Y | f p.1 = g p.2} ≅ pullback (map f) (map g) := by
  let P : Set (X × Y) := {p | f p.1 = g p.2}
  let p : C(P, X) := ContinuousMap.fst.restrict P
  let q : C(P, Y) := ContinuousMap.snd.restrict P
  have h : map p ≫ map f = map q ≫ map g :=
    congrArg map (show f.comp p = g.comp q from ContinuousMap.ext fun a ↦ a.property)
  let e := pullback.lift (map p) (map q) h
  suffices IsIso e from asIso e
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  intro K
  rw [isIso_iff_bijective]
  let l := (pullback.fst (map f) (map g)).hom.app (op K)
  let r := (pullback.snd (map f) (map g)).hom.app (op K)
  have hl (x : (obj P).obj.obj (op K)) :
      l (e.hom.app (op K) x) = (map p).hom.app (op K) x :=
    congrArg (fun a : obj P ⟶ obj X ↦ a.hom.app (op K) x) (pullback.lift_fst _ _ h)
  have hr (x : (obj P).obj.obj (op K)) :
      r (e.hom.app (op K) x) = (map q).hom.app (op K) x :=
    congrArg (fun a : obj P ⟶ obj Y ↦ a.hom.app (op K) x) (pullback.lift_snd _ _ h)
  have hk := isPullback_app (map f) (map g) K
  change Function.Bijective (e.hom.app (op K))
  constructor
  · intro a b hab
    have h₁ := (hl a).symm.trans ((congrArg l hab).trans (hl b))
    have h₂ := (hr a).symm.trans ((congrArg r hab).trans (hr b))
    apply (sectionEquiv P K).symm.injective
    refine ContinuousMap.ext fun k ↦ Subtype.ext (Prod.ext ?_ ?_)
    · exact DFunLike.congr_fun (congrArg (sectionEquiv X K).symm h₁) k
    · exact DFunLike.congr_fun (congrArg (sectionEquiv Y K).symm h₂) k
  · intro a
    let x := (sectionEquiv X K).symm (l a)
    let y := (sectionEquiv Y K).symm (r a)
    have hxy : f.comp x = g.comp y :=
      congrArg (sectionEquiv Z K).symm (ConcreteCategory.congr_hom hk.w a)
    let b : C(K, P) := ⟨fun k ↦ ⟨(x k, y k), DFunLike.congr_fun hxy k⟩,
      (x.continuous.prodMk y.continuous).subtype_mk _⟩
    refine ⟨sectionEquiv P K b, Types.ext_of_isPullback hk ?_ ?_⟩
    · exact (hl _).trans ((sectionEquiv X K).apply_symm_apply (l a))
    · exact (hr _).trans ((sectionEquiv Y K).apply_symm_apply (r a))

/-- The first projection of the condensed pullback comes from the first coordinate. -/
theorem pullbackIso_hom_fst (f : C(X, Z)) (g : C(Y, Z)) :
    (pullbackIso f g).hom ≫ pullback.fst _ _ =
      map (ContinuousMap.fst.restrict {p : X × Y | f p.1 = g p.2}) :=
  pullback.lift_fst _ _ _

/-- The second projection of the condensed pullback comes from the second coordinate. -/
theorem pullbackIso_hom_snd (f : C(X, Z)) (g : C(Y, Z)) :
    (pullbackIso f g).hom ≫ pullback.snd _ _ =
      map (ContinuousMap.snd.restrict {p : X × Y | f p.1 = g p.2}) :=
  pullback.lift_snd _ _ _

end TopologyByExample.CondensedTopology.Ordinary
