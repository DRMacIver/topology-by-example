/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Basic
public import TopologyByExample.Theorems.ProjectiveTree.DenseGdelta
public import TopologyByExample.Theorems.ProjectiveTree.SplitOpen
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# Dense Gδ subsets and open sets with intersecting closures

A sequence of disjoint dense Gδ sets can be chosen separately
on each summand. The two disjoint open sets approaching a point
of one summand stay open in the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- A sequence of disjoint dense Gδ subsets of the entire sum. -/
theorem dense_gdelta :
    ∃ A : ℕ → Set P.SumSpace, (∀ n, Dense (A n) ∧ IsGδ (A n)) ∧
      Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
  choose D hd he using fun i ↦ (P.part i).dense_gdelta
  let A (n : ℕ) := {x : P.SumSpace | x.2 ∈ D x.1 n}
  refine ⟨A,fun n ↦ ⟨dense_iff_inter_open.mpr ?_,?_⟩,?_⟩
  · rintro U hu ⟨⟨i,x⟩,hx⟩
    obtain ⟨y,hy,hm⟩ := dense_iff_inter_open.mp (hd i n).1 _
      (isOpen_sigma_iff.mp hu i) ⟨x,hx⟩
    exact ⟨⟨i,y⟩,hy,hm⟩
  · choose U ho hu using fun i ↦ (hd i n).2.eq_iInter_nat
    let V (m : ℕ) := {x : P.SumSpace | x.2 ∈ U x.1 m}
    refine isGδ_iff_eq_iInter_nat.mpr ⟨V,fun m ↦ isOpen_sigma_iff.mpr fun i ↦ ho i m,?_⟩
    ext x
    change x.2 ∈ D x.1 n ↔ _
    rw [hu,mem_iInter,mem_iInter]
    rfl
  intro n m h
  exact disjoint_left.mpr fun x hx hy ↦ disjoint_left.mp (he x.1 h) hx hy

/-- The space is ω-resolvable. -/
theorem omega_resolvable : OmegaResolvableSpace P.SumSpace := by
  obtain ⟨A,ha,hd⟩ := P.dense_gdelta
  exact ⟨A,fun n ↦ (ha n).1,hd⟩

/-- The space is not weakly Volterra. -/
theorem not_weakly_volterra : ¬ WeaklyVolterraSpace P.SumSpace := by
  intro h
  obtain ⟨A,ha,hd⟩ := P.dense_gdelta
  obtain ⟨x,hx,hy⟩ := h _ _ (ha 0).1 (ha 0).2 (ha 1).1 (ha 1).2
  exact disjoint_left.mp (hd zero_ne_one) hx hy

/-- Disjoint open sets in a single summand already contradict
extremal disconnectedness. -/
theorem not_extremally_disconnected : ¬ ExtremallyDisconnected P.SumSpace := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty (P.X 0))
  obtain ⟨U,V,hu,hv,hd,hx,hy⟩ := (P.part 0).split_open x
  have hi := P.open_incl 0
  have hd' : Disjoint (P.incl 0 '' U) (P.incl 0 '' V) := by
    apply disjoint_left.mpr
    rintro _ ⟨y,hy,rfl⟩ ⟨z,hz,h⟩
    exact disjoint_left.mp hd hy (hi.injective h ▸ hz)
  have he := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hd' (hi.isOpenMap U hu) (hi.isOpenMap V hv)
  exact disjoint_left.mp he
    (image_closure_subset_closure_image hi.continuous (mem_image_of_mem _ hx))
    (image_closure_subset_closure_image hi.continuous (mem_image_of_mem _ hy))

end Family

end TopologyByExample.ProjectiveParity
