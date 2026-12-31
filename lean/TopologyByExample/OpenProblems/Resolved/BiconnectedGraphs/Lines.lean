/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Construct
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Testing the graph one affine line at a time

For a vector space of cardinality at most continuum there are at
most continuum many ordered pairs of endpoints. On each line use
the boundary tests on the product of the base with the reals.
An ambient separation gives two endpoints over a common base point.
The same two endpoints witness the separation over an open set,
so one of the tests on their line contradicts the separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ


variable {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y]

private theorem no_cross {D : Set (G × ℝ)} (hd : Dense D)
    {A : Set (G × ℝ)} (h : Hits D id A) {U V : Set (G × ℝ)}
    (hu : IsOpen U) (hv : IsOpen V) (hdv : Disjoint U V) (hs : A ⊆ U ∪ V)
    {x : G} (hu₀ : (x, 0) ∈ U) (hv₁ : (x, 1) ∈ V) : False := by
  let S := (Subtype.val : D → G × ℝ) ⁻¹' U
  have he : closure (Subtype.val '' S) = closure U := by
    unfold S
    rw [image_preimage_eq_inter_range,Subtype.range_val]
    exact subset_antisymm (closure_mono inter_subset_left)
      (closure_minimal (hd.open_subset_closure_inter hu) isClosed_closure)
  have ha : Available id (region D (S,S)) := by
    simp only [region,he]
    let W (a : ℝ) (z : G) := (z,a)
    have hw (a) : Continuous (W a) := continuous_id.prodMk continuous_const
    refine ⟨_,(hu.preimage (hw 0)).inter (hv.preimage (hw 1)),⟨x,hu₀,hv₁⟩,fun z hz ↦ ?_⟩
    let i (r : ℝ) := (z,r)
    have hi : Continuous i := continuous_const.prodMk continuous_id
    by_contra! hn
    have hcov : univ ⊆ i ⁻¹' interior (closure U) ∪ i ⁻¹' (closure U)ᶜ := by
      intro r _
      by_cases h : (z,r) ∈ closure U
      · exact Or.inl (by_contra fun ht ↦ hn r ⟨h,ht⟩)
      exact Or.inr h
    obtain ⟨_,_,h₁,h₂⟩ := isPreconnected_univ (α := ℝ) _ _
      (isOpen_interior.preimage hi) (isClosed_closure.isOpen_compl.preimage hi) hcov
      ⟨0,mem_univ _,interior_maximal subset_closure hu hz.1⟩
      ⟨1,mem_univ _,fun ht ↦ disjoint_left.mp (hdv.closure_left hv) ht hz.2⟩
    exact h₂ (interior_subset h₁)
  obtain ⟨p,hp,hr⟩ := h (S,S) ha
  simp only [region,he] at hr
  rcases hs hp with hpu | hpv
  · exact hr.2 (interior_maximal subset_closure hu hpu)
  exact disjoint_left.mp (hdv.closure_left hv) hr.1 hpv

/-- The line tests suffice for every normed target of size at most continuum. -/
theorem build_lines [Module ℚ Y] (hy : #Y ≤ 𝔠) :
    ∃ f : G →ₗ[ℚ] Y, Dense (f.graph : Set (G × Y)) ∧ BiconnectedSpace f.graph := by
  obtain ⟨D,hc,hd⟩ := exists_countable_dense (G × ℝ)
  have hb : 2 ^ #D ≤ 𝔠 := power_le_power_left
    (by norm_num : (2 : Cardinal.{0}) ≠ 0) (mk_le_aleph0_iff.mpr hc.to_subtype)
  have hh : #(Y × Y) ≤ 𝔠 := by
    rw [mk_prod,lift_id]
    exact (mul_le_mul' hy hy).trans_eq continuum_mul_self
  let ℓ (b : Y × Y) (t : ℝ) := t • (b.2 - b.1) + b.1
  obtain ⟨f,hf⟩ := many_hits D (@id ℝ) hb hh ℓ
  let A := (f.graph : Set (G × Y))
  let i (b : Y × Y) (p : G × ℝ) := (p.1,ℓ b p.2)
  have hi (b) : Continuous (i b) :=
    continuous_fst.prodMk ((continuous_snd.smul continuous_const).add continuous_const)
  have hh' (b) : Hits D id (i b ⁻¹' A) := by
    intro s hs
    obtain ⟨x,t,ht,he⟩ := hf b ⟨s,hs⟩
    exact ⟨(x,t),he.symm,ht⟩
  have ha : Dense A := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨⟨x,y⟩,hx⟩ := hn
    obtain ⟨p,hp,hU⟩ := ((hh' (y,y)).dense hd denseRange_id).exists_mem_open
      (hu.preimage (hi (y,y))) ⟨(x, 0),by simpa [i,ℓ]⟩
    exact ⟨_,hU,hp⟩
  refine ⟨f,ha,graph_biconnected f ?_⟩
  rintro U V hu hv hcov ⟨x,hx,hxu⟩ ⟨y,hy,hyv⟩
  by_contra hn
  have hdis : Disjoint U V := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p,hp,hu,hv⟩ := ha.exists_mem_open (hu.inter hv) ⟨z,hz,hz'⟩
    exact hn ⟨p,hp,hu,hv⟩
  obtain ⟨z,_,⟨⟨a,r⟩,hr,he⟩,⟨⟨w,s⟩,hs,he'⟩⟩ := isPreconnected_univ (α := G) _ _
    (isOpenMap_fst _ hu) (isOpenMap_fst _ hv)
    ((graph_surj f).trans (by rw [← image_union]; exact image_mono hcov))
    ⟨_,mem_univ _,mem_image_of_mem _ hxu⟩ ⟨_,mem_univ _,mem_image_of_mem _ hyv⟩
  have hw : w = a := he'.trans he.symm
  subst w
  exact no_cross hd (hh' (r,s)) (hu.preimage (hi _)) (hv.preimage (hi _))
    (hdis.preimage _) (preimage_mono hcov) (x := a)
    (by simpa [i,ℓ]) (by simpa [i,ℓ])

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
