/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Sites.LeftExact
public import Mathlib.CategoryTheory.Sites.Subsheaf
public import TopologyByExample.Theorems.Condensed.Quasicompact
public import TopologyByExample.Theorems.Condensed.Yoneda

/-!
# Quasicompactness descends along epimorphisms

A family is jointly epimorphic only if its images locally cover every section.
This implies stability under pullback, which lets us descend quasicompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X T : CondensedSet.{u}} {ι : Type (u + 1)} {Y : ι → CondensedSet.{u}}
  {f : ∀ i, Y i ⟶ X}

/-- The union of the ranges of a jointly epimorphic family generates the entire sheaf. -/
theorem JointlyEpi.sheafify_iSup_range (hf : JointlyEpi f) :
    (⨆ i, Subfunctor.range (f i).hom).sheafify (coherentTopology CompHaus) = ⊤ := by
  let J := coherentTopology CompHaus.{u}
  let S := ⨆ i, Subfunctor.range (f i).hom
  let Z : CondensedSet.{u} := ⟨(S.sheafify J).toFunctor, by
    rw [isSheaf_iff_isSheaf_of_type]
    exact S.sheafify_isSheaf ((isSheaf_iff_isSheaf_of_type _ _).mp X.property)⟩
  let j : Z ⟶ X := ⟨(S.sheafify J).ι⟩
  have hj : Mono j := (sheafToPresheaf J _).mono_of_mono_map
    (inferInstanceAs (Mono (S.sheafify J).ι))
  have hj' : Epi j := by
    refine ⟨fun a b hab ↦ hf a b fun i ↦ ?_⟩
    have hi : Subfunctor.range (f i).hom ≤ S := le_iSup (fun i ↦ Subfunctor.range (f i).hom) i
    let g : Y i ⟶ Z := ⟨Subfunctor.lift (f i).hom (hi.trans (S.le_sheafify J))⟩
    rw [show f i = g ≫ j from rfl, Category.assoc, Category.assoc, hab]
  have : IsIso j := isIso_of_mono_of_epi j
  exact (S.sheafify J).eq_top_iff_isIso.mpr ((sheafToPresheaf J _).map_isIso j)

/-- Pullbacks of jointly epimorphic families of condensed sets are jointly epimorphic. -/
theorem JointlyEpi.pullback (hf : JointlyEpi f) (g : T ⟶ X) :
    JointlyEpi (Y := fun i ↦ Limits.pullback g (f i)) (fun i ↦ pullback.fst g (f i)) := by
  intro Z a b hab
  apply Condensed.hom_ext
  rintro ⟨K⟩
  ext t
  let S := ⨆ i, Subfunctor.range (f i).hom
  have ht : g.hom.app (op K) t ∈ (S.sheafify (coherentTopology CompHaus)).obj (op K) := by
    rw [hf.sheafify_iSup_range]
    trivial
  apply ((isSheaf_iff_isSheaf_of_type _ _).mp Z.property _ ht).isSeparatedFor.ext
  intro L e he
  change X.obj.map e.op (g.hom.app (op K) t) ∈ S.obj (op L) at he
  simp only [S, Subfunctor.iSup_obj, Set.mem_iUnion, Subfunctor.range_obj] at he
  obtain ⟨i, y, hy⟩ := he
  obtain ⟨p, hp⟩ := (homEquiv L T).surjective (T.obj.map e.op t)
  obtain ⟨q, hq⟩ := (homEquiv L (Y i)).surjective y
  have h : p ≫ g = q ≫ f i := by
    apply (homEquiv L X).injective
    rw [homEquiv_comp, homEquiv_comp, hp, hq, hy, g.hom.naturality_apply]
  have h' := congrArg (pullback.lift p q h ≫ ·) (hab i)
  rw [← Category.assoc, ← Category.assoc, pullback.lift_fst] at h'
  refine (a.hom.naturality_apply e.op t).symm.trans (Eq.trans ?_ (b.hom.naturality_apply e.op t))
  rw [← hp]
  exact congrArg (homEquiv L Z) h'

/-- An epimorphic image of a quasicompact condensed set is quasicompact. -/
theorem Quasicompact.of_epi (h : Quasicompact T) (g : T ⟶ X) [Epi g] :
    Quasicompact X := by
  intro ι Y f hf
  obtain ⟨s, hs⟩ := h ι (fun i ↦ pullback g (f i)) _ (hf.pullback g)
  refine ⟨s, fun {_} a b hab ↦ (cancel_epi g).mp (hs _ _ fun i ↦ ?_)⟩
  change pullback.fst g (f i.val) ≫ g ≫ a = pullback.fst g (f i.val) ≫ g ≫ b
  rw [pullback.condition_assoc, pullback.condition_assoc, hab i]

end TopologyByExample.CondensedTopology.Ordinary
