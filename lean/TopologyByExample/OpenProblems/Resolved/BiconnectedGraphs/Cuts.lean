/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Base

/-!
# Testing the connectedness of a graph

Start with a dense sample in the ambient product. The closure of an
open set is determined by its trace on the sample. A separation of a
dense graph would have two sides with overlapping first projections.
Above their overlap each vertical fiber meets the boundary of one
side, yielding a family of tests indexed by pairs of subsets of the
sample.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

variable {Z : Type} [TopologicalSpace Z] {Y : Type}

/-- A test is a closed set with an open part removed. -/
def region (D : Set (G × Z)) (b : Set D × Set D) : Set (G × Z) :=
  closure (Subtype.val '' b.1) \ interior (closure (Subtype.val '' b.2))

/-- Every point of some nonempty open set has an allowed value in this region. -/
def Available (ρ : Y → Z) (S : Set (G × Z)) : Prop :=
  ∃ U : Set G, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, ∃ y, (x,ρ y) ∈ S

/-- The set meets each available region coded by two traces on the sample. -/
def Hits (D : Set (G × Z)) (ρ : Y → Z) (A : Set (G × Z)) : Prop :=
  ∀ b, Available ρ (region D b) → ∃ p ∈ A, p ∈ region D b

variable {D : Set (G × Z)} {ρ : Y → Z} {A : Set (G × Z)}

private theorem trace (hd : Dense D) {U : Set (G × Z)} (ho : IsOpen U) :
    closure (Subtype.val '' ((Subtype.val : D → G × Z) ⁻¹' U)) = closure U := by
  rw [image_preimage_eq_inter_range,Subtype.range_val]
  exact subset_antisymm (closure_mono inter_subset_left)
    (closure_minimal (hd.open_subset_closure_inter ho) isClosed_closure)

theorem Hits.dense [RegularSpace Z] (h : Hits D ρ A) (hd : Dense D) (hr : DenseRange ρ) :
    Dense A := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨x,hx⟩ := hu
  obtain ⟨W,⟨hw,hw'⟩,hs⟩ := (hasBasis_opens_closure x).mem_iff.mp (ho.mem_nhds hx)
  have he : region D (Subtype.val ⁻¹' W,∅) = closure W := by
    simp only [region,trace hd hw',image_empty,closure_empty,interior_empty,sdiff_empty]
  have ha : Available ρ (closure W) := by
    refine ⟨Prod.fst '' W,isOpenMap_fst _ hw',⟨_,mem_image_of_mem _ hw⟩,?_⟩
    rintro _ ⟨⟨a,b⟩,hb,rfl⟩
    have hc : Continuous (fun z : Z ↦ (a,z)) := continuous_const.prodMk continuous_id
    obtain ⟨y,hy⟩ := hr.exists_mem_open (hw'.preimage hc) ⟨b,hb⟩
    exact ⟨y,subset_closure hy⟩
  obtain ⟨p,hp,hc⟩ := h (Subtype.val ⁻¹' W,∅) (he.symm ▸ ha)
  exact ⟨p,hs (he ▸ hc),hp⟩

private theorem overlapping {U V : Set (G × Z)} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hr : DenseRange ρ) (hc : IsPreconnected (range ρ))
    (hm : (Prod.fst '' U ∩ Prod.fst '' V).Nonempty) :
    Available ρ (closure U \ interior (closure U)) := by
  refine ⟨_,(isOpenMap_fst _ hu).inter (isOpenMap_fst _ hv),hm,?_⟩
  intro x hx
  let i (z : Z) := (x,z)
  have hi : Continuous i := continuous_const.prodMk continuous_id
  have hit (S : Set (G × Z)) (hs : IsOpen S) (hx : x ∈ Prod.fst '' S) :
      (range ρ ∩ i ⁻¹' S).Nonempty := by
    obtain ⟨⟨a,b⟩,hb,he⟩ := hx
    obtain rfl : a = x := he
    exact (show Dense (range ρ) from hr).exists_mem_open (hs.preimage hi) ⟨b,hb⟩
  by_contra! hn
  obtain ⟨z,hz,hzu⟩ := hit U hu hx.1
  obtain ⟨w,hw,hwv⟩ := hit V hv hx.2
  have hcov : range ρ ⊆ i ⁻¹' interior (closure U) ∪ i ⁻¹' (closure U)ᶜ := by
    rintro _ ⟨y,rfl⟩
    by_cases h : (x,ρ y) ∈ closure U
    · exact Or.inl (by_contra fun ht ↦ hn y ⟨h,ht⟩)
    exact Or.inr h
  obtain ⟨_,_,h₁,h₂⟩ := hc _ _ (isOpen_interior.preimage hi)
    (isClosed_closure.isOpen_compl.preimage hi) hcov
    ⟨z,hz,interior_maximal (subset_closure : U ⊆ closure U) hu hzu⟩
    ⟨w,hw,fun h ↦ disjoint_left.mp (hd.closure_left hv) h hwv⟩
  exact h₂ (interior_subset h₁)

theorem Hits.connected [RegularSpace Z] (h : Hits D ρ A) (hd : Dense D)
    (hr : DenseRange ρ) (hc : IsPreconnected (range ρ)) (hp : SurjOn Prod.fst A univ) :
    IsPreconnected A := by
  rintro U V hu hv hcov ⟨x,hx,hxu⟩ ⟨y,hy,hyv⟩
  by_contra hn
  have hdis : Disjoint U V := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p,hp,hu,hv⟩ := (h.dense hd hr).exists_mem_open (hu.inter hv) ⟨z,hz,hz'⟩
    exact hn ⟨p,hp,hu,hv⟩
  have hm := isPreconnected_univ (α := G) _ _ (isOpenMap_fst _ hu) (isOpenMap_fst _ hv)
    (hp.trans (by rw [← image_union]; exact image_mono hcov))
    ⟨_,mem_univ _,mem_image_of_mem _ hxu⟩ ⟨_,mem_univ _,mem_image_of_mem _ hyv⟩
  obtain ⟨a,_,ha⟩ := hm
  have ha' := overlapping hu hv hdis hr hc ⟨a,ha⟩
  let S := (Subtype.val : D → G × Z) ⁻¹' U
  have he : region D (S,S) = closure U \ interior (closure U) := by
    simp only [region,S,trace hd hu]
  obtain ⟨p,hp,hraw⟩ := h (S,S) (he.symm ▸ ha')
  rw [he] at hraw
  rcases hcov hp with hpu | hpv
  · exact hraw.2 (interior_maximal subset_closure hu hpu)
  exact disjoint_left.mp (hdis.closure_left hv) hraw.1 hpv

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
