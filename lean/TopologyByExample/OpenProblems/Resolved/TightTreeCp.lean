/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightTreeDense
import TopologyByExample.OpenProblems.Resolved.CpRealWitness
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith

/-!
# Realcompactness of the function space on the tree

A function interpolable on every countable set is continuous on each
base cube by separability. An excursion in a subtree is witnessed by two
points. Infinitely many large excursions at one node would therefore
already occur for a continuous interpolant. Compactness of the base cube
rules that out.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TightTree

private def excursions (f : X → ℝ) (t : Node) (δ : ℝ) : Set B :=
  {a | ∃ x ∈ branch t a, δ < dist (f x) (f (base t a))}

private theorem finite {g : X → ℝ} (hg : Continuous g) (t : Node)
    {δ : ℝ} (hδ : 0 < δ) : (excursions g t δ).Finite := by
  have aux (b : B) : ∃ V : Set B, IsOpen V ∧ b ∈ V ∧
      (V ∩ excursions g t δ).Finite := by
    let U := g ⁻¹' Metric.ball (g (base t b)) (δ / 2)
    have hu : IsOpen U := Metric.isOpen_ball.preimage hg
    have hb : base t b ∈ U := Metric.mem_ball_self (half_pos hδ)
    obtain ⟨V, hv, hb', S, hs, hS⟩ := large hu hb
    refine ⟨V ∩ base t ⁻¹' U, hv.inter (hu.preimage (continuous_base t)),
      ⟨hb', hb⟩, hs.subset ?_⟩
    rintro a ⟨⟨ha, ha'⟩, x, hx, hx'⟩
    by_contra hn
    have h₁ : dist (g x) (g (base t b)) < δ / 2 := Metric.mem_ball.mp (hS a ha hn hx)
    have h₂ : dist (g (base t a)) (g (base t b)) < δ / 2 := Metric.mem_ball.mp ha'
    linarith [dist_triangle_right (g x) (g (base t a)) (g (base t b))]
  choose V ho hb hv using aux
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun a _ ↦ mem_iUnion.mpr ⟨a, hb a⟩)
  refine (F.finite_toSet.biUnion fun b _ ↦ hv b).subset fun a ha ↦ ?_
  obtain ⟨b, hbf, hba⟩ := mem_iUnion₂.mp (hf (mem_univ a))
  exact mem_iUnion₂.mpr ⟨b, hbf, hba, ha⟩

private def Interpolable (f : X → ℝ) :=
  ∀ D : Set X, D.Countable → ∃ g : CpSpace X, ∀ x ∈ D, g.val x = f x

private theorem restrictions {f : X → ℝ} (h : Interpolable f) (t : Node) :
    Continuous (fun b ↦ f (base t b)) := by
  have : SeparableSpace B :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id
  obtain ⟨D, hc, hd⟩ := exists_countable_dense B
  obtain ⟨g, hg⟩ := h _ (hc.image (base t))
  refine (g.property.comp (continuous_base t)).congr fun b ↦ ?_
  obtain ⟨l, hl⟩ := h _ ((hc.insert b).image (base t))
  have hs : D ⊆ {a | g.val (base t a) = l.val (base t a)} := by
    intro a ha
    exact (hg _ (mem_image_of_mem _ ha)).trans
      (hl _ (mem_image_of_mem _ (mem_insert_of_mem _ ha))).symm
  have he := closure_minimal hs (isClosed_eq (g.property.comp (continuous_base t))
    (l.property.comp (continuous_base t)))
  exact (show g.val (base t b) = l.val (base t b) from he (hd b)).trans
    (hl _ (mem_image_of_mem _ (mem_insert _ _)))

private theorem limited {f : X → ℝ} (h : Interpolable f) (t : Node)
    {δ : ℝ} (hδ : 0 < δ) : (excursions f t δ).Finite := by
  by_contra hn
  let s : ℕ ↪ excursions f t δ := Set.Infinite.natEmbedding _ hn
  let a (n) := (s n).val
  choose x hx hd using fun n ↦
    (show ∃ y ∈ branch t (a n), δ < dist (f y) (f (base t (a n))) from (s n).property)
  obtain ⟨g, hg⟩ := h _ ((countable_range x).union (countable_range (base t ∘ a)))
  have hi : (range a).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp s.injective)
  refine hi ((finite g.property t hδ).subset ?_)
  rintro _ ⟨n, rfl⟩
  refine ⟨x n, hx n, ?_⟩
  rw [hg (x n) (Or.inl (mem_range_self _)), hg (base t (a n)) (Or.inr ⟨n, rfl⟩)]
  exact hd n

private theorem continuous {f : X → ℝ} (h : Interpolable f) : Continuous f := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨t, b⟩
  change ContinuousAt f (base t b)
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  let S := excursions f t (ε / 2)
  let W := ⋃ a ∈ S, branch t a
  have hw : IsClosed W := (limited h t (half_pos hε)).isClosed_biUnion
    fun a _ ↦ (clopen _).isClosed
  let u (x : X) := f (base t (view x t).2)
  have hu : Continuous u := (restrictions h t).comp (continuous_view t).snd
  have ht : base t b ∈ cone t \ W := by
    refine ⟨List.prefix_refl _, ?_⟩
    intro h'
    obtain ⟨a, _, ha⟩ := mem_iUnion₂.mp h'
    exact outside _ _ _ ha
  have hb : u (base t b) = f (base t b) := by simp only [u, view_base]
  filter_upwards [((clopen t).isOpen.sdiff hw).mem_nhds ht,
    Metric.tendsto_nhds.mp (hu.tendsto (base t b)) _ (half_pos hε)] with x hx hu'
  have he : dist (f x) (u x) ≤ ε / 2 := by
    rcases split_cone hx.1 with he | ⟨a, ha⟩
    · have he' : u x = f x := by
        conv_lhs => rw [he]
        simp only [u, view_base]
        exact congrArg f he.symm
      rw [he', dist_self]
      exact (half_pos hε).le
    have hn : a ∉ S := fun hm ↦ hx.2 (mem_iUnion₂.mpr ⟨a, hm, ha⟩)
    change dist (f x) (f (base t (view x t).2)) ≤ ε / 2
    rw [view_branch ha]
    exact le_of_not_gt fun h' ↦ hn ⟨x, ha, h'⟩
  rw [hb] at hu'
  linarith [dist_triangle (f x) (u x) (f (base t b))]

/-- Every countably interpolable function on the tree is continuous,
which suffices for realcompactness of its pointwise function space. -/
public theorem realcompact : RealcompactSpace (CpSpace X) := by
  by_contra hn
  obtain ⟨_, hd, hi⟩ := CpReal.witness hn
  exact hd (continuous hi)

/-- TBE-OP-1459. Realcompactness of the pointwise function space does
not ensure a dense countably tight subspace of the domain. -/
public theorem op1459 : ¬TkachukCpOpenProblems.CpRealcompactImpliesDenseCountablyTightSubspace := by
  intro h
  obtain ⟨_, hd, ht⟩ := h X inferInstance realcompact
  exact no_tight hd ht

end TopologyByExample.OpenProblems.Resolved.TightTree
