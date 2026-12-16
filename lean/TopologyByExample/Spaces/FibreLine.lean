/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Networks
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.DiscreteSubset

/-!
# A semimetrizable line with uncountable fibres

A neighbourhood at a point contains all nearby fibres except possibly
the one containing that point. This prevents both a Gδ diagonal and
a σ-locally finite network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FibreLine

/-- A copy of the reals over each real number. -/
@[ext] structure Space where
  /-- The base coordinate. -/
  base : ℝ
  /-- The point's position in its fibre. -/
  pos : ℝ

instance : Nontrivial Space := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

/-- A point together with the other fibres over a set. -/
def patch (p : Space) (V : Set ℝ) : Set Space :=
  {q | q = p ∨ q.base ≠ p.base ∧ q.base ∈ V}

private theorem mono {V W : Set ℝ} (p) (h : V ⊆ W) : patch p V ⊆ patch p W := by
  rintro q (rfl | ⟨hne, hv⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨hne, h hv⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hu hw := by
    intro p hp
    obtain ⟨A, ha, hp', hs⟩ := hu p hp.1
    obtain ⟨B, hb, hp'', ht⟩ := hw p hp.2
    exact ⟨_, ha.inter hb, ⟨hp', hp''⟩, subset_inter ((mono _ inter_subset_left).trans hs)
      ((mono _ inter_subset_right).trans ht)⟩
  isOpen_sUnion S hs := by
    intro p hp
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨V, hv, hp', ht⟩ := hs U hu p hp
    exact ⟨_, hv, hp', ht.trans (subset_sUnion_of_mem hu)⟩

private theorem op {U : Set Space} :
    IsOpen U ↔ ∀ p ∈ U, ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ U := Iff.rfl

private theorem patch_open {p : Space} {V : Set ℝ} (h : IsOpen V) (hp : p.base ∈ V) :
    IsOpen (patch p V) := by
  apply op.mpr
  rintro q (rfl | ⟨hne, hq⟩)
  · exact ⟨_, h, hp, Subset.rfl⟩
  refine ⟨V \ {p.base}, h.sdiff isClosed_singleton, ⟨hq, hne⟩, ?_⟩
  rintro r (rfl | ⟨_, hr, hn⟩)
  · exact Or.inr ⟨hne, hq⟩
  exact Or.inr ⟨hn, hr⟩

private theorem basic {S : Set Space} {p} (hs : S ∈ 𝓝 p) :
    ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ S := by
  obtain ⟨W, hw, hw', hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, hv, hp', ht⟩ := op.mp hw' _ hp
  exact ⟨_, hv, hp', ht.trans hw⟩

instance : T1Space Space := by
  apply t1Space_iff_exists_open.mpr
  intro p q h
  by_cases he : q.base = p.base
  · exact ⟨_, patch_open (p := p) isOpen_univ trivial, Or.inl rfl,
      fun hq ↦ hq.elim h.symm fun hh ↦ hh.1 he⟩
  exact ⟨_, patch_open (p := p) (isClosed_singleton (x := q.base)).isOpen_compl (Ne.symm he),
    Or.inl rfl, fun hq ↦ hq.elim h.symm fun hh ↦ hh.2 rfl⟩

instance : Develop.Semi Space := by
  let B (n : ℕ) (p : Space) := patch p (Metric.ball p.base (1 / (n + 1 : ℝ)))
  refine ⟨inferInstance, B, ?_, ?_⟩
  · rintro n p q (rfl | ⟨hne, h⟩)
    · exact Or.inl rfl
    exact Or.inr ⟨hne.symm, Metric.mem_ball'.mpr (Metric.mem_ball.mp h)⟩
  intro p
  apply hasBasis_iff.mpr
  intro S
  constructor
  · intro hs
    obtain ⟨V, hv, hp, ht⟩ := basic hs
    obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hv.mem_nhds hp)
    exact ⟨n, trivial, (mono p hn).trans ht⟩
  rintro ⟨n, _, hn⟩
  exact mem_of_superset ((patch_open (p := p) Metric.isOpen_ball
    (Metric.mem_ball_self (by positivity : 0 < 1 / (n + 1 : ℝ)))).mem_nhds (Or.inl rfl)) hn

