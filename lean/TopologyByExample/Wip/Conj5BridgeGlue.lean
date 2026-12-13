/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import Mathlib.Topology.TietzeExtension

/-!
# Gluing two Polish spaces along closed discrete sets

Embed each space in a countable power of the line. On the other space, extend
its coordinates from the matched points by Tietze. Two further coordinates
record distances from the gluing sets. Thus each image is relatively closed
in their union, and the two images coincide exactly at the prescribed pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Bridge

private theorem embed_power (A : Type) [MetricSpace A] [SeparableSpace A] [Nonempty A] :
    ∃ f : A → ℕ → ℝ, IsEmbedding f := by
  let f := fun (x : A) (n : ℕ) ↦ dist x (denseSeq A n)
  have hf : Continuous f := continuous_pi fun _ ↦ continuous_id.dist continuous_const
  refine ⟨f, IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦ ?_)⟩
  refine le_antisymm (map_le_iff_le_comap.mp (hf.tendsto x)) ?_
  intro s hs
  obtain ⟨r, hr, hrs⟩ := Metric.mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq A) x (r / 2) (half_pos hr)
  refine mem_comap.mpr ⟨{u | u n < r / 2}, (isOpen_lt (continuous_apply n)
    continuous_const).mem_nhds hn, ?_⟩
  intro y hy
  apply hrs
  exact lt_of_le_of_lt (dist_triangle_right y x (denseSeq A n))
    (by simpa only [add_halves] using add_lt_add (show f y n < r / 2 from hy) hn)

private theorem extend_labels {A K : Type} [TopologicalSpace A] [PolishSpace A]
    {a : K → A} (hi : Function.Injective a) (hc : IsClosed (range a))
    (hd : IsDiscrete (range a)) (v : K → ℕ → ℝ) :
    ∃ f : C(A, ℕ → ℝ), ∀ k, f (a k) = v k := by
  have : DiscreteTopology (range a) := isDiscrete_iff_discreteTopology.mp hd
  let e := Equiv.ofInjective a hi
  let g : C(range a, ℕ → ℝ) := ⟨v ∘ e.symm, continuous_of_discreteTopology⟩
  obtain ⟨f, hf⟩ := g.exists_restrict_eq hc
  refine ⟨f, fun k ↦ ?_⟩
  have h : f (a k) = v (e.symm (e k)) := congrArg (fun h : C(range a, ℕ → ℝ) ↦ h (e k)) hf
  exact h.trans (congrArg v (e.symm_apply_apply k))

/-- A closed cover by two embedded spaces, identifying exactly the matched pairs. -/
structure Join {A B K : Type} [TopologicalSpace A] [TopologicalSpace B]
    (a : K → A) (b : K → B) (W : Type) [TopologicalSpace W] where
  /-- The embedding of the first piece. -/
  left : A → W
  /-- The embedding of the second piece. -/
  right : B → W
  hl : IsClosedEmbedding left
  hr : IsClosedEmbedding right
  cover : range left ∪ range right = univ
  eq_iff : ∀ x y, left x = right y ↔ ∃ k, a k = x ∧ b k = y

