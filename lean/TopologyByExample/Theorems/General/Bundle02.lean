/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Analysis.LocallyConvex.WithSeminorms
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Int.Interval
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Topology.Algebra.Constructions
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Perfect
import Mathlib.Topology.Separation.Basic
import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle04
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.General.Bundle02`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DenseSubspaces
section _Consolidated_001

/-!
# Two properties inherited by dense subspaces

The countable chain condition and extremal disconnectedness pass to dense
subspaces. Open extensions of disjoint relative open sets remain disjoint,
since an open intersection would meet the dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The countable chain condition passes to a dense subspace. -/
theorem ccc_of_isDenseInducing (hf : IsDenseInducing f)
    (hY : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  choose U hU hpre using fun s : S ↦ hf.isInducing.isOpen_iff.1 (hS s.val s.property).1
  have hne (s : S) : (U s).Nonempty := by
    obtain ⟨x, hx⟩ := (hS s.val s.property).2
    exact ⟨f x, by simpa only [← hpre s, mem_preimage] using hx⟩
  have hinj : Function.Injective U := by
    intro s t he
    apply Subtype.ext
    rw [← hpre s, ← hpre t, he]
  have hdisj : Pairwise (fun s t : S ↦ Disjoint (U s) (U t)) := by
    intro s t hst
    apply disjoint_iff_inter_eq_empty.2
    apply eq_empty_iff_forall_notMem.2
    intro y hy
    obtain ⟨x, hx⟩ := hf.dense.exists_mem_open ((hU s).inter (hU t)) ⟨y, hy⟩
    exact disjoint_left.1 (hd s.property t.property (fun h ↦ hst (Subtype.ext h)))
      (by simpa only [← hpre s, id_eq, mem_preimage] using hx.1)
      (by simpa only [← hpre t, id_eq, mem_preimage] using hx.2)
  have hc := hY (range U) (by
    rintro _ ⟨s, rfl⟩
    exact ⟨hU s, hne s⟩) (by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact hdisj (fun he ↦ hst (he ▸ rfl)))
  have hc' : (univ : Set S).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hc)
  have : Countable S := countable_univ_iff.1 hc'
  exact to_countable S

/-- Extremal disconnectedness passes to a dense subspace. -/
theorem extremallyDisconnected_of_isDenseInducing (hf : IsDenseInducing f)
    [ExtremallyDisconnected Y] : ExtremallyDisconnected X where
  open_closure U hU := by
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
    have he : closure (f '' (f ⁻¹' V)) = closure V := by
      apply le_antisymm (closure_mono (image_preimage_subset _ _))
      exact closure_minimal (hf.dense.subset_closure_image_preimage_of_isOpen hV) isClosed_closure
    rw [hf.isInducing.closure_eq_preimage_closure_image, he]
    exact (ExtremallyDisconnected.open_closure V hV).preimage hf.continuous

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DenseTranslates
section _Consolidated_002

/-!
# Disjoint open sets with dense unions of finitely many translates

Call an open set large if finitely many right translates have dense union.
In an infinite Hausdorff group with continuous right translations, a large open
set U contains two disjoint large open sets. Indeed, choose a finite set K of
nonidentity elements such that a dense set of points returns to U under some
right translation from K. Take a maximal open subset A of U disjoint from all
its K-translates. Maximality makes A large, and the union of those translates
intersected with U gives the second large open set.

As a consequence, a meagre Hausdorff group with continuous right translations is the
product `A · C` of a nowhere dense set `A` and a countable set `C`. Finitely many
translations send pieces of a dense open set `W n` into `V n`. To pack a meagre cover
into the disjoint open sets `V n`, include the complement of `W (n + 1)` in the `n`-th
piece too; a point that is missed must already lie outside `W 0`. Reversing the
multiplication gives the form `C · A` when left translations are continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Function
open scoped Pointwise

namespace TopologyByExample.DenseTranslates

variable {G : Type*} [Group G] [TopologicalSpace G]

private def Large (U : Set G) : Prop :=
  IsOpen U ∧ ∃ F : Set G, F.Finite ∧
    ∀ O : Set G, IsOpen O → O.Nonempty → ∃ x ∈ O, ∃ f ∈ F, x * f ∈ U

private def Avoids (K A : Set G) : Prop :=
  ∀ x ∈ A, ∀ k ∈ K, x * k ∉ A

private theorem maximal_open (K U : Set G) :
    ∃ A, Maximal (fun A ↦ IsOpen A ∧ A ⊆ U ∧ Avoids K A) A := by
  apply zorn_le₀ {A | IsOpen A ∧ A ⊆ U ∧ Avoids K A}
  intro c hc hchain
  refine ⟨⋃₀ c, ⟨isOpen_sUnion fun V hv ↦ (hc hv).1,
    sUnion_subset fun V hv ↦ (hc hv).2.1, ?_⟩, fun V hv ↦ subset_sUnion_of_mem hv⟩
  intro x hx k hk hy
  obtain ⟨P, hp, hxp⟩ := mem_sUnion.mp hx
  obtain ⟨Q, hq, hyq⟩ := mem_sUnion.mp hy
  rcases hchain.total hp hq with hpq | hqp
  · exact (hc hq).2.2 _ (hpq hxp) _ hk hyq
  · exact (hc hp).2.2 _ hxp _ hk (hqp hyq)

variable [T2Space G] (h : ∀ g : G, Continuous (fun x : G ↦ x * g))

include h in
private theorem small_open {K : Set G} (hK : K.Finite) (h1 : 1 ∉ K) (x : G) :
    ∃ V : Set G, IsOpen V ∧ x ∈ V ∧ Avoids K V := by
  have := hK.to_subtype
  have hne (k : K) : x ≠ x * k.val := fun he ↦
    h1 ((mul_left_cancel ((mul_one x).trans he)).symm ▸ k.property)
  choose P Q hp hq hxp hxq hd using fun k ↦ t2_separation (hne k)
  refine ⟨⋂ k : K, P k ∩ (fun y ↦ y * k.val) ⁻¹' Q k,
    isOpen_iInter_of_finite fun k ↦ (hp k).inter ((hq k).preimage (h _)),
    mem_iInter.mpr fun k ↦ ⟨hxp k, hxq k⟩, ?_⟩
  intro y hy k hk hz
  exact disjoint_left.mp (hd ⟨k, hk⟩)
    (mem_iInter.mp hz ⟨k, hk⟩).1 (mem_iInter.mp hy ⟨k, hk⟩).2

include h in
private theorem maximal_large {K U A : Set G} (hK : K.Finite) (h1 : 1 ∉ K)
    (hu : Large U) (ha : Maximal (fun A ↦ IsOpen A ∧ A ⊆ U ∧ Avoids K A) A) :
    Large A := by
  obtain ⟨hU, F, hF, hd⟩ := hu
  let L := insert 1 (K ∪ (fun k ↦ k⁻¹) '' K)
  have hl : L.Finite := (hK.union (hK.image _)).insert _
  refine ⟨ha.1.1, F * L, hF.mul hl, ?_⟩
  intro O ho hne
  obtain ⟨x, hx, f, hf, hxf⟩ := hd O ho hne
  obtain ⟨V, hv, hxv, hav⟩ := small_open h hK h1 (x * f)
  let W := (V ∩ U) ∩ (fun y ↦ y * f⁻¹) ⁻¹' O
  have hw : IsOpen W := (hv.inter hU).inter (ho.preimage (h _))
  have hxw : x * f ∈ W := ⟨⟨hxv, hxf⟩, by simpa using hx⟩
  by_contra hno
  have avoid (y : G) (hy : y ∈ W) (k : G) (hk : k ∈ L) : y * k ∉ A := by
    intro hay
    exact hno ⟨y * f⁻¹, hy.2, f * k, mem_mul.mpr ⟨f, hf, k, hk, rfl⟩,
      by simpa [← mul_assoc] using hay⟩
  have hnew : Avoids K (A ∪ W) := by
    intro y hy k hk hz
    rcases hy with hy | hy <;> rcases hz with hz | hz
    · exact ha.1.2.2 _ hy _ hk hz
    · exact avoid _ hz k⁻¹ (Or.inr (Or.inr ⟨k, hk, rfl⟩)) (by simpa using hy)
    · exact avoid _ hy k (Or.inr (Or.inl hk)) hz
    · exact hav _ hy.1.1 _ hk hz.1.1
  have hsub : A ∪ W ⊆ A := ha.2
    ⟨ha.1.1.union hw, union_subset ha.1.2.1 (fun _ hy ↦ hy.1.2), hnew⟩ subset_union_left
  exact avoid _ hxw 1 (mem_insert _ _) (by simpa using hsub (Or.inr hxw))

include h in
private theorem split [Infinite G] {U : Set G} (hu : Large U) :
    ∃ A B : Set G, Large A ∧ Large B ∧ A ⊆ U ∧ B ⊆ U ∧ Disjoint A B := by
  obtain ⟨F, hF, hd⟩ := hu.2
  obtain ⟨s, hs⟩ := (hF.image (fun f ↦ f⁻¹)).exists_notMem
  let K := (fun f ↦ s * f) '' F
  have hK : K.Finite := hF.image _
  have h1 : 1 ∉ K := by
    rintro ⟨f, hf, he⟩
    exact hs ⟨f, hf, (eq_inv_of_mul_eq_one_left he).symm⟩
  obtain ⟨A, ha⟩ := maximal_open K U
  have hA := maximal_large h hK h1 hu ha
  let B := U ∩ ⋃ k ∈ K, (fun x ↦ x * k⁻¹) ⁻¹' A
  refine ⟨A, B, hA, ?_, ha.1.2.1, inter_subset_left, ?_⟩
  · obtain ⟨E, hE, hdA⟩ := hA.2
    refine ⟨hu.1.inter (isOpen_biUnion fun k _ ↦ hA.1.preimage (h _)), E * K, hE.mul hK, ?_⟩
    intro O ho hne
    obtain ⟨x, hx, e, he, hxe⟩ := hdA O ho hne
    let W := (fun y ↦ y * (e * s)⁻¹) ⁻¹' (O ∩ (fun z ↦ z * e) ⁻¹' A)
    have hw : IsOpen W := (ho.inter (hA.1.preimage (h _))).preimage (h _)
    have hxw : x * (e * s) ∈ W := by
      change x * (e * s) * (e * s)⁻¹ ∈ O ∩ (fun z ↦ z * e) ⁻¹' A
      rw [mul_inv_cancel_right]
      exact ⟨hx, hxe⟩
    obtain ⟨y, hy, f, hf, hyf⟩ := hd W hw ⟨_, hxw⟩
    have hk : s * f ∈ K := ⟨f, hf, rfl⟩
    refine ⟨y * (e * s)⁻¹, hy.1, e * (s * f), mem_mul.mpr ⟨e, he, _, hk, rfl⟩, ?_⟩
    refine ⟨by simpa [← mul_assoc] using hyf,
      mem_iUnion₂.mpr ⟨s * f, hk, ?_⟩⟩
    change y * (e * s)⁻¹ * (e * (s * f)) * (s * f)⁻¹ ∈ A
    rw [← mul_assoc, mul_inv_cancel_right]
    exact hy.2
  · apply disjoint_left.mpr
    intro x hx hxb
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hxb.2
    exact ha.1.2.2 _ hxk k hk (by simpa using hx)

/-- In an infinite Hausdorff group with continuous right translations there are
pairwise disjoint open sets, each with a dense union of finitely many translates. -/
public theorem exists_disjoint_large (G : Type*) [Group G] [TopologicalSpace G] [T2Space G]
    [Infinite G] (h : ∀ g : G, Continuous (fun x : G ↦ x * g)) :
    ∃ (V : ℕ → Set G) (F : ℕ → Set G), (∀ n, IsOpen (V n)) ∧ Pairwise (Disjoint on V) ∧
      (∀ n, (F n).Finite ∧ Dense (⋃ f ∈ F n, {x : G | x * f ∈ V n})) := by
  have start : Large (univ : Set G) := by
    refine ⟨isOpen_univ, {1}, finite_singleton _, ?_⟩
    rintro O _ ⟨x, hx⟩
    exact ⟨x, hx, 1, mem_singleton _, mem_univ _⟩
  let S := {U : Set G // Large U}
  have step (U : S) : ∃ A B : S, A.val ⊆ U.val ∧ B.val ⊆ U.val ∧ Disjoint A.val B.val := by
    obtain ⟨A, B, ha, hb, hau, hbu, hd⟩ := split h U.property
    exact ⟨⟨A, ha⟩, ⟨B, hb⟩, hau, hbu, hd⟩
  choose a b ha hb hd using step
  let u : ℕ → S := Nat.rec ⟨univ, start⟩ fun _ s ↦ b s
  have hu : Antitone (fun i ↦ (u i).val) := antitone_nat_of_succ_le fun i ↦ hb _
  let V (i : ℕ) := (a (u i)).val
  have hV (i : ℕ) : Large (V i) := (a (u i)).property
  have sep {i j : ℕ} (hij : i < j) : Disjoint (V i) (V j) :=
    (hd (u i)).mono_right ((ha (u j)).trans (hu (Nat.succ_le_of_lt hij)))
  choose F hF hf using fun i ↦ (hV i).2
  refine ⟨V, F, fun i ↦ (hV i).1, fun i j hij ↦ ?_, fun i ↦ ⟨hF i, ?_⟩⟩
  · exact (lt_or_gt_of_ne hij).elim sep fun hji ↦ (sep hji).symm
  · rw [dense_iff_inter_open]
    intro O ho hne
    obtain ⟨x, hx, f, hf, hxf⟩ := hf i O ho hne
    exact ⟨x, hx, mem_iUnion₂.mpr ⟨f, hf, hxf⟩⟩

end TopologyByExample.DenseTranslates

namespace TopologyByExample.DenseTranslates

open Topology MulOpposite

/-- Nowhere dense pieces in pairwise disjoint open sets have nowhere dense union. -/
public theorem isNowhereDense_iUnion_inter {X : Type*} [TopologicalSpace X] (V B : ℕ → Set X)
    (ho : ∀ n, IsOpen (V n)) (hd : Pairwise (Disjoint on V))
    (hn : ∀ n, IsNowhereDense (B n)) :
    IsNowhereDense (⋃ n, V n ∩ B n) := by
  let A := ⋃ n, V n ∩ B n
  rw [isNowhereDense_iff_forall_notMem_nhds]
  intro x hx hcl
  obtain ⟨n, hv, hb⟩ := mem_iUnion.mp hx
  have hsub : A ⊆ (V n)ᶜ ∪ B n := by
    intro y hy
    obtain ⟨m, hm, hbm⟩ := mem_iUnion.mp hy
    by_cases h : m = n
    · exact .inr (h ▸ hbm)
    exact .inl fun h' ↦ disjoint_left.mp (hd h) hm h'
  have hdense := closure_mono hsub
  rw [closure_union, (ho n).isClosed_compl.closure_eq] at hdense
  apply isNowhereDense_iff_forall_notMem_nhds.mp (hn n) x hb
  filter_upwards [hcl, (ho n).mem_nhds hv] with y hy hyv
  exact (hdense hy).resolve_left fun h ↦ h hyv

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A meagre Hausdorff group with continuous right translations is the product `A · C` of a
nowhere dense set `A` and a countable set `C`. -/
public theorem exists_isNowhereDense_countable_mul_eq [T2Space G]
    (h : ∀ g : G, Continuous (fun x : G ↦ x * g)) (hm : IsMeagre (univ : Set G)) :
    ∃ A C : Set G, IsNowhereDense A ∧ C.Countable ∧ ∀ x : G, ∃ a ∈ A, ∃ c ∈ C, x = a * c := by
  obtain ⟨S, hs, hc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨s, hs', h1⟩ := mem_sUnion.mp (hcov (mem_univ (1 : G)))
  obtain ⟨A, rfl⟩ := hc.exists_eq_range ⟨s, hs'⟩
  have hi : Infinite G := by
    by_contra! hf
    have he := (isOpen_discrete s).interior_eq
    rw [← he] at h1
    exact disjoint_left.mp (isNowhereDense_iff_disjoint.mp (hs s hs'))
      (interior_subset h1) (interior_mono subset_closure h1)
  obtain ⟨V, F, ho, hd, hf⟩ := exists_disjoint_large G h
  let W (n : ℕ) := ⋃ f ∈ F n, {x : G | x * f ∈ V n}
  have hw (n : ℕ) : IsNowhereDense (W n)ᶜ := by
    refine (isClosed_compl_and_isNowhereDense_compl.mpr ⟨?_, (hf n).2⟩).2
    exact isOpen_biUnion fun f _ ↦ (ho n).preimage (h f)
  let D (n : ℕ) := A n ∪ (W (n + 1))ᶜ
  let r (c : G) : G ≃ₜ G := ⟨Equiv.mulRight c, h c, h c⁻¹⟩
  let B (n : ℕ) := ⋃ f : F n, (r f.val) '' D n
  have hb (n : ℕ) : IsNowhereDense (B n) := by
    have : Finite (F n) := (hf n).1
    apply IsNowhereDense.iUnion
    intro f
    exact (r f.val).isInducing.isNowhereDense_image
      ((hs _ (mem_range_self n)).union (hw (n + 1)))
  let P := (W 0)ᶜ ∪ ⋃ n, V n ∩ B n
  let C : Set G := insert 1 ((fun f : G ↦ f⁻¹) '' (⋃ n, F n))
  refine ⟨P, C, (hw 0).union (isNowhereDense_iUnion_inter V B ho hd hb), ?_, ?_⟩
  · exact ((countable_iUnion fun n ↦ (hf n).1.countable).image _).insert _
  intro x
  by_contra hx'
  have hall (n : ℕ) (hx : x ∈ W n) : x ∉ D n := by
    intro hxd
    obtain ⟨f, hfn, hxf⟩ := mem_iUnion₂.mp hx
    apply hx'
    refine ⟨x * f, .inr (mem_iUnion.mpr ⟨n, hxf, ?_⟩), f⁻¹,
      .inr (mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hfn⟩)), by simp⟩
    exact mem_iUnion.mpr ⟨⟨f, hfn⟩, x, hxd, rfl⟩
  have hx (n : ℕ) : x ∈ W n := by
    induction n with
    | zero =>
      by_contra hx
      exact hx' ⟨x, .inl hx, 1, mem_insert _ _, (mul_one _).symm⟩
    | succ n ih =>
      by_contra hx
      exact hall n ih (.inr hx)
  obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := mem_sUnion.mp (hcov (mem_univ x))
  exact hall n (hx n) (.inl hxn)

/-- If right translations are continuous and `G = A · C` with `A` nowhere dense and `C`
countable, then `G` is meagre. -/
public theorem isMeagre_univ_of_mul_eq (h : ∀ g : G, Continuous (fun x : G ↦ x * g))
    {A C : Set G} (hA : IsNowhereDense A) (hC : C.Countable)
    (cover : ∀ x : G, ∃ a ∈ A, ∃ c ∈ C, x = a * c) : IsMeagre (univ : Set G) := by
  let r (c : G) : G ≃ₜ G := ⟨Equiv.mulRight c, h c, h c⁻¹⟩
  apply (isMeagre_biUnion hC (f := fun c ↦ r c '' A)
    (fun c _ ↦ ((r c).isInducing.isNowhereDense_image hA).isMeagre)).mono
  intro g _
  obtain ⟨a, ha, c, hc, rfl⟩ := cover g
  exact mem_iUnion₂.mpr ⟨c, hc, a, ha, rfl⟩

/-- A meagre Hausdorff group with continuous left translations is the product `C · A` of a
countable set `C` and a nowhere dense set `A`. -/
public theorem exists_countable_isNowhereDense_mul_eq [T2Space G]
    (h : ∀ g : G, Continuous (fun x : G ↦ g * x)) (hm : IsMeagre (univ : Set G)) :
    ∃ A C : Set G, IsNowhereDense A ∧ C.Countable ∧ ∀ x : G, ∃ c ∈ C, ∃ a ∈ A, x = c * a := by
  have hop (g : Gᵐᵒᵖ) : Continuous (fun x : Gᵐᵒᵖ ↦ x * g) :=
    continuous_op.comp ((h g.unop).comp continuous_unop)
  have hm' : IsMeagre (univ : Set Gᵐᵒᵖ) := by
    simpa only [image_univ, opHomeomorph.surjective.range_eq] using
      opHomeomorph.isInducing.isMeagre_image hm
  obtain ⟨B, D, hB, hD, hcover⟩ := exists_isNowhereDense_countable_mul_eq hop hm'
  refine ⟨unop '' B, unop '' D, opHomeomorph.symm.isInducing.isNowhereDense_image hB,
    hD.image _, fun g ↦ ?_⟩
  obtain ⟨b, hb, d, hd, he⟩ := hcover (op g)
  exact ⟨unop d, mem_image_of_mem _ hd, unop b, mem_image_of_mem _ hb, congrArg unop he⟩

end TopologyByExample.DenseTranslates

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DoubleJones
section _Consolidated_003

/-!
# The double Jones construction

Integer-indexed copies of a space are given two ideal ends. Gluing adjacent copies
alternately along two disjoint closed sets gives the double Jones construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DoubleJones

/-- A family of copies of a space indexed by the integers, with two ideal ends. -/
inductive Raw (Y : Type*)
  | neg | pos | layer (n : ℤ) (y : Y)

namespace Raw

variable {Y : Type*} [TopologicalSpace Y]

instance : TopologicalSpace (Raw Y) where
  IsOpen U := (∀ n, IsOpen (layer n ⁻¹' U)) ∧
    (neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∈ U) ∧
    (pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, by simp⟩, fun _ ↦ ⟨0, by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), ?_, ?_⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨a, ha⟩ := hU.2.1 hu
      obtain ⟨b, hb⟩ := hV.2.1 hv
      exact ⟨min a b, fun n hn y ↦ ⟨ha n (hn.trans (min_le_left ..)) y,
        hb n (hn.trans (min_le_right ..)) y⟩⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨a, ha⟩ := hU.2.2 hu
      obtain ⟨b, hb⟩ := hV.2.2 hv
      exact ⟨max a b, fun n hn y ↦ ⟨ha n ((le_max_left ..).trans hn) y,
        hb n ((le_max_right ..).trans hn) y⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · rintro ⟨U, hU, he⟩
      obtain ⟨N, hN⟩ := (hS U hU).2.1 he
      exact ⟨N, fun n hn y ↦ mem_sUnion_of_mem (hN n hn y) hU⟩
    · rintro ⟨U, hU, he⟩
      obtain ⟨N, hN⟩ := (hS U hU).2.2 he
      exact ⟨N, fun n hn y ↦ mem_sUnion_of_mem (hN n hn y) hU⟩

/-- Openness is determined on each level and by ordinary full tails at the ends. -/
theorem isOpen_iff {U : Set (Raw Y)} : IsOpen U ↔
    (∀ n, IsOpen (layer n ⁻¹' U)) ∧
    (neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∈ U) ∧
    (pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∈ U) := Iff.rfl

/-- The corresponding test for closedness. -/
theorem isClosed_iff {F : Set (Raw Y)} : IsClosed F ↔
    (∀ n, IsClosed (layer n ⁻¹' F)) ∧
    (neg ∉ F → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∉ F) ∧
    (pos ∉ F → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∉ F) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff, mem_compl_iff]

/-- Inclusion of an integer level is continuous. -/
theorem continuous_layer (n : ℤ) : Continuous (layer (Y := Y) n) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 n

omit [TopologicalSpace Y] in
private theorem preimage_layer_image (m n : ℤ) (A : Set Y) :
    layer m ⁻¹' layer n '' A = if m = n then A else ∅ := by
  ext x
  by_cases h : m = n <;> simp [h, eq_comm]

/-- Each integer level is open. -/
theorem isOpenMap_layer (n : ℤ) : IsOpenMap (layer (Y := Y) n) := by
  intro A hA
  refine isOpen_iff.mpr ⟨fun m ↦ ?_, by simp, by simp⟩
  rw [preimage_layer_image]
  split <;> first | assumption | exact isOpen_empty

/-- Each integer level is closed. -/
theorem isClosedMap_layer (n : ℤ) : IsClosedMap (layer (Y := Y) n) := by
  intro A hA
  refine isClosed_iff.mpr ⟨fun m ↦ ?_, fun _ ↦ ⟨n-1, ?_⟩, fun _ ↦ ⟨n+1, ?_⟩⟩
  · rw [preimage_layer_image]
    split <;> first | assumption | exact isClosed_empty
  · intro m hm y
    simp [show n ≠ m by omega]
  · intro m hm y
    simp [show n ≠ m by omega]

/-- The upper tail starting at a specified level. -/
def upper (N : ℤ) : Set (Raw Y) := {p | match p with
  | neg => False
  | pos => True
  | layer n _ => N ≤ n}

/-- The lower tail ending at a specified level. -/
def lower (N : ℤ) : Set (Raw Y) := {p | match p with
  | neg => True
  | pos => False
  | layer n _ => n ≤ N}

theorem isClopen_upper (N : ℤ) : IsClopen (upper (Y := Y) N) := by
  have hp (n : ℤ) : layer n ⁻¹' upper (Y := Y) N = if N ≤ n then univ else ∅ := by
    by_cases h : N ≤ n <;> ext y <;> simp [upper, h]
  constructor
  · refine isClosed_iff.mpr ⟨fun n ↦ ?_, fun _ ↦ ⟨N-1, fun n h _ ↦ by change ¬N ≤ n; omega⟩,
      fun h ↦ (h trivial).elim⟩
    rw [hp]; split <;> simp
  · refine isOpen_iff.mpr ⟨fun n ↦ ?_, False.elim, fun _ ↦ ⟨N, fun _ h _ ↦ h⟩⟩
    rw [hp]; split <;> simp

theorem isClopen_lower (N : ℤ) : IsClopen (lower (Y := Y) N) := by
  have he : lower (Y := Y) N = (upper (N+1))ᶜ := by
    ext x
    cases x with
    | neg => simp [upper, lower]
    | pos => simp [upper, lower]
    | layer n y => change n ≤ N ↔ ¬N+1 ≤ n; omega
  rw [he]
  exact (isClopen_upper _).compl

instance [RegularSpace Y] : RegularSpace (Raw Y) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hU
  obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
  rcases x with _ | _ | ⟨n, y⟩
  · obtain ⟨N, hN⟩ := (isOpen_iff.mp hO).2.1 hx
    refine ⟨lower N, (isClopen_lower N).2.mem_nhds trivial, (isClopen_lower N).1, ?_⟩
    rintro (_ | _ | ⟨i, z⟩) h
    · exact hOU hx
    · exact False.elim h
    · exact hOU (hN i h z)
  · obtain ⟨N, hN⟩ := (isOpen_iff.mp hO).2.2 hx
    refine ⟨upper N, (isClopen_upper N).2.mem_nhds trivial, (isClopen_upper N).1, ?_⟩
    rintro (_ | _ | ⟨i, z⟩) h
    · exact False.elim h
    · exact hOU hx
    · exact hOU (hN i h z)
  · obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset
      (((isOpen_iff.mp hO).1 n).mem_nhds hx)
    refine ⟨layer n '' C, (isOpenMap_layer n).image_mem_nhds hC,
      isClosedMap_layer n C hCc, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hOU (hCO hz)

instance [T1Space Y] : T1Space (Raw Y) := by
  constructor
  rintro (_ | _ | ⟨n, y⟩)
  · exact isClosed_iff.mpr ⟨fun _ ↦ by simp [preimage], by simp,
      fun _ ↦ ⟨0, by simp⟩⟩
  · exact isClosed_iff.mpr ⟨fun _ ↦ by simp [preimage], fun _ ↦ ⟨0, by simp⟩, by simp⟩
  · simpa using isClosedMap_layer n {y} isClosed_singleton

end Raw

/-- Closed disjoint gluing loci in the spaces at the levels. -/
structure Data (Y : Type*) [TopologicalSpace Y] where
  /-- The closed set identified across an even-to-odd pair of levels. -/
  H : Set Y
  /-- The closed set identified across an odd-to-even pair of levels. -/
  K : Set Y
  closedH : IsClosed H
  closedK : IsClosed K
  disjoint : Disjoint H K

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- Points of the quotient, in which adjacent representatives of a glued point
are assigned a single integer index. -/
inductive Space (d : Data Y)
  | neg | pos | point (n : ℤ) (y : Y)

namespace Data

/-- The integer label of a point in the image of level n. -/
noncomputable def slot (n : ℤ) (y : Y) : ℤ := by
  classical
  exact if y ∈ d.H then n / 2 else if y ∈ d.K then (n+1) / 2 else n

/-- Inclusion of one unglued level in the quotient. -/
noncomputable def chart (n : ℤ) (y : Y) : Space d := .point (d.slot n y) y

/-- The quotient map from the two-ended sum. -/
noncomputable def quotient : Raw Y → Space d
  | .neg => .neg
  | .pos => .pos
  | .layer n y => d.chart n y

theorem surjective_quotient : Function.Surjective d.quotient := by
  rintro (_ | _ | ⟨k, y⟩)
  · exact ⟨.neg, rfl⟩
  · exact ⟨.pos, rfl⟩
  · by_cases h : y ∈ d.H ∨ y ∈ d.K
    · refine ⟨.layer (2*k) y, ?_⟩
      rcases h with h | h <;> simp [quotient, chart, slot, h]
      omega
    · exact ⟨.layer k y, by simp [quotient, chart, slot, not_or.mp h]⟩

noncomputable instance : TopologicalSpace (Space d) := .coinduced d.quotient inferInstance

/-- The map gives the glued space its quotient topology. -/
theorem isQuotientMap : IsQuotientMap d.quotient := ⟨⟨rfl⟩, d.surjective_quotient⟩

theorem continuous_chart (n : ℤ) : Continuous (d.chart n) :=
  d.isQuotientMap.continuous.comp (Raw.continuous_layer n)

/-- Representatives sharing a normalized label lie on the same or adjacent levels. -/
theorem nearby {m n : ℤ} {y : Y} (h : d.slot m y = d.slot n y) :
    m - 1 ≤ n ∧ n ≤ m + 1 := by
  unfold slot at h
  split at h
  · omega
  · split at h <;> omega

/-- The coincidence set of two levels is closed. -/
theorem closed_equal_slots (m n : ℤ) : IsClosed {y | d.slot m y = d.slot n y} := by
  classical
  by_cases he : m = n
  · simp [he]
  have hset : {y | d.slot m y = d.slot n y} =
      (if m/2 = n/2 then d.H else ∅) ∪ (if (m+1)/2 = (n+1)/2 then d.K else ∅) := by
    ext y
    by_cases hH : y ∈ d.H
    · have hK := disjoint_left.mp d.disjoint hH
      split_ifs <;> simp_all [slot]
    · by_cases hK : y ∈ d.K <;> split_ifs <;> simp_all [slot]
  rw [hset]
  exact IsClosed.union (by split <;> simp [d.closedH]) (by split <;> simp [d.closedK])

/-- A closed subset of the two-ended sum has closed image in the glued space. -/
theorem isClosedMap : IsClosedMap d.quotient := by
  intro C hC
  apply d.isQuotientMap.isClosed_preimage.mp
  obtain ⟨hlev, hlo, hhi⟩ := Raw.isClosed_iff.mp hC
  apply Raw.isClosed_iff.mpr
  refine ⟨fun m ↦ ?_, ?_, ?_⟩
  · have he : Raw.layer m ⁻¹' d.quotient ⁻¹' (d.quotient '' C) =
        ⋃ n ∈ Finset.Icc (m-1) (m+1), ((Raw.layer n ⁻¹' C) ∩ {y | d.slot m y = d.slot n y}) := by
      ext y
      constructor
      · rintro ⟨(_ | _ | ⟨n, z⟩), hz, h⟩ <;> try contradiction
        change Space.point _ _ = Space.point _ _ at h
        obtain ⟨hs, rfl⟩ := Space.point.inj h
        exact mem_iUnion₂.mpr ⟨n, Finset.mem_Icc.mpr (d.nearby hs.symm), hz, hs.symm⟩
      · intro hy
        obtain ⟨n, _, hn, hs⟩ := mem_iUnion₂.mp hy
        exact ⟨.layer n y, hn, congrArg (fun k ↦ Space.point k y) hs.symm⟩
    rw [he]
    exact isClosed_biUnion_finset fun n _ ↦ (hlev n).inter (d.closed_equal_slots m n)
  · intro he
    obtain ⟨N, hN⟩ := hlo (fun h ↦ he ⟨.neg, h, rfl⟩)
    refine ⟨N-1, fun n hn y ↦ ?_⟩
    rintro ⟨(_ | _ | ⟨j, z⟩), hz, hh⟩ <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hh
    have := d.nearby hs.symm
    exact hN j (by omega) _ hz
  · intro he
    obtain ⟨N, hN⟩ := hhi (fun h ↦ he ⟨.pos, h, rfl⟩)
    refine ⟨N+1, fun n hn y ↦ ?_⟩
    rintro ⟨(_ | _ | ⟨j, z⟩), hz, hh⟩ <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hh
    have := d.nearby hs.symm
    exact hN j (by omega) _ hz

/-- A full original level is always a closed embedded copy of the starting space. -/
theorem closedEmbedding_chart (n : ℤ) : IsClosedEmbedding (d.chart n) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap (d.continuous_chart n)
    (fun _ _ h ↦ (Space.point.inj h).2) (d.isClosedMap.comp (Raw.isClosedMap_layer n))

/-- Membership of an open set can be tested on the original planks and at the two ends. -/
theorem isOpen_iff {U : Set (Space d)} : IsOpen U ↔
    (∀ n, IsOpen (d.chart n ⁻¹' U)) ∧
    (Space.neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, d.chart n y ∈ U) ∧
    (Space.pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, d.chart n y ∈ U) := Iff.rfl

/-- Every fibre of the quotient map is finite. -/
theorem finite_fibre (x : Space d) : (d.quotient ⁻¹' {x}).Finite := by
  obtain ⟨z, rfl⟩ := d.surjective_quotient x
  cases z with
  | neg =>
    suffices d.quotient ⁻¹' {d.quotient .neg} = {Raw.neg} by rw [this]; exact finite_singleton _
    ext (_ | _ | ⟨_, _⟩) <;> simp [quotient, chart]
  | pos =>
    suffices d.quotient ⁻¹' {d.quotient .pos} = {Raw.pos} by rw [this]; exact finite_singleton _
    ext (_ | _ | ⟨_, _⟩) <;> simp [quotient, chart]
  | layer n y =>
    apply ((finite_Icc (n-1) (n+1)).image (fun m ↦ Raw.layer m y)).subset
    rintro (_ | _ | ⟨m, z⟩) hx <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hx
    exact ⟨m, d.nearby hs.symm, rfl⟩

instance [T1Space Y] : T1Space (Space d) := by
  constructor
  intro x
  obtain ⟨z, rfl⟩ := d.surjective_quotient x
  simpa using d.isClosedMap {z} isClosed_singleton

instance [RegularSpace Y] : RegularSpace (Space d) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hx
  obtain ⟨O, hOU, hO, hxo⟩ := mem_nhds_iff.mp hx
  have hpre := hO.preimage d.isQuotientMap.continuous
  have hK : d.quotient ⁻¹' O ∈ 𝓝ˢ (d.quotient ⁻¹' {x}) :=
    hpre.mem_nhdsSet.mpr (preimage_mono (singleton_subset_iff.mpr hxo))
  obtain ⟨V, hV, hKV, hVU⟩ := (d.finite_fibre x).isCompact.exists_isOpen_closure_subset hK
  have hW := isClosedMap_iff_kernImage.mp d.isClosedMap hV
  refine ⟨d.quotient '' closure V, mem_of_superset (hW.mem_nhds ?_) ?_,
    d.isClosedMap _ isClosed_closure, (image_subset_iff.mpr hVU).trans hOU⟩
  · exact fun z hz ↦ hKV hz
  · intro w hw
    obtain ⟨z, rfl⟩ := d.surjective_quotient w
    exact ⟨z, subset_closure (hw rfl), rfl⟩

/-- On the complement of both gluing sets, an open piece of any level remains open. -/
theorem isOpen_chart_image {O : Set Y} (hO : IsOpen O) (hH : Disjoint O d.H)
    (hK : Disjoint O d.K) (n : ℤ) : IsOpen (d.chart n '' O) := by
  apply d.isOpen_iff.mpr
  refine ⟨fun m ↦ ?_, by simp [chart], by simp [chart]⟩
  have he : d.chart m ⁻¹' d.chart n '' O = if m = n then O else ∅ := by
    ext y
    constructor
    · rintro ⟨z, hz, hh⟩
      obtain ⟨hs, rfl⟩ := Space.point.inj hh
      have h1 := disjoint_left.mp hH hz
      have h2 := disjoint_left.mp hK hz
      simp only [slot, h1, h2, ↓reduceIte] at hs
      simpa [hs] using hz
    · by_cases hm : m = n
      · subst m
        simpa using fun h : y ∈ O ↦ (mem_image_of_mem (d.chart n) h)
      · simp [hm]
  rw [he]
  split <;> first | exact hO | exact isOpen_empty

/-- Every choice of a point on each level approaches the upper end. -/
theorem tendsto_pos (y : ℤ → Y) : Tendsto (fun n ↦ d.chart n (y n)) atTop (𝓝 Space.pos) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.2 hx
  exact eventually_atTop.mpr ⟨N, fun n hn ↦ hN n hn _⟩

/-- Every choice of a point on each level approaches the lower end in the reverse direction. -/
theorem tendsto_neg (y : ℤ → Y) : Tendsto (fun n ↦ d.chart n (y n)) atBot (𝓝 Space.neg) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.1 hx
  exact eventually_atBot.mpr ⟨N, fun n hn ↦ hN n hn _⟩

end Data
end TopologyByExample.DoubleJones

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Effros
section _Consolidated_004

/-!
# The Effros theorem for homogeneous compact metric spaces (pointwise form)

Let `X` be a compact metric space whose homeomorphism group acts transitively. For every point
`a` and every `η > 0` there is `δ > 0` such that every point `b` with `dist b a < δ` is the image
of `a` under a homeomorphism `h` of `X` moving no point by `η` or more
(`effros_pointwise`). This is the classical theorem of Effros (in the form used for homogeneous
continua, e.g. by Prajs).

The proof represents the homeomorphisms of `X` as the closed set `homeoPairs X` of pairs
`(f, g)` of mutually inverse continuous self-maps inside `C(X, X) × C(X, X)` with the sup metric.
That set is a group under composition, a topological group, complete (a closed subset of a
complete space) and separable (a subspace of the second-countable space `C(X, X)`). It acts
continuously and transitively on the Baire space `X`, and the Effros open mapping theorem for such
actions (`effros_nhds_of_transitive`, proved by the usual back-and-forth Cauchy sequence argument)
gives that the image of the orbit map at `a` of the sup-ball of radius `η` about the identity is a
neighbourhood of `a`.

## Provenance

The following declarations are adapted, closely, from private declarations of the module
`TopologyByExample.Theorems.PolishSpacesExclusionsV3`, whose disclosure line says that it "was
written by Gemini (Google's AI model) working under the direction of David R. MacIver":

* `continuous_comp_continuousMap` and `continuous_eval_compact` (copied with only renaming of
  universe variables);
* `homeoPairs` and `isClosed_homeoPairs`, the `Group` and `IsTopologicalGroup` instances, adapted
  from `HomeoSubSet`, `isClosed_homeoSubSet`, `instGroupHomeoSub` and
  `instIsTopologicalGroupHomeoSub` by dropping the basepoint condition;
* `effros_mem_interior_closure` and `effros_nhds_of_transitive` (copied essentially verbatim).

The remaining declarations (the completeness and separability of `homeoPairs`, the action and
its properties, the conversion of a pair to a homeomorphism, and `effros_pointwise`) were written
for this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

/-- Composition of continuous self-maps of a compact metric space is jointly continuous. -/
theorem continuous_comp_continuousMap {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun fg : C(K, K) × C(K, K) ↦ fg.1.comp fg.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, g⟩ ε hε
  obtain ⟨δ, hδ, huc⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous f.continuous) (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨f', g'⟩ hdist
  have hf' : dist f' f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hg' : dist g' g < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  rw [ContinuousMap.dist_lt_iff hε]
  intro z
  calc dist (f' (g' z)) (f (g z))
      ≤ dist (f' (g' z)) (f (g' z)) + dist (f (g' z)) (f (g z)) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (g' z)) hf')
        (huc (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist z) hg'))
    _ = ε := add_halves ε

/-- Continuous evaluation `C(K, K) × K → K` on a compact metric space. -/
theorem continuous_eval_compact {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun p : C(K, K) × K ↦ p.1 p.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, x⟩ ε hε
  obtain ⟨δ, hδ, hcont⟩ :=
    Metric.continuousAt_iff.1 f.continuous.continuousAt (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨g, y⟩ hdist
  have hgf : dist g f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hyx : dist y x < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  calc dist (g y) (f x) ≤ dist (g y) (f y) + dist (f y) (f x) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist y) hgf) (hcont hyx)
    _ = ε := add_halves ε

/-- The set of pairs `(f, g)` of mutually inverse continuous self-maps of `K`. -/
def homeoPairs (K : Type*) [TopologicalSpace K] : Set (C(K, K) × C(K, K)) :=
  { fg | fg.1.comp fg.2 = ContinuousMap.id K ∧ fg.2.comp fg.1 = ContinuousMap.id K }

/-- The homeomorphisms of `K`, represented as pairs inside `C(K, K) × C(K, K)`. -/
abbrev HomeoPairs (K : Type*) [TopologicalSpace K] : Type _ :=
  ↥(homeoPairs K)

/-- The pairs of mutually inverse self-maps form a closed subset of `C(K, K) × C(K, K)`. -/
theorem isClosed_homeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsClosed (homeoPairs K) := by
  have h1 : IsClosed { fg : C(K, K) × C(K, K) | fg.1.comp fg.2 = ContinuousMap.id K } :=
    isClosed_singleton.preimage continuous_comp_continuousMap
  have h2 : IsClosed { fg : C(K, K) × C(K, K) | fg.2.comp fg.1 = ContinuousMap.id K } :=
    isClosed_singleton.preimage (continuous_comp_continuousMap.comp continuous_swap)
  exact h1.inter h2

/-- Pairs of mutually inverse maps form a group under composition. -/
instance instGroupHomeoPairs {K : Type*} [TopologicalSpace K] : Group (HomeoPairs K) where
  one := ⟨(ContinuousMap.id K, ContinuousMap.id K), by simp [homeoPairs]⟩
  mul a b := ⟨(a.val.1.comp b.val.1, b.val.2.comp a.val.2), by
    refine ⟨?_, ?_⟩
    · ext z
      change a.val.1 (b.val.1 (b.val.2 (a.val.2 z))) = z
      have hb : b.val.1 (b.val.2 (a.val.2 z)) = a.val.2 z :=
        congrArg (fun f : C(K, K) ↦ f (a.val.2 z)) b.property.1
      rw [hb]
      exact congrArg (fun f : C(K, K) ↦ f z) a.property.1
    · ext z
      change b.val.2 (a.val.2 (a.val.1 (b.val.1 z))) = z
      have ha : a.val.2 (a.val.1 (b.val.1 z)) = b.val.1 z :=
        congrArg (fun f : C(K, K) ↦ f (b.val.1 z)) a.property.2
      rw [ha]
      exact congrArg (fun f : C(K, K) ↦ f z) b.property.2⟩
  inv a := ⟨(a.val.2, a.val.1), ⟨a.property.2, a.property.1⟩⟩
  mul_assoc a b c := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  one_mul a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  mul_one a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  inv_mul_cancel a := Subtype.ext (Prod.ext a.property.2 a.property.2)

/-- With the sup metric, composition and inversion of pairs are continuous. -/
instance instIsTopologicalGroupHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsTopologicalGroup (HomeoPairs K) where
  continuous_mul := by
    refine Continuous.subtype_mk ?_ _
    refine Continuous.prodMk ?_ ?_
    · exact continuous_comp_continuousMap.comp
        ((continuous_fst.comp continuous_subtypeVal).comp continuous_fst |>.prodMk
          ((continuous_fst.comp continuous_subtypeVal).comp continuous_snd))
    · exact continuous_comp_continuousMap.comp
        ((continuous_snd.comp continuous_subtypeVal).comp continuous_snd |>.prodMk
          ((continuous_snd.comp continuous_subtypeVal).comp continuous_fst))
  continuous_inv := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_snd.comp continuous_subtypeVal).prodMk
      (continuous_fst.comp continuous_subtypeVal)

/-- The group of pairs is complete, being closed in a complete space. -/
instance instCompleteSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    CompleteSpace (HomeoPairs K) :=
  isClosed_homeoPairs.completeSpace_coe

/-- The group of pairs is separable, as a subspace of a second-countable space. -/
instance instSeparableSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    SeparableSpace (HomeoPairs K) :=
  inferInstance

/-- Helper: if a separable topological group `G` acts continuously on `Y` and an orbit `G • y₀`
is not covered by countably many nowhere-dense sets in `Y`, then for every open neighborhood `W`
of `1` in `G`, `y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W))`. -/
theorem effros_mem_interior_closure {G Y : Type*}
    [TopologicalSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace Y] (act : G → Y → Y)
    (hact_cont : Continuous (fun p : G × Y ↦ act p.1 p.2))
    (hact_one : ∀ y, act 1 y = y)
    (hact_mul : ∀ g h y, act (g * h) y = act g (act h y))
    {y₀ : Y}
    (hnonmeager : ¬∃ N : ℕ → Set Y,
      (∀ k, interior (closure (N k)) = ∅) ∧ range (fun g ↦ act g y₀) ⊆ ⋃ k, N k)
    {W : Set G} (hWo : IsOpen W) (hW1 : (1 : G) ∈ W) :
    y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W)) := by
  let hhomeo : ∀ g : G, Y ≃ₜ Y := fun g ↦
    { toFun := act g
      invFun := act g⁻¹
      left_inv := fun y ↦ by rw [← hact_mul, inv_mul_cancel, hact_one]
      right_inv := fun y ↦ by rw [← hact_mul, mul_inv_cancel, hact_one]
      continuous_toFun := hact_cont.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := hact_cont.comp (continuous_const.prodMk continuous_id) }
  have hmul_cont : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  have hpre : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' W ∈ 𝓝 ((1 : G), (1 : G)) :=
    (hWo.preimage hmul_cont).mem_nhds (by simpa using hW1)
  rw [nhds_prod_eq] at hpre
  obtain ⟨V₁, hV₁, V₂, hV₂, hV12⟩ := Filter.mem_prod_iff.1 hpre
  let V : Set G := interior V₁ ∩ interior V₂
  have hVo : IsOpen V := isOpen_interior.inter isOpen_interior
  have hV1 : (1 : G) ∈ V := ⟨mem_interior_iff_mem_nhds.2 hV₁, mem_interior_iff_mem_nhds.2 hV₂⟩
  have hVV : ∀ a ∈ V, ∀ b ∈ V, a⁻¹ * b ∈ W := fun a ha b hb ↦
    hV12 (show (a, b) ∈ V₁ ×ˢ V₂ from ⟨interior_subset ha.1, interior_subset hb.2⟩)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense G
  have hDne : D.Nonempty := hDd.nonempty_iff.2 ⟨1⟩
  obtain ⟨d, hd_range⟩ := hDc.exists_eq_range hDne
  have hGcov : (⋃ k : ℕ, (fun h ↦ d k * h) '' V) = univ := by
    ext g
    simp only [mem_iUnion, mem_image, mem_univ, iff_true]
    have hopen : IsOpen ((fun x ↦ x⁻¹ * g) ⁻¹' V) :=
      hVo.preimage (continuous_inv.mul continuous_const)
    have hgmem : g ∈ (fun x ↦ x⁻¹ * g) ⁻¹' V := by simpa using hV1
    obtain ⟨x, hxV, hxD⟩ := hDd.inter_open_nonempty _ hopen ⟨g, hgmem⟩
    rw [hd_range] at hxD
    obtain ⟨k, rfl⟩ := hxD
    exact ⟨k, (d k)⁻¹ * g, hxV, by simp⟩
  have hOcov : range (fun g ↦ act g y₀) ⊆
      ⋃ k : ℕ, (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V) := by
    rintro _ ⟨g, rfl⟩
    obtain ⟨k, v, hv, rfl⟩ := mem_iUnion.1 (hGcov ▸ (mem_univ g))
    exact mem_iUnion.2 ⟨k, act v y₀, ⟨v, hv, rfl⟩, (hact_mul (d k) v y₀).symm⟩
  have hex : ∃ k : ℕ,
      (interior (closure ((hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V)))).Nonempty := by
    by_contra hnone
    push Not at hnone
    exact hnonmeager ⟨fun k ↦ (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V), hnone, hOcov⟩
  obtain ⟨k, z, hz⟩ := hex
  have hneV : (interior (closure ((fun h ↦ act h y₀) '' V))).Nonempty := by
    rw [← (hhomeo (d k)).image_closure, ← (hhomeo (d k)).image_interior] at hz
    obtain ⟨w, hw, _⟩ := hz
    exact ⟨w, hw⟩
  obtain ⟨u, hu⟩ := hneV
  obtain ⟨w, hwint, ⟨v₀, hv₀, rfl⟩⟩ :=
    mem_closure_iff.1 (interior_subset hu) _ isOpen_interior hu
  have hy₀_mem : y₀ ∈ (hhomeo v₀⁻¹) '' interior (closure ((fun h ↦ act h y₀) '' V)) :=
    ⟨act v₀ y₀, hwint, by
      change act v₀⁻¹ (act v₀ y₀) = y₀
      rw [← hact_mul, inv_mul_cancel, hact_one]⟩
  rw [(hhomeo v₀⁻¹).image_interior, (hhomeo v₀⁻¹).image_closure] at hy₀_mem
  refine interior_mono (closure_mono ?_) hy₀_mem
  rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
  exact ⟨v₀⁻¹ * v, hVV v₀ hv₀ v hv, hact_mul v₀⁻¹ v y₀⟩

/-- Back-and-forth Effros open mapping theorem for a transitive continuous action of a complete
separable metric group on a Baire metric space. -/
theorem effros_nhds_of_transitive {G Z : Type*}
    [MetricSpace G] [CompleteSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [MetricSpace Z] [BaireSpace Z]
    (act : G → Z → Z)
    (hact_cont : Continuous (fun p : G × Z ↦ act p.1 p.2))
    (hact_one : ∀ z, act 1 z = z)
    (hact_mul : ∀ g h z, act (g * h) z = act g (act h z))
    (htrans : ∀ z w : Z, ∃ g : G, act g z = w)
    (z₀ : Z) {U : Set G} (hUo : IsOpen U) (hU1 : (1 : G) ∈ U) :
    (fun g ↦ act g z₀) '' U ∈ 𝓝 z₀ := by
  have hclaim : ∀ (z : Z) {W : Set G}, IsOpen W → (1 : G) ∈ W →
      z ∈ interior (closure ((fun g ↦ act g z) '' W)) := fun z W hWo hW1 ↦ by
    refine effros_mem_interior_closure act hact_cont hact_one hact_mul ?_ hWo hW1
    rintro ⟨N, hNnd, hNcov⟩
    have hrange : range (fun g ↦ act g z) = univ :=
      eq_univ_iff_forall.2 fun w ↦ htrans z w
    rw [hrange] at hNcov
    have hdense : Dense (⋂ k : ℕ, (closure (N k))ᶜ) :=
      dense_iInter_of_isOpen (fun _ ↦ isClosed_closure.isOpen_compl) fun k ↦ by
        rw [← interior_eq_empty_iff_dense_compl]; exact hNnd k
    obtain ⟨w, hw⟩ := hdense.nonempty_iff.2 ⟨z⟩
    obtain ⟨k, hwk⟩ := mem_iUnion.1 (hNcov (mem_univ w))
    exact (mem_iInter.1 hw k) (subset_closure hwk)
  -- Pick `r > 0` such that `dist q 1 < r` and `dist p 1 < r` imply `q⁻¹ * p ∈ U`.
  have hqp_cont : Continuous (fun pq : G × G ↦ pq.1⁻¹ * pq.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  obtain ⟨r, hrpos, hrU⟩ := Metric.isOpen_iff.1 (hUo.preimage hqp_cont) ((1 : G), (1 : G))
    (by simpa using hU1)
  have hnbhd : ∀ (g : G) (ε : ℝ), 0 < ε →
      ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ h ∈ W, dist (h * g) g < ε := by
    intro g ε hε
    have hcont : Continuous (fun h : G ↦ h * g) := continuous_id.mul continuous_const
    let W : Set G := (fun h : G ↦ h * g) ⁻¹' Metric.ball g ε
    exact ⟨W, Metric.isOpen_ball.preimage hcont, by simp [W, hε], fun h hh ↦ hh⟩
  let W₀ : Set G := Metric.ball (1 : G) (r / 4)
  have hW₀o : IsOpen W₀ := Metric.isOpen_ball
  have hW₀1 : (1 : G) ∈ W₀ := Metric.mem_ball_self (by linarith)
  let N : Set Z := interior (closure ((fun g ↦ act g z₀) '' W₀))
  have hNnhds : N ∈ 𝓝 z₀ := isOpen_interior.mem_nhds (hclaim z₀ hW₀o hW₀1)
  refine Filter.mem_of_superset hNnhds fun y hyN ↦ ?_
  -- Back-and-forth inductive state at stage `n`.
  let State (n : ℕ) : Type _ :=
    { tup : G × G × Set G //
      IsOpen tup.2.2 ∧ (1 : G) ∈ tup.2.2 ∧
      (∀ h ∈ tup.2.2, dist (h * tup.1) tup.1 < (r / 4) * (1 / 2 : ℝ) ^ n) ∧
      act tup.2.1 y ∈ interior (closure ((fun h ↦ act h (act tup.1 z₀)) '' tup.2.2)) }
  have hstep : ∀ n (s : State n), ∃ t : State (n + 1),
      dist t.val.1 s.val.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist t.val.2.1 s.val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist (act t.val.2.1 y) (act t.val.1 z₀) < (1 / 2 : ℝ) ^ (n + 1) := by
    intro n ⟨⟨p, q, W⟩, hWo, hW1, hWdist, hqmem⟩
    have hεn : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ n := by positivity
    have hεn1 : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ (n + 1) := by positivity
    obtain ⟨W', hW'o, hW'1, hW'dist⟩ := hnbhd q ((r / 4) * (1 / 2 : ℝ) ^ n) hεn
    let M : Set Z := interior (closure ((fun h ↦ act h (act q y)) '' W'))
    have hqM : act q y ∈ M := hclaim (act q y) hW'o hW'1
    let O : Set Z := M ∩ interior (closure ((fun h ↦ act h (act p z₀)) '' W))
    have hOo : IsOpen O := isOpen_interior.inter isOpen_interior
    have hqO : act q y ∈ O := ⟨hqM, hqmem⟩
    obtain ⟨_, hmemO, ⟨a, haW, rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hqmem) O hOo hqO
    let p' : G := a * p
    have hp'_act : act p' z₀ = act a (act p z₀) := hact_mul a p z₀
    have hp'_M : act p' z₀ ∈ M := hp'_act.symm ▸ hmemO.1
    obtain ⟨W₁, hW₁o, hW₁1, hW₁dist⟩ := hnbhd p' ((r / 4) * (1 / 2 : ℝ) ^ (n + 1)) hεn1
    let M' : Set Z := interior (closure ((fun h ↦ act h (act p' z₀)) '' W₁))
    have hp'_M' : act p' z₀ ∈ M' := hclaim (act p' z₀) hW₁o hW₁1
    let O' : Set Z := M' ∩ M ∩ Metric.ball (act p' z₀) ((1 / 2 : ℝ) ^ (n + 1))
    have hO'o : IsOpen O' := (isOpen_interior.inter isOpen_interior).inter Metric.isOpen_ball
    have hp'_O' : act p' z₀ ∈ O' := ⟨⟨hp'_M', hp'_M⟩, Metric.mem_ball_self (by positivity)⟩
    obtain ⟨_, hmemO', ⟨b, hbW', rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hp'_M) O' hO'o hp'_O'
    let q' : G := b * q
    have hq'_act : act q' y = act b (act q y) := hact_mul b q y
    refine ⟨⟨(p', q', W₁), hW₁o, hW₁1, hW₁dist, hq'_act.symm ▸ hmemO'.1.1⟩,
      hWdist a haW, hW'dist b hbW', ?_⟩
    simpa [q', p', hq'_act] using hmemO'.2
  let hs0 : State 0 := ⟨(1, 1, W₀), hW₀o, hW₀1, fun h hh ↦ by
    simpa [W₀, Metric.mem_ball] using hh, by simpa [hact_one] using hyN⟩
  let seq : ∀ n : ℕ, State n := Nat.rec hs0 fun n prev ↦ (hstep n prev).choose
  have hseq_p : ∀ n, dist (seq (n + 1)).val.1 (seq n).val.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.1
  have hseq_q : ∀ n,
      dist (seq (n + 1)).val.2.1 (seq n).val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.1
  have hseq_close : ∀ n,
      dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀) <
        (1 / 2 : ℝ) ^ (n + 1) :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.2
  have hp_cauchy : CauchySeq (fun n ↦ (seq n).val.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_p n)
  have hq_cauchy : CauchySeq (fun n ↦ (seq n).val.2.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_q n)
  obtain ⟨p, hp_lim⟩ := cauchySeq_tendsto_of_complete hp_cauchy
  obtain ⟨q, hq_lim⟩ := cauchySeq_tendsto_of_complete hq_cauchy
  have hp_dist : dist p 1 < r := by
    have hle : dist (seq 0).val.1 p ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_p n)) hp_lim
    have h0 : (seq 0).val.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hq_dist : dist q 1 < r := by
    have hle : dist (seq 0).val.2.1 q ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_q n)) hq_lim
    have h0 : (seq 0).val.2.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hqp_mem : q⁻¹ * p ∈ U := hrU (show (q, p) ∈ Metric.ball ((1 : G), (1 : G)) r by
    rw [Metric.mem_ball, Prod.dist_eq]
    exact max_lt hq_dist hp_dist)
  have hp_act : Tendsto (fun n ↦ act (seq (n + 1)).val.1 z₀) atTop (𝓝 (act p z₀)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hp_lim.comp (tendsto_add_atTop_nat 1))
  have hq_act : Tendsto (fun n ↦ act (seq (n + 1)).val.2.1 y) atTop (𝓝 (act q y)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hq_lim.comp (tendsto_add_atTop_nat 1))
  have hdist_lim : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 (dist (act q y) (act p z₀))) := hq_act.dist hp_act
  have hdist_zero : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 0) :=
    squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ le_of_lt (hseq_close n))
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
        (tendsto_add_atTop_nat 1))
  have heq : act q y = act p z₀ := dist_eq_zero.1 (tendsto_nhds_unique hdist_lim hdist_zero)
  refine ⟨q⁻¹ * p, hqp_mem, ?_⟩
  change act (q⁻¹ * p) z₀ = y
  rw [hact_mul, ← heq, ← hact_mul, inv_mul_cancel, hact_one]

section Pointwise

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The homeomorphism of `X` represented by a pair in `homeoPairs X`. -/
def HomeoPairs.toHomeomorph (g : HomeoPairs X) : X ≃ₜ X where
  toFun := g.val.1
  invFun := g.val.2
  left_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.2
  right_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.1
  continuous_toFun := g.val.1.continuous
  continuous_invFun := g.val.2.continuous

/-- A homeomorphism of `X` as a pair in `homeoPairs X`. -/
def HomeoPairs.ofHomeomorph (h : X ≃ₜ X) : HomeoPairs X :=
  ⟨(⟨h, h.continuous⟩, ⟨h.symm, h.symm.continuous⟩), by
    refine ⟨?_, ?_⟩ <;> ext z <;> simp⟩

/-- The evaluation action of `homeoPairs X` on `X` is jointly continuous. -/
theorem continuous_homeoPairs_act :
    Continuous (fun p : HomeoPairs X × X ↦ p.1.val.1 p.2) :=
  continuous_eval_compact.comp
    (((continuous_fst.comp continuous_subtypeVal).comp continuous_fst).prodMk continuous_snd)

/-- **Effros theorem** (pointwise form) for a compact metric space with a transitive
homeomorphism group: homeomorphisms close to the identity move a given point `a` onto every point
of some neighbourhood of `a`. -/
theorem effros_pointwise
    (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (a : X) {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ b, dist b a < δ → ∃ h : X ≃ₜ X, h a = b ∧ ∀ z, dist (h z) z < η := by
  have hnhds := effros_nhds_of_transitive (G := HomeoPairs X) (Z := X)
    (fun g z ↦ g.val.1 z) continuous_homeoPairs_act (fun _ ↦ rfl) (fun _ _ _ ↦ rfl)
    (fun z w ↦ by
      obtain ⟨h, hh⟩ := hX z w
      exact ⟨HomeoPairs.ofHomeomorph h, hh⟩)
    a (U := Metric.ball 1 η) Metric.isOpen_ball (Metric.mem_ball_self hη)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  refine ⟨δ, hδ, fun b hb ↦ ?_⟩
  obtain ⟨g, hg, hgb⟩ := hball (Metric.mem_ball.2 hb)
  refine ⟨g.toHomeomorph, hgb, fun z ↦ ?_⟩
  have h1 : dist g.val.1 (ContinuousMap.id X) < η := by
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq] at hg
    exact lt_of_le_of_lt (le_max_left _ _) hg
  exact lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := g.val.1)
    (g := ContinuousMap.id X) z) h1

end Pointwise

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.EventualBounds
section _Consolidated_005

/-!
# Eventual bounds and the bounding and dominating numbers

The bounding and dominating numbers are minima over actual families of
functions on the naturals. Countable families have a diagonal eventual
bound. The minima are attained, and their small-family interfaces do not
assume any cardinal-characteristic equality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- A family of natural-valued functions has a common eventual upper bound. -/
def IsEventuallyBounded (F : Set (ℕ → ℕ)) : Prop :=
  ∃ g : ℕ → ℕ, ∀ f ∈ F, f ≤ᶠ[atTop] g

/-- A family is unbounded in the eventual domination order. -/
def IsUnbounded (F : Set (ℕ → ℕ)) : Prop := ¬IsEventuallyBounded F

/-- Every natural-valued function is eventually dominated by a family member. -/
def IsDominating (F : Set (ℕ → ℕ)) : Prop :=
  ∀ g : ℕ → ℕ, ∃ f ∈ F, g ≤ᶠ[atTop] f

/-- Eventual boundedness passes to subfamilies. -/
theorem IsEventuallyBounded.mono {F G : Set (ℕ → ℕ)} (hG : IsEventuallyBounded G)
    (hFG : F ⊆ G) : IsEventuallyBounded F := by
  obtain ⟨g, hg⟩ := hG
  exact ⟨g, fun f hf ↦ hg f (hFG hf)⟩

/-- A diagonal maximum eventually bounds each row of a sequence. -/
theorem exists_bound_sequence (f : ℕ → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ i, f i ≤ᶠ[atTop] g := by
  classical
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup (fun i ↦ f i n), ?_⟩
  intro i
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Finset.le_sup (f := fun j ↦ f j n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))

/-- Every countable family is eventually bounded. -/
theorem isEventuallyBounded_of_countable {F : Set (ℕ → ℕ)} (hF : F.Countable) :
    IsEventuallyBounded F := by
  classical
  by_cases hne : F.Nonempty
  · let : Countable F := hF.to_subtype
    let : Nonempty F := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat F
    obtain ⟨g, hg⟩ := exists_bound_sequence (fun n ↦ (e n).val)
    refine ⟨g, ?_⟩
    intro f hf
    obtain ⟨n, hn⟩ := he ⟨f, hf⟩
    simpa only [hn] using hg n
  · refine ⟨fun _ ↦ 0, ?_⟩
    intro f hf
    exact (hne ⟨f, hf⟩).elim

/-- No function eventually dominates every function. -/
theorem isUnbounded_univ : IsUnbounded (univ : Set (ℕ → ℕ)) := by
  rintro ⟨g, hg⟩
  have h := hg (fun n ↦ g n + 1) (mem_univ _)
  obtain ⟨n, hn⟩ := h.exists
  exact Nat.not_succ_le_self _ hn

/-- The entire function space is dominating. -/
theorem isDominating_univ : IsDominating (univ : Set (ℕ → ℕ)) :=
  fun g ↦ ⟨g, mem_univ _, Eventually.of_forall (fun _ ↦ le_rfl)⟩

/-- Every dominating family is unbounded. -/
theorem IsDominating.isUnbounded {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    IsUnbounded F := by
  rintro ⟨g, hg⟩
  obtain ⟨f, hf, hgf⟩ := hF (fun n ↦ g n + 1)
  have hbad : ∀ᶠ n in atTop, g n + 1 ≤ g n := hgf.trans (hg f hf)
  obtain ⟨n, hn⟩ := hbad.exists
  exact Nat.not_succ_le_self _ hn

/-- The bounding number is the least cardinality of an unbounded family. -/
def boundingNumber : Cardinal := sInf {κ | ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = κ}

/-- The dominating number is the least cardinality of a dominating family. -/
def dominatingNumber : Cardinal := sInf {κ | ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = κ}

/-- The minimum defining the bounding number is attained. -/
theorem exists_unbounded_cardinal_eq :
    ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = boundingNumber :=
  by
    change boundingNumber ∈ {κ | ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = κ}
    exact csInf_mem ⟨_, univ, isUnbounded_univ, rfl⟩

/-- The minimum defining the dominating number is attained. -/
theorem exists_dominating_cardinal_eq :
    ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = dominatingNumber :=
  by
    change dominatingNumber ∈ {κ | ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = κ}
    exact csInf_mem ⟨_, univ, isDominating_univ, rfl⟩

/-- Every unbounded family has at least the bounding number of members. -/
theorem IsUnbounded.boundingNumber_le {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    boundingNumber ≤ #F := csInf_le' ⟨F, hF, rfl⟩

/-- Every dominating family has at least the dominating number of members. -/
theorem IsDominating.dominatingNumber_le {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    dominatingNumber ≤ #F := csInf_le' ⟨F, hF, rfl⟩

/-- Every family of size less than the bounding number has an eventual bound. -/
theorem isEventuallyBounded_of_cardinal_lt {F : Set (ℕ → ℕ)} (hF : #F < boundingNumber) :
    IsEventuallyBounded F := by
  by_contra h
  exact hF.not_ge (IsUnbounded.boundingNumber_le h)

/-- A family smaller than the dominating number misses an eventual domination target. -/
theorem exists_not_dominated_of_cardinal_lt {F : Set (ℕ → ℕ)}
    (hF : #F < dominatingNumber) : ∃ g : ℕ → ℕ, ∀ f ∈ F, ¬g ≤ᶠ[atTop] f := by
  by_contra! h
  exact hF.not_ge (IsDominating.dominatingNumber_le h)

/-- The bounding number is uncountable. -/
theorem aleph0_lt_boundingNumber : ℵ₀ < boundingNumber := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  rw [← hc]
  by_contra! h
  exact hF (isEventuallyBounded_of_countable (le_aleph0_iff_set_countable.mp h))

/-- The bounding number is at least aleph one. -/
theorem aleph_one_le_boundingNumber : aleph 1 ≤ boundingNumber := by
  rw [← succ_aleph0]
  exact Order.succ_le_of_lt aleph0_lt_boundingNumber

/-- The bounding number does not exceed the dominating number. -/
theorem boundingNumber_le_dominatingNumber : boundingNumber ≤ dominatingNumber := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  exact hc ▸ hF.isUnbounded.boundingNumber_le

/-- The dominating number does not exceed the continuum. -/
theorem dominatingNumber_le_continuum : dominatingNumber ≤ continuum := by
  have h := isDominating_univ.dominatingNumber_le
  simpa using h

/-- The bounding number does not exceed the continuum. -/
theorem boundingNumber_le_continuum : boundingNumber ≤ continuum :=
  boundingNumber_le_dominatingNumber.trans dominatingNumber_le_continuum

/-- CH identifies both eventual-domination cardinals with the continuum. -/
theorem bounding_dominating_eq_of_ch (hCH : continuum.{0} = aleph 1) :
    boundingNumber = continuum ∧ dominatingNumber = continuum := by
  have hb : continuum ≤ boundingNumber := by
    rw [hCH]
    exact aleph_one_le_boundingNumber
  exact ⟨boundingNumber_le_continuum.antisymm hb,
    dominatingNumber_le_continuum.antisymm (hb.trans boundingNumber_le_dominatingNumber)⟩

end TopologyByExample.CardinalCharacteristics

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedChainCondition
section _Consolidated_006

/-!
# Extremally disconnected sequentially compact spaces satisfy the countable chain condition

No separation axiom is needed. Given infinitely many pairwise disjoint nonempty open sets
`U 0, U 1, …`, choose `x n ∈ U n` and a subsequence `x ∘ φ` converging to `y`. The union `A` of
the sets `U (φ (2 * k))` and the union `B` of the sets `U (φ (2 * k + 1))` are disjoint open sets.
The point `y` lies in the closure of `A`, which is open by extremal disconnectedness, so the odd
terms eventually lie in the closure of `A`; but they lie in `B`, which misses that closure.

The results are in the namespace `TopologyByExample.ExtremallyDisconnectedChainCondition`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremallyDisconnectedChainCondition

/-- In an extremally disconnected sequentially compact space, every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint {X : Type} [TopologicalSpace X] [ExtremallyDisconnected X]
    [SeqCompactSpace X] (S : Set (Set X)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  by_contra hc
  have hinf : S.Infinite := fun hfin ↦ hc hfin.countable
  let f : ℕ ↪ S := hinf.natEmbedding
  have hfS (n : ℕ) : (f n : Set X) ∈ S := (f n).property
  choose x hx using fun n ↦ (hS _ (hfS n)).2
  obtain ⟨y, -, φ, hφ, hlim⟩ :=
    (isSeqCompact_univ (X := X)) (x := x) (fun _ ↦ mem_univ _)
  have hdisj {m n : ℕ} (hmn : m ≠ n) : Disjoint (f m : Set X) (f n : Set X) := by
    have hne : (f m : Set X) ≠ f n := fun h ↦ hmn (f.injective (Subtype.ext h))
    exact hd (hfS m) (hfS n) hne
  let A : Set X := ⋃ k, (f (φ (2 * k)) : Set X)
  let B : Set X := ⋃ k, (f (φ (2 * k + 1)) : Set X)
  have hB : IsOpen B := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hA : IsOpen A := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hAB : Disjoint A B := by
    refine disjoint_iUnion_left.2 fun i ↦ disjoint_iUnion_right.2 fun j ↦ hdisj ?_
    intro h
    have := hφ.injective h
    omega
  have hyA : y ∈ closure A := by
    have hev : Tendsto (fun k ↦ x (φ (2 * k))) atTop (𝓝 y) :=
      hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k)) tendsto_id)
    exact mem_closure_of_tendsto hev
      (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hx _⟩)
  have hodd : Tendsto (fun k ↦ x (φ (2 * k + 1))) atTop (𝓝 y) :=
    hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k + 1)) tendsto_id)
  obtain ⟨k, hk⟩ :=
    (hodd.eventually ((ExtremallyDisconnected.open_closure A hA).mem_nhds hyA)).exists
  exact (hAB.closure_left hB).le_bot ⟨hk, mem_iUnion.2 ⟨k, hx _⟩⟩

end TopologyByExample.ExtremallyDisconnectedChainCondition

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedDense
section _Consolidated_007

/-!
# Dense subspaces of extremally disconnected spaces

A dense subspace of an extremally disconnected space is extremally disconnected: the closure of
an open set of the subspace is the trace of the closure of an open set of the whole space.

## Main statements

* `TopologyByExample.ExtremallyDisconnected.of_isInducing_of_denseRange`,
  `TopologyByExample.ExtremallyDisconnected.of_isDenseEmbedding`: a space with an inducing map with
  dense range (for instance a dense embedding) into an extremally disconnected space is extremally
  disconnected.
* `TopologyByExample.ExtremallyDisconnected.of_dense`: the same for a dense subset, with the
  subspace topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space with an inducing map with dense range into an extremally disconnected space is
extremally disconnected. If `U = f ⁻¹' V` with `V` open, the closure of `U` is the preimage of the
closure of `V ∩ range f`, which is the closure of `V` since `range f` is dense, and so open. -/
theorem ExtremallyDisconnected.of_isInducing_of_denseRange [ExtremallyDisconnected Y] {f : X → Y}
    (hf : IsInducing f) (hd : DenseRange f) : ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.1 hU
  have h : closure (f '' (f ⁻¹' V)) = closure V := by
    refine (closure_mono (image_preimage_subset f V)).antisymm ?_
    rw [image_preimage_eq_inter_range]
    exact closure_minimal (hd.open_subset_closure_inter hV) isClosed_closure
  rw [hf.closure_eq_preimage_closure_image, h]
  exact (ExtremallyDisconnected.open_closure V hV).preimage hf.continuous

/-- A space with a dense embedding into an extremally disconnected space is extremally
disconnected. -/
theorem ExtremallyDisconnected.of_isDenseEmbedding [ExtremallyDisconnected Y] {f : X → Y}
    (hf : IsDenseEmbedding f) : ExtremallyDisconnected X :=
  ExtremallyDisconnected.of_isInducing_of_denseRange hf.isInducing hf.dense

/-- A dense subset of an extremally disconnected space is extremally disconnected in the subspace
topology. -/
theorem ExtremallyDisconnected.of_dense [ExtremallyDisconnected Y] {s : Set Y} (hs : Dense s) :
    ExtremallyDisconnected s :=
  ExtremallyDisconnected.of_isInducing_of_denseRange IsInducing.subtypeVal
    (by rwa [DenseRange, Subtype.range_coe])

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.FiniteFibreDisconnected
section _Consolidated_008

/-!
# Total disconnectedness from finite fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology
namespace TopologyByExample

/-- A continuous map with finite fibres into a totally disconnected space makes its
T₁ domain totally disconnected. -/
theorem totallyDisconnectedSpace_of_finite_fibres
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [TotallyDisconnectedSpace Y] {f : X → Y} (hf : Continuous f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) : TotallyDisconnectedSpace X := by
  rw [totallyDisconnectedSpace_iff]
  intro S _ hS
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact Set.subsingleton_empty
  have him := (hS.image f hf.continuousOn).subsingleton
  have hsub : S ⊆ f ⁻¹' {f x} := by
    intro z hz
    exact him ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
  exact hS.isDiscrete_iff_subsingleton.mp ((hfin (f x)).subset hsub).isDiscrete

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.FiniteProducts
section _Consolidated_009

/-!
# Products of finite spaces

Every product of finite spaces, over any index set, is a Baire space
(`TopologyByExample.baireSpace_pi_of_finite`) and is coherent
(`TopologyByExample.coherentSpace_pi_of_finite`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-! ### The Baire property -/

section Baire

/-- A decreasing sequence of nonempty subsets of a finite type has nonempty intersection. -/
theorem nonempty_iInter_of_antitone_of_finite {α : Type*} [Finite α] {s : ℕ → Set α}
    (hs : Antitone s) (hne : ∀ n, (s n).Nonempty) : (⋂ n, s n).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, iInter_eq_empty_iff] at h
  choose N hN using h
  have := Fintype.ofFinite α
  obtain ⟨x, hx⟩ := hne (Finset.univ.sup N)
  exact hN x (hs (Finset.le_sup (Finset.mem_univ x)) hx)

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- Every nonempty open set of a product contains a nonempty open box. -/
theorem exists_univ_pi_subset {U : Set (∀ i, Z i)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : ∀ i, Set (Z i), IsOpen (univ.pi B) ∧ (univ.pi B).Nonempty ∧ univ.pi B ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨fun i ↦ if i ∈ (I : Set ι) then u i else univ, ?_, ⟨x, fun i _ ↦ ?_⟩, ?_⟩
  · rw [univ_pi_ite]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  · by_cases hi : i ∈ (I : Set ι)
    · simpa [hi] using (hu i hi).2
    · simp [hi]
  · rwa [univ_pi_ite]

/-- A product of finite spaces is a Baire space: a decreasing sequence of nonempty open boxes
meeting the dense open sets in turn has, in each coordinate, a decreasing sequence of nonempty
finite sets, and a point chosen in each of their intersections lies in all the boxes. -/
theorem baireSpace_pi_of_finite [∀ i, Finite (Z i)] : BaireSpace (∀ i, Z i) := by
  refine ⟨fun D hDo hDd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro O hO hOne
  let S := {A : ∀ i, Set (Z i) // IsOpen (univ.pi A) ∧ (univ.pi A).Nonempty}
  choose B hBo hBne hBsub using
    fun (U : Set (∀ i, Z i)) (hU : IsOpen U) (hne : U.Nonempty) ↦ exists_univ_pi_subset hU hne
  let next : ℕ → S → S := fun n A ↦
    ⟨B _ (A.property.1.inter (hDo n)) ((hDd n).inter_open_nonempty _ A.property.1 A.property.2),
      hBo _ _ _, hBne _ _ _⟩
  let seq : ℕ → S := fun n ↦ Nat.rec ⟨B O hO hOne, hBo _ _ _, hBne _ _ _⟩ next n
  have hsucc : ∀ n, univ.pi (seq (n + 1)).val ⊆ univ.pi (seq n).val ∩ D n := fun n ↦
    hBsub _ _ _
  have hzero : univ.pi (seq 0).val ⊆ O := hBsub _ _ _
  have hcoord : ∀ n i, (seq (n + 1)).val i ⊆ (seq n).val i := fun n ↦
    ((univ_pi_subset_univ_pi_iff.1 ((hsucc n).trans inter_subset_left)).resolve_right
      fun ⟨i, hi⟩ ↦ by
        have := (seq (n + 1)).property.2
        rw [univ_pi_eq_empty hi] at this
        exact not_nonempty_empty this)
  have hy : ∀ i, (⋂ n, (seq n).val i).Nonempty := fun i ↦
    nonempty_iInter_of_antitone_of_finite (antitone_nat_of_succ_le fun n ↦ hcoord n i)
      fun n ↦ univ_pi_nonempty_iff.1 (seq n).property.2 i
  choose y hy using hy
  have hmem : ∀ n, y ∈ univ.pi (seq n).val := fun n i _ ↦ mem_iInter.1 (hy i) n
  exact ⟨y, hzero (hmem 0), mem_iInter.2 fun n ↦ ((hsucc n) (hmem (n + 1))).2⟩

end Baire

/-! ### Coherence -/

section Coherent

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- In a product, let `z` be the coordinatewise limit of an ultrafilter `F` (each coordinate
image of `F` is principal at `z i`). Then `z` lies in every compact saturated set `K` in `F`: an
open set containing `K` contains finitely many basic neighbourhoods covering `K`, one of which
lies in `F`, and so contains `z`. -/
theorem mem_of_isCompact_of_isSaturated {K : Set (∀ i, Z i)} (hK : IsCompact K)
    (hS : IsSaturated K) (F : Ultrafilter (∀ i, Z i)) (hF : K ∈ F) {z : ∀ i, Z i}
    (hz : ∀ i, F.map (eval i) = pure (z i)) : z ∈ K := by
  rw [← hS]
  rintro U ⟨hU, hKU⟩
  have hcyl : ∀ x ∈ K, ∃ I : Set ι, I.Finite ∧ ∃ t : ∀ i, Set (Z i),
      (∀ i, t i ∈ 𝓝 (x i)) ∧ I.pi t ⊆ U := fun x hx ↦ by
    have := hU.mem_nhds (hKU hx)
    rw [nhds_pi, Filter.mem_pi] at this
    exact this
  choose! I hI t ht hIU using hcyl
  obtain ⟨s, hsK, hKs⟩ := hK.elim_nhds_subcover (fun x ↦ (I x).pi (t x))
    fun x hx ↦ set_pi_mem_nhds (hI x hx) fun i _ ↦ ht x hx i
  have hmem : (⋃ x ∈ (s : Set (∀ i, Z i)), (I x).pi (t x)) ∈ F :=
    Filter.mem_of_superset hF (by simpa using hKs)
  obtain ⟨x, hxs, hxF⟩ := (Ultrafilter.finite_biUnion_mem_iff s.finite_toSet).1 hmem
  refine hIU x (hsK x hxs) fun i hi ↦ ?_
  have : t x i ∈ F.map (eval i) :=
    Ultrafilter.mem_map.2 (Filter.mem_of_superset hxF fun w hw ↦ hw i hi)
  rw [hz i] at this
  exact this

/-- A product of finite spaces is coherent: an ultrafilter containing the intersection of two
compact saturated sets converges to its coordinatewise limit, which lies in both. -/
theorem coherentSpace_pi_of_finite [∀ i, Finite (Z i)] : CoherentSpace (∀ i, Z i) := by
  refine ⟨fun K₁ K₂ h₁ s₁ h₂ s₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_⟩
  have hF' : K₁ ∩ K₂ ∈ F := le_principal_iff.1 hF
  choose z hz using fun i ↦ (F.map (eval i)).eq_pure_of_finite
  refine ⟨z, ⟨mem_of_isCompact_of_isSaturated h₁ s₁ F (Filter.mem_of_superset hF'
    inter_subset_left) hz, mem_of_isCompact_of_isSaturated h₂ s₂ F (Filter.mem_of_superset hF'
    inter_subset_right) hz⟩, ?_⟩
  rw [nhds_pi, Filter.le_pi]
  intro i
  have : (F.map (eval i) : Filter (Z i)) = pure (z i) := congrArg _ (hz i)
  rw [Tendsto, ← Ultrafilter.coe_map, this]
  exact pure_le_nhds _

end Coherent

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.FiniteSupportKernel
section _Consolidated_010

/-!
# A finite-support kernel lemma

An uncountable family of finite supports has a finite kernel from which petals
can be chosen outside any prescribed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- A bounded-size uncountable family has a kernel whose petals avoid any countable set. -/
theorem finiteSupportKernel_bounded {ι α : Type*} (A : Set ι) (hA : ¬A.Countable)
    (f : ι → Finset α) (n : ℕ) (hn : ∀ i ∈ A, (f i).card ≤ n) :
    ∃ r : Finset α, ∀ (B : Set ι), B.Countable → ∀ (C : Set α), C.Countable →
      ∃ i ∈ A, i ∉ B ∧ r ⊆ f i ∧ ∀ x ∈ f i, x ∈ C → x ∈ r := by
  classical
  induction n generalizing A f with
  | zero =>
      refine ⟨∅, fun B hB C _ ↦ ?_⟩
      obtain ⟨i, hi, hiB⟩ : ∃ i ∈ A, i ∉ B := by
        by_contra! h
        exact hA (hB.mono h)
      have he : f i = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hn i hi))
      exact ⟨i, hi, hiB, Finset.empty_subset _, by simp [he]⟩
  | succ n ih =>
      by_cases hex : ∃ a : α, ¬{i ∈ A | a ∈ f i}.Countable
      · obtain ⟨a, ha⟩ := hex
        obtain ⟨r, hr⟩ := ih {i ∈ A | a ∈ f i} ha (fun i ↦ (f i).erase a) (by
          intro i hi
          have he := Finset.card_erase_add_one hi.2
          have hb := hn i hi.1
          omega)
        refine ⟨insert a r, fun B hB C hC ↦ ?_⟩
        obtain ⟨i, hi, hiB, hri, hCi⟩ := hr B hB C hC
        refine ⟨i, hi.1, hiB, ?_, ?_⟩
        · exact Finset.insert_subset hi.2 (hri.trans (Finset.erase_subset _ _))
        · intro x hx hxC
          by_cases hxa : x = a
          · simp [hxa]
          · exact Finset.mem_insert_of_mem (hCi x (Finset.mem_erase.mpr ⟨hxa, hx⟩) hxC)
      · push Not at hex
        refine ⟨∅, fun B hB C hC ↦ ?_⟩
        have hbad : (B ∪ ⋃ a ∈ C, {i ∈ A | a ∈ f i}).Countable :=
          hB.union (hC.biUnion fun a _ ↦ hex a)
        obtain ⟨i, hi, hiB⟩ : ∃ i ∈ A, i ∉ B ∪ ⋃ a ∈ C, {i ∈ A | a ∈ f i} := by
          by_contra! h
          exact hA (hbad.mono h)
        refine ⟨i, hi, fun hb ↦ hiB (Or.inl hb), Finset.empty_subset _, ?_⟩
        intro x hx hxC
        exact (hiB (Or.inr (mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨hxC, hi, hx⟩⟩))).elim

/-- Every uncountable family of finite supports has a countably avoidable kernel. -/
theorem finiteSupportKernel {ι α : Type*} (A : Set ι) (hA : ¬A.Countable)
    (f : ι → Finset α) :
    ∃ r : Finset α, ∀ (B : Set ι), B.Countable → ∀ (C : Set α), C.Countable →
      ∃ i ∈ A, i ∉ B ∧ r ⊆ f i ∧ ∀ x ∈ f i, x ∈ C → x ∈ r := by
  classical
  have hex : ∃ n, ¬{i ∈ A | (f i).card ≤ n}.Countable := by
    by_contra! h
    apply hA
    have he : A = ⋃ n : ℕ, {i ∈ A | (f i).card ≤ n} := by
      ext i
      simp only [mem_iUnion, mem_ofPred_eq]
      exact ⟨fun hi ↦ ⟨(f i).card, hi, le_rfl⟩, fun ⟨_, hi, _⟩ ↦ hi⟩
    rw [he]
    exact countable_iUnion h
  obtain ⟨n, hn⟩ := hex
  obtain ⟨r, hr⟩ := finiteSupportKernel_bounded _ hn f n (fun _ hi ↦ hi.2)
  exact ⟨r, fun B hB C hC ↦ by
    obtain ⟨i, hi, h⟩ := hr B hB C hC
    exact ⟨i, hi.1, h⟩⟩

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.GeneralTopologyDefinitions
section _Consolidated_011

/-!
# Covering, normality and homogeneity predicates

This file collects several standard predicates of general topology:

* `TopologyByExample.VanDouwenDSpace`: van Douwen's D-spaces (not to be confused with the
  domain-theoretic `TopologyByExample.DSpace`);
* `TopologyByExample.SigmaDiscreteClosedRefinable`: every open cover has a `σ`-discrete closed
  refinement (the classical definition of subparacompactness; its equivalence with Burke's
  characterisation `TopologyByExample.SubparacompactSpace` is not proved here);
* `TopologyByExample.SigmaMetacompact`: every open cover has a `σ`-point-finite open refinement;
* `TopologyByExample.KZeroSpace`: van Douwen's `K₀`-spaces;
* `TopologyByExample.AcyclicallyMonotonicallyNormal`: Roscoe's acyclic monotone normality;
* `TopologyByExample.TwoHomogeneous`: ordered pairs of distinct points are carried onto each
  other by autohomeomorphisms.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

universe u

/-- A topological space `X` is a *D-space* (van Douwen) if for every neighbourhood assignment
`N : X → Set X` (with `x ∈ N x` and `IsOpen (N x)`), there exists a closed discrete subset
`D : Set X` such that `⋃ d ∈ D, N d = univ`. -/
def VanDouwenDSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ N : X → Set X, (∀ x, x ∈ N x ∧ IsOpen (N x)) →
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ

/-- Every open cover of `X` has a `σ`-discrete closed refinement: this is the classical
definition of a *subparacompact* space. -/
def SigmaDiscreteClosedRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : ℕ → Type u) (F : ∀ n, ι n → Set X),
      (∀ n, IsDiscreteFamily (F n) ∧ ∀ i, IsClosed (F n i) ∧ ∃ U ∈ 𝒰, F n i ⊆ U) ∧
      ⋃ n, ⋃ i, F n i = univ

