/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle021
import all TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.ProjectionFilterAlpha

/-!
# Selection properties of the lower-ray strip with selected heights removed

Finite horizontal projection of compact sets gives both a diagonal cut
for convergent sets and a Markov rule for finite selections from k-covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UltraHeights

/-- Convergent sets have only finitely many terms outside the fibre of the limit. -/
theorem alphaOne : Alpha.Space .one Space := by
  apply IndependentProjection.Fan.alpha_of_finer
  intro x
  refine ⟨comap Subtype.val (pure (proj x) ×ˢ 𝓝 x.val.2), inferInstance, ?_, ?_⟩
  · rw [nhds_subtype_eq_comap, nhds_prod_eq]
    exact comap_mono (Filter.prod_mono (pure_le_nhds _) le_rfl)
  intro A u hu
  have hk := hu.isCompact_insert_range_of_cofinite
  have hf : (proj '' insert x (range u)).Finite := projection_finite _ hk
  have hc : IsClosed (proj '' insert x (range u) \ {proj x}) := hf.sdiff.isClosed
  have hm := (cont.continuousAt.tendsto.comp hu).eventually
    (hc.isOpen_compl.eventually_mem (show proj x ∈ _ from fun h ↦ h.2 rfl))
  rw [tendsto_comap_iff, tendsto_prod_iff']
  refine ⟨tendsto_pure.mpr ?_, height_cont.continuousAt.tendsto.comp hu⟩
  filter_upwards [hm] with i hi
  by_contra hn
  exact hi ⟨mem_image_of_mem proj (Or.inr (mem_range_self i)), hn⟩

open CoverGames

private abbrev Cutoff := {r : ℚ // 0 < (r : ℝ) ∧ (r : ℝ) < 1}

private def footprint (r : Cutoff) (U : Set Space) :=
  interior {x : Base | ∀ p : Space, proj p = x → p.val.2.val.val < (r.val : ℝ) → p ∈ U}

private theorem above_mem {r : Cutoff} {U : Set Space} (hu : IsOpen U)
    {p : Space} (hp : p ∈ U) (hr : (r.val : ℝ) < p.val.2.val.val) :
    proj p ∈ footprint r U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨G, H, hg, hh, hx, hy, ht⟩ := isOpen_prod_iff.mp hv p.val.1 p.val.2 hp
  obtain ⟨a, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine mem_interior.mpr ⟨G, ?_, hg, hx⟩
  intro y hy' z hz hm
  exact ht ⟨show proj z ∈ G from hz.symm ▸ hy', hm.trans (hr.trans hy)⟩

private theorem reply (n : ℕ) (r : Cutoff) (C : Set (Set Space)) (hc : Legal .compact C) :
    ∃ F ⊆ C, F.Finite ∧ ∀ f : Fin n → Base, ∃ U ∈ F, ∀ i, f i ∈ footprint r U := by
  classical
  choose p hp hr _ using fun x : Base ↦ between x r.property.1.le le_rfl r.property.2
  choose U hu hs using fun f : Fin n → Base ↦ hc.2.2.2 (range (p ∘ f)) (finite_range _).isCompact
  let W (f : Fin n → Base) := ⋂ i, {g : Fin n → Base | g i ∈ footprint r (U f)}
  have hw (f) : IsOpen (W f) :=
    isOpen_iInter_of_finite fun i ↦ isOpen_interior.preimage (continuous_apply i)
  have hm (f) : f ∈ W f := by
    apply mem_iInter.mpr
    intro i
    have h := above_mem (hc.2.1 _ (hu f)) (hs f (mem_range_self i)) (hr (f i))
    change f i ∈ footprint r (U f)
    change proj (p (f i)) ∈ footprint r (U f) at h
    exact (show proj (p (f i)) = f i from hp (f i)) ▸ h
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover W hw
    (fun f _ ↦ mem_iUnion.mpr ⟨f, hm f⟩)
  refine ⟨U '' I, image_subset_iff.mpr (fun f _ ↦ hu f), I.finite_toSet.image _, ?_⟩
  intro f
  obtain ⟨g, hg, hfg⟩ := mem_iUnion₂.mp (hi (mem_univ f))
  exact ⟨_, mem_image_of_mem _ hg, mem_iInter.mp hfg⟩

/-- At the turn indexed by a size and a height, capture all tuples of that size
up to that height using compactness of the corresponding power of the base. -/
theorem markovK : Wins .compact .fin .current Space := by
  classical
  let : Nonempty Cutoff := ⟨⟨1/2, by norm_num⟩⟩
  obtain ⟨t, ht⟩ := exists_surjective_nat (ℕ × Cutoff)
  choose! F hf hfin hs using fun n ↦ reply (t n).1 (t n).2
  refine ⟨fun C n ↦ F n (C n), fun C D n hn ↦ congrArg (F n) (hn n rfl), ?_⟩
  intro C hc
  refine ⟨fun n ↦ ⟨hf n _ (hc n), hfin n _ (hc n)⟩, ?_⟩
  intro K hk
  change IsCompact K at hk
  let : Fintype (proj '' K) := (show (proj '' K).Finite from projection_finite K hk).fintype
  let e := Fintype.equivFin (proj '' K)
  have bound : ∃ r : Cutoff, ∀ p ∈ K, p.val.2.val.val < (r.val : ℝ) := by
    rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨Classical.arbitrary _, fun _ h ↦ h.elim⟩
    obtain ⟨a, _, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
      (hk.image height_cont) (hne.image _)
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn a.val.property.2
    exact ⟨⟨q, a.val.property.1.trans hq, hq'⟩, fun p hp ↦
      lt_of_le_of_lt (hmax p.val.2 (mem_image_of_mem _ hp)) hq⟩
  obtain ⟨r, hr⟩ := bound
  obtain ⟨n, hn⟩ := ht (Fintype.card (proj '' K), r)
  have h := hs n _ (hc n)
  rw [hn] at h
  obtain ⟨U, hu, hsub⟩ := h (fun i ↦ (e.symm i).val)
  refine ⟨U, mem_iUnion.mpr ⟨n, hu⟩, ?_⟩
  intro p hp
  let x : proj '' K := ⟨_, mem_image_of_mem _ hp⟩
  have hx := hsub (e x)
  rw [e.symm_apply_apply] at hx
  exact interior_subset hx p rfl (hr p hp)

end TopologyByExample.UltraHeights