/-- The topological sum with corresponding closed discrete labels identified is Polish. -/
theorem exists_join {A B K : Type} [TopologicalSpace A] [PolishSpace A]
    [TopologicalSpace B] [PolishSpace B] [Nonempty K] {a : K → A} {b : K → B}
    (ha : Function.Injective a) (hac : IsClosed (range a)) (had : IsDiscrete (range a))
    (hb : Function.Injective b) (hbc : IsClosed (range b)) (hbd : IsDiscrete (range b)) :
    ∃ (W : Type) (_ : TopologicalSpace W), PolishSpace W ∧ Nonempty (Join a b W) := by
  let _ := metrizableSpaceMetric A
  let _ := metrizableSpaceMetric B
  have : Nonempty A := Nonempty.map a inferInstance
  have : Nonempty B := Nonempty.map b inferInstance
  obtain ⟨u, hu⟩ := embed_power A
  obtain ⟨v, hv⟩ := embed_power B
  obtain ⟨f, hf⟩ := extend_labels ha hac had (v ∘ b)
  obtain ⟨g, hg⟩ := extend_labels hb hbc hbd (u ∘ a)
  let E := (ℕ → ℝ) × (ℕ → ℝ) × ℝ × ℝ
  let i : A → E := fun x ↦ (u x, f x, infDist x (range a), 0)
  let j : B → E := fun y ↦ (g y, v y, 0, infDist y (range b))
  have hi : IsEmbedding i := IsEmbedding.of_comp
    (hu.continuous.prodMk (f.continuous.prodMk
      ((continuous_infDist_pt _).prodMk continuous_const))) continuous_fst hu
  have hj : IsEmbedding j := IsEmbedding.of_comp
    (g.continuous.prodMk (hv.continuous.prodMk
      (continuous_const.prodMk (continuous_infDist_pt _)))) (continuous_fst.comp continuous_snd) hv
  have hpair (k : K) : i (a k) = j (b k) := by
    simp only [i, j, hf k, hg k, Function.comp_apply, infDist_zero_of_mem (mem_range_self k)]
  let S := range i ∪ range j
  have hS : IsGδ S := (isGδ_range_of_isEmbedding hi).union (isGδ_range_of_isEmbedding hj)
  let l : A → S := Set.codRestrict i S fun x ↦ Or.inl (mem_range_self x)
  let r : B → S := Set.codRestrict j S fun y ↦ Or.inr (mem_range_self y)
  have cov : range l ∪ range r = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z.property with (⟨x, hx⟩ | ⟨y, hy⟩)
    · exact Or.inl ⟨x, Subtype.ext hx⟩
    · exact Or.inr ⟨y, Subtype.ext hy⟩
  have hmatch (k : K) : l (a k) = r (b k) := Subtype.ext (hpair k)
  refine ⟨S, inferInstance, hS.polishSpace,
    ⟨l, r, ⟨hi.codRestrict _ _, ?_⟩, ⟨hj.codRestrict _ _, ?_⟩, cov, ?_⟩⟩
  · have he : range l = {z : S | z.val.2.2.2 = 0} := by
      ext z
      refine ⟨by rintro ⟨x, rfl⟩; rfl, fun hz ↦ ?_⟩
      rcases (show z ∈ range l ∪ range r by rw [cov]; trivial) with h | ⟨y, rfl⟩
      · exact h
      obtain ⟨k, rfl⟩ := (hbc.mem_iff_infDist_zero (range_nonempty b)).mpr hz
      exact ⟨_, hmatch k⟩
    rw [he]
    exact isClosed_eq continuous_subtypeVal.snd.snd.snd continuous_const
  · have he : range r = {z : S | z.val.2.2.1 = 0} := by
      ext z
      refine ⟨by rintro ⟨y, rfl⟩; rfl, fun hz ↦ ?_⟩
      rcases (show z ∈ range l ∪ range r by rw [cov]; trivial) with ⟨x, rfl⟩ | h
      · obtain ⟨k, rfl⟩ := (hac.mem_iff_infDist_zero (range_nonempty a)).mpr hz
        exact ⟨_, (hmatch k).symm⟩
      exact h
    rw [he]
    exact isClosed_eq continuous_subtypeVal.snd.snd.fst continuous_const
  · intro x y
    refine ⟨fun h ↦ ?_, by rintro ⟨k, rfl, rfl⟩; exact hmatch k⟩
    have hx : infDist x (range a) = 0 := congrArg (fun z : S ↦ z.val.2.2.1) h
    obtain ⟨k, rfl⟩ := (hac.mem_iff_infDist_zero (range_nonempty a)).mpr hx
    exact ⟨k, rfl, hj.injective (congrArg Subtype.val ((hmatch k).symm.trans h))⟩

end TopologyByExample.Conj5Bridge
