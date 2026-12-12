/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Cover
public import TopologyByExample.OpenProblems.Solutions.Presentation.Cone
public import TopologyByExample.OpenProblems.Solutions.Presentation.Petals

/-!
# Numbered sheets on a presentation complex

A finite configuration over the target bouquet extends over the mapping cone
when continuous numberings on the closed squares have the prescribed ranges on
the attaching edges and matching data on the sides and top. Numberings need
only agree as unordered configurations on the attaching edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.Presentation

open Bouquet MapCone

private theorem petal_surjective (b : Bouquet Bool) : ∃ j t, petal j t = b := by
  cases b with
  | center => exact ⟨false, 0, petal_zero false⟩
  | pt j r =>
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    exact ⟨j, t, petal_of_mem_Ioo j r.property.1 r.property.2⟩

private theorem extend_faces {Z : Type*} (w : Bool → Path (center (ι := Bool)) center)
    (g : Bouquet Bool → Z) (H : Bool → I → I → Z)
    (h0 : ∀ j t, H j t 0 = g (w j t))
    (hs : ∀ j t, H j 0 t = H false 0 t ∧ H j 1 t = H false 0 t)
    (h1 : ∀ j t, H j t 1 = H false 0 1) :
    ∃ G : MapCone (relatorMap w) → Z, (∀ x, G (incl (relatorMap w) x) = g x) ∧
      ∀ j t u, G (cyl (relatorMap w) (petal j t, u)) = H j t u := by
  let k : Bouquet Bool → I → Z
    | Bouquet.center => H false 0
    | pt j r => H j ⟨r.val, r.property.1.le, r.property.2.le⟩
  have hk (j : Bool) (t u : I) : k (petal j t) u = H j t u := by
    rcases t.property.1.eq_or_lt with h | h
    · rw [show t = 0 from Subtype.ext h.symm, petal_zero]
      exact (hs j u).1.symm
    rcases t.property.2.eq_or_lt with h' | h'
    · rw [show t = 1 from Subtype.ext h', petal_one]
      exact (hs j u).2.symm
    rw [petal_of_mem_Ioo j h h']
  let f := relatorMap w
  refine ⟨fun z ↦ if height f z = 0 then g (proj f z)
    else if height f z = 1 then H false 0 1 else k (base f z) (height f z), ?_, ?_⟩
  · intro b
    simp [f]
  · intro j t u
    by_cases hu : u = 0
    · subst u
      simp [f, h0]
    by_cases hu' : u = 1
    · subst u
      simp [f, h1]
    simp [f, hu, hu', base_cyl (relatorMap w) (petal j t, u) hu hu', hk]

/-- Compatible numbered configurations on the edges and faces of the presentation
give a covering of the whole mapping cone. -/
theorem cover_cone {T L : Type} [TopologicalSpace T] [T2Space T] [Finite L]
    (w : Bool → Path (center (ι := Bool)) center) (s : Bouquet Bool → Set T)
    (edge : Bool → I → L → T) (face : Bool → I → I → L → T)
    (ec : ∀ j i, Continuous fun t ↦ edge j t i) (ei : ∀ j t, Injective (edge j t))
    (er : ∀ j t, range (edge j t) = s (petal j t))
    (fc : ∀ j i, Continuous fun x : I × I ↦ face j x.1 x.2 i)
    (fi : ∀ j t u, Injective (face j t u)) (bottom : ∀ j t, range (face j t 0) = s (w j t))
    (side : ∀ j t i, face j 0 t i = face false 0 t i ∧ face j 1 t i = face false 0 t i)
    (top : ∀ j t i, face j t 1 i = face false 0 1 i) :
    ∃ S : MapCone (relatorMap w) → Set T, IsCoveringMap (forget (s := S)) ∧
      (∀ x, S (incl (relatorMap w) x) = s x) ∧
      ∀ j t u i, face j t u i ∈ S (cyl (relatorMap w) (petal j t, u)) := by
  obtain ⟨S, hS, hF⟩ := extend_faces w s (fun j t u ↦ range (face j t u)) bottom
    (fun j t ↦ ⟨congrArg range (funext fun i ↦ (side j t i).1),
      congrArg range (funext fun i ↦ (side j t i).2)⟩)
    (fun j t ↦ congrArg range (funext (top j t)))
  refine ⟨S, ?_, hS, fun j t u i ↦ by rw [hF]; exact mem_range_self i⟩
  let f := relatorMap w
  let D := (Bool × I) ⊕ (Bool × I × I)
  let p : D → MapCone f := Sum.elim
    (fun y ↦ incl f (petal y.1 y.2))
    (fun y ↦ cyl f (petal y.1 y.2.1, y.2.2))
  let r : D → L → T := Sum.elim (fun y ↦ edge y.1 y.2) (fun y ↦ face y.1 y.2.1 y.2.2)
  have hp : Continuous p := continuous_sum_dom.mpr ⟨continuous_prod_of_discrete_left.mpr
    (fun j ↦ (continuous_incl f).comp (continuous_petal j)), continuous_prod_of_discrete_left.mpr
    (fun j ↦ (continuous_cyl f).comp
      (((continuous_petal j).comp continuous_fst).prodMk continuous_snd))⟩
  have hs : Surjective p := by
    intro z
    induction z using MapCone.inductionOn with
    | hi b =>
      obtain ⟨j, t, rfl⟩ := petal_surjective b
      exact ⟨.inl (j, t), rfl⟩
    | hc x =>
      obtain ⟨b, u⟩ := x
      obtain ⟨j, t, rfl⟩ := petal_surjective b
      exact ⟨.inr (j, t, u), rfl⟩
  apply covering_of_numbering S p hp hs r
  · exact fun i ↦ continuous_sum_dom.mpr
      ⟨continuous_prod_of_discrete_left.mpr fun j ↦ ec j i,
        continuous_prod_of_discrete_left.mpr fun j ↦ fc j i⟩
  · rintro (⟨j,t⟩ | ⟨j,t,u⟩)
    · exact ei j t
    · exact fi j t u
  · rintro (⟨j,t⟩ | ⟨j,t,u⟩)
    · exact (er j t).trans (hS _).symm
    · exact (hF j t u).symm

end TopologyByExample.Presentation
