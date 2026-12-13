/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.AsphericalUnionAmalgam
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Gluing group-valued functors on finite spaces

A functor from the fundamental groupoid to a group is determined by its
values on comparable pairs. On an open cover every chain lies in a single
piece, so compatible labellings glue and still satisfy the triangle law.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath Wedge.IsOpenWedge

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {G : Type} [Group G]

private def label (F : FundamentalGroupoid X ⥤ SingleObj G) : Edge X → G :=
  fun e ↦ F.map (chartArrow e.val.1 (le_of_lt e.property) le_rfl)

private theorem triangle (F : FundamentalGroupoid X ⥤ SingleObj G) : IsCocycle (label F) := by
  intro a b c hab hbc
  unfold label
  rw [← SingleObj.comp_as_mul, ← F.map_comp, chartArrow_of_le hab.le hbc.le le_rfl,
    chartArrow_comp]

private theorem recover (F : FundamentalGroupoid X ⥤ SingleObj G) :
    holonomy (triangle F) = F := by
  have down (i z : X) (h : i ≤ z) : eps (label F) i z =
      (F.map (chartArrow i h le_rfl) : G) := by
    rcases h.eq_or_lt with rfl | h
    · rw [eps_self, chartArrow_self, F.map_id]
      rfl
    rw [eps_of_lt _ h]
    rfl
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i)
    isOpen_Ici' EdgePath.iUnion_Ici
  intro i x y γ hγ
  have hx : i ≤ x := hγ ⟨0, γ.source⟩
  have hy : i ≤ y := hγ ⟨1, γ.target⟩
  rw [holonomy_map_fromPath _ γ i hγ, fromPath_eq_chartArrow i γ hγ, down i x hx, down i y hy,
    ← SingleObj.inv_as_inv, ← Functor.map_inv, ← SingleObj.comp_as_mul,
    ← F.map_comp, inv_chartArrow, chartArrow_comp]

/-- Inclusion of a smaller subspace into a larger one. -/
@[expose] def submap {A B : Set X} (h : A ⊆ B) : C(A, B) :=
  ⟨Set.inclusion h, continuous_subtypeVal.subtype_mk _⟩

private theorem sub_label {A B : Set X} (h : A ⊆ B)
    (F : FundamentalGroupoid B ⥤ SingleObj G) (x y : A) (hxy : x < y) :
    label (FundamentalGroupoid.map (submap h) ⋙ F) ⟨(x, y), hxy⟩ =
      label F ⟨(Set.inclusion h x, Set.inclusion h y), hxy⟩ := by
  let p := chartPath x hxy.le (le_refl x)
  have hp : range (p.map (submap h).continuous) ⊆ Ici (Set.inclusion h x) := by
    rintro _ ⟨t, rfl⟩
    exact range_chartPath_subset x hxy.le le_rfl ⟨t, rfl⟩
  exact congrArg (fun q ↦ (F.map q : G)) (fromPath_eq_chartArrow _ _ hp)

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
private theorem restrict_apply (S : Set X) (L : Edge X → G) (x y : S) (h : x < y) :
    restrictLabel S L ⟨(x, y), h⟩ = L ⟨(x.val, y.val), h⟩ := by
  rw [← eps_of_lt (restrictLabel S L) h, eps_restrictLabel,
    eps_of_lt _ (show x.val < y.val from h)]

theorem glue_functors {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (F : FundamentalGroupoid U ⥤ SingleObj G) (D : FundamentalGroupoid V ⥤ SingleObj G)
    (agree : FundamentalGroupoid.map (submap (inter_subset_left (s := U) (t := V))) ⋙ F =
      FundamentalGroupoid.map (submap inter_subset_right) ⋙ D) :
    ∃ (L : Edge X → G) (hL : IsCocycle L),
      holonomy (isCocycle_restrictLabel hL U) = F ∧
      holonomy (isCocycle_restrictLabel hL V) = D := by
  classical
  have up := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
  have vp := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
  have cover (x : X) : x ∈ U ∨ x ∈ V := show x ∈ U ∪ V from hc.symm ▸ mem_univ x
  let L : Edge X → G := fun e ↦
    if h : e.val.1 ∈ U then
      label F ⟨(⟨_, h⟩, ⟨_, up e.property.le h⟩), e.property⟩
    else
      let k := (cover _).resolve_left h
      label D ⟨(⟨_, k⟩, ⟨_, vp e.property.le k⟩), e.property⟩
  have lf : restrictLabel U L = label F := by
    apply funext
    rintro ⟨⟨x, y⟩, h⟩
    simp only [restrict_apply, L, dite_eq_left x.property]
  have ld : restrictLabel V L = label D := by
    apply funext
    rintro ⟨⟨x, y⟩, h⟩
    by_cases hx : x.val ∈ U
    · let a : ↥(U ∩ V) := ⟨x.val, hx, x.property⟩
      let b : ↥(U ∩ V) := ⟨y.val, up h.le hx, y.property⟩
      simp only [restrict_apply, L, dite_eq_left hx]
      have eq := congrArg (fun H ↦ label H ⟨(a, b), h⟩) agree
      rw [sub_label, sub_label] at eq
      exact eq
    · simp only [restrict_apply, L, dite_eq_right hx]
  have hL : IsCocycle L := by
    intro a b c hab hbc
    rcases cover a with h | h
    · have t : IsCocycle (restrictLabel U L) := lf.symm ▸ triangle F
      simpa only [restrict_apply] using t ⟨a, h⟩ ⟨b, up hab.le h⟩
        ⟨c, up (hab.trans hbc).le h⟩ hab hbc
    · have t : IsCocycle (restrictLabel V L) := ld.symm ▸ triangle D
      simpa only [restrict_apply] using t ⟨a, h⟩ ⟨b, vp hab.le h⟩
        ⟨c, vp (hab.trans hbc).le h⟩ hab hbc
  exact ⟨L, hL, (holonomy_congr lf _ (triangle F)).trans (recover F),
    (holonomy_congr ld _ (triangle D)).trans (recover D)⟩

assert_standard_axioms glue_functors

end TopologyByExample.AsphericalUnion
