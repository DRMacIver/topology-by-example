/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0263.Cut

/-!
# Closure-preserving outer bases in an M₁-space

We prove the outer-base theorem of T. Mizokami (*On closed subsets of M₁-spaces*,
Topology and its Applications 141 (2004), 197–206), also stated in G. Gruenhage,
*Are stratifiable spaces M₁?*, Theorem 1.4. Cut the levels of a given base
down to open neighborhoods of the closed set so that, away from the closed set,
only finitely many levels matter locally. Each cut preserves closure preservation
by the trace construction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- At a point one neighborhood detects which members of a closure-preserving
family can be met. -/
theorem cp_neighborhood {B : ι → Set X} (h : IsClosurePreserving B) (x : X) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ i, (W ∩ B i).Nonempty → x ∈ closure (B i) := by
  let J := {i | x ∉ closure (B i)}
  refine ⟨(⋃ i ∈ J, closure (B i))ᶜ, (closed_subunion h J).isOpen_compl, ?_, ?_⟩
  · intro hx
    obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp hx
    exact hi hx'
  · rintro i ⟨y, hy, hyi⟩
    by_contra hx
    exact hy (mem_iUnion₂.mpr ⟨i, hx, subset_closure hyi⟩)

/-- The converse of `cp_neighborhood`. -/
theorem cp_of_neighborhood {B : ι → Set X}
    (h : ∀ x, ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ i, (W ∩ B i).Nonempty → x ∈ closure (B i)) :
    IsClosurePreserving B := by
  apply cp_of_subset
  intro J x hx
  obtain ⟨W, hw, hxw, hd⟩ := h x
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx W hw hxw
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hy'
  exact mem_iUnion₂.mpr ⟨i, hi, hd i ⟨y, hy, hyi⟩⟩

/-- Combine basic sets from any levels into neighborhoods of `F`, assuming that
away from `F` each point has a neighborhood avoiding all sufficiently high levels. -/
theorem cp_of_cut_levels {F : Set X} {I : ℕ → Type*} {B : ∀ n, I n → Set X}
    (hcp : ∀ n, IsClosurePreserving (B n))
    (hfin : ∀ x ∉ F, ∃ m W, IsOpen W ∧ x ∈ W ∧ ∀ n ≥ m, ∀ i, W ⊆ (B n i)ᶜ)
    {H : ι → Set X} (hF : ∀ j, F ⊆ H j)
    (hb : ∀ j, ∀ x ∈ H j, ∃ n i, x ∈ B n i ∧ B n i ⊆ H j) :
    IsClosurePreserving H := by
  apply cp_of_neighborhood
  intro x
  by_cases hx : x ∈ F
  · exact ⟨univ, isOpen_univ, mem_univ x, fun j _ => subset_closure (hF j hx)⟩
  obtain ⟨m, V, hv, hxv, htail⟩ := hfin x hx
  choose W hw hxw hdet using fun n => cp_neighborhood (hcp n) x
  refine ⟨V ∩ ⋂ n ∈ Iic m, W n,
    hv.inter ((finite_Iic m).isOpen_biInter fun n _ => hw n),
    ⟨hxv, mem_iInter₂.mpr fun n _ => hxw n⟩, ?_⟩
  rintro j ⟨y, ⟨hyv, hyw⟩, hy⟩
  obtain ⟨n, i, hyi, hi⟩ := hb j y hy
  rcases le_total n m with hnm | hmn
  · exact closure_mono hi (hdet n i ⟨y, mem_iInter₂.mp hyw n hnm, hyi⟩)
  · exact (htail n hmn i hyv hyi).elim