private theorem small (A : Set ℝ)
    (h : ∀ x : ℝ, ∃ S ∈ 𝓝 (Space.mk x 0), ∀ y, (∀ t, Space.mk y t ∈ S) → y ∉ A) :
    A.Countable := by
  apply (HereditarilyLindelofSpace.isLindelof A).countable_of_isDiscrete
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨S, hs, hm⟩ := h x
  obtain ⟨V, hv, hx', ht⟩ := basic hs
  refine ⟨V, hv, ?_⟩
  ext y
  constructor
  · rintro ⟨hy, ha⟩
    by_contra hn
    exact hm y (fun _ ↦ ht (Or.inr ⟨hn, hy⟩)) ha
  rintro (rfl : y = x)
  exact ⟨hx', hx⟩

/-- Every open neighbourhood of the diagonal contains the squares of all
but countably many fibres. -/
theorem almost_all_squares (U : Set (Space × Space)) (hu : IsOpen U)
    (hd : diagonal Space ⊆ U) :
    {x | ¬ ∀ s t, (Space.mk x s, Space.mk x t) ∈ U}.Countable := by
  apply small
  intro x
  obtain ⟨A, B, ha, hb, hx, hx', hs⟩ :=
    isOpen_prod_iff.mp hu ⟨x, 0⟩ ⟨x, 0⟩ (hd rfl)
  exact ⟨_, (ha.inter hb).mem_nhds ⟨hx, hx'⟩, fun _ h hn ↦
    hn fun s t ↦ hs ⟨(h s).1, (h t).2⟩⟩

/-- No countable family of open sets cuts out the diagonal. -/
theorem not_gdelta : ¬ IsGδ (diagonal Space) := by
  intro h
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hd (n) : diagonal Space ⊆ U n := he.symm ▸ iInter_subset U n
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ almost_all_squares _ (hu n) (hd n)).mono
  intro x _
  by_contra h
  have he' : (Space.mk x 0, Space.mk x 1) ∈ diagonal Space := by
    rw [he]
    apply mem_iInter.mpr
    intro n
    by_contra hn
    exact h (mem_iUnion.mpr ⟨n, fun e ↦ hn (e 0 1)⟩)
  exact zero_ne_one (congrArg Space.pos (show Space.mk x 0 = Space.mk x 1 from he'))

/-- Only countably many fibres can meet infinitely many members of a locally finite family. -/
theorem almost_all_finite (B : Set (Set Space)) (h : LocallyFinite (fun b : B ↦ (b : Set Space))) :
    {x | ¬ {b ∈ B | ∃ t, Space.mk x t ∈ b}.Finite}.Countable := by
  apply small
  intro x
  obtain ⟨S, hs, hf⟩ := h ⟨x, 0⟩
  refine ⟨S, hs, fun y hy hn ↦ hn ((hf.image Subtype.val).subset ?_)⟩
  rintro b ⟨hb, t, ht⟩
  exact ⟨⟨_, hb⟩, ⟨_, ht, hy t⟩, rfl⟩

/-- A fibre would have to be separated by countably many members of the network. -/
theorem not_network : ¬ SigmaLocallyFiniteNetwork Space := by
  rintro ⟨B, hn, hf⟩
  obtain ⟨x, _, hx⟩ := not_subset.mp
    (show ¬ univ ⊆ ⋃ n, {x | ¬ {b ∈ B n | ∃ t, Space.mk x t ∈ b}.Finite} from
      fun h ↦ not_countable_univ ((countable_iUnion fun n ↦ almost_all_finite _ (hf n)).mono h))
  have fin (n) : {b ∈ B n | ∃ t, Space.mk x t ∈ b}.Finite :=
    Classical.byContradiction fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
  choose f hmem ht hs using fun t ↦ hn (Space.mk x t) _ (patch_open isOpen_univ trivial)
    (Or.inl rfl)
  have hi : Function.Injective f := by
    intro s t he
    have h : Space.mk x s ∈ f t := he ▸ ht s
    rcases hs t h with h' | h'
    · exact congrArg Space.pos h'
    exact (h'.1 rfl).elim
  apply not_countable_univ (α := ℝ)
  refine countable_of_injective_of_countable_image hi.injOn
    ((countable_iUnion fun n ↦ (fin n).countable).mono ?_)
  rintro _ ⟨t, _, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hmem t)
  exact mem_iUnion.mpr ⟨n, hn, t, ht t⟩

end TopologyByExample.FibreLine
