/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Free
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Defs.Sequences
public import Mathlib.Topology.MetricSpace.Defs
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Sequences

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer011`

DAG-level domain-clustered bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0263/Outer.lean
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TbeOp0311/Embedding.lean
section _Consolidated_002

/-!
# Density and continuity of the inverse

The triangular equations recover each parameter continuously from the group
coordinates. To prove density, project the closure of the range to each initial
segment. Varying a single parameter shows that this projection contains full
fibers over its projection onto the preceding coordinates. Compactness then
handles arbitrary initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    {D : ∀ i, Set (M i)} {e : ∀ i, D i}
    (f : Param e → G) (s : ∀ i, C(Param e, M i))
    (h : ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val)

include hq h

private theorem embedding [WellFoundedLT I] [CompactSpace G] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : IsEmbedding f := by
  let b (g : G) (i : I) := q i g
  have hb := (continuous_pi hq).isClosedEmbedding (f := b) fun x y he =>
    hsep x y (congrFun he)
  have hf : Continuous f := by
    apply hb.isEmbedding.continuous_iff.mpr
    refine continuous_pi fun i => ?_
    change Continuous (fun p => q i (f p))
    simp only [h]
    exact ((s i).continuous.comp (continuous_truncate e i)).mul
      (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun p =>
    le_antisymm (map_le_iff_le_comap.mp (hf.tendsto p)) ?_
  let L := comap f (𝓝 (f p))
  have ht : Tendsto f L (𝓝 (f p)) := tendsto_comap
  have recover (i : I) : Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i)) := by
    refine wellFounded_lt.induction
      (C := fun i => Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i))) i ?_
    intro i ih
    have hr : Tendsto (truncate e i) L (𝓝 (truncate e i p)) := by
      rw [tendsto_subtype_rng, tendsto_pi_nhds]
      intro j
      by_cases hj : j < i
      · simpa [truncate, hj] using ih j hj
      · simpa [truncate, hj] using
          (show Tendsto (fun _ : Param e => e j) L (𝓝 (e j)) from tendsto_const_nhds)
    have hu := (((s i).continuous.tendsto _).comp hr).inv.mul (((hq i).tendsto _).comp ht)
    apply tendsto_subtype_rng.mpr
    simpa only [comp_apply, h, inv_mul_cancel_left] using hu
  exact tendsto_id'.mp (tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr recover))

variable [CompactSpace G]

private theorem shift [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (p : Param e) (i : I) (k : G) (hk : ∀ j < i, q j k = 1) :
    ∃ x ∈ closure (range f), ∀ j ≤ i, q j x = q j (f p * k) := by
  classical
  let A := {x | ∀ j < i, q j x = q j (f p)}
  have hA : IsClosed A := by
    simpa only [A, ofPred_forall] using
      isClosed_iInter fun j => isClosed_iInter fun _ : j < i =>
        isClosed_eq (hq j) (continuous_const (y := q j (f p)))
  let v := s i (truncate e i p)
  let T := q i '' (closure (range f) ∩ A)
  have hc : IsClosed T := ((isClosed_closure.inter hA).isCompact.image (hq i)).isClosed
  have hv : D i ⊆ (fun m => v * m) ⁻¹' T := by
    intro m hm
    let u := update p.val i (⟨m, hm⟩ : D i)
    have hu (j : I) (hj : j ≠ i) : u j = p.val j := update_of_ne hj _ _
    have hfin : {j | u j ≠ e j}.Finite := by
      refine (p.property.insert i).subset fun j hj => ?_
      by_cases he : j = i
      · exact Or.inl he
      · exact Or.inr (show p.val j ≠ e j by rwa [← hu j he])
    let t : Param e := ⟨u, hfin⟩
    have hr (j) (hj : j ≤ i) : truncate e j t = truncate e j p :=
      truncate_congr e j _ _ fun l hl => hu l (hl.trans_le hj).ne
    refine ⟨f t, ⟨subset_closure (mem_range_self t), ?_⟩, ?_⟩
    · intro j hj
      have he : t.val j = p.val j := hu j hj.ne
      rw [h, h, hr j hj.le, he]
    · have he : t.val i = ⟨m, hm⟩ := update_self ..
      rw [h, hr i le_rfl, he]
  have hw : (p.val i).val * q i k ∈ layer q i := by
    obtain ⟨g, hg, he⟩ := hsub i (p.val i).property
    refine ⟨g * k, fun j hj => ?_, by rw [map_mul, he]⟩
    rw [map_mul, hg j hj, hk j hj, one_mul]
  have ht : v * ((p.val i).val * q i k) ∈ T :=
    closure_minimal hv (hc.preimage (continuous_const.mul continuous_id)) (hd i hw)
  obtain ⟨x, ⟨hx, ha⟩, he⟩ := ht
  refine ⟨x, hx, fun j hj => ?_⟩
  rw [map_mul]
  rcases hj.eq_or_lt with rfl | hji
  · rw [he, h, mul_assoc]
  · rw [ha j hji, hk j hji, mul_one]

private theorem dense [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : Dense (range f) := by
  let K := closure (range f)
  have hK : IsCompact K := isClosed_closure.isCompact
  have hn : K.Nonempty := by
    let p : Param e := ⟨e, by simp⟩
    exact ⟨f p, subset_closure (mem_range_self p)⟩
  intro g
  have initial (i : I) : ∃ x ∈ K, ∀ j ≤ i, q j x = q j g := by
    refine wellFounded_lt.induction
      (C := fun i => ∃ x ∈ K, ∀ j ≤ i, q j x = q j g) i ?_
    intro i ih
    obtain ⟨y, hy, he⟩ := realize q hK hn hq (Iio i) (fun j => q j g)
      (fun j => by
        obtain ⟨x, hx, hx'⟩ := ih j j.property
        exact ⟨x, hx, fun l hl => hx' l hl⟩)
    let k := y⁻¹ * g
    have hk (j) (hj : j < i) : q j k = 1 := by
      have he' : q j y = q j g := he ⟨j, hj⟩
      simp [k, he']
    let b (x : G) (j : Iic i) := q j x
    have hb : Continuous b := continuous_pi fun j => hq j
    have hv : range f ⊆ (fun z => b (z * k)) ⁻¹' (b '' K) := by
      rintro _ ⟨p, rfl⟩
      obtain ⟨x, hx, hx'⟩ := shift q hq f s h hd hsub p i k hk
      exact ⟨x, hx, funext fun j => hx' j j.property⟩
    have ht : b (y * k) ∈ b '' K := closure_minimal hv
      ((hK.image hb).isClosed.preimage (hb.comp (continuous_id.mul continuous_const))) hy
    obtain ⟨x, hx, hx'⟩ := ht
    rw [show y * k = g by simp [k]] at hx'
    exact ⟨x, hx, fun j hj => congrFun hx' ⟨j, hj⟩⟩
  obtain ⟨x, hx, hx'⟩ := realize q hK hn hq univ (fun j => q j g) (fun i => by
    obtain ⟨x, hx, he⟩ := initial i
    exact ⟨x, hx, fun j hj => he j hj⟩)
  exact hsep x g (fun j => hx' ⟨j, mem_univ _⟩) ▸ hx

omit h in
/-- A compact group separated by continuous homomorphisms to compact metric
groups has a dense Fréchet–Urysohn subspace. -/
theorem frechet_of_coordinates [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, CompactSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  have hD (i : I) : ∃ D : Set (M i), D.Countable ∧ 1 ∈ D ∧
      D ⊆ layer q i ∧ layer q i ⊆ closure D := by
    obtain ⟨U, hu, hd⟩ := exists_countable_dense (layer q i)
    refine ⟨insert 1 (Subtype.val '' U), (hu.image _).insert _, mem_insert _ _, ?_, ?_⟩
    · rintro _ (rfl | ⟨a, -, rfl⟩)
      · exact ⟨1, fun j _ => map_one _, map_one _⟩
      · exact a.property
    · intro a ha
      apply closure_mono (subset_insert _ _)
      exact image_closure_subset_closure_image continuous_subtypeVal
        ⟨⟨a, ha⟩, hd _, rfl⟩
  choose D hc he hsub hd using hD
  let e (i : I) : D i := ⟨1, he i⟩
  let : ∀ i, Countable (D i) := fun i => (hc i).to_subtype
  obtain ⟨u, t, hu⟩ := triangular q hq D e hsub
  have hEmb := embedding q hq u t hu hsep
  exact ⟨range u, dense q hq u t hu hd hsub hsep,
    hEmb.toHomeomorph.symm.isInducing.frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end

end _Consolidated_002

-- Source: TbeOp2435/Construction.lean
section _Consolidated_003

/-!
# Shakhmatov's dense subgroup of a symmetric group whose countable subsets are discrete

This file carries out, for `κ = ω₁`, the construction in §3 of D. Shakhmatov, *Convergent
sequences in minimal groups* (arXiv:0901.0175): a subgroup `Γ` of `Equiv.Perm X`, dense in the
topology of pointwise convergence, in which every countable subset is discrete.

Let `W` be the initial ordinal of `ℵ₁`, viewed as a type. The set `X` is the disjoint union of
copies of the free group `FreeGroup ℕ`, one layer for each `γ : W`. A generator is a pair
`(α, s)` of `α : W` and a finite set `s` of pairs of points in the layers below `α`; for each
layer `γ ≥ α` the countably many generators with first coordinate `≤ γ` are numbered injectively
by `j γ`. The permutation `f (α, s)` acts below `α` as a fixed permutation of the lower layers
extending the partial map `s` (when one exists), and on each layer `γ ≥ α` as left
multiplication by the free generator `j γ (α, s)`. The group `Γ` is generated by these
permutations.

Compared with Shakhmatov's text, we use the alphabet `ℕ` in every layer (rather than the ordinal
`γ`), and we index generators directly by finite partial maps (rather than enumerating finitary
permutations by ordinals below `α`); the arguments are those of his Claims 2–6.

* Claim 2 (`thetaLe_apply_layer`): a word in generators with first coordinate `≤ γ` acts on the
  layer `γ` as left multiplication by its image under `J γ = FreeGroup.map (j γ)`.
* Claims 3–4 (`eq_of_apply_base_eq`): on the subgroup `Γ γ` generated by these generators, the map
  `g ↦ g (γ, 1)` is injective, since `J γ` is injective.
* Claim 5 (`exists_le_rangeLe`): every countable subset of `Γ` lies in some `Γ γ`.
* Claim 6 (`isPointwiseDense_gamma`): `Γ` is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Equiv Equiv.Perm
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

/-! ### The index type `W = ω₁` -/

/-- The initial ordinal of `ℵ₁`, as a type. -/
abbrev W : Type := (Cardinal.aleph.{0} 1).ord.ToType

/-- Each initial segment of `W` is countable. -/
theorem countable_Iio (w : W) : (Iio w).Countable := by
  have h : #(Iio w) < #W :=
    Cardinal.mk_Iio_lt w (by rw [Cardinal.mk_ord_toType, Ordinal.type_toType])
  rw [Cardinal.mk_ord_toType, Cardinal.lt_aleph_one_iff] at h
  exact Cardinal.le_aleph0_iff_set_countable.1 h

theorem countable_Iic (w : W) : (Iic w).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio w).insert w

/-- `W` is uncountable. -/
theorem not_countable_W : ¬ Countable W := by
  intro h
  have := Cardinal.mk_le_aleph0 (α := W)
  rw [Cardinal.mk_ord_toType] at this
  exact (not_le.2 Cardinal.aleph0_lt_aleph_one) this

/-- A countable subset of `W` is strictly bounded above. -/
theorem exists_gt_of_countable {s : Set W} (hs : s.Countable) : ∃ a, ∀ x ∈ s, x < a := by
  by_contra! H
  apply not_countable_W
  rw [← countable_univ_iff]
  refine (hs.biUnion fun x _ => countable_Iic x).mono fun y _ => ?_
  obtain ⟨x, hx, hxy⟩ := H y
  exact mem_biUnion hx hxy

instance : Nonempty W := ⟨Classical.choice (by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_W inferInstance)⟩

/-! ### The space `X` and the generators -/

/-- The underlying set: one copy of `FreeGroup ℕ` for each `γ : W`. -/
abbrev X : Type := Σ _ : W, FreeGroup ℕ

/-- The points in the layers below `α`. -/
abbrev Below (α : W) : Type := {x : X // x.1 < α}

instance (α : W) : Countable (Below α) := by
  have : Countable (Iio α) := (countable_Iio α).to_subtype
  let e : Below α → Σ γ : Iio α, FreeGroup ℕ := fun x => ⟨⟨x.val.1, x.property⟩, x.val.2⟩
  refine Function.Injective.countable (f := e) ?_
  rintro ⟨⟨γ, v⟩, hγ⟩ ⟨⟨γ', v'⟩, hγ'⟩ h
  simp only [e, Sigma.mk.inj_iff] at h
  obtain ⟨h1, h2⟩ := h
  cases congrArg Subtype.val h1
  cases eq_of_heq h2
  rfl

instance : Infinite X :=
  Infinite.of_injective (fun v : FreeGroup ℕ => (⟨Classical.arbitrary W, v⟩ : X))
  fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.1 h).2

/-- The generators: a stage `α` and a finite partial map on the layers below `α`. -/
abbrev Gen : Type := Σ α : W, Finset (Below α × Below α)

/-- The generators with stage at most `γ`. -/
abbrev GenLe (γ : W) : Type := {g : Gen // g.1 ≤ γ}

instance (γ : W) : Countable (GenLe γ) := by
  have : Countable (Iic γ) := (countable_Iic γ).to_subtype
  let e : GenLe γ → Σ α : Iic γ, Finset (Below α × Below α) :=
    fun g => ⟨⟨g.val.1, g.property⟩, g.val.2⟩
  refine Function.Injective.countable (f := e) ?_
  rintro ⟨⟨α, s⟩, hα⟩ ⟨⟨α', s'⟩, hα'⟩ h
  simp only [e, Sigma.mk.inj_iff] at h
  obtain ⟨h1, h2⟩ := h
  cases congrArg Subtype.val h1
  cases eq_of_heq h2
  rfl

/-- An injective numbering of the generators with stage at most `γ`. -/
def j (γ : W) : GenLe γ → ℕ := Classical.choose (exists_injective_nat (GenLe γ))

theorem j_injective (γ : W) : Function.Injective (j γ) :=
  Classical.choose_spec (exists_injective_nat (GenLe γ))

open scoped Classical in
/-- A permutation of the lower layers extending the finite partial map `s`, if there is one. -/
def ext (α : W) (s : Finset (Below α × Below α)) : Perm (Below α) :=
  if h : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2 then Classical.choose h else 1

theorem ext_spec {α : W} {s : Finset (Below α × Below α)}
    (h : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2) : ∀ q ∈ s, ext α s q.1 = q.2 := by
  classical
  unfold ext
  split_ifs
  exact Classical.choose_spec h

/-- The layer part of a generator: left multiplication by `j γ g` on each layer `γ ≥ g.1`. -/
def layerPerm (g : Gen) : Perm X :=
  Equiv.sigmaCongrRight fun γ =>
    if h : g.1 ≤ γ then Equiv.mulLeft (FreeGroup.of (j γ ⟨g, h⟩)) else Equiv.refl _

theorem layerPerm_apply_of_le (g : Gen) {γ : W} (h : g.1 ≤ γ) (v : FreeGroup ℕ) :
    layerPerm g ⟨γ, v⟩ = ⟨γ, FreeGroup.of (j γ ⟨g, h⟩) * v⟩ := by
  simp [layerPerm, h]

theorem layerPerm_apply_of_lt (g : Gen) {γ : W} (h : γ < g.1) (v : FreeGroup ℕ) :
    layerPerm g ⟨γ, v⟩ = ⟨γ, v⟩ := by
  simp [layerPerm, not_le.2 h]

/-- The permutation of `X` attached to a generator. -/
def f (g : Gen) : Perm X := ofSubtype (ext g.1 g.2) * layerPerm g

theorem f_apply_of_le (g : Gen) {γ : W} (h : g.1 ≤ γ) (v : FreeGroup ℕ) :
    f g ⟨γ, v⟩ = ⟨γ, FreeGroup.of (j γ ⟨g, h⟩) * v⟩ := by
  rw [f, Perm.coe_mul, Function.comp_apply, layerPerm_apply_of_le g h]
  exact ofSubtype_apply_of_not_mem _ (not_lt.2 h)

theorem f_apply_of_lt (g : Gen) (x : Below g.1) : f g x = ext g.1 g.2 x := by
  obtain ⟨⟨γ, v⟩, hγ⟩ := x
  rw [f, Perm.coe_mul, Function.comp_apply, layerPerm_apply_of_lt g hγ]
  exact ofSubtype_apply_of_mem (p := fun x : X => x.1 < g.1) (a := ⟨γ, v⟩) _ hγ

/-- The homomorphism from the free group on the generators. -/
def theta : FreeGroup Gen →* Perm X := FreeGroup.lift f

/-- The group `Γ` generated by the permutations `f g`. -/
def gamma : Subgroup (Perm X) := theta.range

/-- The homomorphism from the free group on the generators with stage at most `γ`. -/
def thetaLe (γ : W) : FreeGroup (GenLe γ) →* Perm X := FreeGroup.lift fun g => f g.val

/-- The image `Γ γ` of `thetaLe γ`. -/
def rangeLe (γ : W) : Subgroup (Perm X) := (thetaLe γ).range

/-- The numbering of free generators on the layer `γ`, as a homomorphism of free groups. -/
def J (γ : W) : FreeGroup (GenLe γ) →* FreeGroup ℕ := FreeGroup.map (j γ)

theorem J_injective (γ : W) : Function.Injective (J γ) := FreeGroup.map_injective (j_injective γ)

/-- **Claim 2.** A word in generators of stage `≤ γ` acts on the layer `γ` by left
multiplication by its image under `J γ`. -/
theorem thetaLe_apply_layer (γ : W) (w : FreeGroup (GenLe γ)) (v : FreeGroup ℕ) :
    thetaLe γ w ⟨γ, v⟩ = ⟨γ, J γ w * v⟩ := by
  induction w using FreeGroup.induction_on generalizing v with
  | one => simp
  | of g =>
    rw [thetaLe, FreeGroup.lift_apply_of, J, FreeGroup.map.of, f_apply_of_le g.val g.property]
  | inv_of g ih =>
    rw [map_inv, Perm.inv_eq_iff_eq, ih, map_inv, mul_inv_cancel_left]
  | mul a b iha ihb =>
    rw [map_mul, Perm.coe_mul, Function.comp_apply, ihb, iha, map_mul, mul_assoc]

/-- **Claims 3–4.** On `Γ γ`, the map `g ↦ g (γ, 1)` is injective. -/
theorem eq_of_apply_base_eq {γ : W} {p q : Perm X} (hp : p ∈ rangeLe γ) (hq : q ∈ rangeLe γ)
    (h : p ⟨γ, 1⟩ = q ⟨γ, 1⟩) : p = q := by
  obtain ⟨a, rfl⟩ := hp
  obtain ⟨b, rfl⟩ := hq
  rw [thetaLe_apply_layer, thetaLe_apply_layer] at h
  simp only [mul_one, Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
  rw [J_injective γ h]

theorem rangeLe_mono {γ γ' : W} (h : γ ≤ γ') : rangeLe γ ≤ rangeLe γ' := by
  rintro _ ⟨a, rfl⟩
  refine ⟨FreeGroup.map (fun g : GenLe γ => (⟨g.val, g.property.trans h⟩ : GenLe γ')) a, ?_⟩
  change ((thetaLe γ').comp (FreeGroup.map _)) a = thetaLe γ a
  congr 1
  exact FreeGroup.ext_hom _ _ fun g => by simp [thetaLe]

theorem rangeLe_le_gamma (γ : W) : rangeLe γ ≤ gamma := by
  rintro _ ⟨a, rfl⟩
  refine ⟨FreeGroup.map Subtype.val a, ?_⟩
  change (theta.comp (FreeGroup.map _)) a = thetaLe γ a
  congr 1
  exact FreeGroup.ext_hom _ _ fun g => by simp [theta, thetaLe]

/-- Every element of `Γ` lies in some `Γ γ`. -/
theorem exists_mem_rangeLe {p : Perm X} (hp : p ∈ gamma) : ∃ γ, p ∈ rangeLe γ := by
  obtain ⟨w, rfl⟩ := hp
  induction w using FreeGroup.induction_on with
  | one => exact ⟨Classical.arbitrary W, Subgroup.one_mem _⟩
  | of g => exact ⟨g.1, FreeGroup.of ⟨g, le_rfl⟩, by simp [theta, thetaLe]⟩
  | inv_of g ih =>
    obtain ⟨γ, hγ⟩ := ih
    exact ⟨γ, by rw [map_inv]; exact Subgroup.inv_mem _ hγ⟩
  | mul a b iha ihb =>
    obtain ⟨γ, hγ⟩ := iha
    obtain ⟨γ', hγ'⟩ := ihb
    refine ⟨max γ γ', ?_⟩
    rw [map_mul]
    exact Subgroup.mul_mem _ (rangeLe_mono (le_max_left _ _) hγ)
      (rangeLe_mono (le_max_right _ _) hγ')

/-- **Claim 5.** Every countable subset of `Γ` lies in some `Γ γ`. -/
theorem exists_le_rangeLe {D : Set (Perm X)} (hD : D.Countable) (hDΓ : D ⊆ gamma) :
    ∃ γ, D ⊆ rangeLe γ := by
  choose! c hc using fun p (hp : p ∈ D) => exists_mem_rangeLe (hDΓ hp)
  obtain ⟨a, ha⟩ := exists_gt_of_countable (hD.image c)
  exact ⟨a, fun p hp => rangeLe_mono (ha _ (mem_image_of_mem c hp)).le (hc p hp)⟩

/-! ### Density -/

/-- A finite partial injection extends to a permutation. -/
theorem exists_perm_eqOn {Y : Type*} (A : Finset Y) (φ : Y → Y) (hφ : InjOn φ A) :
    ∃ h : Perm Y, ∀ y ∈ A, h y = φ y := by
  classical
  let e : {y // y ∈ A} ≃ {y // y ∈ A.image φ} :=
    Equiv.ofBijective (fun y => ⟨φ y.val, Finset.mem_image_of_mem φ y.property⟩) (by
      constructor
      · intro y z hyz
        exact Subtype.ext (hφ y.property z.property (congrArg Subtype.val hyz))
      · rintro ⟨y, hy⟩
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨⟨x, hx⟩, rfl⟩)
  exact ⟨e.extendSubtype, fun y hy => extendSubtype_apply_of_mem e y hy⟩

/-- **Claim 6.** The group `Γ` is dense in the pointwise topology. -/
theorem isPointwiseDense_gamma : IsPointwiseDense gamma := by
  classical
  intro p F
  obtain ⟨α, hα⟩ := exists_gt_of_countable
    (Finset.countable_toSet ((F ∪ F.image p).image fun x : X => x.1))
  have hF : ∀ x ∈ F, x.1 < α := fun x hx =>
    hα _ (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_union_left _ hx)))
  have hpF : ∀ x ∈ F, (p x).1 < α := fun x hx => hα _ (Finset.mem_coe.2
    (Finset.mem_image_of_mem (fun x : X => x.1)
      (Finset.mem_union_right _ (Finset.mem_image_of_mem p hx))))
  let A : Finset (Below α) := F.subtype fun x => x.1 < α
  let φ : Below α → Below α := fun y => if h : (p y).1 < α then ⟨p y, h⟩ else y
  have hφ : ∀ y (hy : y ∈ A), φ y = ⟨p y, hpF y (Finset.mem_subtype.1 hy)⟩ := by
    intro y hy
    simp [φ, hpF y (Finset.mem_subtype.1 hy)]
  have hinj : InjOn φ A := by
    intro y hy z hz hyz
    rw [hφ y hy, hφ z hz] at hyz
    exact Subtype.ext (p.injective (congrArg Subtype.val hyz))
  let s : Finset (Below α × Below α) := A.image fun y => (y, φ y)
  have hs : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2 := by
    obtain ⟨h, hh⟩ := exists_perm_eqOn A φ hinj
    refine ⟨h, fun q hq => ?_⟩
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hq
    exact hh y hy
  refine ⟨f ⟨α, s⟩, ⟨FreeGroup.of ⟨α, s⟩, FreeGroup.lift_apply_of⟩, fun x hx => ?_⟩
  have hxA : (⟨x, hF x hx⟩ : Below α) ∈ A := Finset.mem_subtype.2 hx
  have := ext_spec hs (⟨x, hF x hx⟩, φ ⟨x, hF x hx⟩) (Finset.mem_image_of_mem _ hxA)
  rw [show x = ((⟨x, hF x hx⟩ : Below α) : X) from rfl, f_apply_of_lt ⟨α, s⟩ ⟨x, hF x hx⟩]
  change ((ext α s ⟨x, hF x hx⟩ : Below α) : X) = p x
  rw [this, hφ _ hxA]

/-- The group `Γ` is infinite. -/
theorem infinite_gamma : Infinite gamma := by
  classical
  let x₀ : X := ⟨Classical.arbitrary W, 1⟩
  have key : ∀ y : X, ∃ g ∈ gamma, g x₀ = y := fun y => by
    obtain ⟨g, hg, hgF⟩ := isPointwiseDense_gamma (swap x₀ y) {x₀}
    exact ⟨g, hg, by simpa using hgF x₀ (Finset.mem_singleton_self x₀)⟩
  choose c hc hcy using key
  refine Infinite.of_injective (fun y => (⟨c y, hc y⟩ : gamma)) fun y z hyz => ?_
  have := congrArg (fun g : gamma => (g : Perm X) x₀) hyz
  simp only at this
  rwa [hcy, hcy] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end

end _Consolidated_003
