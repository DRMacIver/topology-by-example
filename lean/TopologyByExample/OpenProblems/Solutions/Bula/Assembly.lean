/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Solutions.Bula.Layer
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Closed sections from a sequence of compatible covers

Property C gives a covering refinement with disjoint open sets at each level.
A locally finite shrinking of the total open cover leaves only finitely many
constraints at any point. Finite compatibility therefore gives a point of each
closed section over every point of the base.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Assemble disjoint closed subsets mapping onto the base using compatible
splittings at all finite stages. -/
theorem assemble [MetrizableSpace Y] (hf : Continuous f) (hc : Opit2Ch57To70.IsCSpace Y)
    (L : ℕ → Layer X Y) (hg : ∀ n, Good f L n) :
    ∃ F H : Set X, IsClosed F ∧ IsClosed H ∧ Disjoint F H ∧
      f '' F = univ ∧ f '' H = univ := by
  classical
  let _ := metrizableSpaceMetric Y
  let U (n : ℕ) := range (L n).base
  have hU (n : ℕ) : (∀ u ∈ U n, IsOpen u) ∧ ⋃₀ U n = univ := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨t,rfl⟩
      exact (L n).base_open t
    · exact (sUnion_range _).trans (L n).cover
  obtain ⟨W,hW,hcov⟩ := not_not.mp (hc U hU)
  let I := (n : ℕ) × W n
  let V (i : I) : Set Y := i.2.val
  have hsub (i : I) : ∃ t, V i ⊆ (L i.1).base t := by
    obtain ⟨_,⟨t,rfl⟩,hs⟩ := ((hW i.1).1 _ i.2.property).2
    exact ⟨t,hs⟩
  choose tag htag using hsub
  have hv : ⋃ i, V i = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨n,hy⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    obtain ⟨w,hw,hy⟩ := mem_sUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨n,⟨w,hw⟩⟩,hy⟩
  obtain ⟨O,ho,hO,hfin,hOV⟩ := precise_refinement V
    (fun i ↦ ((hW i.1).1 _ i.2.property).1) hv
  let key (i : I) : ℕ × Y := (i.1, tag i)
  let side (i : I) (c : Bool) := (L i.1).side (tag i) c
  let F (c : Bool) : Set X := ⋂ i, (f ⁻¹' O i)ᶜ ∪ closure (side i c)
  have hclosed (c : Bool) : IsClosed (F c) :=
    isClosed_iInter fun i ↦ ((ho i).preimage hf).isClosed_compl.union isClosed_closure
  have hdis : Disjoint (F false) (F true) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hO ▸ mem_univ (f x))
    exact disjoint_left.mp ((L i.1).apart (tag i))
      ((mem_iInter.mp hx i).resolve_left fun h ↦ h hi)
      ((mem_iInter.mp hy i).resolve_left fun h ↦ h hi)
  refine ⟨F false,F true,hclosed _,hclosed _,hdis,?_⟩
  suffices onto : ∀ c, f '' F c = univ from ⟨onto false,onto true⟩
  intro c
  apply eq_univ_of_forall
  intro y
  let S := (hfin.point_finite y).toFinset
  have hs (i : I) : i ∈ S ↔ y ∈ O i := Set.Finite.mem_toFinset _
  have huniq {i j : I} (hi : i ∈ S) (hj : j ∈ S) (he : i.1 = j.1) : i = j := by
    rcases i with ⟨n,⟨w,hw⟩⟩
    rcases j with ⟨m,⟨v,hv'⟩⟩
    dsimp only at he
    subst m
    have hyw : y ∈ w := hOV _ ((hs _).mp hi)
    have hyv : y ∈ v := hOV _ ((hs _).mp hj)
    have : w = v := by
      by_contra h
      exact disjoint_left.mp ((hW n).2 hw hv' h) hyw hyv
    subst v
    rfl
  let T := S.image key
  have hinj : Set.InjOn Prod.fst (↑T : Set (ℕ × Y)) := by
    intro a ha b hb he
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hb
    exact congrArg key (huniq hi hj he)
  have hbase (p) (hp : p ∈ T) : y ∈ closure ((L p.1).base p.2) := by
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hp
    exact subset_closure (htag i (hOV i ((hs i).mp hi)))
  obtain ⟨x,hxy,hx⟩ := hg (T.sup Prod.fst + 1) T
    (fun _ hp ↦ Nat.lt_succ_of_le (Finset.le_sup hp)) hinj y hbase c
  refine ⟨x,mem_iInter.mpr ?_,hxy⟩
  intro i
  by_cases hy : y ∈ O i
  · exact Or.inr (subset_closure (hx (key i) (Finset.mem_image_of_mem _ ((hs i).mpr hy))))
  · exact Or.inl (fun h ↦ hy (hxy ▸ h))

end TopologyByExample.OpenProblems.Solutions.Bula
