/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Order.Zorn

/-!
# Disjoint open sets with dense unions of finitely many translates

Call an open set large if finitely many right translates have dense union.
In an infinite Hausdorff group with continuous right translations, a large open
set U contains two disjoint large open sets. Indeed, choose a finite set K of
nonidentity elements such that a dense set of points returns to U under some
right translation from K. Take a maximal open subset A of U disjoint from all
its K-translates. Maximality makes A large, and the union of those translates
intersected with U gives the second large open set.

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
