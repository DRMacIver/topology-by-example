/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Realcompact

/-!
# What point-star refinements imply without separation assumptions

A fully T₄ pseudocompact space is compact. If an open cover had no finite
subcover, a point-star refinement would separate the terms of a sequence.
Numbering those terms extends continuously to the closure of the sequence
and then, by normality, to the entire space.

Also, every singleton closure in a fully T₄ space contains a point to which
every other point in that closure specializes. This forces regularity for
homogeneous spaces and bounds the fibres of real evaluation for spaces
without injective convergent sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PointStars

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem compact [FullyT4Space X] [PseudocompactSpace X] : CompactSpace X := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨V,hv,hvc,hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x,rfl⟩; exact ho _) (by rw [sUnion_range]; exact univ_subset_iff.mp hcov)
  have hp (x : X) : ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    obtain ⟨_,⟨i,rfl⟩,hi⟩ := hvs x
    exact ⟨i,hi⟩
  choose i hi using hp
  by_contra hn
  push Not at hn
  obtain ⟨x,_,hx⟩ := exists_seq_of_forall_finset_exists (fun _ : X ↦ True)
    (fun x y ↦ y ∉ U (i x)) fun s _ ↦ by
      obtain ⟨y,_,hy⟩ := not_subset.mp (hn (s.image i))
      exact ⟨y,trivial,fun z hz h ↦ hy (mem_iUnion₂.mpr
        ⟨_,Finset.mem_image_of_mem i hz,h⟩)⟩
  have unique {v : Set X} (h : v ∈ V) {n m : ℕ} (hn : x n ∈ v) (hm : x m ∈ v) : n = m := by
    rcases lt_trichotomy n m with he|he|he
    · exact (hx n m he (hi _ v h hn hm)).elim
    · exact he
    · exact (hx m n he (hi _ v h hm hn)).elim
  let S := closure (range x)
  have label (y : S) : ∃ n, ∀ v ∈ V, y.val ∈ v → x n ∈ v := by
    obtain ⟨u,hu,hy⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    obtain ⟨_,hn,⟨n,rfl⟩⟩ := mem_closure_iff.mp y.property u (hv u hu) hy
    refine ⟨n,fun v h h' ↦ ?_⟩
    obtain ⟨_,⟨hm,hv'⟩,⟨m,rfl⟩⟩ := mem_closure_iff.mp y.property _
      ((hv u hu).inter (hv v h)) ⟨hy,h'⟩
    exact unique hu hm hn ▸ hv'
  choose a ha using label
  have hc : Continuous (fun y : S ↦ (a y : ℝ)) := by
    apply continuous_iff_continuousAt.mpr
    intro y
    obtain ⟨v,h,h'⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    apply tendsto_const_nhds.congr'
    filter_upwards [((hv v h).preimage (continuous_subtypeVal (p := (· ∈ S)))).mem_nhds h']
      with z hz
    exact congrArg Nat.cast (unique h (ha y v h h') (ha z v h hz))
  let g : C(S,ℝ) := ⟨_,hc⟩
  obtain ⟨G,hg⟩ := g.exists_restrict_eq isClosed_closure
  obtain ⟨M,hM⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range G |>.1
  obtain ⟨n,hn⟩ := exists_nat_gt M
  let y : S := ⟨x n,subset_closure (mem_range_self n)⟩
  obtain ⟨v,h,h'⟩ := mem_sUnion.mp (show x n ∈ ⋃₀ V by rw [hvc]; trivial)
  have he : G (x n) = (n : ℝ) := (DFunLike.congr_fun hg y).trans
    (congrArg Nat.cast (unique h (ha y v h h') h'))
  exact hn.not_ge (hM ⟨_,he⟩)

private theorem root [FullyT4Space X] (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ z : X, x ⤳ z → z ⤳ y := by
  classical
  let V := {U : Set X | IsOpen U ∧ ¬ closure ({x} : Set X) ⊆ U}
  by_contra hn
  have hcov : ⋃₀ V = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : x ⤳ y
    · have hex : ∃ z, x ⤳ z ∧ ¬ z ⤳ y := by
        by_contra! hz
        exact hn ⟨y,h,hz⟩
      obtain ⟨z,hz,h⟩ := hex
      rw [specializes_iff_forall_open] at h
      push Not at h
      obtain ⟨U,ho,hy,hz'⟩ := h
      exact mem_sUnion.mpr ⟨U,⟨ho,fun h ↦ hz' (h hz.mem_closure)⟩,hy⟩
    exact mem_sUnion.mpr ⟨_,⟨isClosed_closure.isOpen_compl,
      fun h ↦ h (subset_closure (mem_singleton x)) (subset_closure (mem_singleton x))⟩,
      fun hy ↦ h (specializes_iff_mem_closure.mpr hy)⟩
  obtain ⟨W,ho,hw,hstar⟩ := FullyT4Space.pointStar_refinement V (fun _ h ↦ h.1) hcov
  obtain ⟨U,hu,hs⟩ := hstar x
  apply hu.2
  intro y hy
  obtain ⟨w,h,h'⟩ := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hw]; trivial)
  exact hs w h (specializes_iff_forall_open.mp (specializes_iff_mem_closure.mpr hy)
    _ (ho w h) h') h'

private theorem regular [FullyT4Space X] [HomogeneousSpace X] : RegularSpace X := by
  have : R0Space X := by
    refine ⟨⟨fun x y h ↦ ?_⟩⟩
    obtain ⟨p,hp,hr⟩ := root x
    obtain ⟨e,he⟩ := HomogeneousSpace.out x p
    have h' : e x ⤳ e y := h.map e.continuous
    have hu : e y ⤳ p := hr _ (hp.trans (he ▸ h'))
    simpa [← he] using hu.map e.symm.continuous
  infer_instance

private theorem finite_inter {Y ι : Type} [Nonempty ι] (S : ι → Set Y)
    (hd : Directed (· ⊇ ·) S) (hn : ∀ i, (S i).Nonempty) (hf : ∀ i, (S i).Finite) :
    (⋂ i, S i).Nonempty := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd hn
    (fun i ↦ (hf i).isCompact) (fun _ ↦ isClosed_discrete _)

/-- First intersect the compact images in a Hausdorff space, then intersect within
a single finite fibre. -/
private theorem filtered {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hc : Continuous f) (hf : ∀ x, {z | f z = f x}.Finite) :
    WellFilteredSpace X := by
  refine ⟨fun K hn hd hk U ho hsub ↦ ?_⟩
  by_contra h
  push Not at h
  have : Nonempty K := hn.to_subtype
  let S (i : K) := i.val ∩ Uᶜ
  have hdir : Directed (· ⊇ ·) S := by
    intro i j
    obtain ⟨A,ha,h1,h2⟩ := hd _ i.property _ j.property
    exact ⟨⟨A,ha⟩,inter_subset_inter_left _ h1,inter_subset_inter_left _ h2⟩
  have hn' (i : K) : (S i).Nonempty := not_subset.mp (h i i.property) |>.imp fun _ h ↦ h
  let F (i : K) := f '' S i
  have hk' (i : K) : IsCompact (F i) :=
    ((hk i i.property).1.inter_right ho.isClosed_compl).image hc
  have hd' : Directed (· ⊇ ·) F := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,image_mono hk,image_mono hk'⟩
  obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    hd' (fun i ↦ (hn' i).image _) hk' (fun i ↦ (hk' i).isClosed)
  obtain ⟨i⟩ := (inferInstance : Nonempty K)
  obtain ⟨x,_,rfl⟩ := mem_iInter.mp hy i
  let G (j : K) := S j ∩ {z | f z = f x}
  have hd'' : Directed (· ⊇ ·) G := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,inter_subset_inter_left _ hk,inter_subset_inter_left _ hk'⟩
  have hg (j : K) : (G j).Nonempty := by
    obtain ⟨z,hz,he⟩ := mem_iInter.mp hy j
    exact ⟨z,hz,he⟩
  obtain ⟨z,hz⟩ := finite_inter G hd'' hg (fun _ ↦ (hf x).subset inter_subset_right)
  exact (mem_iInter.mp hz i).1.2 (hsub (mem_sInter.mpr fun A ha ↦
    (mem_iInter.mp hz ⟨A,ha⟩).1.1))

private theorem fibres [FullyT4Space X] (h : ¬ HasNontrivialConvergentSequence X) (x : X) :
    {z | realEvaluation z = realEvaluation x}.Finite := by
  obtain ⟨y,hy,hr⟩ := root x
  have hf : {z | z ⤳ y}.Finite := by
    by_contra hn
    let e := Set.Infinite.natEmbedding _ hn
    refine h ⟨fun n ↦ (e n).val,y,Subtype.val_injective.comp e.injective,?_⟩
    exact tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun n ↦
      specializes_iff_forall_open.mp (e n).property U ho hu
  apply hf.subset
  intro z hz
  by_contra hn
  have hd : Disjoint (closure ({x} : Set X)) (closure {z}) := by
    refine disjoint_left.mpr fun w hx hw ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr hw).trans (hr w (specializes_iff_mem_closure.mpr hx))
  obtain ⟨f,hx,hz',_⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure hd
  have he : f z = f x := congrFun hz f
  exact zero_ne_one (α := ℝ) ((hx (subset_closure rfl)).symm.trans
    (he.symm.trans (hz' (subset_closure rfl))))

private theorem hereditary [RegularSpace X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  apply CompletelyNormalSpace.of_forall_normalSpace
  intro S
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  infer_instance

/-- TBE-OP-7893. Compactness gives both parts. -/
public theorem op7893 : ¬ Curated100Frontier7893 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn ⟨inferInstance,inferInstance⟩

/-- TBE-OP-8951. A fully T₄ pseudocompact space is compact. -/
public theorem op8951 : ¬ Curated100Frontier8951 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn inferInstance

/-- TBE-OP-9152. Compactness implies the Lindelöf property. -/
public theorem op9152 : ¬ Curated100Frontier9152 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn inferInstance

/-- TBE-OP-10025. Homogeneity makes specialization symmetric. -/
public theorem op10025 : ¬ Curated100Frontier10025 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn regular

/-- TBE-OP-10128. Every subspace is regular and paracompact. -/
public theorem op10128 : ¬ Curated100Frontier10128 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10537. Topological groups are regular without a Hausdorff hypothesis. -/
public theorem op10537 : ¬ Curated100Frontier10537 := by
  rintro ⟨Y, t, h, k, hn⟩
  obtain ⟨g,hg⟩ := h.out
  exact hn hereditary

/-- TBE-OP-10628. A clopen basis gives regularity. -/
public theorem op10628 : ¬ Curated100Frontier10628 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10753. Regularity implies semiregularity. -/
public theorem op10753 : ¬ Curated100Frontier10753 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn inferInstance

/-- TBE-OP-10754. Regular spaces are well-filtered. -/
public theorem op10754 : ¬ Curated100Frontier10754 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn regular_wellFilteredSpace

/-- TBE-OP-10755. Real evaluation has finite fibres. -/
public theorem op10755 : ¬ Curated100Frontier10755 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn (filtered continuous_realEvaluation (fibres k))

/-- TBE-OP-10781. Regular spaces are coherent. -/
public theorem op10781 : ¬ Curated100Frontier10781 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn SizeTwoGapResolutions.coherentSpace_of_regular

end TopologyByExample.OpenProblems.Solutions.PointStars
