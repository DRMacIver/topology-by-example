/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Algebra.Group.Pointwise.Set.Finite
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Algebra.Constructions
import Mathlib.Order.Zorn
import Mathlib.Algebra.Group.Units.Equiv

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