/-- A space `X` is *`σ`-metacompact* if every open cover has a `σ`-point-finite open
refinement. -/
def SigmaMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ∀ x : X, {V ∈ 𝒱 n | x ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is a *`K₀`-space* (van Douwen) if for every closed subspace `F ⊆ X` there is a
function `κ` mapping open subsets of `F` to open subsets of `X` with `κ(∅) = ∅`, `κ(U) ∩ F = U`,
and `κ(U ∩ V) = κ(U) ∩ κ(V)` for open `U, V`. -/
def KZeroSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F →
    ∃ κ : Set ↥F → Set X,
      (∀ U : Set ↥F, IsOpen U → IsOpen (κ U) ∧ (Subtype.val : ↥F → X) ⁻¹' (κ U) = U) ∧
      κ ∅ = ∅ ∧
      ∀ U V : Set ↥F, IsOpen U → IsOpen V → κ (U ∩ V) = κ U ∩ κ V

/-- A space `X` is *acyclically monotonically normal* (Roscoe) if it is `T₁` and admits a
monotone normality operator forbidding cycles of distinct points. -/
def AcyclicallyMonotonicallyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ H : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
    (∀ x U V, IsOpen U → IsOpen V → x ∈ U → U ⊆ V → H x U ⊆ H x V) ∧
    (∀ x y, x ≠ y → Disjoint (H x ({y}ᶜ)) (H y ({x}ᶜ))) ∧
    ∀ (n : ℕ) (x : Fin (n + 2) → X), Injective x →
      (⋂ i : Fin (n + 2),
        H (x i) ({x ⟨(i.val + 1) % (n + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ)) = ∅

/-- A topological space `X` is *2-homogeneous* if every ordered pair of distinct points can be
mapped to any other ordered pair of distinct points by an autohomeomorphism. -/
def TwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ h : X ≃ₜ X, h x₁ = y₁ ∧ h x₂ = y₂

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.GreedyAverage
section _Consolidated_012

/-!
# Running averages of greedy zero-one sequences

Let `s n` be real targets converging to `t ∈ [0, 1]`, and let `S : ℕ → ℝ` be an accumulator
which, from some index `N` on, grows by one when `S n ≤ s n * n` and is otherwise unchanged.
For positive `n` the condition says that the running average `S n / n` is at most the target
`s n`; so when `S n` counts the ones among the first `n` terms of a zero-one sequence, the
sequence is built greedily from `N` on, after an arbitrary finite prefix. The running average
`S n / n` then converges to `t`, whatever the value of `S N`.

## Main results

* `TopologyByExample.GreedyAverage.exists_le_mul_add`: for every `c > t`, eventually
  `S n ≤ c * n + C` for some constant `C`.
* `TopologyByExample.GreedyAverage.exists_mul_sub_le`: for every `c < t`, eventually
  `c * n - C ≤ S n` for some constant `C`.
* `TopologyByExample.GreedyAverage.tendsto_div`: the running average `S n / n` converges to `t`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Filter Topology
namespace TopologyByExample.GreedyAverage

variable {s S : ℕ → ℝ} {t : ℝ} {N : ℕ}

/-- Let `s n → t` with `0 ≤ t`, and let `S` grow by one from `N` on exactly when
`S n ≤ s n * n`, and otherwise stay unchanged. Then for every `c > t` there is a constant `C`
with `S n ≤ c * n + C` for all large `n`. -/
theorem exists_le_mul_add (hs : Tendsto s atTop (𝓝 t)) (ht0 : 0 ≤ t)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) {c : ℝ} (hc : t < c) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, S n ≤ c * n + C := by
  obtain ⟨K₀, hK₀⟩ := eventually_atTop.mp (hs.eventually (eventually_lt_nhds hc))
  set K := max N K₀
  refine ⟨max 1 (S K - c * K), eventually_atTop.mpr ⟨K, fun n hn ↦ ?_⟩⟩
  have hC := le_max_left (1 : ℝ) (S K - c * K)
  induction n, hn using Nat.le_induction with
  | base => linarith [le_max_right (1 : ℝ) (S K - c * K)]
  | succ n hn ih =>
    have hsn := hK₀ n ((le_max_right _ _).trans hn)
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have he : c * ((n : ℝ) + 1) = c * n + c := by ring
    rw [hS n ((le_max_left _ _).trans hn)]
    push_cast
    split_ifs with h
    · have : s n * n ≤ c * n := mul_le_mul_of_nonneg_right hsn.le hn0
      linarith
    · linarith

/-- Let `s n → t` with `t ≤ 1`, and let `S` grow by one from `N` on exactly when
`S n ≤ s n * n`, and otherwise stay unchanged. Then for every `c < t` there is a constant `C`
with `c * n - C ≤ S n` for all large `n`. -/
theorem exists_mul_sub_le (hs : Tendsto s atTop (𝓝 t)) (ht1 : t ≤ 1)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) {c : ℝ} (hc : c < t) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, c * n - C ≤ S n := by
  obtain ⟨K₀, hK₀⟩ := eventually_atTop.mp (hs.eventually (eventually_gt_nhds hc))
  set K := max N K₀
  refine ⟨max 1 (c * K - S K), eventually_atTop.mpr ⟨K, fun n hn ↦ ?_⟩⟩
  have hC := le_max_left (1 : ℝ) (c * K - S K)
  induction n, hn using Nat.le_induction with
  | base => linarith [le_max_right (1 : ℝ) (c * K - S K)]
  | succ n hn ih =>
    have hsn := hK₀ n ((le_max_right _ _).trans hn)
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have he : c * ((n : ℝ) + 1) = c * n + c := by ring
    rw [hS n ((le_max_left _ _).trans hn)]
    push_cast
    split_ifs with h
    · linarith
    · have : c * n ≤ s n * n := mul_le_mul_of_nonneg_right hsn.le hn0
      linarith

/-- **Running averages of greedy zero-one sequences.** Let `s n → t` with `0 ≤ t ≤ 1`, and let
`S : ℕ → ℝ` grow by one from `N` on exactly when `S n ≤ s n * n` (for positive `n`: when the
running average `S n / n` is at most the target `s n`), and otherwise stay unchanged. Then the
running average `S n / n` converges to `t`. -/
theorem tendsto_div (hs : Tendsto s atTop (𝓝 t)) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) :
    Tendsto (fun n : ℕ ↦ S n / n) atTop (𝓝 t) := by
  refine tendsto_order.mpr ⟨fun a ha ↦ ?_, fun b hb ↦ ?_⟩
  · obtain ⟨C, hC⟩ := exists_mul_sub_le hs ht1 hS (show (a + t) / 2 < t by linarith)
    have hsmall := (tendsto_const_div_atTop_nhds_zero_nat C).eventually
      (eventually_lt_nhds (show (0 : ℝ) < (a + t) / 2 - a by linarith))
    filter_upwards [hC, hsmall, eventually_gt_atTop 0] with n hn hCn hpos
    have hn' : (0 : ℝ) < n := by exact_mod_cast hpos
    rw [div_lt_iff₀ hn'] at hCn
    rw [lt_div_iff₀ hn']
    have := sub_mul ((a + t) / 2) a (n : ℝ)
    linarith
  · obtain ⟨C, hC⟩ := exists_le_mul_add hs ht0 hS (show t < (t + b) / 2 by linarith)
    have hsmall := (tendsto_const_div_atTop_nhds_zero_nat C).eventually
      (eventually_lt_nhds (show (0 : ℝ) < b - (t + b) / 2 by linarith))
    filter_upwards [hC, hsmall, eventually_gt_atTop 0] with n hn hCn hpos
    have hn' : (0 : ℝ) < n := by exact_mod_cast hpos
    rw [div_lt_iff₀ hn'] at hCn
    rw [div_lt_iff₀ hn']
    have := sub_mul b ((t + b) / 2) (n : ℝ)
    linarith

end TopologyByExample.GreedyAverage

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.HSpaceProducts
section _Consolidated_013

/-!
# H-spaces, pointed retracts, products and sums

A section through the unit lets us project the multiplication and both relative unit
homotopies onto a retract. Each factor of a product has such a section.
For a sum it suffices that one summand carry an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract inherits an H-space structure when its section passes through the unit. -/
theorem admitsHSpace_of_pointed_retract (H : HSpace X) (s : C(Y, X)) (r : C(X, Y))
    (h : Function.LeftInverse r s) (he : s (r H.e) = H.e) : AdmitsHSpaceStructure Y := by
  exact ⟨⟨{
    hmul := ⟨fun p ↦ r (H.hmul (s p.1, s p.2)), by fun_prop⟩
    e := r H.e
    hmul_e_e := by simp [he, H.hmul_e_e]
    eHmul := {
      toContinuousMap := ⟨fun q ↦ r (H.eHmul (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.eHmul (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun q ↦ r (H.hmulE (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.hmulE (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- Homogeneity lets us arrange for a given section to pass through the unit. -/
theorem admitsHSpace_of_homogeneous_retract [HomogeneousSpace X] [hX : AdmitsHSpaceStructure X]
    (s : C(Y, X)) (r : C(X, Y)) (h : Function.LeftInverse r s) : AdmitsHSpaceStructure Y := by
  obtain ⟨H⟩ := hX.out
  let y := r H.e
  obtain ⟨f, hf⟩ := HomogeneousSpace.out (s y) H.e
  apply admitsHSpace_of_pointed_retract H (f.toContinuousMap.comp s) (r.comp f.symm.toContinuousMap)
  · intro z
    simp [h z]
  · change f (s (r (f.symm H.e))) = H.e
    rw [f.symm_apply_eq.mpr hf.symm, h y, hf]

/-- An arbitrary product admits an H-space structure exactly when all its factors do. -/
theorem pi_admitsHSpaceStructure_iff {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] :
    AdmitsHSpaceStructure (∀ i, Z i) ↔ ∀ i, AdmitsHSpaceStructure (Z i) := by
  constructor
  · intro hp i
    classical
    obtain ⟨H⟩ := hp.out
    let s : C(Z i, ∀ j, Z j) := ⟨fun x ↦ Function.update H.e i x, by
      apply continuous_pi
      intro j
      by_cases h : j = i
      · subst j
        simp only [Function.update_self]
        exact continuous_id
      · simp only [Function.update_of_ne h]
        exact continuous_const⟩
    exact admitsHSpace_of_pointed_retract H s ⟨fun g ↦ g i, continuous_apply i⟩
      (fun x ↦ Function.update_self ..) (Function.update_eq_self ..)
  · intro h
    let H (i : ι) : HSpace (Z i) := Classical.choice (h i).out
    exact ⟨⟨{
      hmul := ⟨fun p i ↦ (H i).hmul (p.1 i, p.2 i), continuous_pi fun i ↦ by fun_prop⟩
      e := fun i ↦ (H i).e
      hmul_e_e := funext fun i ↦ (H i).hmul_e_e
      eHmul := {
        toContinuousMap := ⟨fun q i ↦ (H i).eHmul (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).eHmul.prop' t (H i).e (Set.mem_singleton _)
      }
      hmulE := {
        toContinuousMap := ⟨fun q i ↦ (H i).hmulE (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).hmulE.prop' t (H i).e (Set.mem_singleton _)
      }
    }⟩⟩

/-- A power indexed by a nonempty set admits an H-space structure iff the base does. -/
theorem power_admitsHSpaceStructure_iff {ι : Type*} [Nonempty ι] :
    AdmitsHSpaceStructure (ι → X) ↔ AdmitsHSpaceStructure X :=
  pi_admitsHSpaceStructure_iff.trans (forall_const ι)

/-- The countable power preserves and reflects admission of an H-space structure. -/
theorem countablePower_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (ℕ → X) ↔ AdmitsHSpaceStructure X :=
  power_admitsHSpaceStructure_iff

private theorem continuous_hSpace_sum_right {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A × (X ⊕ Y) → B} (hl : Continuous fun p : A × X ↦ f (p.1, .inl p.2))
    (hr : Continuous fun p : A × Y ↦ f (p.1, .inr p.2)) : Continuous f := by
  let e : A × (X ⊕ Y) ≃ₜ (A × X) ⊕ (A × Y) := Homeomorph.prodSumDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

private theorem continuous_hSpace_sum_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : (X ⊕ Y) × A → B} (hl : Continuous fun p : X × A ↦ f (.inl p.1, p.2))
    (hr : Continuous fun p : Y × A ↦ f (.inr p.1, p.2)) : Continuous f := by
  let e : (X ⊕ Y) × A ≃ₜ (X × A) ⊕ (Y × A) := Homeomorph.sumProdDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

/-- Extend a multiplication to a disjoint sum by returning the first input in the new summand
whenever at least one input belongs to it. -/
theorem sum_admitsHSpaceStructure_of_left (hX : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (X ⊕ Y) := by
  obtain ⟨H⟩ := hX.out
  exact ⟨⟨{
    hmul := ⟨fun p ↦ Sum.elim
      (fun x ↦ Sum.elim (fun z ↦ Sum.inl (H.hmul (x, z))) Sum.inr p.2) Sum.inr p.1, by
        apply continuous_hSpace_sum_left
        · apply continuous_hSpace_sum_right
          · exact continuous_inl.comp H.hmul.continuous
          · exact continuous_inr.comp continuous_snd
        · exact continuous_inr.comp continuous_fst⟩
    e := Sum.inl H.e
    hmul_e_e := congrArg Sum.inl H.hmul_e_e
    eHmul := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.eHmul (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.eHmul.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.hmulE (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.hmulE.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- A disjoint sum admits an H-space structure iff at least one summand does. -/
theorem sum_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (X ⊕ Y) ↔ AdmitsHSpaceStructure X ∨ AdmitsHSpaceStructure Y := by
  constructor
  · intro h
    obtain ⟨H⟩ := h.out
    cases he : H.e with
    | inl x =>
      left
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inl, continuous_inl⟩
        ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
    | inr y =>
      right
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inr, continuous_inr⟩
        ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
  · rintro (hx | hy)
    · exact sum_admitsHSpaceStructure_of_left hx
    · exact (Homeomorph.admitsHSpaceStructure_iff (Homeomorph.sumComm Y X)).mp
        (sum_admitsHSpaceStructure_of_left hy)

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.HajnalFreeSet
section _Consolidated_014

/-!
# Hajnal’s free-set argument at countable cofinality

A maximal partial coloring produces regular free sets. A common column in countably
many such sets supplies a free set at their singular limit.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.Hajnal

private theorem exists_outside {X : Type} {s : Set X} (h : #s < #X) :
    ∃ x, x ∉ s := by
  by_contra! hall
  have : s = Set.univ := Set.eq_univ_of_forall hall
  simp [this] at h

/-- A partial proper coloring of full cardinality, using any palette larger than
each point's set of forbidden neighbors. -/
theorem large_partial_coloring {X I : Type} [Nonempty I] (F : X → Set X) (κ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hX : κ < #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ (D : Set X) (c : D → I), #D = #X ∧
      ∀ x y : D, x ≠ y → c x = c y → y.val ∉ F x.val := by
  classical
  let R (p q : X × I) := p.1 ≠ q.1 ∧ (p.2 = q.2 → q.1 ∉ F p.1)
  obtain ⟨s,hs⟩ := zorn_subset {s : Set (X × I) | s.Pairwise R} fun t ht hd =>
    ⟨⋃₀ t,(pairwise_sUnion hd.directedOn).2 ht,fun _ hu => subset_sUnion_of_mem hu⟩
  let D := Prod.fst '' s
  have pick (d : D) : ∃ i : I, (d.val,i) ∈ s := by
    obtain ⟨⟨a,i⟩,hs',e⟩ := d.property
    exact ⟨i, e ▸ hs'⟩
  choose c hc using pick
  have unique {x : D} {i : I} (hp : (x.val,i) ∈ s) : c x = i := by
    by_contra h
    exact (hs.1 (hc x) hp (fun he => h (congrArg Prod.snd he))).1 rfl
  refine ⟨D,c,le_antisymm (mk_set_le _) ?_,?_⟩
  · by_contra! h
    let L := ⋃ y ∈ D, F y
    have hL : #L < #X := (mk_biUnion_le F D).trans_lt
      ((mul_le_mul (le_refl (#D)) (ciSup_le' (fun y : D => hF y.val)) zero_le zero_le).trans_lt
        (mul_lt_of_lt (hκ.trans hX.le) h hX))
    obtain ⟨x,hx⟩ := exists_outside ((mk_union_le D L).trans_lt
      (add_lt_of_lt (hκ.trans hX.le) h hL))
    let c' (y : X) := if hy : y ∈ D then c ⟨y,hy⟩ else Classical.choice ‹Nonempty I›
    obtain ⟨i,hi⟩ := exists_outside (show #(c' '' F x) < #I from
        mk_image_le.trans_lt ((hF x).trans_lt hI))
    have hxD : x ∉ D := fun hh => hx (Or.inl hh)
    have good : (insert (x,i) s).Pairwise R := by
      rintro p (rfl|hp) q (rfl|hq) hne
      · exact (hne rfl).elim
      · have hqD : q.1 ∈ D := mem_image_of_mem _ hq
        refine ⟨fun he => hxD ((show x = q.1 from he) ▸ hqD),?_⟩
        intro he hy
        apply hi
        refine ⟨q.1,hy,?_⟩
        simpa [c',hqD] using (unique (x := ⟨q.1,hqD⟩) hq).trans he.symm
      · have hpD : p.1 ∈ D := mem_image_of_mem _ hp
        exact ⟨fun he => hxD ((show x = p.1 from he.symm) ▸ hpD),
            fun _ hy => hx (Or.inr (mem_iUnion₂.mpr ⟨p.1,hpD,hy⟩))⟩
      · exact hs.1 hp hq hne
    have hxs : (x,i) ∈ s := hs.2 good (subset_insert ..) (mem_insert ..)
    exact hxD (mem_image_of_mem _ hxs)
  · intro x y hne
    exact (hs.1 (hc x) (hc y) (fun he => hne (Subtype.ext (congrArg Prod.fst he)))).2

/-- A regular cardinal above the palette size can be realized as the size
of a free set even if the whole ambient space has singular cardinality. -/
theorem regular_free_subset {X I : Type} [Nonempty I] (F : X → Set X) (κ ρ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hρ : #I < ρ) (hr : ρ.IsRegular)
    (hX : ρ ≤ #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ B : Set X, #B = ρ ∧ B.Pairwise (fun x y => y ∉ F x) := by
  classical
  obtain ⟨D,c,hD,hc⟩ := large_partial_coloring (I := I) F κ hκ hI (hI.trans (hρ.trans_le hX)) hF
  obtain ⟨i,hi⟩ := infinite_pigeonhole_card c ρ (hX.trans_eq hD.symm) hr.aleph0_le
    (by rwa [hr.cof_ord])
  obtain ⟨u,hu⟩ := le_mk_iff_exists_set.mp hi
  let f (a : u) : X := a.val.val.val
  have hf : Injective f := fun _ _ e => Subtype.ext (Subtype.ext (Subtype.ext e))
  refine ⟨range f,(mk_range_eq f hf).trans ?_,?_⟩
  · exact hu
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hne
    exact hc a.val.val b.val.val (fun he => hne (congrArg Subtype.val he))
      (a.val.property.trans b.val.property.symm)

private theorem bound_small_colors {I : Type} [LinearOrder I] {s : Set I}
    (hs : #s < Order.cof I) : ∃ i : I, ∀ j ∈ s, j < i :=
  not_isCofinal_iff.mp (fun h => hs.not_ge (Order.cof_le h))

/-- Delete all earlier rows and all their outgoing neighbors, so that later
choices can only create edges pointing backwards. -/
theorem separated_rows {X : Type} (F : X → Set X) (κ : Cardinal) (hF : ∀ x, #(F x) ≤ κ)
    (r : ℕ → Cardinal) (hr : StrictMono r) (hκ : ∀ n, κ ≤ r n) (hω : ℵ₀ ≤ κ)
    (B : ℕ → Set X) (hB : ∀ n, #(B n) = r n) :
    ∃ G : ℕ → Set X, (∀ n, G n ⊆ B n) ∧ (∀ n, #(G n) = r n) ∧
      ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x := by
  classical
  let T (i : ℕ) := B i ∪ ⋃ x ∈ B i, F x
  have hT (i : ℕ) : #(T i) ≤ r i := by
    have hbig := hω.trans (hκ i)
    calc
      _ ≤ _ := mk_union_le ..
      _ ≤ r i + (r i * r i) := add_le_add (hB i).le ((mk_biUnion_le _ _).trans
        (mul_le_mul (hB i).le (ciSup_le' fun x : B i => (hF x.val).trans (hκ i)) zero_le zero_le))
      _ = _ := by rw [mul_eq_self hbig,add_eq_self hbig]
  let H : ℕ → Set X := Nat.rec ∅ fun i s => s ∪ T i
  have hH (n : ℕ) : #(↥(H n)) < r n := by
    induction n with
    | zero => simpa [H] using (aleph0_pos.trans_le (hω.trans (hκ 0)))
    | succ n ih =>
      exact (mk_union_le (H n) (T n)).trans_lt
        (add_lt_of_lt (hω.trans (hκ _)) (ih.trans (hr (Nat.lt_succ_self n)))
          ((hT n).trans_lt (hr (Nat.lt_succ_self n))))
  have hinc : Monotone H := monotone_nat_of_le_succ fun _ => subset_union_left
  refine ⟨fun n => B n \ H n,fun _ => sdiff_subset,fun n => ?_,?_⟩
  · rw [mk_sdiff_eq_left _ ((hH n).trans_eq (hB n).symm),hB]
    exact aleph0_le_mk_set.mp ((hω.trans (hκ n)).trans_eq (hB n).symm)
  · intro m n hmn x hx y hy
    have avoid : y ∉ T m := fun he => hy.2 ((hinc hmn) (show y ∈ H (m+1) from Or.inr he))
    exact ⟨fun he => avoid (Or.inl (he ▸ hx.1)),
        fun he => avoid (Or.inr (mem_iUnion₂.mpr ⟨x,hx.1,he⟩))⟩

private structure Row (X I : Type) (B : Set X) (ρ : Cardinal.{0}) where
  cutoff : I
  point : I × ρ.out ↪ X
  mem : ∀ p, point p ∈ B
  color : X → I
  recover : ∀ p, color (point p) = p.1

private theorem next_row {X I : Type} [LinearOrder I] [Nonempty I] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    {G : ℕ → Set X} {r : ℕ → Cardinal.{0}} (n : ℕ) (hg : r n ≤ #(G n))
    (hreg : (r n).IsRegular) (hi : #I < r n)
    (old : ∀ j, j < n → Row X I (G j) (r j)) :
    ∃ a : Row X I (G n) (r n), ∀ p j (hj : j < n) y, y ∈ F (a.point p) →
      (old j hj).color y < a.cutoff := by
  classical
  let Bad (x : X) := ⋃ j : Fin n, (old j.val j.isLt).color '' F x
  have bound (x : X) : ∃ i : I, ∀ j ∈ Bad x, j < i := by
    apply bound_small_colors
    apply lt_of_le_of_lt _ hcof
    calc
      _ ≤ _ := mk_iUnion_le_sum_mk
      _ ≤ sum (fun _ : Fin n => κ) := sum_le_sum _ _ (fun _ => mk_image_le.trans (hF x))
      _ ≤ κ := by
        rw [sum_const']
        calc
          _ ≤ κ * κ := mul_le_mul (le_trans (lt_aleph0_of_finite _).le hω) le_rfl zero_le zero_le
          _ = _ := mul_eq_self hω
  choose cut hcut using bound
  obtain ⟨i,T,ht,hsize,htcut⟩ := infinite_pigeonhole_set (fun x : G n => cut x.val)
    (r n) hg hreg.aleph0_le (by rwa [hreg.cof_ord])
  have hmul : #(I × (r n).out) ≤ #T := by
    rw [mk_prod,mk_out,lift_id,lift_id]
    exact (mul_eq_right hreg.aleph0_le hi.le (mk_ne_zero I)).le.trans hsize
  obtain ⟨e⟩ := (le_def _ _).mp hmul
  let f := e.trans (Function.Embedding.subtype (· ∈ T))
  have : Nonempty (r n).out := nonempty_out (aleph0_pos.trans_le hreg.aleph0_le).ne'
  let c (x : X) := (invFun f x).1
  let a : Row X I (G n) (r n) := ⟨i,f,fun p => ht (e p).property,c,
    fun p => congrArg Prod.fst (leftInverse_invFun f.injective p)⟩
  refine ⟨a,?_⟩
  intro p j hj y hy
  have hb : (old j hj).color y ∈ Bad (a.point p) :=
    mem_iUnion.mpr ⟨⟨j,hj⟩,mem_image_of_mem _ hy⟩
  exact (hcut _ _ hb).trans_eq (htcut (e p).property)

/-- Choose the same column in all rows, above their countably many cutoffs. -/
theorem free_of_regular_rows {X I : Type} [LinearOrder I] [Nonempty I] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    (G : ℕ → Set X) (r : ℕ → Cardinal.{0}) (hg : ∀ n, r n ≤ #(G n))
    (hreg : ∀ n, (r n).IsRegular) (hi : ∀ n, #I < r n)
    (hsep : ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x)
    (hfree : ∀ n, (G n).Pairwise (fun x y => y ∉ F x)) :
    ∃ D : Set X, (∀ n, r n ≤ #D) ∧ D.Pairwise (fun x y => y ∉ F x) := by
  classical
  let R (n : ℕ) := Row X I (G n) (r n)
  have next (n : ℕ) (old : ∀ j, j < n → R j) := next_row F κ hω hcof hF n (hg n)
    (hreg n) (hi n) old
  let A (n : ℕ) : R n := Nat.lt_wfRel.wf.fix (C := R) (fun n prev => (next n prev).choose) n
  have rule (n : ℕ) : A n = (next n (fun j _ => A j)).choose :=
    WellFounded.fix_eq ..
  have step (n : ℕ) (p) (j : ℕ) (hj : j < n) (y : X) (hy : y ∈ F ((A n).point p)) :
      (A j).color y < (A n).cutoff := by
    have hh := (next n (fun j _ => A j)).choose_spec
    rw [← rule n] at hh
    exact hh p j hj y hy
  obtain ⟨i,hcut⟩ := bound_small_colors (I := I) (s := range (fun n => (A n).cutoff))
    (mk_range_le.trans_lt (by simpa using hω.trans_lt hcof))
  let pts (n : ℕ) (p : (r n).out) := (A n).point (i,p)
  have hp (n p) : pts n p ∈ G n := (A n).mem _
  have back (m n : ℕ) (hmn : m < n) (p : (r m).out) (q : (r n).out) :
      pts m p ∉ F (pts n q) := by
    intro he
    have hl := step n (i,q) m hmn (pts m p) he
    rw [show (A m).color (pts m p) = i from (A m).recover _] at hl
    exact hl.not_gt (hcut _ (mem_range_self n))
  refine ⟨⋃ n,range (pts n),?_,?_⟩
  · intro n
    have inj : Injective (pts n) := fun _ _ h => congrArg Prod.snd ((A n).point.injective h)
    calc
      r n = #(range (pts n)) := by rw [mk_range_eq _ inj,mk_out]
      _ ≤ _ := mk_le_mk_of_subset (subset_iUnion (fun k => range (pts k)) n)
  · intro x hx y hy hne
    obtain ⟨m,p,rfl⟩ := mem_iUnion.mp hx
    obtain ⟨n,q,rfl⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy m n with h|rfl|h
    · exact (hsep m n h _ (hp ..) _ (hp ..)).2
    · exact hfree _ (hp ..) (hp ..) hne
    · exact back n m h q p

/-- Hajnal's free-set theorem in the countable-cofinality case of Juhász's
discrete-set argument. Each point forbids at most κ neighbors. -/
theorem countable_cofinal_free_set (X : Type) (F : X → Set X) (κ : Cardinal.{0})
    (hω : ℵ₀ ≤ κ) (hF : ∀ x, #(F x) ≤ κ) (r : ℕ → Cardinal.{0}) (hr : StrictMono r)
    (reg : ∀ n, (r n).IsRegular) (bounds : ∀ n, κ < r n ∧ r n < #X)
    (sup_eq : (⨆ n, r n) = #X) :
    ∃ D : Set X, #D = #X ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  classical
  let I := (Order.succ κ).ord.ToType
  have hI : #I = Order.succ κ := by simp [I]
  have hκI : κ < #I := (Order.lt_succ κ).trans_eq hI.symm
  have : Nonempty I := (mk_ne_zero_iff).mp (aleph0_pos.trans (hω.trans_lt hκI)).ne'
  have hcof : κ < Order.cof I := by
    change κ < Order.cof (Order.succ κ).ord.ToType
    rw [Ordinal.cof_toType,(isRegular_succ hω).cof_ord]
    exact Order.lt_succ _
  let s n := r (n+1)
  have hs (n) : #I < s n := hI.trans_lt
      ((Order.succ_le_of_lt (bounds n).1).trans_lt (hr (Nat.lt_succ_self n)))
  choose B hB hfree using fun n => regular_free_subset (I := I) F κ (s n) hω hκI (hs n)
    (reg (n+1)) (bounds (n+1)).2.le hF
  obtain ⟨G,hGB,hG,hsep⟩ := separated_rows F κ hF s (fun _ _ hij => hr (Nat.succ_lt_succ hij))
    (fun n => (bounds (n+1)).1.le) hω B hB
  obtain ⟨D,hD,hd⟩ := free_of_regular_rows (I := I) F κ hω hcof hF G s (fun n => (hG n).ge)
    (fun n => reg (n+1)) hs hsep (fun n => (hfree n).mono (hGB n))
  refine ⟨D,le_antisymm (mk_set_le _) ?_,fun _ hx _ hy => hd hx hy⟩
  rw [← sup_eq]
  exact ciSup_le' fun n => (hr (Nat.lt_succ_self n)).le.trans (hD n)

end TopologyByExample.Hajnal

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.IncidenceAxes
section _Consolidated_015

/-!
# Incidence blocks on coordinate lines

Form the restricted direct product of the groups in a family of incidence
models. Each coordinate line carries a copy of the blocks of its model.
Changing the base point acts by a left translation on that coordinate, so
the family of blocks on a line is independent of the chosen base point.

Blocks on distinct lines intersect in at most one point. On the same line
distinct blocks meet in finitely many points by the choice of the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Axes

variable {I : Type}

/-- The subgroup of tuples that equal the identity off a finite set. -/
def finiteSupport (M : I → Model) : Subgroup (∀ i, (M i).G) where
  carrier := {x | {i | x i ≠ 1}.Finite}
  one_mem' := by simp
  inv_mem' := by intro x hx; simpa using hx
  mul_mem' := by
    intro x y hx hy
    apply Set.Finite.subset (Set.Finite.union hx hy)
    exact fun i hi ↦ by_contra fun hn ↦ hi (by
      rw [Pi.mul_apply, by_contra fun h ↦ hn (Or.inl h), by_contra fun h ↦ hn (Or.inr h), one_mul])

/-- The restricted direct product of the groups of the models. -/
abbrev GroupOf (M : I → Model) := ↥(finiteSupport M)
variable {M : I → Model}

/-- Insert an element into one coordinate of the identity. -/
def put (i : I) (a : (M i).G) : GroupOf M := by
  classical
  refine ⟨Pi.mulSingle i a, (finite_singleton i).subset ?_⟩
  intro j hj
  by_contra h
  exact hj (by simp [show j ≠ i from h])

/-- Reading an inserted coordinate. -/
@[simp] theorem put_same (i : I) (a : (M i).G) : (put (M := M) i a).val i = a := by
  classical
  simp [put]

/-- All other coordinates of an insertion are trivial. -/
theorem put_other {i j : I} (hne : j ≠ i) (a : (M i).G) :
    (put (M := M) i a).val j = 1 := by
  classical
  simp [put, hne]

/-- Insertion preserves the identity. -/
@[simp] theorem put_one (i : I) : put (M := M) i 1 = 1 := by
  classical
  apply Subtype.ext
  simp [put]

/-- Insertion preserves multiplication. -/
theorem put_mul (i : I) (a b : (M i).G) :
    put (M := M) i (a * b) = put (M := M) i a * put (M := M) i b := by
  classical
  apply Subtype.ext
  exact Pi.mulSingle_mul (f := fun j ↦ (M j).G) i a b

/-- Insertion is injective. -/
theorem put_inj (i : I) : Injective (put (M := M) i) := by
  intro a b h
  simpa using congrArg (fun x : GroupOf M ↦ x.val i) h

/-- Single-coordinate insertions generate the restricted product. -/
theorem induction_put {P : GroupOf M → Prop} (h1 : P 1)
    (hs : ∀ x, P x → ∀ i a, P (x * put (M := M) i a)) (x : GroupOf M) : P x := by
  have aux (s : Set I) (hf : s.Finite) :
      ∀ y : GroupOf M, (∀ i ∉ s, y.val i = 1) → P y := by
    induction s, hf using Set.Finite.induction_on with
    | empty =>
      intro y hy
      have he : y = 1 := Subtype.ext (funext fun i ↦ hy i (notMem_empty i))
      rwa [he]
    | @insert i s _ _ ih =>
      intro y hy
      let a := put (M := M) i (y.val i)
      have hp : P (y * a⁻¹) := by
        apply ih
        intro j hj
        change y.val j * (a.val j)⁻¹ = 1
        by_cases he : j = i
        · subst j
          simp [a]
        rw [show a.val j = 1 from put_other he _, hy j (by simp [he, hj])]
        simp
      simpa [a] using hs _ hp i (y.val i)
  exact aux {i | x.val i ≠ 1} x.property x fun _ h ↦ not_not.mp h

/-- Distinct directions yield distinct tuples with one nonidentity coordinate. -/
instance [Uncountable I] : Uncountable (GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  apply Injective.uncountable (f := fun i ↦ put (M := M) i (a i))
  intro i j hij
  by_contra hn
  have he := congrArg (fun x : GroupOf M ↦ x.val i) hij
  exact ha i ((put_same (M := M) i _).symm.trans (he.trans (put_other hn _)))

/-- Parametrize the line through x varying only coordinate i. -/
def lineMap (x : GroupOf M) (i : I) (y : (M i).X) : GroupOf M := x * put (M := M) i y.val

/-- The incidence blocks on all coordinate lines. -/
def blocks (M : I → Model) : Set (Set (GroupOf M)) :=
  {B | ∃ x i a, B = lineMap x i '' block (M i).S a}

/-- The parameter is recovered from the varying coordinate. -/
theorem lineMap_inj (x : GroupOf M) (i : I) : Injective (lineMap x i) :=
  fun _ _ h ↦ Point.ext (put_inj (M := M) i (mul_left_cancel h))

/-- Parameter one gives the base point. -/
@[simp] theorem lineMap_one (x : GroupOf M) (i : I) : lineMap x i ⟨1⟩ = x := by
  simp [lineMap]

/-- A line contains its base point. -/
theorem self_mem_line (x : GroupOf M) (i : I) : x ∈ range (lineMap x i) :=
  ⟨⟨1⟩, lineMap_one _ _⟩

/-- Changing the base point translates the parameters on the left. -/
theorem lineMap_shift (x : GroupOf M) (i : I) (a b : (M i).X) :
    lineMap (lineMap x i a) i b = lineMap x i (left (M i).S a.val b) := by
  change x * put (M := M) i a.val * put (M := M) i b.val =
    x * put (M := M) i (a.val * b.val)
  rw [put_mul, mul_assoc]

/-- A change of base point does not change the line. -/
theorem line_of_mem {x y : GroupOf M} {i : I} (h : y ∈ range (lineMap x i)) :
    range (lineMap y i) = range (lineMap x i) := by
  obtain ⟨a, rfl⟩ := h
  ext z
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨_, (lineMap_shift _ _ _ _).symm⟩
  · rintro ⟨b, rfl⟩
    refine ⟨(left (M i).S a.val).symm b, ?_⟩
    rw [lineMap_shift, Homeomorph.apply_symm_apply]

/-- Every other coordinate is constant along a line. -/
theorem line_coord {x y : GroupOf M} {i j : I} (hy : y ∈ range (lineMap x i))
    (hji : j ≠ i) : y.val j = x.val j := by
  obtain ⟨a, rfl⟩ := hy
  change x.val j * (put (M := M) i a.val).val j = x.val j
  rw [put_other hji, mul_one]

private theorem cross {x y : GroupOf M} {i j : I} (hne : i ≠ j) :
    (range (lineMap x i) ∩ range (lineMap y j)).Subsingleton := by
  intro a ha b hb
  apply Subtype.ext
  funext k
  by_cases h : k = i
  · subst k
    exact (line_coord ha.2 hne).trans (line_coord hb.2 hne).symm
  exact (line_coord ha.1 h).trans (line_coord hb.1 h).symm

/-- Distinct lines meet in at most one point. -/
theorem line_inter {x y : GroupOf M} {i j : I}
    (h : range (lineMap x i) ≠ range (lineMap y j)) :
    (range (lineMap x i) ∩ range (lineMap y j)).Subsingleton := by
  by_cases hij : i = j
  · subst j
    intro a ha
    exact (h ((line_of_mem ha.1).symm.trans (line_of_mem ha.2))).elim
  exact cross hij

/-- Equal lines have the same direction. -/
theorem direction_eq {x y : GroupOf M} {i j : I}
    (h : range (lineMap x i) = range (lineMap y j)) : i = j := by
  by_contra hn
  have hf := (cross (x := x) (y := y) hn).finite
  rw [← h, inter_self] at hf
  exact infinite_range_of_injective (lineMap_inj x i) hf

/-- Each block is an infinite image of the given label set. -/
theorem block_infinite {B : Set (GroupOf M)} (h : B ∈ blocks M) : B.Infinite := by
  obtain ⟨x, i, a, rfl⟩ := h
  exact (block_inf (M i).labels a).image (lineMap_inj x i).injOn

/-- The blocks are countable even when there are uncountably many coordinates. -/
theorem block_countable {B : Set (GroupOf M)} (h : B ∈ blocks M) : B.Countable := by
  obtain ⟨x, i, a, rfl⟩ := h
  exact (Set.to_countable _).image _

/-- A block can be described from any base point on its line. -/
theorem block_of_subset {x : GroupOf M} {i : I} {B : Set (GroupOf M)}
    (hb : B ∈ blocks M) (h : B ⊆ range (lineMap x i)) :
    ∃ a, B = lineMap x i '' block (M i).S a := by
  have hi := block_infinite hb
  obtain ⟨y, j, a, rfl⟩ := hb
  have he : range (lineMap y j) = range (lineMap x i) := by
    by_contra hn
    exact hi ((line_inter hn).finite.subset (subset_inter (image_subset_range _ _) h))
  obtain rfl := direction_eq he
  obtain ⟨b, rfl⟩ := (show y ∈ range (lineMap x j) by rw [← he]; exact self_mem_line _ _)
  obtain ⟨c, hc⟩ := map_block (M j).labels (M j).fc (left (M j).S b.val) a
  refine ⟨c, ?_⟩
  rw [← hc, image_image]
  simp only [← lineMap_shift]

/-- Distinct blocks intersect in a finite set, whether or not they share a line. -/
theorem distinct_finite {B C : Set (GroupOf M)} (hb : B ∈ blocks M) (hc : C ∈ blocks M)
    (hne : B ≠ C) : (B ∩ C).Finite := by
  obtain ⟨x, i, a, rfl⟩ := hb
  by_cases h : C ⊆ range (lineMap x i)
  · obtain ⟨b, rfl⟩ := block_of_subset hc h
    rw [← image_inter (lineMap_inj x i)]
    exact (block_inter (M i).labels (M i).fc
      (show a ≠ b by rintro rfl; exact hne rfl)).image _
  obtain ⟨y, j, b, rfl⟩ := hc
  have hd : range (lineMap x i) ≠ range (lineMap y j) :=
    fun e ↦ h (by rw [e]; exact image_subset_range _ _)
  exact (line_inter hd).finite.subset (inter_subset_inter
    (image_subset_range _ _) (image_subset_range _ _))

/-- Left translations carry incidence blocks to incidence blocks. -/
theorem left_block (g : GroupOf M) {B : Set (GroupOf M)} (hb : B ∈ blocks M) :
    (g * ·) '' B ∈ blocks M := by
  obtain ⟨x, i, a, rfl⟩ := hb
  refine ⟨g * x, i, a, ?_⟩
  rw [image_image]
  exact congrArg (fun f ↦ f '' block (M i).S a)
    (funext fun z ↦ (mul_assoc g x (put (M := M) i z.val)).symm)

end TopologyByExample.Spaces.Incidence.Axes

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.InfiniteProductNoIsolatedPoints
section _Consolidated_016

/-!
# Infinite products have no isolated points

* `TopologyByExample.perfectSpace_pi_of_infinite`: a product of infinitely many spaces with at
  least two points each has no isolated points.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A product of infinitely many topological spaces, each with at least two points, has no
isolated points: a basic open set restricts only finitely many coordinates, and a point can be
changed at any other coordinate. -/
theorem perfectSpace_pi_of_infinite {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [Infinite ι] [∀ i, Nontrivial (A i)] : PerfectSpace (∀ i, A i) := by
  classical
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine mem_closure_iff.2 fun o ho hxo ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho x hxo
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset I
  obtain ⟨y, hy⟩ := exists_ne (x i)
  refine ⟨Function.update x i y, hsub fun a ha ↦ ?_, fun h ↦ hy ?_⟩
  · have hai : a ≠ i := fun h ↦ hi (h ▸ ha)
    rw [Function.update_of_ne hai]
    exact (hu a ha).2
  · have h' := congrFun (mem_singleton_iff.1 h) i
    simpa using h'

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.InfiniteThinning
section _Consolidated_017

/-!
# Helpers: splitting infinite sets, and sequential discreteness from thinning

Two elementary facts used by several examples.

* An infinite set contains an infinite subset that does not belong to a given ultrafilter: split
  the set into two disjoint infinite halves, and the ultrafilter contains at most one of them.
* A `T₁` space in which every point has, for each infinite set, an open neighbourhood missing
  infinitely many of its points is sequentially discrete.

The declarations are in the namespace `TopologyByExample.InfiniteThinning`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.InfiniteThinning

/-- An infinite set is the union of two disjoint infinite subsets (we only need the two
subsets). -/
theorem exists_disjoint_infinite_subsets {α : Type*} {R : Set α} (hR : R.Infinite) :
    ∃ R₁ ⊆ R, ∃ R₂ ⊆ R, R₁.Infinite ∧ R₂.Infinite ∧ Disjoint R₁ R₂ := by
  let e := hR.natEmbedding R
  have he : Function.Injective fun k : ℕ ↦ (e k : α) :=
    Subtype.val_injective.comp e.injective
  refine ⟨range fun k ↦ (e (2 * k) : α), ?_, range fun k ↦ (e (2 * k + 1) : α), ?_,
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h),
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h), ?_⟩
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rw [disjoint_iff_forall_ne]
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have := he h
    omega

/-- An infinite set has an infinite subset outside a given ultrafilter. -/
theorem exists_infinite_subset_notMem {α : Type*} {R : Set α} (hR : R.Infinite)
    (u : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u := by
  obtain ⟨R₁, h₁, R₂, h₂, hi₁, hi₂, hd⟩ := exists_disjoint_infinite_subsets hR
  by_cases hm : R₁ ∈ u
  · refine ⟨R₂, h₂, hi₂, fun hm₂ ↦ ?_⟩
    have h := inter_mem hm hm₂
    rw [hd.inter_eq] at h
    exact u.empty_notMem h
  · exact ⟨R₁, h₁, hi₁, hm⟩

/-- An infinite set has an infinite subset outside two given ultrafilters. -/
theorem exists_infinite_subset_notMem₂ {α : Type*} {R : Set α} (hR : R.Infinite)
    (u v : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u ∧ H ∉ v := by
  obtain ⟨H₁, h₁, hi₁, hu⟩ := exists_infinite_subset_notMem hR u
  obtain ⟨H₂, h₂, hi₂, hv⟩ := exists_infinite_subset_notMem hi₁ v
  exact ⟨H₂, h₂.trans h₁, hi₂, fun h ↦ hu (mem_of_superset h h₂), hv⟩

variable {X : Type*} [TopologicalSpace X]

/-- A `T₁` space is sequentially discrete if every point has, for each infinite set, an open
neighbourhood missing infinitely many of its points. -/
theorem sequentiallyDiscreteSpace_of_thinning [T1Space X] (hT : ∀ A : Set X, A.Infinite → ∀ x : X,
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite) :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hne
  rw [not_eventually] at hne
  have hN : {n | u n ≠ x}.Infinite := Nat.frequently_atTop_iff_infinite.1 hne
  set A := u '' {n | u n ≠ x}
  by_cases hA : A.Finite
  · have hxA : x ∉ A := by rintro ⟨n, hn, h⟩; exact hn h
    have hev := hu (hA.isClosed.isOpen_compl.mem_nhds hxA)
    rw [← Nat.cofinite_eq_atTop] at hev
    refine hN (hev.subset fun n hn ↦ ?_)
    exact fun h ↦ h ⟨n, hn, rfl⟩
  · obtain ⟨U, hU, hxU, hAU⟩ := hT A hA x
    have hev := hu (hU.mem_nhds hxU)
    rw [← Nat.cofinite_eq_atTop] at hev
    have hsub : A \ U ⊆ u '' {n | u n ∉ U} := by
      rintro y ⟨⟨n, -, rfl⟩, h⟩
      exact ⟨n, h, rfl⟩
    exact hAU ((hev.image u).subset hsub)

end TopologyByExample.InfiniteThinning

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.IntervalGaps
section _Consolidated_018

/-!
# Endpoints of gaps in a closed subset of the interval

A closed subset containing both endpoints has a nearest point on each side
of every interval point. Outside the closed subset these are the endpoints
of a complementary interval and are constant throughout that gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.Peano

/-- A closed subset of the unit interval containing its two endpoints. -/
structure IntervalClosedSet where
  /-- The subset, viewed in the real line. -/
  carrier : Set ℝ
  /-- The subset is closed. -/
  isClosed : IsClosed carrier
  /-- All its points lie in the unit interval. -/
  subset_unitInterval : carrier ⊆ unitInterval
  /-- The left endpoint is present. -/
  zero_mem : 0 ∈ carrier
  /-- The right endpoint is present. -/
  one_mem : 1 ∈ carrier

namespace IntervalClosedSet

variable (C : IntervalClosedSet)

/-- The carrier is compact. -/
theorem isCompact : IsCompact C.carrier :=
  isCompact_Icc.of_isClosed_subset C.isClosed C.subset_unitInterval

instance : CompactSpace C.carrier := isCompact_iff_compactSpace.mp C.isCompact

/-- The part of the closed subset to the left of an interval point is compact. -/
theorem isCompact_left (t : unitInterval) : IsCompact (C.carrier ∩ Iic (t : ℝ)) :=
  C.isCompact.inter_right isClosed_Iic

/-- The part of the closed subset to the right of an interval point is compact. -/
theorem isCompact_right (t : unitInterval) : IsCompact (C.carrier ∩ Ici (t : ℝ)) :=
  C.isCompact.inter_right isClosed_Ici

/-- Zero witnesses nonemptiness on the left. -/
theorem nonempty_left (t : unitInterval) : (C.carrier ∩ Iic (t : ℝ)).Nonempty :=
  ⟨0, C.zero_mem, t.property.1⟩

/-- One witnesses nonemptiness on the right. -/
theorem nonempty_right (t : unitInterval) : (C.carrier ∩ Ici (t : ℝ)).Nonempty :=
  ⟨1, C.one_mem, t.property.2⟩

/-- The nearest point of the closed subset on the left. -/
def left (t : unitInterval) : C.carrier :=
  ⟨sSup (C.carrier ∩ Iic (t : ℝ)), ((C.isCompact_left t).sSup_mem (C.nonempty_left t)).1⟩

/-- The nearest point of the closed subset on the right. -/
def right (t : unitInterval) : C.carrier :=
  ⟨sInf (C.carrier ∩ Ici (t : ℝ)), ((C.isCompact_right t).sInf_mem (C.nonempty_right t)).1⟩

/-- The left endpoint precedes the interval point. -/
theorem left_le (t : unitInterval) : (C.left t : ℝ) ≤ t :=
  ((C.isCompact_left t).sSup_mem (C.nonempty_left t)).2

/-- The right endpoint follows the interval point. -/
theorem le_right (t : unitInterval) : (t : ℝ) ≤ C.right t :=
  ((C.isCompact_right t).sInf_mem (C.nonempty_right t)).2

/-- Every carrier point on the left lies before the selected left endpoint. -/
theorem le_left {t : unitInterval} {x : ℝ} (hx : x ∈ C.carrier) (hxt : x ≤ t) :
    x ≤ C.left t := le_csSup (C.isCompact_left t).bddAbove ⟨hx, hxt⟩

/-- Every carrier point on the right lies after the selected right endpoint. -/
theorem right_le {t : unitInterval} {x : ℝ} (hx : x ∈ C.carrier) (htx : (t : ℝ) ≤ x) :
    (C.right t : ℝ) ≤ x := csInf_le (C.isCompact_right t).bddBelow ⟨hx, htx⟩

/-- At a carrier point the selected left endpoint is the point itself. -/
theorem left_eq {t : unitInterval} (ht : (t : ℝ) ∈ C.carrier) : (C.left t : ℝ) = t :=
  le_antisymm (C.left_le t) (C.le_left ht le_rfl)

/-- At a carrier point the selected right endpoint is the point itself. -/
theorem right_eq {t : unitInterval} (ht : (t : ℝ) ∈ C.carrier) : (C.right t : ℝ) = t :=
  le_antisymm (C.right_le ht le_rfl) (C.le_right t)

/-- Outside the closed subset the left endpoint is strictly earlier. -/
theorem left_lt {t : unitInterval} (ht : (t : ℝ) ∉ C.carrier) : (C.left t : ℝ) < t :=
  lt_of_le_of_ne (C.left_le t) (fun he ↦ ht (he ▸ (C.left t).property))

/-- Outside the closed subset the right endpoint is strictly later. -/
theorem lt_right {t : unitInterval} (ht : (t : ℝ) ∉ C.carrier) : (t : ℝ) < C.right t :=
  lt_of_le_of_ne (C.le_right t) (fun he ↦ ht (he.symm ▸ (C.right t).property))

/-- The open interval between the selected endpoints contains no carrier point. -/
theorem not_mem_between (t : unitInterval) {x : ℝ}
    (hx : x ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : x ∉ C.carrier := by
  intro hxC
  rcases le_total x (t : ℝ) with h | h
  · exact (not_lt_of_ge (C.le_left hxC h)) hx.1
  · exact (not_lt_of_ge (C.right_le hxC h)) hx.2

/-- The selected left endpoint is constant throughout a complementary interval. -/
theorem left_eq_of_between {t s : unitInterval}
    (hs : (s : ℝ) ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : C.left s = C.left t := by
  apply Subtype.ext
  apply le_antisymm
  · by_contra h
    exact C.not_mem_between t ⟨not_le.mp h, (C.left_le s).trans_lt hs.2⟩ (C.left s).property
  · exact C.le_left (C.left t).property hs.1.le

/-- The selected right endpoint is constant throughout a complementary interval. -/
theorem right_eq_of_between {t s : unitInterval}
    (hs : (s : ℝ) ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : C.right s = C.right t := by
  apply Subtype.ext
  apply le_antisymm
  · exact C.right_le (C.right t).property hs.2.le
  · by_contra h
    exact C.not_mem_between t ⟨hs.1.trans_le (C.le_right s), not_le.mp h⟩ (C.right s).property

/-- Overlapping complementary intervals have the same endpoints. -/
theorem endpoints_eq_of_overlap {t s : unitInterval} {x : ℝ}
    (hxt : x ∈ Ioo (C.left t : ℝ) (C.right t : ℝ))
    (hxs : x ∈ Ioo (C.left s : ℝ) (C.right s : ℝ)) :
    C.left t = C.left s ∧ C.right t = C.right s := by
  have hxI : x ∈ unitInterval :=
    ⟨(C.subset_unitInterval (C.left t).property).1.trans hxt.1.le,
      hxt.2.le.trans (C.subset_unitInterval (C.right t).property).2⟩
  let u : unitInterval := ⟨x, hxI⟩
  exact ⟨(C.left_eq_of_between (s := u) hxt).symm.trans (C.left_eq_of_between hxs),
    (C.right_eq_of_between (s := u) hxt).symm.trans (C.right_eq_of_between hxs)⟩

end IntervalClosedSet
end TopologyByExample.Peano

end
end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.LargeSubtrees
section _Consolidated_019

/-!
# Small subsets of the rigid tree are nowhere dense

Every nonempty open set contains a whole subtree. The children of its root
give disjoint open subtrees indexed by the entire alphabet. A set whose
closure contains the original open set must meet each of these subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.Spaces.BranchCard

open Branch

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- A set smaller than the alphabet is nowhere dense. -/
theorem small (A : Set (X k)) (h : #A < #I) : IsNowhereDense A := by
  rw [IsNowhereDense, Set.eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨S, hs, hS⟩ := (Branch.nhds k x _).mp (mem_interior_iff_mem_nhds.mp hx)
  have hn : S ≠ Set.univ := by
    intro he
    have ht := hs.trans_le (BranchCard.bound _)
    rw [he, mk_univ] at ht
    exact lt_irrefl _ ht
  obtain ⟨i, hi⟩ := Set.nonempty_compl.mpr hn
  let t := i :: val k x
  have hit (j : I) : ∃ y : A, (j :: t) <:+ val k y.val := by
    let z := pt k (j :: t)
    have hz : z ∈ closure A := hS (.inr ⟨i, hi, List.suffix_cons j t⟩)
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hz _ (basic_open k z ∅ (empty_lt k z))
      (mem_basic k z ∅)
    exact ⟨⟨y, ha⟩, basic_suffix k hy⟩
  choose f hf using hit
  apply h.not_ge (mk_le_of_injective (f := f) ?_)
  intro j l he
  have hj := hf j
  rw [he] at hj
  have heq := List.suffix_of_suffix_length_le hj (hf l) le_rfl
  exact (List.cons.inj (heq.eq_of_length rfl)).1

end TopologyByExample.Spaces.BranchCard

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.LinesWithOrigins
section _Consolidated_020

/-!
# Spaces with several origins, and the lines with several origins

## The construction

Let `X` be a topological space, `p : X` a point and `I` a set. The space `WithOrigins X p I` is `X`
with the point `p` replaced by one point `origin i` for each `i : I`: it is the quotient of the
disjoint union `Σ _ : I, X` of copies of `X`, one *sheet* for each `i`, by the relation identifying
the copies of each point other than `p`. We write `mk x i` for the class of `x` on sheet `i`, so
`mk x i = mk x j` for `x ≠ p`, and `origin i = mk p i`; the sheet `i` is the map
`chart i = (mk · i)`.

We take the quotient, the standard definition, rather than a topology on a type of points such as
`{x // x ≠ p} ⊕ I`: the neighbourhoods are then easiest to handle through the sheets, since a set is
open exactly when its preimage in every sheet is open (`isOpen_iff`), and degenerate parameters
behave as they should (for empty `I` the quotient is empty, for a single origin it is
`X`).

When `X` is T₁ every sheet is an open embedding (`isOpenEmbedding_chart`) whose range is the space
without the other origins, so the space is locally homeomorphic to `X`, and the local properties of
`X` pass to it: T₁, first countability, local compactness, local path connectedness. When `p` is
not isolated, every neighbourhood of one origin has all the origins in its closure
(`origin_mem_closure`). So two origins have no disjoint neighbourhoods, the space is not
semiregular, and for infinitely many origins it is neither locally relatively compact nor
countably paracompact.

## The family

`LineWithOrigins I` is the real line with `0` replaced by the origins `i : I`. (The circle with two
origins, `TopologyByExample.CircleTwoOrigins`, is in `TopologyByExample.Spaces.CircleTwoOrigins`.)

## Main statements

* `TopologyByExample.WithOrigins.isOpenEmbedding_chart`: every sheet is an open embedding.
* `TopologyByExample.WithOrigins.origin_mem_closure`: every neighbourhood of an origin has every
  origin in its closure.
* `TopologyByExample.WithOrigins.finite_setOf_origin_mem`: a compact set contains finitely many
  origins.
* `TopologyByExample.LineWithOrigins`: the values of the family (`t1Space`,
  `firstCountableTopology`, `separableSpace`, `pathPreconnectedSpace`, `locallyPathConnectedSpace`,
  `baireSpace`, `locallyCompactSpace`, `not_pseudocompactSpace`, `not_semiregularSpace`,
  `secondCountableTopology`, `paracompactSpace`,
  `locallyRelativelyCompactSpace`, `not_locallyRelativelyCompactSpace`,
  `not_countablyParacompactSpace`, `not_countableExtent`) and its results.
* `TopologyByExample.WithOrigins.onePointHomeomorph`: for finitely many origins, the one-point
  compactification of `WithOrigins X p I` is `WithOrigins (OnePoint X) p I`.

## Tags

line with two origins, non-Hausdorff manifold

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

universe u v

namespace TopologyByExample

/-! ### The construction -/

variable (X : Type u) (p : X) (I : Type v)

/-- The relation on the sheets `Σ _ : I, X` identifying the copies of each point other than
`p`. -/
def WithOrigins.setoid : Setoid (Σ _ : I, X) where
  r a b := a.2 = b.2 ∧ (a.2 = p → a.1 = b.1)
  iseqv := ⟨fun _ ↦ ⟨rfl, fun _ ↦ rfl⟩,
    fun h ↦ ⟨h.1.symm, fun hb ↦ (h.2 (h.1.trans hb)).symm⟩,
    fun h h' ↦ ⟨h.1.trans h'.1, fun ha ↦ (h.2 ha).trans (h'.2 (h.1.symm.trans ha))⟩⟩

/-- The space `X` with the point `p` replaced by one *origin* for each `i : I`: the quotient of
one copy of `X` for each `i : I` identifying the copies of each point other than `p`. -/
def WithOrigins : Type (max u v) :=
  Quotient (WithOrigins.setoid X p I)

namespace WithOrigins

variable {X p I}

/-- The point `x` of the copy (sheet) `i`. -/
def mk (x : X) (i : I) : WithOrigins X p I :=
  Quotient.mk (WithOrigins.setoid X p I) ⟨i, x⟩

/-- The sheet `i`: the map sending `x` to its copy on sheet `i`. -/
def chart (i : I) : X → WithOrigins X p I :=
  fun x ↦ mk x i

/-- The origin `i`, the copy of `p` on sheet `i`. -/
def origin (i : I) : WithOrigins X p I :=
  mk p i

/-- The projection to `X`, forgetting the sheet. -/
def proj : WithOrigins X p I → X :=
  Quotient.lift (s := WithOrigins.setoid X p I) (fun a ↦ a.2) fun _ _ h ↦ h.1

@[simp]
theorem chart_apply (i : I) (x : X) : chart i x = (mk x i : WithOrigins X p I) :=
  rfl

@[simp]
theorem proj_mk (x : X) (i : I) : proj (mk x i : WithOrigins X p I) = x :=
  rfl

/-- Two points coincide exactly when they lie over the same point of `X`, on the same sheet if
that point is `p`. -/
theorem mk_eq_mk_iff {x y : X} {i j : I} :
    (mk x i : WithOrigins X p I) = mk y j ↔ x = y ∧ (x = p → i = j) :=
  Quotient.eq (r := WithOrigins.setoid X p I)

/-- Away from `p` the sheets agree. -/
theorem mk_eq_mk_of_ne {x : X} (hx : x ≠ p) (i j : I) :
    (mk x i : WithOrigins X p I) = mk x j :=
  mk_eq_mk_iff.2 ⟨rfl, fun h ↦ absurd h hx⟩

/-- Distinct sheets give distinct origins. -/
theorem origin_injective : Function.Injective (origin : I → WithOrigins X p I) :=
  fun _ _ h ↦ (mk_eq_mk_iff.1 h).2 rfl

/-- Every point lies on some sheet. -/
theorem exists_mk (q : WithOrigins X p I) : ∃ x i, mk x i = q :=
  Quotient.inductionOn (s := WithOrigins.setoid X p I) q fun a ↦ ⟨a.2, a.1, rfl⟩

/-- A sheet is injective. -/
theorem chart_injective (i : I) : Function.Injective (chart i : X → WithOrigins X p I) :=
  fun _ _ h ↦ (mk_eq_mk_iff.1 h).1

/-- The space is empty exactly when there are no origins (for nonempty `X`). -/
instance [IsEmpty I] : IsEmpty (WithOrigins X p I) :=
  ⟨fun q ↦ by obtain ⟨_, i, -⟩ := exists_mk q; exact isEmptyElim i⟩

instance [Nonempty I] : Nonempty (WithOrigins X p I) :=
  ⟨origin (Classical.arbitrary I)⟩

/-- The preimage in sheet `j` of the image of a set under sheet `i`. -/
theorem chart_preimage_chart_image (i j : I) (s : Set X) :
    chart j ⁻¹' (chart i '' s : Set (WithOrigins X p I)) = {x | x ∈ s ∧ (x = p → j = i)} := by
  ext x
  simp only [mem_preimage, mem_image, chart_apply, mk_eq_mk_iff, mem_ofPred_eq]
  constructor
  · rintro ⟨y, hy, rfl, h⟩
    exact ⟨hy, fun hp ↦ (h hp).symm⟩
  · rintro ⟨hx, h⟩
    exact ⟨x, hx, rfl, fun hp ↦ (h hp).symm⟩

/-- The only origin on sheet `i` is the origin `i`. -/
theorem origin_mem_range_chart_iff {i j : I} :
    (origin j : WithOrigins X p I) ∈ range (chart i) ↔ j = i := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨rfl, h⟩ := mk_eq_mk_iff.1 hx
    exact (h rfl).symm
  · rintro rfl
    exact ⟨p, rfl⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (WithOrigins X p I) :=
  inferInstanceAs (TopologicalSpace (Quotient (WithOrigins.setoid X p I)))

/-- A set is open exactly when its preimage in every sheet is open. -/
theorem isOpen_iff {s : Set (WithOrigins X p I)} : IsOpen s ↔ ∀ i, IsOpen (chart i ⁻¹' s) :=
  isOpen_sigma_iff (σ := fun _ : I ↦ X) (s := Quotient.mk (WithOrigins.setoid X p I) ⁻¹' s)

/-- A set is closed exactly when its preimage in every sheet is closed. -/
theorem isClosed_iff {s : Set (WithOrigins X p I)} :
    IsClosed s ↔ ∀ i, IsClosed (chart i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Every sheet is continuous. -/
@[fun_prop]
theorem continuous_chart (i : I) : Continuous (chart i : X → WithOrigins X p I) :=
  (continuous_quotient_mk' (s := WithOrigins.setoid X p I)).comp continuous_sigmaMk

/-- The projection is continuous. -/
@[fun_prop]
theorem continuous_proj : Continuous (proj : WithOrigins X p I → X) := by
  exact Continuous.quotient_lift (s := WithOrigins.setoid X p I)
    (continuous_sigma fun _ ↦ continuous_id) _

section T1

variable [T1Space X]

/-- Every sheet is an open map. -/
theorem isOpenMap_chart (i : I) : IsOpenMap (chart i : X → WithOrigins X p I) := by
  intro s hs
  refine isOpen_iff.2 fun j ↦ ?_
  rw [chart_preimage_chart_image]
  by_cases hji : j = i
  · simpa [hji] using hs
  · convert hs.sdiff (isClosed_singleton (x := p)) using 1
    ext x
    simp [hji]

/-- Every sheet is an open embedding: the space is locally homeomorphic to `X`. -/
theorem isOpenEmbedding_chart (i : I) : IsOpenEmbedding (chart i : X → WithOrigins X p I) :=
  .of_continuous_injective_isOpenMap (continuous_chart i) (chart_injective i) (isOpenMap_chart i)

/-- The range of a sheet is open. -/
theorem isOpen_range_chart (i : I) : IsOpen (range (chart i : X → WithOrigins X p I)) :=
  (isOpenEmbedding_chart i).isOpen_range

/-- The neighbourhoods of a point of a sheet are the images of the neighbourhoods in `X`. -/
theorem nhds_mk (x : X) (i : I) : 𝓝 (mk x i : WithOrigins X p I) = map (chart i) (𝓝 x) :=
  ((isOpenEmbedding_chart i).map_nhds_eq x).symm

/-- Every set of origins is closed. -/
theorem isClosed_origin_image (s : Set I) : IsClosed (origin '' s : Set (WithOrigins X p I)) := by
  refine isClosed_iff.2 fun j ↦ Set.Subsingleton.isClosed ?_
  rintro x ⟨i, -, hi⟩ y ⟨k, -, hk⟩
  exact ((mk_eq_mk_iff.1 hi).1.symm).trans (mk_eq_mk_iff.1 hk).1

instance : T1Space (WithOrigins X p I) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  refine isClosed_iff.2 fun j ↦ Set.Subsingleton.isClosed ?_
  rintro y hy z hz
  exact (mk_eq_mk_iff.1 hy).1.trans (mk_eq_mk_iff.1 hz).1.symm

instance [FirstCountableTopology X] : FirstCountableTopology (WithOrigins X p I) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  rw [nhds_mk]
  infer_instance

instance [LocallyCompactSpace X] : LocallyCompactSpace (WithOrigins X p I) := by
  refine ⟨fun q n hn ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  rw [nhds_mk] at hn ⊢
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds (X := X) hn
  exact ⟨chart i '' s, image_mem_map hs, image_subset_iff.2 hsn,
    hsc.image (continuous_chart i)⟩

end T1

instance [LocallyPathConnectedSpace X] : LocallyPathConnectedSpace (WithOrigins X p I) :=
  inferInstanceAs (LocallyPathConnectedSpace (Quotient (WithOrigins.setoid X p I)))

/-- If `X` is path connected and has a point other than `p`, any two points are joined by a path:
on one sheet to a point other than `p`, which lies on every sheet, then on the other sheet. -/
theorem pathPreconnectedSpace [PathConnectedSpace X] [Nontrivial X] :
    PathPreconnectedSpace (WithOrigins X p I) := by
  refine ⟨fun q r ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  obtain ⟨y, j, rfl⟩ := exists_mk r
  obtain ⟨z, hz⟩ := exists_ne p
  have hxz : Joined (mk x i : WithOrigins X p I) (mk z i) :=
    (PathConnectedSpace.joined x z).map (continuous_chart i)
  have hzy : Joined (mk z j : WithOrigins X p I) (mk y j) :=
    (PathConnectedSpace.joined z y).map (continuous_chart j)
  rw [mk_eq_mk_of_ne hz i j] at hxz
  exact hxz.trans hzy

omit [TopologicalSpace X] in
/-- The ranges of the sheets cover the space. -/
theorem iUnion_range_chart : ⋃ i, range (chart i : X → WithOrigins X p I) = univ :=
  eq_univ_of_forall fun q ↦ by
    obtain ⟨x, i, rfl⟩ := exists_mk q
    exact mem_iUnion.2 ⟨i, x, rfl⟩

/-- For countably many origins, a σ-compact `X` gives a σ-compact space. -/
theorem sigmaCompactSpace [SigmaCompactSpace X] [Countable I] :
    SigmaCompactSpace (WithOrigins X p I) := by
  obtain ⟨K, hK, hU⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  refine SigmaCompactSpace.of_countable (range fun a : I × ℕ ↦ chart a.1 '' K a.2)
    (countable_range _) (forall_mem_range.2 fun a ↦ (hK a.2).image (continuous_chart a.1)) ?_
  refine eq_univ_of_forall fun q ↦ ?_
  obtain ⟨x, i, rfl⟩ := exists_mk q
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hU.symm ▸ mem_univ x : x ∈ ⋃ n, K n)
  exact ⟨_, ⟨(i, n), rfl⟩, x, hn, rfl⟩

/-- For finitely many origins, a compact `X` gives a compact space. -/
theorem compactSpace [CompactSpace X] [Finite I] : CompactSpace (WithOrigins X p I) := by
  refine ⟨?_⟩
  rw [← iUnion_range_chart]
  exact isCompact_iUnion fun i ↦ isCompact_range (continuous_chart i)

/-- The union of the copies of a set `s ⊆ X` on all the sheets. -/
def sheets (s : Set X) : Set (WithOrigins X p I) :=
  ⋃ k, chart k '' s

omit [TopologicalSpace X] in
/-- The preimage of `sheets s` in any sheet is `s`. -/
theorem chart_preimage_sheets (j : I) (s : Set X) :
    chart j ⁻¹' (sheets s : Set (WithOrigins X p I)) = s := by
  ext x
  simp only [sheets, preimage_iUnion, chart_preimage_chart_image, mem_iUnion, mem_ofPred_eq]
  exact ⟨fun ⟨_, hx, _⟩ ↦ hx, fun hx ↦ ⟨j, hx, fun _ ↦ rfl⟩⟩

/-- The copies of a closed set on all the sheets form a closed set. -/
theorem isClosed_sheets {s : Set X} (hs : IsClosed s) :
    IsClosed (sheets s : Set (WithOrigins X p I)) :=
  isClosed_iff.2 fun j ↦ by rwa [chart_preimage_sheets]

/-- For finitely many origins, the copies of a compact set on all the sheets form a compact
set. -/
theorem isCompact_sheets [Finite I] {s : Set X} (hs : IsCompact s) :
    IsCompact (sheets s : Set (WithOrigins X p I)) :=
  isCompact_iUnion fun k ↦ hs.image (continuous_chart k)

section T1

variable [T1Space X]

/-- For countably many origins, a second countable `X` gives a second countable space: it is
covered by countably many open sets, each homeomorphic to `X`. -/
theorem secondCountableTopology [SecondCountableTopology X] [Countable I] :
    SecondCountableTopology (WithOrigins X p I) := by
  have : ∀ i, SecondCountableTopology (range (chart i : X → WithOrigins X p I)) := fun i ↦
    (isOpenEmbedding_chart i).isEmbedding.toHomeomorph.symm.secondCountableTopology
  exact secondCountableTopology_of_countable_cover isOpen_range_chart iUnion_range_chart

/-- For finitely many origins, a locally relatively compact `X` gives a locally relatively
compact space: the image on one sheet of an open set with compact closure has its closure inside
the copies of that closure on all the sheets. -/
theorem locallyRelativelyCompactSpace [LocallyRelativelyCompactSpace X] [Finite I] :
    LocallyRelativelyCompactSpace (WithOrigins X p I) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  obtain ⟨U, hU, hxU, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  refine ⟨chart i '' U, isOpenMap_chart i U hU, ⟨x, hxU, rfl⟩,
    (isCompact_sheets hc).of_isClosed_subset isClosed_closure
      (closure_minimal ?_ (isClosed_sheets isClosed_closure))⟩
  rintro _ ⟨y, hy, rfl⟩
  exact mem_iUnion.2 ⟨i, y, subset_closure hy, rfl⟩

/-- For finitely many origins, a paracompact `X` gives a paracompact space: refine the cover on
each sheet and carry the refinements back. -/
theorem paracompactSpace [ParacompactSpace X] [Finite I] :
    ParacompactSpace (WithOrigins X p I) := by
  refine ⟨fun α s hso hsu ↦ ?_⟩
  have hcov : ∀ i, ⋃ a, chart i ⁻¹' s a = univ := fun i ↦ by
    rw [← preimage_iUnion, hsu, preimage_univ]
  choose v hvo hvu hvl hvs using fun i ↦ precise_refinement (fun a ↦ chart i ⁻¹' s a)
    (fun a ↦ (hso a).preimage (continuous_chart i)) (hcov i)
  refine ⟨I × α, fun b ↦ chart b.1 '' v b.1 b.2, fun b ↦ isOpenMap_chart _ _ (hvo _ _), ?_, ?_,
    fun b ↦ ⟨b.2, image_subset_iff.2 (hvs _ _)⟩⟩
  · refine eq_univ_of_forall fun q ↦ ?_
    obtain ⟨x, i, rfl⟩ := exists_mk q
    obtain ⟨a, ha⟩ := mem_iUnion.1 ((hvu i).symm ▸ mem_univ x : x ∈ ⋃ a, v i a)
    exact mem_iUnion.2 ⟨(i, a), x, ha, rfl⟩
  · intro q
    obtain ⟨x, i, rfl⟩ := exists_mk q
    choose t ht hfin using fun k ↦ hvl k x
    refine ⟨chart i '' ⋂ k, t k, ?_, ?_⟩
    · rw [nhds_mk]
      exact image_mem_map (iInter_mem.2 ht)
    · refine ((finite_iUnion fun k ↦ (finite_singleton k).prod (hfin k)).subset ?_)
      rintro ⟨k, a⟩ ⟨_, ⟨y, hy, rfl⟩, z, hz, hyz⟩
      obtain ⟨hzy, -⟩ := mk_eq_mk_iff.1 hyz
      exact mem_iUnion.2 ⟨k, rfl, y, hy, hzy ▸ mem_iInter.1 hz k⟩

/-- A compact set contains only finitely many origins: the sheets are an open cover, and each
contains a single origin. -/
theorem finite_setOf_origin_mem {K : Set (WithOrigins X p I)} (hK : IsCompact K) :
    {i | origin i ∈ K}.Finite := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ range (chart i)) isOpen_range_chart
    ((subset_univ K).trans (iUnion_range_chart (p := p)).symm.subset)
  refine t.finite_toSet.subset fun i hi ↦ ?_
  obtain ⟨k, hk, hik⟩ := mem_iUnion₂.1 (ht hi)
  rwa [origin_mem_range_chart_iff.1 hik]

omit [TopologicalSpace X] [T1Space X] in
/-- A point that is not an origin. -/
theorem mk_ne_origin {x : X} (hx : x ≠ p) (i j : I) : (mk x i : WithOrigins X p I) ≠ origin j :=
  fun h ↦ hx (mk_eq_mk_iff.1 h).1

/-- The origins have no accumulation point: the set of origins is closed and discrete. -/
theorem not_accPt_range_origin (q : WithOrigins X p I) : ¬AccPt q (𝓟 (range origin)) := by
  obtain ⟨x, i, rfl⟩ := exists_mk q
  rw [accPt_iff_nhds]
  intro h
  have honly : ∀ z ∈ range (chart i) ∩ range origin, z = (origin i : WithOrigins X p I) := by
    rintro _ ⟨hz, k, rfl⟩
    rw [origin_mem_range_chart_iff.1 hz]
  obtain ⟨z, hz, hzx⟩ := h _ ((isOpen_range_chart i).mem_nhds ⟨x, rfl⟩)
  have hne : (mk x i : WithOrigins X p I) ≠ origin i := by
    rw [← honly z hz]
    exact hzx.symm
  obtain ⟨z', hz', -⟩ := h _ (inter_mem ((isOpen_range_chart i).mem_nhds ⟨x, rfl⟩)
    (isOpen_compl_singleton.mem_nhds hne))
  exact hz'.1.2 (honly z' ⟨hz'.1.1, hz'.2⟩)

/-- For uncountably many origins, the set of origins is an uncountable set without accumulation
points. -/
theorem not_countableExtent [Uncountable I] :
    ¬∀ s : Set (WithOrigins X p I), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hunc : ¬(range (origin : I → WithOrigins X p I)).Countable := fun hc ↦ by
    have := hc.to_subtype
    exact not_countable (Countable.of_equiv _
      (Equiv.ofInjective (origin : I → WithOrigins X p I) origin_injective).symm)
  obtain ⟨x, hx⟩ := h _ hunc
  exact not_accPt_range_origin x hx

section NotIsolated

variable [(𝓝[≠] p).NeBot]

/-- A neighbourhood of one origin and a neighbourhood of another always meet, at a point other
than an origin. -/
theorem exists_mk_mem_inter {i j : I} {U V : Set (WithOrigins X p I)} (hU : U ∈ 𝓝 (origin i))
    (hV : V ∈ 𝓝 (origin j)) : ∃ x ≠ p, mk x i ∈ U ∩ V := by
  rw [origin, nhds_mk] at hU hV
  have h1 : ∀ᶠ x in 𝓝[≠] p, x ∈ chart i ⁻¹' U ∩ chart j ⁻¹' V :=
    nhdsWithin_le_nhds (inter_mem hU hV)
  have h2 : ∀ᶠ x in 𝓝[≠] p, x ≠ p := self_mem_nhdsWithin
  obtain ⟨x, ⟨hxU, hxV⟩, hxp⟩ := (h1.and h2).exists
  refine ⟨x, hxp, hxU, ?_⟩
  rw [mk_eq_mk_of_ne hxp i j]
  exact hxV

/-- The closure of a neighbourhood of one origin contains every origin. -/
theorem origin_mem_closure {i : I} {U : Set (WithOrigins X p I)} (hU : U ∈ 𝓝 (origin i))
    (j : I) : origin j ∈ closure U :=
  mem_closure_iff_nhds.2 fun _ hV ↦ by
    obtain ⟨_, -, h⟩ := exists_mk_mem_inter hU hV
    exact ⟨_, h.2, h.1⟩

/-- With two origins or more, the space is not Hausdorff. -/
theorem not_t2Space [Nontrivial I] : ¬T2Space (WithOrigins X p I) := by
  intro _
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨U, V, hU, hV, hiU, hjV, hUV⟩ :=
    t2_separation (origin_injective.ne hij : (origin i : WithOrigins X p I) ≠ origin j)
  obtain ⟨_, -, h⟩ := exists_mk_mem_inter (hU.mem_nhds hiU) (hV.mem_nhds hjV)
  exact hUV.ne_of_mem h.1 h.2 rfl

/-- Each sheet has dense range. -/
theorem denseRange_chart (i : I) : DenseRange (chart i : X → WithOrigins X p I) := by
  refine fun q ↦ ?_
  obtain ⟨x, j, rfl⟩ := exists_mk q
  by_cases hx : x = p
  · subst hx
    exact origin_mem_closure ((isOpen_range_chart i).mem_nhds ⟨x, rfl⟩) j
  · exact subset_closure ⟨x, mk_eq_mk_of_ne hx i j⟩

/-- A regular open set containing one origin contains them all. -/
theorem origin_mem_of_isRegularOpen {i : I} {V : Set (WithOrigins X p I)}
    (hV : IsRegularOpen V) (hi : origin i ∈ V) (j : I) : origin j ∈ V := by
  have hVo : IsOpen V := hV.isOpen
  have hsub : chart j '' (chart i ⁻¹' V) ⊆ closure V := by
    rintro _ ⟨x, hx, rfl⟩
    by_cases hxp : x = p
    · subst hxp
      exact origin_mem_closure (hVo.mem_nhds hi) j
    · rw [chart_apply, mk_eq_mk_of_ne hxp j i]
      exact subset_closure hx
  rw [← hV]
  exact interior_maximal hsub (isOpenMap_chart j _ (hVo.preimage (continuous_chart i)))
    ⟨p, hi, rfl⟩

/-- With two origins or more, the space is not semiregular: the range of one sheet is an open
neighbourhood of its origin containing no regular open set around it. -/
theorem not_semiregularSpace [Nontrivial I] : ¬SemiregularSpace (WithOrigins X p I) := by
  intro ⟨h⟩
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨V, hVr, hiV, hVsub⟩ :=
    h.exists_subset_of_mem_open (⟨p, rfl⟩ : (origin i : WithOrigins X p I) ∈ range (chart i))
      (isOpen_range_chart i)
  exact hij.symm (origin_mem_range_chart_iff.1 (hVsub (origin_mem_of_isRegularOpen hVr hiV j)))

/-- A separable `X` gives a separable space. -/
theorem separableSpace [SeparableSpace X] : SeparableSpace (WithOrigins X p I) := by
  cases isEmpty_or_nonempty I with
  | inl _ => infer_instance
  | inr h => exact (denseRange_chart (Classical.arbitrary I)).separableSpace (continuous_chart _)

/-- A Baire space `X` gives a Baire space: the range of a sheet is a dense open subspace
homeomorphic to `X`. -/
theorem baireSpace [BaireSpace X] : BaireSpace (WithOrigins X p I) := by
  cases isEmpty_or_nonempty I with
  | inl _ => exact baire_of_finite
  | inr h =>
    let i := Classical.arbitrary I
    have : BaireSpace (range (chart i : X → WithOrigins X p I)) :=
      (isOpenEmbedding_chart i).isEmbedding.toHomeomorph.baireSpace
    exact baireSpace_of_isOpen_of_dense (isOpen_range_chart i) (denseRange_chart i)

/-- For infinitely many origins, the space is not locally relatively compact: the closure of a
neighbourhood of an origin contains all the origins, and a compact set only finitely many. -/
theorem not_locallyRelativelyCompactSpace [Infinite I] :
    ¬LocallyRelativelyCompactSpace (WithOrigins X p I) := by
  intro ⟨h⟩
  obtain ⟨U, hU, hiU, hc⟩ := h (origin (Classical.arbitrary I))
  refine infinite_univ (α := I) ((finite_setOf_origin_mem hc).subset fun j _ ↦ ?_)
  exact origin_mem_closure (hU.mem_nhds hiU) j

/-- For infinitely many origins, the space is not countably paracompact: for distinct origins
`0ᵢ₀, 0ᵢ₁, …`, the closed sets `{0ᵢₖ : k ≥ n}` decrease to the empty set, but the closure of an
open set containing one of them contains every origin. -/
theorem not_countablyParacompactSpace [Infinite I] :
    ¬CountablyParacompactSpace (WithOrigins X p I) := by
  intro _
  let e := Infinite.natEmbedding I
  let F : ℕ → Set (WithOrigins X p I) := fun n ↦ origin '' (e '' Ici n)
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ isClosed_origin_image _
  have hFa : Antitone F := fun m n hmn ↦ image_mono (image_mono (Ici_subset_Ici.2 hmn))
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun q hq ↦ ?_
    obtain ⟨_, ⟨k, -, rfl⟩, rfl⟩ := mem_iInter.1 hq 0
    obtain ⟨_, ⟨l, hl, hkl⟩, he⟩ := mem_iInter.1 hq (k + 1)
    have : l = k := e.injective (hkl.trans (origin_injective he))
    exact absurd (this ▸ hl : k ∈ Ici (k + 1)) (by simp)
  obtain ⟨G, hGo, hFG, -, hG⟩ := CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc
    hFa hF
  have hmem : origin (e 0) ∈ ⋂ n, closure (G n) := mem_iInter.2 fun n ↦
    origin_mem_closure ((hGo n).mem_nhds (hFG n ⟨e n, ⟨n, Set.mem_Ici.2 le_rfl, rfl⟩, rfl⟩)) (e 0)
  rw [hG] at hmem
  exact hmem

end NotIsolated

end T1

omit [TopologicalSpace X] in
/-- The range of sheet `i` is the space without the origins other than `i`. -/
theorem range_chart (i : I) :
    range (chart i : X → WithOrigins X p I) = {q | ∀ j, q = origin j → j = i} := by
  ext q
  obtain ⟨x, k, rfl⟩ := exists_mk q
  refine ⟨fun h j hj ↦ origin_mem_range_chart_iff.1 (hj ▸ h), fun h ↦ ?_⟩
  by_cases hx : x = p
  · subst hx
    exact h k rfl ▸ ⟨x, rfl⟩
  · exact ⟨x, mk_eq_mk_of_ne hx i k⟩

/-- A map out of the space is continuous exactly when it is continuous on every sheet. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : WithOrigins X p I → Y} :
    Continuous f ↔ ∀ i, Continuous (f ∘ chart i) :=
  (isQuotientMap_quotient_mk' (s := WithOrigins.setoid X p I)).continuous_iff.trans
    continuous_sigma_iff

/-- A homeomorphism `X ≃ₜ Y` taking `p` to `q` induces a homeomorphism between the spaces with
origins. -/
def congr {Y : Type*} [TopologicalSpace Y] {q : Y} (e : X ≃ₜ Y) (h : e p = q) :
    WithOrigins X p I ≃ₜ WithOrigins Y q I where
  toFun := Quotient.lift (s := WithOrigins.setoid X p I) (fun a ↦ mk (e a.2) a.1)
    fun _ _ hab ↦ mk_eq_mk_iff.2
      ⟨congrArg e hab.1, fun hq ↦ hab.2 (e.injective (hq.trans h.symm))⟩
  invFun := Quotient.lift (s := WithOrigins.setoid Y q I) (fun a ↦ mk (e.symm a.2) a.1)
    fun a _ hab ↦ mk_eq_mk_iff.2
      ⟨congrArg e.symm hab.1, fun hp ↦ hab.2 (by rw [← h, ← hp, e.apply_symm_apply])⟩
  left_inv r := by
    obtain ⟨x, i, rfl⟩ := exists_mk r
    change (mk (e.symm (e x)) i : WithOrigins X p I) = mk x i
    rw [e.symm_apply_apply]
  right_inv r := by
    obtain ⟨y, i, rfl⟩ := exists_mk r
    change (mk (e (e.symm y)) i : WithOrigins Y q I) = mk y i
    rw [e.apply_symm_apply]
  continuous_toFun := continuous_iff.2 fun i ↦ (continuous_chart i).comp e.continuous
  continuous_invFun := continuous_iff.2 fun i ↦ (continuous_chart i).comp e.symm.continuous

/-- A sheet tends to infinity at infinity: the preimage of a closed compact set is closed, and
compact as a closed subset of the compact projection of that set. -/
theorem tendsto_chart_coclosedCompact (i : I) :
    Tendsto (chart i : X → WithOrigins X p I) (coclosedCompact X)
      (coclosedCompact (WithOrigins X p I)) := by
  refine hasBasis_coclosedCompact.tendsto_right_iff.2 fun K ⟨hKc, hKk⟩ ↦ ?_
  have hc : IsClosed (chart i ⁻¹' K) := hKc.preimage (continuous_chart i)
  exact hasBasis_coclosedCompact.mem_of_mem
    ⟨hc, (hKk.image continuous_proj).of_isClosed_subset hc fun x hx ↦ ⟨_, hx, rfl⟩⟩

/-- For finitely many (and at least one) origins, the one-point compactification of the space
with origins is the space with origins over the one-point compactification of `X`. -/
noncomputable def onePointHomeomorph [T1Space X] [Finite I] [Nonempty I] :
    OnePoint (WithOrigins X p I) ≃ₜ WithOrigins (OnePoint X) (p : OnePoint X) I where
  toFun r := r.elim (mk ∞ (Classical.arbitrary I))
    (Quotient.lift (s := WithOrigins.setoid X p I) (fun a ↦ mk (a.2 : OnePoint X) a.1)
      fun _ _ hab ↦ mk_eq_mk_iff.2
        ⟨congrArg _ hab.1, fun h ↦ hab.2 (OnePoint.coe_injective h)⟩)
  invFun := Quotient.lift (s := WithOrigins.setoid (OnePoint X) (p : OnePoint X) I)
    (fun a ↦ OnePoint.map (chart a.1) a.2) (by
      rintro ⟨i, y⟩ ⟨j, y'⟩ ⟨hy, h⟩
      dsimp only at hy h
      subst hy
      induction y using OnePoint.rec with
      | infty => rfl
      | coe x =>
        exact congrArg _ (mk_eq_mk_iff.2 ⟨rfl, fun hx ↦ h (congrArg _ hx)⟩))
  left_inv r := by
    induction r using OnePoint.rec with
    | infty => rfl
    | coe q =>
      obtain ⟨x, i, rfl⟩ := exists_mk q
      rfl
  right_inv r := by
    obtain ⟨y, i, rfl⟩ := exists_mk r
    induction y using OnePoint.rec with
    | infty => exact mk_eq_mk_of_ne (OnePoint.infty_ne_coe p) _ _
    | coe x => rfl
  continuous_toFun := by
    refine (OnePoint.continuous_iff _).2 ⟨?_, continuous_iff.2 fun i ↦
      (continuous_chart i).comp OnePoint.continuous_coe⟩
    change Tendsto _ _ (𝓝 (mk ∞ (Classical.arbitrary I)))
    rw [nhds_mk, (OnePoint.hasBasis_nhds_infty.map _).tendsto_right_iff]
    rintro K ⟨hKc, hKk⟩
    filter_upwards [hasBasis_coclosedCompact.mem_of_mem (i := (sheets (insert p K) :
      Set (WithOrigins X p I)))
        ⟨isClosed_sheets (by rw [insert_eq]; exact isClosed_singleton.union hKc),
        isCompact_sheets (hKk.insert p)⟩] with q hq
    obtain ⟨x, i, rfl⟩ := exists_mk q
    have hx : x ∉ insert p K := fun hx ↦ hq (mem_iUnion.2 ⟨i, x, hx, rfl⟩)
    refine ⟨x, Or.inl ⟨x, fun hxK ↦ hx (mem_insert_of_mem p hxK), rfl⟩, ?_⟩
    exact mk_eq_mk_of_ne (fun h ↦ hx (by rw [OnePoint.coe_injective h]; exact mem_insert p K)) _ _
  continuous_invFun := continuous_iff.2 fun i ↦
    OnePoint.continuous_map (continuous_chart i) (tendsto_chart_coclosedCompact i)

end WithOrigins

/-! ### Lines with several origins -/

/-- The *line with several origins*: the real line with `0` replaced by one origin for each
`i : I`. -/
abbrev LineWithOrigins (I : Type v) : Type v :=
  WithOrigins ℝ 0 I

namespace LineWithOrigins

open WithOrigins

variable {I : Type v}

/-- Every line with several origins is T₁. -/
theorem t1Space : T1Space (LineWithOrigins I) :=
  inferInstance

/-- Every line with several origins is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (LineWithOrigins I) :=
  inferInstance

/-- Every line with several origins is separable. -/
theorem separableSpace : SeparableSpace (LineWithOrigins I) :=
  WithOrigins.separableSpace

/-- Every line with several origins is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace (LineWithOrigins I) :=
  WithOrigins.pathPreconnectedSpace

/-- Every line with several origins is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (LineWithOrigins I) :=
  inferInstance

/-- Every line with several origins is locally compact: each point has a neighbourhood base of
compact sets. -/
theorem locallyCompactSpace : LocallyCompactSpace (LineWithOrigins I) :=
  inferInstance

/-- Every line with several origins is a Baire space. -/
theorem baireSpace : BaireSpace (LineWithOrigins I) :=
  WithOrigins.baireSpace

/-- With at least one origin, the line is not pseudocompact: the coordinate is an unbounded
continuous function. -/
theorem not_pseudocompactSpace [Nonempty I] : ¬PseudocompactSpace (LineWithOrigins I) := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨proj, continuous_proj⟩
  exact (lt_add_one b).not_ge (hb ⟨mk (b + 1) (Classical.arbitrary I), rfl⟩)

/-- With at least two origins, the line is not semiregular. -/
theorem not_semiregularSpace [Nontrivial I] : ¬SemiregularSpace (LineWithOrigins I) :=
  WithOrigins.not_semiregularSpace

/-- With countably many origins, the line is second countable. -/
theorem secondCountableTopology [Countable I] : SecondCountableTopology (LineWithOrigins I) :=
  WithOrigins.secondCountableTopology

/-- With finitely many origins, the line is paracompact. -/
theorem paracompactSpace [Finite I] : ParacompactSpace (LineWithOrigins I) :=
  WithOrigins.paracompactSpace

/-- With finitely many origins, the line is locally relatively compact. -/
theorem locallyRelativelyCompactSpace [Finite I] :
    LocallyRelativelyCompactSpace (LineWithOrigins I) :=
  have : LocallyRelativelyCompactSpace ℝ := ⟨fun x ↦ ⟨Ioo (x - 1) (x + 1), isOpen_Ioo,
    ⟨by linarith, by linarith⟩, by rw [closure_Ioo (by linarith)]; exact isCompact_Icc⟩⟩
  WithOrigins.locallyRelativelyCompactSpace

/-- With infinitely many origins, the line is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace [Infinite I] :
    ¬LocallyRelativelyCompactSpace (LineWithOrigins I) :=
  WithOrigins.not_locallyRelativelyCompactSpace

/-- With infinitely many origins, the line is not countably paracompact. -/
theorem not_countablyParacompactSpace [Infinite I] :
    ¬CountablyParacompactSpace (LineWithOrigins I) :=
  WithOrigins.not_countablyParacompactSpace

/-- With uncountably many origins, the origins form an uncountable set without accumulation
points. -/
theorem not_countableExtent [Uncountable I] :
    ¬∀ s : Set (LineWithOrigins I), ¬s.Countable → ∃ x, AccPt x (𝓟 s) :=
  WithOrigins.not_countableExtent

/-! #### Results -/

/-- Any neighbourhood of one origin meets any neighbourhood of another. -/
theorem inter_nonempty_of_mem_nhds {i j : I} {U V : Set (LineWithOrigins I)}
    (hU : U ∈ 𝓝 (origin i)) (hV : V ∈ 𝓝 (origin j)) : (U ∩ V).Nonempty :=
  let ⟨_, _, h⟩ := exists_mk_mem_inter hU hV
  ⟨_, h⟩

/-- With at least two origins, the line is not Hausdorff. -/
theorem not_t2Space [Nontrivial I] : ¬T2Space (LineWithOrigins I) :=
  WithOrigins.not_t2Space

/-- The closure of a neighbourhood of one origin contains every origin. -/
theorem origin_mem_closure {i : I} {U : Set (LineWithOrigins I)} (hU : U ∈ 𝓝 (origin i))
    (j : I) : origin j ∈ closure U :=
  WithOrigins.origin_mem_closure hU j

/-- A regular open set containing one origin contains every origin. -/
theorem origin_mem_of_isRegularOpen {i : I} {V : Set (LineWithOrigins I)}
    (hV : IsRegularOpen V) (hi : origin i ∈ V) (j : I) : origin j ∈ V :=
  WithOrigins.origin_mem_of_isRegularOpen hV hi j

/-- A compact set contains only finitely many origins. -/
theorem finite_setOf_origin_mem {K : Set (LineWithOrigins I)} (hK : IsCompact K) :
    {i | (origin i : LineWithOrigins I) ∈ K}.Finite :=
  WithOrigins.finite_setOf_origin_mem hK

/-- The set of origins is closed and has no accumulation point. -/
theorem isClosed_range_origin_and_not_accPt :
    IsClosed (range (origin : I → LineWithOrigins I)) ∧
      ∀ q : LineWithOrigins I, ¬AccPt q (𝓟 (range origin)) :=
  ⟨image_univ (f := (origin : I → LineWithOrigins I)) ▸ isClosed_origin_image univ,
    not_accPt_range_origin⟩

/-- Removing every origin but one leaves an open subspace homeomorphic to the real line. -/
theorem isOpen_and_nonempty_homeomorph_real (i : I) :
    IsOpen {q : LineWithOrigins I | ∀ j, q = origin j → j = i} ∧
      Nonempty ({q : LineWithOrigins I | ∀ j, q = origin j → j = i} ≃ₜ ℝ) := by
  rw [← range_chart]
  exact ⟨isOpen_range_chart i, ⟨(isOpenEmbedding_chart i).isEmbedding.toHomeomorph.symm⟩⟩

/-- The line with several origins is locally homeomorphic to the real line: every point has an
open neighbourhood homeomorphic to `ℝ`. -/
theorem exists_isOpen_homeomorph_real (q : LineWithOrigins I) :
    ∃ U : Set (LineWithOrigins I), IsOpen U ∧ q ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  obtain ⟨x, i, rfl⟩ := exists_mk q
  exact ⟨range (chart i), isOpen_range_chart i, ⟨x, rfl⟩,
    ⟨(isOpenEmbedding_chart i).isEmbedding.toHomeomorph.symm⟩⟩

end LineWithOrigins

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.LowerSetTopology
section _Consolidated_021

/-!
# The lower set topology

Mathlib's lower set topology on a preorder (`Topology.IsLowerSet`) has as open sets exactly the
lower sets. This file adds some of its countability, compactness and separation properties.

For a preorder `α` with the lower set topology (`Topology.IsLowerSet α`):

* `Topology.IsLowerSet.tendsto_nhds_iff`: `f` tends to `a` iff eventually `f ≤ a`;
* `Topology.IsLowerSet.lindelofSpace_iff`, `Topology.IsLowerSet.compactSpace_iff`: the space is
  Lindelöf (compact) iff it has a countable (finite) cofinal subset;
* `Topology.IsLowerSet.seqCompactSpace_of_bddAbove`: if every sequence is bounded above, the space
  is sequentially compact;
* `Topology.IsLowerSet.not_t1Space_of_lt`: if `a < b` for some `a` and `b`, it is not T₁;
* `Topology.IsLowerSet.inter_nonempty_of_isClosed`, `Topology.IsLowerSet.normalSpace`: in an
  upward directed preorder any two nonempty closed sets meet, so the space is normal;
* `Topology.IsLowerSet.irreducibleSpace`: a nonempty downward directed preorder is irreducible
  (every two nonempty open sets meet);
* `Topology.IsLowerSet.dense_of_isOpen`, `Topology.IsLowerSet.separableSpace`: with a least
  element, every nonempty open set is dense, and the space is separable;
* `Topology.IsLowerSet.t0Space`: for a partial order the space is T₀;
* `Topology.IsLowerSet.completelyNormalSpace`: for a linear order the space is completely normal
  (of two nonempty sets, one meets the closure of the other).

(Mathlib supplies first countability and local compactness, through `AlexandrovDiscrete`, the
closure of a point `closure {a} = Set.Ici a` and the specialization order `a ⤳ b ↔ a ≤ b`.)

## Tags

lower set topology, Alexandrov topology, left ray topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace Topology.IsLowerSet

variable {α : Type*} [TopologicalSpace α]

section Preorder

variable [Preorder α] [Topology.IsLowerSet α]

/-- In the lower set topology, `f` tends to `a` if and only if eventually `f ≤ a`: the smallest
neighbourhood of `a` is `Set.Iic a`. -/
theorem tendsto_nhds_iff {β : Type*} {l : Filter β} {f : β → α} {a : α} :
    Tendsto f l (𝓝 a) ↔ ∀ᶠ b in l, f b ≤ a := by
  rw [nhds_eq_principal_Iic, tendsto_principal]
  rfl

/-- In the lower set topology the space is Lindelöf if and only if it has a countable cofinal
subset. -/
theorem lindelofSpace_iff :
    LindelofSpace α ↔ ∃ s : Set α, s.Countable ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hs, hcov⟩ := h.isLindelof_univ.elim_countable_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, hs, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨i '' s, hs.image i, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, mem_image_of_mem i ha, isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology the space is compact if and only if it has a finite cofinal
subset. -/
theorem compactSpace_iff :
    CompactSpace α ↔ ∃ s : Set α, s.Finite ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hcov⟩ := h.isCompact_univ.elim_finite_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, s.finite_toSet, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨(hs.image i).toFinset, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, (hs.image i).mem_toFinset.2 (mem_image_of_mem i ha),
      isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology, if every sequence is bounded above then the space is sequentially
compact: a sequence converges to every upper bound of its terms. -/
theorem seqCompactSpace_of_bddAbove (h : ∀ x : ℕ → α, BddAbove (range x)) :
    SeqCompactSpace α :=
  ⟨fun x _ ↦
    let ⟨a, ha⟩ := h x
    ⟨a, mem_univ a, id, strictMono_id,
      tendsto_nhds_iff.2 (Eventually.of_forall fun n ↦ ha (mem_range_self n))⟩⟩

/-- In the lower set topology a point specializes to every larger point, so if `a < b` for some
`a` and `b` the space is not T₁. -/
theorem not_t1Space_of_lt {a b : α} (h : a < b) : ¬T1Space α := fun _ ↦
  h.ne (specializes_iff_le.2 h.le).eq

/-- In the lower set topology on an upward directed preorder, any two nonempty closed sets meet:
closed sets are upper sets. -/
theorem inter_nonempty_of_isClosed [IsDirected α (· ≤ ·)] {s t : Set α} (hs : IsClosed s)
    (ht : IsClosed t) (hs' : s.Nonempty) (ht' : t.Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨a, ha⟩ := hs'
  obtain ⟨b, hb⟩ := ht'
  obtain ⟨c, hac, hbc⟩ := directed_of (· ≤ ·) a b
  exact ⟨c, isClosed_iff_isUpper.1 hs hac ha, isClosed_iff_isUpper.1 ht hbc hb⟩

/-- The lower set topology on an upward directed preorder is normal: of two disjoint closed sets,
one is empty. -/
instance (priority := 100) normalSpace [IsDirected α (· ≤ ·)] : NormalSpace α where
  normal s t hs ht hst := by
    rcases s.eq_empty_or_nonempty with rfl | hs'
    · exact SeparatedNhds.empty_left t
    rcases t.eq_empty_or_nonempty with rfl | ht'
    · exact SeparatedNhds.empty_right s
    exact absurd hst (not_disjoint_iff_nonempty_inter.2 (inter_nonempty_of_isClosed hs ht hs' ht'))

/-- The lower set topology on a nonempty downward directed preorder is irreducible: any two
nonempty open sets meet, since open sets are lower sets. -/
instance (priority := 100) irreducibleSpace [IsDirected α (· ≥ ·)] [Nonempty α] :
    IrreducibleSpace α where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    obtain ⟨c, hac, hbc⟩ := directed_of (· ≥ ·) a b
    exact ⟨c, mem_univ c, isOpen_iff_isLowerSet.1 hu hac ha, isOpen_iff_isLowerSet.1 hv hbc hb⟩
  toNonempty := ‹_›

/-- In the lower set topology on a preorder with a least element, every nonempty open set is
dense: it contains `⊥`, whose closure is the whole space. -/
theorem dense_of_isOpen [OrderBot α] {s : Set α} (hs : IsOpen s) (hne : s.Nonempty) : Dense s :=
  fun b ↦ by
    obtain ⟨a, ha⟩ := hne
    rw [closure_eq_upperClosure]
    exact mem_upperClosure.2 ⟨⊥, isOpen_iff_isLowerSet.1 hs bot_le ha, bot_le⟩

/-- The lower set topology on a preorder with a least element is separable: `{⊥}` is dense. -/
instance (priority := 100) separableSpace [OrderBot α] : SeparableSpace α :=
  ⟨⟨{⊥}, countable_singleton _, fun b ↦ by rw [closure_singleton]; exact bot_le⟩⟩

end Preorder

/-- The lower set topology on a partial order is T₀: the specialization order is the order. -/
instance (priority := 100) t0Space [PartialOrder α] [Topology.IsLowerSet α] : T0Space α :=
  ⟨fun _ _ h ↦ le_antisymm (specializes_iff_le.1 h.specializes)
    (specializes_iff_le.1 h.specializes')⟩

/-- The lower set topology on a linear order is completely normal: of two nonempty sets, one
meets the closure of the other, so two separated sets cannot both be nonempty. -/
instance (priority := 100) completelyNormalSpace [LinearOrder α] [Topology.IsLowerSet α] :
    CompletelyNormalSpace α where
  completely_normal s t hst hst' := by
    rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · simp
    rcases t.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
    · simp
    rw [closure_eq_upperClosure] at hst hst'
    rcases le_total a b with hab | hba
    · exact absurd hst (not_disjoint_iff.2 ⟨b, mem_upperClosure.2 ⟨a, ha, hab⟩, hb⟩)
    · exact absurd hst' (not_disjoint_iff.2 ⟨a, ha, mem_upperClosure.2 ⟨b, hb, hba⟩⟩)

end Topology.IsLowerSet

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.NonvanishingExtension
section _Consolidated_022

/-!
# Transporting nonvanishing extensions along a connected parameter space

A map `f : X → E` into a real normed space *extends nonvanishingly away from* `S ⊆ X` if some
continuous nowhere-zero map `X → E` agrees with `f` on `S`. Uniformly close boundary data give
equivalent extension problems: rescale an extension away from zero, keeping its boundary values.
For a family of boundary data parametrized continuously by a compact connected space and
nonvanishing on a closed `S` of a compact `X`, the parameters whose data extend form a clopen set,
so extension at one parameter gives extension at every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A positive continuous function on a compact set has a uniform positive lower bound there,
including when the set is empty. -/
theorem exists_pos_forall_le_of_isCompact {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : IsCompact s) {f : X → ℝ} (hf : Continuous f) (h : ∀ x ∈ s, 0 < f x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ s, r ≤ f x := by
  rcases s.eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, by simp [h0]⟩
  obtain ⟨x, hx, hmin⟩ := hs.exists_isMinOn h0 hf.continuousOn
  exact ⟨_, h x hx, fun _ hy => hmin hy⟩

variable {X C E : Type*} [TopologicalSpace X] [TopologicalSpace C]
    [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The map `f` agrees on `S` with a continuous map `X → E` that never vanishes. -/
def ExtendsNonvanishing (S : Set X) (f : X → E) : Prop :=
  ∃ w : X → E, Continuous w ∧ (∀ x, w x ≠ 0) ∧ EqOn w f S

/-- Nonvanishing extension passes to uniformly close boundary data: if `‖f‖ ≥ r` on `S` and
`g` is everywhere within `r` of `f`, then `g` extends nonvanishingly whenever `f` does. -/
theorem ExtendsNonvanishing.of_dist_lt {f g : X → E} {S : Set X}
    (hf : Continuous f) (hg : Continuous g) (hw : ExtendsNonvanishing S f)
    {r : ℝ} (hm : ∀ x ∈ S, r ≤ ‖f x‖)
    (hclose : ∀ x, dist (g x) (f x) < r) : ExtendsNonvanishing S g := by
  obtain ⟨w, hc, hn, he⟩ := hw
  let t := fun x => max 1 (r / ‖w x‖)
  have ht : Continuous t :=
    continuous_const.max (continuous_const.div hc.norm fun x => norm_ne_zero_iff.mpr (hn x))
  refine ⟨fun x => t x • w x - (f x - g x), (ht.smul hc).sub (hf.sub hg), ?_, ?_⟩
  · intro x hx
    have h1 : 1 ≤ t x := le_max_left _ _
    have h2 : r ≤ t x * ‖w x‖ :=
      (div_le_iff₀ (norm_pos_iff.mpr (hn x))).mp (le_max_right _ _)
    have heq := congrArg norm (sub_eq_zero.mp hx)
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (zero_le_one.trans h1)] at heq
    have hlt := hclose x
    rw [dist_comm, dist_eq_norm] at hlt
    exact hlt.not_ge (heq ▸ h2)
  · intro x hx
    have h : r ≤ ‖w x‖ := (he hx).symm ▸ hm x hx
    have ht1 : t x = 1 := max_eq_left ((div_le_one (norm_pos_iff.mpr (hn x))).mpr h)
    simp only [ht1, one_smul, he hx, sub_sub_cancel]

/-- Nonvanishing extension through a family parametrized by a compact connected space: if the
boundary data `F (·, c)` never vanish on the closed set `S` and those at `b` extend
nonvanishingly, so do those at every parameter `a`. -/
theorem ExtendsNonvanishing.of_connectedSpace [CompactSpace X] [CompactSpace C] [ConnectedSpace C]
    {S : Set X} (hS : IsClosed S) (F : X × C → E) (hF : Continuous F)
    (hn : ∀ x ∈ S, ∀ c, F (x, c) ≠ 0) (a b : C)
    (hb : ExtendsNonvanishing S (fun x => F (x, b))) :
    ExtendsNonvanishing S (fun x => F (x, a)) := by
  obtain ⟨r, hr, hmin⟩ := exists_pos_forall_le_of_isCompact
    (hS.prod (isClosed_univ (X := C))).isCompact
    hF.norm (fun y hy => norm_pos_iff.mpr (hn y.1 hy.1 y.2))
  let A := {c : C | ExtendsNonvanishing S (fun x => F (x, c))}
  have hc (c : C) : Continuous (fun x => F (x, c)) :=
    hF.comp (continuous_id.prodMk continuous_const)
  have localEq (c : C) : ∀ᶠ d in 𝓝 c, d ∈ A ↔ c ∈ A := by
    let T := {y : X × C | r ≤ dist (F y) (F (y.1, c))}
    have ht : IsClosed T :=
      isClosed_le continuous_const (hF.dist ((hc c).comp continuous_fst))
    have ho := (isClosedMap_snd_of_compactSpace _ ht).isOpen_compl
    have hmem : c ∈ (Prod.snd '' T)ᶜ := by
      rintro ⟨⟨x, d⟩, hx, rfl⟩
      exact hr.not_ge (by simpa [T] using hx)
    filter_upwards [ho.mem_nhds hmem] with d hd
    have hclose (x) : dist (F (x, d)) (F (x, c)) < r :=
      lt_of_not_ge fun h => hd ⟨(x, d), h, rfl⟩
    exact ⟨fun h => h.of_dist_lt (hc d) (hc c)
        (fun x hx => hmin (x, d) ⟨hx, mem_univ _⟩) (fun x => by rw [dist_comm]; exact hclose x),
      fun h => h.of_dist_lt (hc c) (hc d)
        (fun x hx => hmin (x, c) ⟨hx, mem_univ _⟩) hclose⟩
  have hopen : IsOpen A :=
    isOpen_iff_mem_nhds.mpr fun c hc => (localEq c).mono fun _ hd => hd.mpr hc
  have hclosed : IsClosed A :=
    isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun c hc =>
      (localEq c).mono fun _ hd => mt hd.mp hc)
  exact show a ∈ A by rw [IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨b, hb⟩]; exact mem_univ _

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.NovakRecursion
section _Consolidated_023

/-!
# Selection avoiding an involution

The recursion keeps one point per stage. Its initial-segment bound does not
require the indexing cardinal to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Ordinal
namespace TopologyByExample.NovakRecursion

variable {X : Type} (κ : Cardinal) (hκ : ℵ₀ ≤ κ)

/-- Stages indexed by the initial ordinal of the prescribed cardinal. -/
abbrev Index := κ.ord.ToType

/-- Every proper initial segment is smaller than the indexing cardinal. -/
theorem cardinal_initial (a : Index κ) : #(Iio a) < κ := by
  have h : Cardinal.ord #(Index κ) = typeLT (Index κ) := by
    rw [Cardinal.mk_ord_toType, Ordinal.type_toType]
  simpa only [Cardinal.mk_ord_toType] using Cardinal.mk_Iio_lt a h

include hκ

/-- A stage avoids all previous selected points and their images. -/
theorem exists_fresh (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) (a : Index κ) (old : ∀ b, b < a → X) :
    ∃ x ∈ C a, ∀ b (hb : b < a), x ≠ old b hb ∧ x ≠ f (old b hb) := by
  let M := range (fun b : Iio a ↦ old b b.property) ∪
    range (fun b : Iio a ↦ f (old b b.property))
  have hm : #M < κ := (mk_union_le _ _).trans_lt
    (add_lt_of_lt hκ (mk_range_le.trans_lt (cardinal_initial κ a))
      (mk_range_le.trans_lt (cardinal_initial κ a)))
  have hn : ¬C a ⊆ M := fun h ↦ hm.not_ge ((hC a).trans (mk_le_mk_of_subset h))
  obtain ⟨x, hx, hxm⟩ := not_subset.mp hn
  exact ⟨x, hx, fun b hb ↦
    ⟨fun he ↦ hxm (Or.inl ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hxm (Or.inr ⟨⟨b, hb⟩, he.symm⟩)⟩⟩

/-- Select one fresh point at every stage. -/
def points (f : X → X) (C : Index κ → Set X) (hC : ∀ a, κ ≤ #(C a)) : Index κ → X :=
  wellFounded_lt.fix fun a old ↦ (exists_fresh κ hκ f C hC a old).choose

/-- The selected point belongs to its prescribed set and avoids earlier points and images. -/
theorem points_spec (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) (a : Index κ) :
    points κ hκ f C hC a ∈ C a ∧
      ∀ b < a, points κ hκ f C hC a ≠ points κ hκ f C hC b ∧
        points κ hκ f C hC a ≠ f (points κ hκ f C hC b) := by
  rw [points, WellFounded.fix_eq]
  exact (exists_fresh κ hκ f C hC a (fun b _ ↦ points κ hκ f C hC b)).choose_spec

/-- All selected points are distinct. -/
theorem points_injective (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) : Function.Injective (points κ hκ f C hC) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((points_spec κ hκ f C hC b).2 a h).1 he.symm)
  · exact h
  · exact False.elim (((points_spec κ hκ f C hC a).2 b h).1 he)

/-- For a fixed-point-free involution, the selected range is disjoint from its image. -/
theorem disjoint_image (f : X → X) (hf : Function.Involutive f)
    (hn : ∀ x, f x ≠ x) (C : Index κ → Set X) (hC : ∀ a, κ ≤ #(C a)) :
    Disjoint (range (points κ hκ f C hC)) (f '' range (points κ hκ f C hC)) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨_, ⟨b, rfl⟩, he⟩
  rcases lt_trichotomy a b with h | rfl | h
  · have he' := congrArg f he
    rw [hf] at he'
    exact ((points_spec κ hκ f C hC b).2 a h).2 he'
  · exact hn _ he
  · exact ((points_spec κ hκ f C hC a).2 b h).2 he.symm

end TopologyByExample.NovakRecursion

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.NowhereSeparable
section _Consolidated_024

/-!
# A nowhere-separable open part of a nonseparable ccc space

A maximal disjoint family of separable nonempty open sets is countable.
Its union cannot be dense in a nonseparable space. The complement of its
closure is therefore a nonempty open set containing no nonempty separable
open subset. For a dense linear order, one can choose an interval inside it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A nonseparable ccc space has a nonempty open part without separable open subsets. -/
theorem exists_open_nowhere_separable_of_ccc {X : Type*} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (hns : ¬SeparableSpace X) :
    ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧
      ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V := by
  classical
  let F : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ SeparableSpace V}
  obtain ⟨M, hMF, hMd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hMc : M.Countable := hccc M (fun V hV ↦ ⟨(hMF hV).1, (hMF hV).2.1⟩) hMd
  let : Countable M := hMc.to_subtype
  have hsep : IsSeparable (⋃ V : M, V.val) := IsSeparable.iUnion fun V ↦ by
    let : SeparableSpace V.val := (hMF V.property).2.2
    exact IsSeparable.of_subtype V.val
  have hnd : ¬Dense (⋃ V : M, V.val) := fun hd ↦ hns (hd.isSeparable_iff.mp hsep)
  have hne : (closure (⋃ V : M, V.val))ᶜ.Nonempty := by
    apply nonempty_compl.mpr
    intro he
    exact hnd (dense_iff_closure_eq.mpr he)
  refine ⟨_, isClosed_closure.isOpen_compl, hne, ?_⟩
  intro V hVO hVo hVne hVs
  have hd : ∀ U ∈ M, Disjoint V U := by
    intro U hU
    apply Set.disjoint_left.mpr
    intro x hxV hxU
    exact hVO hxV (subset_closure (mem_iUnion.mpr ⟨⟨U, hU⟩, hxU⟩))
  have hVM := hmax V ⟨hVo, hVne, hVs⟩ hd
  exact (Set.not_nonempty_iff_eq_empty.mpr (disjoint_self.mp (hd V hVM))) hVne

/-- A nonseparable ccc dense linear order contains a nowhere-separable open interval. -/
theorem exists_nowhere_separable_interval_of_ccc {X : Type*} [LinearOrder X]
    [DenselyOrdered X] [Nontrivial X] [TopologicalSpace X] [OrderTopology X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (hns : ¬SeparableSpace X) :
    ∃ a b : X, a < b ∧
      ∀ c d : X, c < d → Ioo c d ⊆ Ioo a b → ¬SeparableSpace (Ioo c d) := by
  obtain ⟨O, hOo, hOne, hO⟩ := exists_open_nowhere_separable_of_ccc hccc hns
  obtain ⟨a, b, hab, hsub⟩ := hOo.exists_Ioo_subset hOne
  exact ⟨a, b, hab, fun c d hcd hcdab ↦
    hO _ (hcdab.trans hsub) isOpen_Ioo (nonempty_Ioo.mpr hcd)⟩

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.OnePointWithTop
section _Consolidated_025

/-!
# The one-point compactification of a well order is the order with a top added

Let `W` be a linear order with its order topology, and add a greatest element `⊤` to get
`WithTop W`, again with its order topology. The inclusion `W → WithTop W` is an embedding whose
range misses exactly `⊤` (Mathlib's `WithTop.isEmbedding_coe`), and `WithTop W` is Hausdorff,
being an order topology. So whenever `WithTop W` is compact, it is the one-point compactification
of `W`: the identity on `W`, sending the point at infinity to `⊤`, is a homeomorphism
`OnePoint W ≃ₜ WithTop W`.

`WithTop W` is compact when `W` is a well order (for instance an ordinal, such as `ω₁` or `ℕ`), and
more generally when `W` is a conditionally complete linear order with a least element: then
`WithTop W` is a complete linear order, and closed intervals of a complete linear order are
compact.

So the space `[0, ω₁]` of ordinals up to and including `ω₁`, with the order topology, is the
one-point compactification of the space `ω₁` of countable ordinals, and `ω + 1` is the one-point
compactification of the discrete space `ℕ`.

## Main definitions

* `TopologyByExample.onePointHomeomorphWithTop`: the homeomorphism `OnePoint W ≃ₜ WithTop W`, for
  a linear order `W` with the order topology such that `WithTop W` is compact.

## Main statements

* `TopologyByExample.compactSpace_withTop_of_wellFoundedLT`: `WithTop W` is compact for a well
  order `W`.
* `TopologyByExample.compactSpace_withTop`: `WithTop W` is compact for a conditionally complete
  linear order `W` with a least element (an instance).
* `TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT`: the one-point
  compactification of a well order `W` is `WithTop W`.
* `TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot`:
  the same for a conditionally complete linear order `W` with a least element.
* `TopologyByExample.onePointHomeomorphWithTop_coe`,
  `TopologyByExample.onePointHomeomorphWithTop_infty`: the homeomorphism is the identity on `W`
  and sends `∞` to `⊤`.

## Tags

one-point compactification, order topology, well order, ordinal, `WithTop`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {W : Type*} [LinearOrder W] [TopologicalSpace W] [OrderTopology W]

/-- If `W` is a conditionally complete linear order with a least element, then `WithTop W`, with
its order topology, is compact: it is a complete linear order. -/
instance compactSpace_withTop {W : Type*} [ConditionallyCompleteLinearOrderBot W]
    [TopologicalSpace W] [OrderTopology W] : CompactSpace (WithTop W) :=
  compactSpace_of_completeLinearOrder

/-- If `W` is a well order, then `WithTop W`, with its order topology, is compact. -/
theorem compactSpace_withTop_of_wellFoundedLT [WellFoundedLT W] : CompactSpace (WithTop W) := by
  rcases isEmpty_or_nonempty W with hW | hW
  · have : Subsingleton (WithTop W) :=
      ⟨fun a b ↦ by
        induction a using WithTop.recTopCoe with
        | top =>
          induction b using WithTop.recTopCoe with
          | top => rfl
          | coe b => exact isEmptyElim b
        | coe a => exact isEmptyElim a⟩
    infer_instance
  · let : OrderBot W := WellFoundedLT.toOrderBot W
    let : ConditionallyCompleteLinearOrderBot W :=
      WellFoundedLT.conditionallyCompleteLinearOrderBot W
    exact compactSpace_withTop

/-- **The one-point compactification of a well order.** If `W` is a linear order with its order
topology and `WithTop W` is compact (for instance, if `W` is a well order, by
`TopologyByExample.compactSpace_withTop_of_wellFoundedLT`), then the one-point compactification of
`W` is `WithTop W`: the map that is the identity on `W` and sends `∞` to `⊤` is a
homeomorphism. -/
noncomputable def onePointHomeomorphWithTop (W : Type*) [LinearOrder W] [TopologicalSpace W]
    [OrderTopology W] [CompactSpace (WithTop W)] : OnePoint W ≃ₜ WithTop W :=
  OnePoint.equivOfIsEmbeddingOfRangeEq ⊤ (↑) WithTop.isEmbedding_coe <| by
    rw [WithTop.range_coe, ← compl_Ici, Ici_top]

/-- The homeomorphism `onePointHomeomorphWithTop` is the identity on `W`. -/
@[simp]
theorem onePointHomeomorphWithTop_coe [CompactSpace (WithTop W)] (x : W) :
    onePointHomeomorphWithTop W x = x :=
  OnePoint.equivOfIsEmbeddingOfRangeEq_apply_coe ..

/-- The homeomorphism `onePointHomeomorphWithTop` sends the point at infinity to `⊤`. -/
@[simp]
theorem onePointHomeomorphWithTop_infty [CompactSpace (WithTop W)] :
    onePointHomeomorphWithTop W ∞ = ⊤ :=
  OnePoint.equivOfIsEmbeddingOfRangeEq_apply_infty ..

/-- **The one-point compactification of a well order** is the order with a greatest element added:
for a well-ordered space `W` with its order topology there is a homeomorphism from `OnePoint W` to
`WithTop W`, with its order topology, that is the identity on `W` and sends `∞` to `⊤`. -/
theorem exists_onePoint_homeomorph_withTop_of_wellFoundedLT [WellFoundedLT W] :
    ∃ e : OnePoint W ≃ₜ WithTop W, (∀ x : W, e x = x) ∧ e ∞ = ⊤ :=
  have := compactSpace_withTop_of_wellFoundedLT (W := W)
  ⟨onePointHomeomorphWithTop W, onePointHomeomorphWithTop_coe, onePointHomeomorphWithTop_infty⟩

/-- **The one-point compactification of a conditionally complete linear order with a least element
is the order with a greatest element added**: if `W` is such an order with its order topology, there
is a homeomorphism from `OnePoint W` to `WithTop W`, with its order topology, that is the identity
on `W` and sends `∞` to `⊤`. -/
theorem exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
    {W : Type*} [ConditionallyCompleteLinearOrderBot W] [TopologicalSpace W] [OrderTopology W] :
    ∃ e : OnePoint W ≃ₜ WithTop W, (∀ x : W, e x = x) ∧ e ∞ = ⊤ :=
  ⟨onePointHomeomorphWithTop W, onePointHomeomorphWithTop_coe, onePointHomeomorphWithTop_infty⟩

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.OscillatoryGraphSeries
section _Consolidated_026

/-!
# A uniformly convergent series of rational oscillations

The function studied here is the sum of positive summable multiples of
`sin (1 / (x - q))`, with each rational `q` appearing once. The inverse of
zero is zero, so the selected value of each oscillation at its pole is zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- A fixed enumeration without repetition of the rational numbers. -/
def rational (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

/-- The weights of the oscillatory summands. -/
def weight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n / 2

/-- The oscillatory summand with pole at the `n`th rational. -/
def term (n : ℕ) (x : ℝ) : ℝ := weight n * Real.sin (x - rational n)⁻¹

/-- The uniformly convergent sum of the rational oscillations. -/
def oscillation (x : ℝ) : ℝ := ∑' n, term n x

/-- The enumeration of the rational poles is injective. -/
theorem rational_injective : Function.Injective rational := by
  intro m n h
  exact (Denumerable.eqv ℚ).symm.injective (Rat.cast_injective h)

/-- Every rational number occurs among the poles. -/
theorem rational_surjective (q : ℚ) : ∃ n, rational n = q := by
  refine ⟨Denumerable.eqv ℚ q, ?_⟩
  simp [rational]

/-- All weights are strictly positive. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by
  unfold weight
  positivity

/-- The weights are summable. -/
theorem summable_weight : Summable weight := by
  exact (summable_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num)).div_const 2

/-- The absolute value of a summand is bounded by its weight, uniformly in the argument. -/
theorem norm_term_le (n : ℕ) (x : ℝ) : ‖term n x‖ ≤ weight n := by
  rw [term, norm_mul, Real.norm_eq_abs, abs_of_pos (weight_pos n)]
  exact (mul_le_mul_of_nonneg_left (Real.abs_sin_le_one _) (weight_pos n).le).trans_eq
    (mul_one _)

/-- The oscillatory series converges absolutely at every real number. -/
theorem summable_term (x : ℝ) : Summable (fun n ↦ term n x) :=
  summable_weight.of_norm_bounded fun n ↦ norm_term_le n x

/-- Each individual summand is continuous away from its pole. -/
theorem continuousAt_term {n : ℕ} {x : ℝ} (hx : x ≠ rational n) :
    ContinuousAt (term n) x := by
  exact continuousAt_const.mul (Real.continuous_sin.continuousAt.comp
    ((continuousAt_id.sub continuousAt_const).inv₀ (sub_ne_zero.mpr hx)))

/-- The series is continuous at every point that is not a rational pole. -/
theorem continuousAt_oscillation {x : ℝ} (hx : ∀ n, x ≠ rational n) :
    ContinuousAt oscillation x := by
  have hu := tendstoUniformly_tsum summable_weight norm_term_le
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ n ∈ s, term n x)
  · filter_upwards with s
    have ht : ∀ n, ContinuousAt (term n) x := fun n ↦ continuousAt_term (hx n)
    have hc : ContinuousAt (fun y ↦ ∑ n ∈ s, term n y) x := by fun_prop
    exact hc
  · exact (summable_term x).hasSum

/-- The series with one oscillatory summand omitted. -/
def remainder (n : ℕ) (x : ℝ) : ℝ := ∑' k, if k = n then 0 else term k x

/-- Splitting off one summand gives the continuous remainder at its pole. -/
theorem oscillation_eq_term_add_remainder (n : ℕ) (x : ℝ) :
    oscillation x = term n x + remainder n x := by
  exact (summable_term x).tsum_eq_add_tsum_ite n

/-- The remainder is continuous at the omitted pole. -/
theorem continuousAt_remainder (n : ℕ) : ContinuousAt (remainder n) (rational n) := by
  have hb (k : ℕ) (x : ℝ) : ‖if k = n then 0 else term k x‖ ≤ weight k := by
    split_ifs
    · simpa using (weight_pos k).le
    · exact norm_term_le k x
  have hu := tendstoUniformly_tsum summable_weight hb
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ k ∈ s, if k = n then 0 else term k (rational n))
  · filter_upwards with s
    have ht (k : ℕ) : ContinuousAt (fun x ↦ if k = n then 0 else term k x)
        (rational n) := by
      by_cases hk : k = n
      · simp only [hk, ↓reduceIte]
        exact continuousAt_const
      · simp only [hk, ↓reduceIte]
        exact continuousAt_term (fun h ↦ hk (rational_injective h.symm))
    have hc : ContinuousAt (fun x ↦ ∑ k ∈ s, if k = n then 0 else term k x)
        (rational n) := by fun_prop
    exact hc
  · exact (summable_weight.of_norm_bounded (fun k ↦ hb k (rational n))).hasSum

/-- The value at a pole is the value of the continuous remainder there. -/
theorem oscillation_at_pole (n : ℕ) : oscillation (rational n) = remainder n (rational n) := by
  rw [oscillation_eq_term_add_remainder n]
  simp [term]

end TopologyByExample.OscillatoryGraph

end

end _Consolidated_026