/-- Open neighborhoods of `F` within the prescribed open set `W`. -/
abbrev Outer (F W : Set X) := {U : Set X // IsOpen U ∧ F ⊆ U ∧ U ⊆ W}

/-- Mizokami's outer-base theorem. Each open neighborhood can be refined to another
one, with all the refinements together closure-preserving. The optional upper bound
`W` permits use on one level of a discrete network. -/
theorem cp_outer_base (h : IsM1Space X) {F : Set X} (hf : IsClosed F) (W : Set X) :
    ∃ H : Outer F W → Set X, IsClosurePreserving H ∧
      ∀ U, IsOpen (H U) ∧ F ⊆ H U ∧ H U ⊆ U.val := by
  obtain ⟨S⟩ := stratification_of_m1 h
  obtain ⟨_, _, I, B, hcp, hb⟩ := h
  have hsep (n : ℕ) : F ⊆ (closure (S.s n Fᶜ))ᶜ :=
    subset_compl_comm.mpr (S.small n _)
  choose V hv hfv hvs hc using fun n =>
    exists_cp_cut S (hcp n) hf isClosed_closure.isOpen_compl (hsep n)
  let C (n : ℕ) (i : I n) := V n ∩ B n i
  let H (U : Outer F W) := ⋃ n, ⋃ i ∈ {i | B n i ⊆ U.val}, C n i
  have hfc (U : Outer F W) : F ⊆ H U := by
    intro x hx
    obtain ⟨T, ht, hxT, htU⟩ := hb.exists_subset_of_mem_open (U.property.2.1 hx) U.property.1
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp ht
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, htU, hfv n hx, hxT⟩⟩
  refine ⟨H, cp_of_cut_levels (B := C) hc ?_ hfc ?_, ?_⟩
  · intro x hx
    obtain ⟨m, hm⟩ := S.cover hf.isOpen_compl hx
    refine ⟨m, S.s m Fᶜ, S.isOpen _ _, hm, ?_⟩
    intro n hmn i y hy hyi
    exact hvs n hyi.1 (subset_closure (S.mono hmn Subset.rfl hy))
  · intro U x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hn
    exact ⟨n, i, hxi, fun _ hy => mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hi, hy⟩⟩⟩
  · intro U
    refine ⟨isOpen_iUnion fun n => isOpen_biUnion fun i _ => (hv n).inter ?_, hfc U,
      iUnion_subset fun n => iUnion₂_subset fun i hi => inter_subset_right.trans hi⟩
    exact hb.isOpen (mem_iUnion.mpr ⟨n, i, rfl⟩)

/-- A discrete closed family admits discrete open expansions. First use disjoint
expansions, then shrink their union about the closed union of the original family. -/
theorem discrete_expansion (h : IsM1Space X) {F : ι → Set X} (hf : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) :
    ∃ W : ι → Set X, IsDiscreteFamily W ∧ ∀ i, IsOpen (W i) ∧ F i ⊆ W i := by
  obtain ⟨S⟩ := stratification_of_m1 h
  have hu (i : ι) : F i ⊆ (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ := by
    intro x hx hx'
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx'
    obtain ⟨U, _, hxu, he⟩ := hd x
    exact hj (he j i ⟨x, hxu, hxj⟩ ⟨x, hxu, hx⟩)
  let U (i : ι) := (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ
  let O (i : ι) := S.expand (F i) (U i)
  have ho (i : ι) : IsOpen (O i) := S.isOpen_expand _ _
  have hfo (i : ι) : F i ⊆ O i :=
    S.subset_expand (closed_union_of_discrete hd hf _).isOpen_compl (hu i)
  have hdis (i j : ι) (x : X) (hxi : x ∈ O i) (hxj : x ∈ O j) : i = j := by
    by_contra hij
    have hsub (k l : ι) (hkl : k ≠ l) : U k ⊆ (F l)ᶜ :=
      fun _ hx hy => hx (mem_iUnion₂.mpr ⟨l, Ne.symm hkl, hy⟩)
    exact disjoint_left.mp (S.disjoint_expand (hf i) (hf j) (hsub i j hij)
      (hsub j i (Ne.symm hij))) hxi hxj
  let V := S.expand (⋃ i, F i) (⋃ i, O i)
  have hvo : closure V ⊆ ⋃ i, O i := by
    have hfc : IsClosed (⋃ i, F i) := by
      simpa using closed_union_of_discrete hd hf univ
    refine (S.closure_expand_subset _ _).trans (union_subset Subset.rfl ?_)
    rw [hfc.closure_eq]
    exact iUnion_mono hfo
  have hfv : (⋃ i, F i) ⊆ V := S.subset_expand (isOpen_iUnion ho) (iUnion_mono hfo)
  refine ⟨fun i => O i ∩ V, ?_, fun i => ⟨(ho i).inter (S.isOpen_expand _ _),
    subset_inter (hfo i) ((subset_iUnion F i).trans hfv)⟩⟩
  intro x
  by_cases hx : x ∈ closure V
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hvo hx)
    refine ⟨O k, ho k, hk, ?_⟩
    rintro i j ⟨y, hy, hyi, _⟩ ⟨z, hz, hzj, _⟩
    exact (hdis i k y hyi hy).trans (hdis k j z hz hzj)
  · refine ⟨(closure V)ᶜ, isClosed_closure.isOpen_compl, hx, ?_⟩
    rintro i j ⟨y, hy, _, hyv⟩ _
    exact (hy (subset_closure hyv)).elim

/-- Closure preservation of families combined within a discrete expansion. -/
theorem cp_sigma {W : ι → Set X} (hd : IsDiscreteFamily W)
    {I : ι → Type*} {B : ∀ i, I i → Set X}
    (h : ∀ i, IsClosurePreserving (B i)) (hsub : ∀ i j, B i j ⊆ W i) :
    IsClosurePreserving (fun p : Σ i, I i => B p.1 p.2) := by
  apply cp_of_neighborhood
  intro x
  obtain ⟨V, hv, hxv, hu⟩ := hd x
  by_cases ht : ∃ i, (V ∩ W i).Nonempty
  · obtain ⟨i, hi⟩ := ht
    obtain ⟨U, hu', hxu, hcp⟩ := cp_neighborhood (h i) x
    refine ⟨V ∩ U, hv.inter hu', ⟨hxv, hxu⟩, ?_⟩
    rintro ⟨j, k⟩ ⟨y, ⟨hy, hy'⟩, hyk⟩
    have he := hu i j hi ⟨y, hy, hsub j k hyk⟩
    subst j
    exact hcp k ⟨y, hy', hyk⟩
  · refine ⟨V, hv, hxv, ?_⟩
    rintro ⟨j, k⟩ ⟨y, hy, hyk⟩
    exact (ht ⟨j, y, hy, hsub j k hyk⟩).elim

universe u

/-- All neighborhoods needed for one discrete family of closed sets can be refined
simultaneously by a single closure-preserving family. -/
theorem discrete_outer_base {Z : Type u} [TopologicalSpace Z] {I : Type u}
    (h : IsM1Space Z) {F : I → Set Z} (hf : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) :
    ∃ (J : Type u) (B : J → Set Z), IsClosurePreserving B ∧ (∀ j, IsOpen (B j)) ∧
      ∀ i V, IsOpen V → F i ⊆ V → ∃ j, F i ⊆ B j ∧ B j ⊆ V := by
  obtain ⟨W, hw, he⟩ := discrete_expansion h hf hd
  choose H hc ht using fun i => cp_outer_base h (hf i) (W i)
  refine ⟨Σ i, Outer (F i) (W i), fun p => H p.1 p.2, cp_sigma hw hc ?_,
    fun p => (ht p.1 p.2).1, ?_⟩
  · exact fun i U => (ht i U).2.2.trans U.property.2.2
  · intro i V hv hfv
    let U : Outer (F i) (W i) := ⟨V ∩ W i, hv.inter (he i).1,
      subset_inter hfv (he i).2, inter_subset_right⟩
    exact ⟨⟨i, U⟩, (ht i U).2.1, (ht i U).2.2.trans inter_subset_left⟩

end TopologyByExample.OpenProblems.Op0263
