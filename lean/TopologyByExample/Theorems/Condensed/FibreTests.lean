/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.CompactRepresentables
import Mathlib.CategoryTheory.Sites.RegularEpi

/-!
# Uniform descent from categorical compactness

Fix a compact Hausdorff cover of an ordinary condensed space. Consider a family of functions
on the covering space indexed by a filter. Suppose each pair of compact Hausdorff probes
with the same projection eventually has equal composites with these functions.
If the condensed space is finitely presentable, the functions eventually agree on all
fibres at once. We use the filtered colimit given by restricting indiscrete function
spaces to successively smaller members of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open CategoryTheory Limits Opposite Filter

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {I K X : Type u} [TopologicalSpace K] [TopologicalSpace X]

namespace UniformDescent

private structure Stage (l : Filter I) : Type (u + 1) where
  carrier : Set I
  mem : carrier ∈ l

variable (l : Filter I)

private instance : Preorder (Stage l) where
  le s t := t.carrier ⊆ s.carrier
  le_refl _ := Set.Subset.rfl
  le_trans _ _ _ h g := g.trans h

private def first : Stage l := ⟨Set.univ, univ_mem⟩

private instance : IsFiltered (Stage l) where
  nonempty := ⟨first l⟩
  cocone_objs a b :=
    ⟨⟨a.carrier ∩ b.carrier, inter_mem a.mem b.mem⟩,
      homOfLE Set.inter_subset_left, homOfLE Set.inter_subset_right, trivial⟩
  cocone_maps _ b _ _ := ⟨b, 𝟙 _, Subsingleton.elim _ _⟩

private def Colors {l : Filter I} (s : Stage l) := s.carrier → Bool

private instance {l : Filter I} (s : Stage l) : TopologicalSpace (Colors s) := ⊤

private def restrict {l : Filter I} {s t : Stage l} (e : s ⟶ t) : C(Colors s, Colors t) :=
  ⟨fun (f : s.carrier → Bool) (i : t.carrier) ↦ f ⟨i.val, leOfHom e i.property⟩, continuous_top⟩

private noncomputable def diagram : Stage l ⥤ CondensedSet.{u} where
  obj s := obj (Colors s)
  map e := map (restrict e)
  map_id _ := rfl
  map_comp _ _ := rfl

private def color (f : K → I → Bool) : C(K, Colors (first l)) :=
  ⟨fun k (i : (first l).carrier) ↦ f k i.val, continuous_top⟩

private theorem agree (q : C(K, X)) (f : K → I → Bool)
    (hf : ∀ (S : CompHaus.{u}) (a b : C(S, K)), q.comp a = q.comp b →
      ∀ᶠ i in l, ∀ s, f (a s) i = f (b s) i)
    {Z : CondensedSet.{u}} (g h : Z ⟶ obj K) (he : g ≫ map q = h ≫ map q) :
    g ≫ map (color l f) ≫ colimit.ι (diagram l) (first l) =
      h ≫ map (color l f) ≫ colimit.ι (diagram l) (first l) := by
  apply Condensed.hom_ext
  rintro ⟨S⟩
  ext z
  let a := (sectionEquiv K S).symm (g.hom.app (op S) z)
  let b := (sectionEquiv K S).symm (h.hom.app (op S) z)
  have hab : q.comp a = q.comp b :=
    congrArg (fun m : Z ⟶ obj X ↦ (sectionEquiv X S).symm (m.hom.app (op S) z)) he
  let t : Stage l := ⟨_, hf S a b hab⟩
  let e : first l ⟶ t := homOfLE (Set.subset_univ _)
  have ht : (restrict e).comp ((color l f).comp a) =
      (restrict e).comp ((color l f).comp b) := by
    apply ContinuousMap.ext
    intro s
    exact funext fun i : t.carrier ↦ i.property s
  rw [← colimit.w (diagram l) e]
  exact congrArg (fun v : C(S, Colors t) ↦
    (colimit.ι (diagram l) t).hom.app (op S) (sectionEquiv _ S v)) ht

private theorem factor_stage {A B : CondensedSet.{u}}
    [IsFinitelyPresentable.{u + 1} A] [IsFinitelyPresentable.{u + 1} B] (q : A ⟶ B) [Epi q]
    {J : Type (u + 1)} [SmallCategory J] [IsFiltered J] (D : J ⥤ CondensedSet.{u})
    (s : J) (f : A ⟶ D.obj s)
    (hf : ∀ {Z : CondensedSet.{u}} (g h : Z ⟶ A), g ≫ q = h ≫ q →
      g ≫ f ≫ colimit.ι D s = h ≫ f ≫ colimit.ι D s) :
    ∃ (t : J) (e : s ⟶ t) (d : B ⟶ D.obj t), q ≫ d = f ≫ D.map e := by
  have : EffectiveEpi q := (isRegularEpi_iff_effectiveEpi _).mp
    (IsRegularEpiCategory.regularEpiOfEpi q)
  let w := f ≫ colimit.ι D s
  let d := EffectiveEpi.desc q w hf
  obtain ⟨j, g, hg⟩ := IsFinitelyPresentable.exists_hom_of_isColimit (colimit.isColimit D) d
  have eq : (q ≫ g) ≫ colimit.ι D j = w := by
    rw [Category.assoc]
    exact (congrArg (q ≫ ·) hg).trans (EffectiveEpi.fac q w hf)
  obtain ⟨t, u, v, ht⟩ := IsFinitelyPresentable.exists_eq_of_isColimit (colimit.isColimit D)
    (q ≫ g) f eq
  exact ⟨t, v, g ≫ D.map u, (Category.assoc _ _ _).symm.trans ht⟩

private theorem agree_fibres {Y : Type u} [TopologicalSpace Y]
    (q : C(K, X)) (f : C(K, Y)) (d : obj X ⟶ obj Y) (h : map q ≫ d = map f)
    (a b : K) (hab : q a = q b) : f a = f b := by
  apply (pointEquiv Y).injective
  change (map f).hom.app _ (point a) = (map f).hom.app _ (point b)
  rw [← h]
  exact congrArg (fun x : X ↦ d.hom.app _ (point x)) hab

end UniformDescent

open UniformDescent

/-- Suppose a compact Hausdorff cover induces an epimorphism onto a finitely presentable
condensed set. If functions on the cover eventually agree on each compact Hausdorff
family of pairs in common fibres, they eventually agree on all such pairs at once. -/
public theorem eventually_constant_on_fibres [CompactSpace K] [T2Space K]
    [IsFinitelyPresentable.{u + 1} (obj X)] (q : C(K, X)) [Epi (map q)]
    (l : Filter I) (f : K → I → Bool)
    (hf : ∀ (S : CompHaus.{u}) (a b : C(S, K)), q.comp a = q.comp b →
      ∀ᶠ i in l, ∀ s, f (a s) i = f (b s) i) :
    ∀ᶠ i in l, ∀ a b, q a = q b → f a i = f b i := by
  have := isFinitelyPresentable_obj K
  obtain ⟨t, e, d, h⟩ := factor_stage (map q) (diagram l) (first l)
    (map (color l f)) (agree l q f hf)
  refine eventually_of_mem t.mem fun i hi a b hab ↦ ?_
  have he := agree_fibres q ((restrict e).comp (color l f)) d h a b hab
  exact congrFun he ⟨i, hi⟩

end TopologyByExample.CondensedTopology.Ordinary
