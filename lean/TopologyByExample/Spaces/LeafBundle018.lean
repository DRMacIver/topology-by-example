/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlockTrees
import all TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Theorems.AlphaProperties

/-!
# `TopologyByExample.Spaces.LeafBundle018`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CHBouquetOrdinalProfile
section _Consolidated_001

/-!
# Remaining Lipham-study properties of `CHBouquet.Ordinal`

Under the continuum hypothesis, we complete the 19-property Lipham-study profile of
`CHBouquet.Ordinal` (`metric-port-bouquet-ordinal`): it is non-separable, not first-countable,
Baire, not homogeneous, and admits a countable dispersion set (the shared ports).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CHBouquet.Ordinal

variable (hCH : continuum.{0} = aleph 1)

private abbrev Y := Conj5Complete.Space hCH
private abbrev P := Conj5Complete.ports hCH
private abbrev p0 : P hCH := CHBouquet.port hCH

private theorem isClosed_P : IsClosed (P hCH) :=
  Conj5Complete.isClosed_of_subset_ports hCH Subset.rfl

private theorem isOpen_P_compl : IsOpen (P hCH)ᶜ :=
  (isClosed_P hCH).isOpen_compl

/-- In `Conj5Complete.Space hCH`, every nonempty open set meets `Pᶜ` (since the space is connected
and nontrivial, while every subset of `P` is closed). -/
private theorem dense_P_compl : Dense (P hCH)ᶜ := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  by_cases hyP : y ∈ P hCH
  · have hPsub : IsClosed (P hCH \ {y}) :=
      Conj5Complete.isClosed_of_subset_ports hCH sdiff_subset
    have hVopen : IsOpen (U \ (P hCH \ {y})) := hUo.sdiff hPsub
    have hyV : y ∈ U \ (P hCH \ {y}) := ⟨hyU, fun h ↦ h.2 rfl⟩
    have hnot_iso : ¬IsOpen ({y} : Set (Y hCH)) := by
      intro hyo
      have hclopen : IsClopen ({y} : Set (Y hCH)) := ⟨isClosed_singleton, hyo⟩
      have hconn : PreconnectedSpace (Y hCH) :=
        (Conj5Complete.biconnected_no_dispersion hCH).1.toPreconnectedSpace
      rcases isClopen_iff.mp hclopen with hemp | huniv
      · exact (singleton_nonempty y).ne_empty hemp
      · obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial (Y hCH))
        have ha : a = y := mem_singleton_iff.mp (huniv ▸ mem_univ a)
        have hb : b = y := mem_singleton_iff.mp (huniv ▸ mem_univ b)
        exact hab (ha.trans hb.symm)
    have hne : ((U \ (P hCH \ {y})) \ {y}).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
      have heq : U \ (P hCH \ {y}) = {y} := Subset.antisymm h (singleton_subset_iff.mpr hyV)
      exact hnot_iso (heq ▸ hVopen)
    obtain ⟨z, ⟨hzU, hznot⟩, hzy⟩ := hne
    refine ⟨z, hzU, fun hzP ↦ hznot ⟨hzP, hzy⟩⟩
  · exact ⟨y, hyU, hyP⟩

/-- The inclusion of the bulk of copy `b` into `CHBouquet.Ordinal hCH`. -/
private def bulkEmb (b : OmegaOne) (y : ↥(P hCH)ᶜ) : Ordinal hCH :=
  PortAdjunction.bulk b y

private theorem bulkEmb_injective (b : OmegaOne) : Function.Injective (bulkEmb hCH b) :=
  fun _ _ h ↦ (PortAdjunction.bulk.inj h).2

private theorem copy_eq_bulk_iff (b b' : OmegaOne) (y : Y hCH) (z : ↥(P hCH)ᶜ) :
    PortBouquet.copy OmegaOne (p0 hCH) b' y = bulkEmb hCH b z ↔ b' = b ∧ y = z.val := by
  by_cases hyP : y ∈ P hCH
  · have hsp : PortBouquet.copy OmegaOne (p0 hCH) b' y =
        PortAdjunction.spine (PortBouquet.attach OmegaOne (p0 hCH) b' ⟨y, hyP⟩) := by
      simpa [PortBouquet.copy] using
        PortAdjunction.copy_port (attach := PortBouquet.attach OmegaOne (p0 hCH)) b' ⟨y, hyP⟩
    rw [hsp]
    constructor
    · intro h; cases h
    · rintro ⟨_, rfl⟩; exact False.elim (z.property hyP)
  · have hbk : PortBouquet.copy OmegaOne (p0 hCH) b' y = PortAdjunction.bulk b' ⟨y, hyP⟩ := by
      simpa [PortBouquet.copy] using
        PortAdjunction.copy_nonport (attach := PortBouquet.attach OmegaOne (p0 hCH)) b' ⟨y, hyP⟩
    rw [hbk, bulkEmb]
    constructor
    · intro h
      have hinj := PortAdjunction.bulk.inj h
      exact ⟨hinj.1, congrArg Subtype.val hinj.2⟩
    · rintro ⟨rfl, hyz⟩
      have hsub : (⟨y, hyP⟩ : ↥(P hCH)ᶜ) = z := Subtype.ext hyz
      rw [hsub]

private theorem isOpenEmbedding_bulkEmb (b : OmegaOne) :
    IsOpenEmbedding (bulkEmb hCH b) := by
  have hcont : Continuous (bulkEmb hCH b) := by
    have heq : bulkEmb hCH b = PortBouquet.copy OmegaOne (p0 hCH) b ∘ Subtype.val := by
      funext y
      exact (PortAdjunction.copy_nonport b y).symm
    rw [heq]
    exact (PortAdjunction.continuous_copy b).comp continuous_subtypeVal
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hcont (bulkEmb_injective hCH b) ?_
  intro U hUo
  rw [PortAdjunction.isOpen_iff]
  constructor
  · have : PortAdjunction.spine ⁻¹' (bulkEmb hCH b '' U) = ∅ := by
      ext z; simp only [bulkEmb, mem_preimage, mem_image, reduceCtorEq, and_false, exists_false,
          mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  · intro b'
    by_cases hbb : b' = b
    · subst hbb
      have hpre : PortBouquet.copy OmegaOne (p0 hCH) b' ⁻¹' (bulkEmb hCH b' '' U) =
          Subtype.val '' U := by
        ext y
        simp only [mem_preimage, mem_image]
        constructor
        · rintro ⟨z, hzU, hEq⟩
          exact ⟨z, hzU, ((copy_eq_bulk_iff hCH b' b' y z).mp hEq.symm).2.symm⟩
        · rintro ⟨z, hzU, rfl⟩
          exact ⟨z, hzU, ((copy_eq_bulk_iff hCH b' b' z.val z).mpr ⟨rfl, rfl⟩).symm⟩
      rw [hpre]
      exact (isOpen_P_compl hCH).isOpenEmbedding_subtypeVal.isOpenMap U hUo
    · have hpre : PortBouquet.copy OmegaOne (p0 hCH) b' ⁻¹' (bulkEmb hCH b '' U) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro z _ hEq
        exact hbb ((copy_eq_bulk_iff hCH b b' y z).mp hEq.symm).1
      rw [hpre]; exact isOpen_empty

private theorem isOpen_range_bulkEmb (b : OmegaOne) :
    IsOpen (range (bulkEmb hCH b)) :=
  (isOpenEmbedding_bulkEmb hCH b).isOpen_range

private theorem nonempty_P_compl : ((P hCH)ᶜ : Set (Y hCH)).Nonempty := by
  obtain ⟨z, -, hz⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) univ isOpen_univ univ_nonempty
  exact ⟨z, hz⟩

/-- The bouquet over `ω₁` is not separable: the bulks of the `ω₁` copies form an uncountable
family of pairwise disjoint nonempty open sets. -/
theorem not_separableSpace : ¬SeparableSpace (Ordinal hCH) := by
  rintro ⟨D, hDcnt, hDden⟩
  obtain ⟨y₀, hy₀⟩ := nonempty_P_compl hCH
  have hmeet : ∀ b : OmegaOne, ∃ d ∈ D, d ∈ range (bulkEmb hCH b) := fun b ↦ by
    obtain ⟨d, hdR, hdD⟩ := (dense_iff_inter_open.mp hDden) (range (bulkEmb hCH b))
      (isOpen_range_bulkEmb hCH b) ⟨bulkEmb hCH b ⟨y₀, hy₀⟩, mem_range_self _⟩
    exact ⟨d, hdD, hdR⟩
  choose f hfD hfR using hmeet
  have hf_inj : Function.Injective f := fun b₁ b₂ hEq ↦ by
    obtain ⟨z₁, hz₁⟩ := hfR b₁
    obtain ⟨z₂, hz₂⟩ := hfR b₂
    have hbulkeq : PortAdjunction.bulk b₁ z₁ = PortAdjunction.bulk b₂ z₂ :=
      hz₁.trans (hEq.trans hz₂.symm)
    exact (PortAdjunction.bulk.inj hbulkeq).1
  have hcnt : Countable OmegaOne :=
    let _ : Countable D := hDcnt.to_subtype
    Function.Injective.countable (f := fun b ↦ (⟨f b, hfD b⟩ : D))
      fun b₁ b₂ h ↦ hf_inj (congrArg Subtype.val h)
  exact not_countable (α := OmegaOne) hcnt

private theorem exists_other_port : Nonempty (PortBouquet.Other (p0 hCH)) := by
  obtain ⟨y, hyP, hyne⟩ := (Conj5Complete.infinite_ports hCH).nontrivial.exists_ne (p0 hCH).val
  exact ⟨⟨⟨y, hyP⟩, fun h ↦ hyne (congrArg Subtype.val h)⟩⟩

private theorem not_isCountablyGenerated_nhds_shared (q : PortBouquet.Other (p0 hCH)) :
    ¬(𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q))
  let emb : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  have hpick : ∀ n : ℕ, ∃ z : ↥(P hCH)ᶜ, bulkEmb hCH (emb n) z ∈ V n := fun n ↦ by
    have hVn : V n ∈ 𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q) := hV.mem n
    obtain ⟨U, hUV, hUo, hqU⟩ := mem_nhds_iff.mp hVn
    have hpre_open : IsOpen (PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' U) :=
      hUo.preimage (PortAdjunction.continuous_copy (emb n))
    have hq_mem : q.point.val ∈ PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' U := by
      change PortBouquet.copy OmegaOne (p0 hCH) (emb n) q.point.val ∈ U
      rw [PortBouquet.copy_shared]
      exact hqU
    obtain ⟨y, hypre, hyP⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) _ hpre_open
      ⟨q.point.val, hq_mem⟩
    refine ⟨⟨y, hyP⟩, hUV ?_⟩
    have hcopy : PortBouquet.copy OmegaOne (p0 hCH) (emb n) y = bulkEmb hCH (emb n) ⟨y, hyP⟩ :=
      (copy_eq_bulk_iff hCH (emb n) (emb n) y ⟨y, hyP⟩).mpr ⟨rfl, rfl⟩
    exact hcopy ▸ hypre
  choose z hzV using hpick
  let S : Set (Ordinal hCH) := range (fun n ↦ bulkEmb hCH (emb n) (z n))
  have hSclosed : IsClosed S := by
    rw [PortAdjunction.isClosed_iff]
    constructor
    · have : PortAdjunction.spine ⁻¹' S = ∅ := by
        ext w; simp only [bulkEmb, mem_preimage, mem_range, reduceCtorEq, exists_const,
            mem_empty_iff_false, S]
      rw [this]; exact isClosed_empty
    · intro b
      by_cases hb : ∃ n, emb n = b
      · obtain ⟨n, rfl⟩ := hb
        have hpre : PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' S = {(z n).val} := by
          ext y
          simp only [mem_preimage, S, mem_range, mem_singleton_iff]
          constructor
          · rintro ⟨m, hEq⟩
            obtain ⟨hmn, hyz⟩ := (copy_eq_bulk_iff hCH (emb m) (emb n) y (z m)).mp hEq.symm
            have hnm : m = n := emb.injective hmn.symm
            subst hnm
            exact hyz
          · rintro rfl
            exact ⟨n, ((copy_eq_bulk_iff hCH (emb n) (emb n) (z n).val (z n)).mpr ⟨rfl, rfl⟩).symm⟩
        rw [hpre]; exact isClosed_singleton
      · have hpre : PortBouquet.copy OmegaOne (p0 hCH) b ⁻¹' S = ∅ := by
          ext y
          simp only [mem_preimage, S, mem_range, mem_empty_iff_false, iff_false, not_exists]
          intro m hEq
          exact hb ⟨m, ((copy_eq_bulk_iff hCH (emb m) b y (z m)).mp hEq.symm).1.symm⟩
        rw [hpre]; exact isClosed_empty
  have hqnotS : PortBouquet.shared OmegaOne (p0 hCH) q ∉ S := by
    rintro ⟨n, hEq⟩
    cases hEq
  have hnhd : Sᶜ ∈ 𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q) :=
    hSclosed.isOpen_compl.mem_nhds hqnotS
  obtain ⟨n, hn⟩ := hV.mem_iff.mp hnhd
  exact hn (hzV n) ⟨n, rfl⟩

/-- The bouquet over `ω₁` is not first-countable: no shared port has a countable neighbourhood
base. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Ordinal hCH) := by
  intro hfc
  obtain ⟨q⟩ := exists_other_port hCH
  exact not_isCountablyGenerated_nhds_shared hCH q (hfc.nhds_generated_countable _)

/-- The bouquet over `ω₁` is not homogeneous: bulk points have a countable neighbourhood base
(coming from the metric model copy), whereas shared ports do not. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace (Ordinal hCH) := by
  intro hhom
  obtain ⟨q⟩ := exists_other_port hCH
  obtain ⟨y₀, hy₀⟩ := nonempty_P_compl hCH
  let x₀ : Ordinal hCH := bulkEmb hCH ⊥ ⟨y₀, hy₀⟩
  obtain ⟨φ, hφ⟩ := hhom.out x₀ (PortBouquet.shared OmegaOne (p0 hCH) q)
  have hcg_bulk : (𝓝 x₀).IsCountablyGenerated := by
    have hmap : 𝓝 x₀ = Filter.map (bulkEmb hCH ⊥) (𝓝 (⟨y₀, hy₀⟩ : ↥(P hCH)ᶜ)) :=
      ((isOpenEmbedding_bulkEmb hCH ⊥).map_nhds_eq ⟨y₀, hy₀⟩).symm
    rw [hmap]
    infer_instance
  have hcg_q : (𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q)).IsCountablyGenerated := by
    rw [← hφ, ← φ.map_nhds_eq x₀]
    infer_instance
  exact not_isCountablyGenerated_nhds_shared hCH q hcg_q

/-- The bouquet over `ω₁` is a Baire space: the union of the open bulks is dense, and each bulk
is homeomorphic to the open subset `Pᶜ` of the complete metric space `Conj5Complete.Space hCH`. -/
theorem baireSpace : BaireSpace (Ordinal hCH) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨w, hwV⟩
  obtain ⟨b, y, rfl⟩ := PortBouquet.exists_copy OmegaOne (p0 hCH) w
  have hpre_open : IsOpen (PortBouquet.copy OmegaOne (p0 hCH) b ⁻¹' V) :=
    hVo.preimage (PortAdjunction.continuous_copy b)
  obtain ⟨z, hzV, hzP⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) _ hpre_open ⟨y, hwV⟩
  have hVbulk_ne : (bulkEmb hCH b ⁻¹' V).Nonempty := by
    refine ⟨⟨z, hzP⟩, ?_⟩
    have hcopy : PortBouquet.copy OmegaOne (p0 hCH) b z = bulkEmb hCH b ⟨z, hzP⟩ :=
      (copy_eq_bulk_iff hCH b b z ⟨z, hzP⟩).mpr ⟨rfl, rfl⟩
    change bulkEmb hCH b ⟨z, hzP⟩ ∈ V
    exact hcopy ▸ hzV
  have hVbulk_open : IsOpen (bulkEmb hCH b ⁻¹' V) :=
    hVo.preimage (isOpenEmbedding_bulkEmb hCH b).continuous
  have hUbulk_open : ∀ n, IsOpen (bulkEmb hCH b ⁻¹' U n) := fun n ↦
    (hUo n).preimage (isOpenEmbedding_bulkEmb hCH b).continuous
  have hUbulk_dense : ∀ n, Dense (bulkEmb hCH b ⁻¹' U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro G hGo ⟨g, hgG⟩
    obtain ⟨x, ⟨g', hg'G, rfl⟩, hxU⟩ := (dense_iff_inter_open.mp (hUd n)) (bulkEmb hCH b '' G)
      ((isOpenEmbedding_bulkEmb hCH b).isOpenMap G hGo) ⟨bulkEmb hCH b g, mem_image_of_mem _ hgG⟩
    exact ⟨g', hg'G, hxU⟩
  let _ : BaireSpace ↥(P hCH)ᶜ := (isOpen_P_compl hCH).baireSpace
  have hden := dense_iInter_of_isOpen hUbulk_open hUbulk_dense
  obtain ⟨g, hgV, hgU⟩ := (dense_iff_inter_open.mp hden) _ hVbulk_open hVbulk_ne
  refine ⟨bulkEmb hCH b g, hgV, ?_⟩
  simp only [mem_iInter] at hgU ⊢
  exact hgU

/-- Removing all ports except `p₀` from `Conj5Complete.Space hCH` leaves a totally disconnected
subspace (by the pasting lemma onto each totally disconnected piece `Piece hCH i`). -/
private theorem isTotallyDisconnected_model_sdiff_other :
    IsTotallyDisconnected (((P hCH \ {(p0 hCH).val})ᶜ) : Set (Y hCH)) := by
  intro C hCsub hCpc
  obtain ⟨k₀, hk₀⟩ : ∃ k₀ : Conj5Complete.Core,
      MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k₀ =
        (p0 hCH).val := (p0 hCH).property
  have hfixed : ∀ x ∈ C, x ≠ (p0 hCH).val → ∀ y ∈ C, y = x := by
    intro x hxC hxne y hyC
    obtain ⟨i, xi, rfl⟩ := MetricAmalgam.exists_piece (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) x
    let f_i := MetricAmalgam.ofPiece (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) i
    let e_i : Conj5Complete.Piece hCH i ≃ₜ range f_i :=
      (MetricAmalgam.isometry_ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i).isEmbedding.toHomeomorph
    let p_i : Conj5Complete.Piece hCH i := Conj5Complete.port hCH i k₀
    have hp_eq : f_i p_i = (p0 hCH).val :=
      (MetricAmalgam.core_eq_ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i k₀).symm.trans hk₀
    have hxi_ne : xi ≠ p_i := fun h ↦ hxne (by change f_i xi = (p0 hCH).val; rw [h, hp_eq])
    let W0 := ↥((P hCH \ {(p0 hCH).val})ᶜ : Set (Y hCH))
    classical
    let r : W0 → Conj5Complete.Piece hCH i := fun w ↦
      if hw : w.val ∈ range f_i then e_i.symm ⟨w.val, hw⟩ else p_i
    have hr_cont : Continuous r := by
      let F1 : Set W0 := Subtype.val ⁻¹' range f_i
      let F2 : Set W0 := Subtype.val ⁻¹' (range f_i \ P hCH)ᶜ
      have hF1_closed : IsClosed F1 :=
        (MetricAmalgam.isometry_ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i).isClosedEmbedding.isClosed_range.preimage
          continuous_subtypeVal
      have hU_open : IsOpen (range f_i \ P hCH) := by
        rw [isOpen_iff_mem_nhds]
        rintro u ⟨⟨z, rfl⟩, huP⟩
        have hpos : 0 < Metric.infDist (f_i z) (P hCH) :=
          ((isClosed_P hCH).notMem_iff_infDist_pos
            (Conj5Complete.infinite_ports hCH).nonempty).mp huP
        refine Filter.mem_of_superset (Metric.ball_mem_nhds _ hpos) ?_
        intro v hv
        refine ⟨MetricAmalgam.ball_infDist_core_subset (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i z hv, fun hvP ↦ ?_⟩
        exact (Metric.mem_ball.mp hv).not_ge
          ((Metric.infDist_le_dist_of_mem hvP).trans_eq (dist_comm _ _))
      have hF2_closed : IsClosed F2 :=
        hU_open.isClosed_compl.preimage continuous_subtypeVal
      have hcov : F1 ∪ F2 = Set.univ := by
        ext w
        simp only [mem_union, F1, F2, mem_preimage, mem_compl_iff, mem_sdiff, mem_univ, iff_true]
        by_cases h1 : w.val ∈ range f_i
        · exact Or.inl h1
        · exact Or.inr fun h ↦ h1 h.1
      have hr1 : ContinuousOn r F1 := by
        rw [continuousOn_iff_continuous_domRestrict]
        have hEq : F1.domRestrict r =
            e_i.symm ∘ fun w : F1 ↦ (⟨w.val.val, w.property⟩ : range f_i) :=
          funext fun w ↦ by
            change (if hw : w.val.val ∈ range f_i then e_i.symm ⟨w.val.val, hw⟩ else p_i) = _
            split_ifs with hw
            · rfl
            · exact False.elim (hw w.property)
        rw [hEq]
        exact e_i.symm.continuous.comp
          ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
      have hr2 : ContinuousOn r F2 := by
        refine (continuousOn_const (c := p_i)).congr fun w hw ↦ ?_
        simp only [r]
        split_ifs with hwr
        · have hwP : w.val ∈ P hCH := by
            by_contra hnotP
            exact hw ⟨hwr, hnotP⟩
          have hwp0 : w.val = (p0 hCH).val := by
            by_contra hne
            exact w.property ⟨hwP, hne⟩
          apply e_i.injective
          simp only [Homeomorph.apply_symm_apply]
          ext
          exact hwp0.trans hp_eq.symm
        · rfl
      rw [← continuousOn_univ, ← hcov]
      exact hr1.union_of_isClosed hr2 hF1_closed hF2_closed
    let C0 : Set W0 := Subtype.val ⁻¹' C
    have hC0pc : IsPreconnected C0 :=
      (IsInducing.subtypeVal.isPreconnected_image (s := C0)).mp (by
        have himg : Subtype.val '' C0 = C :=
          Subtype.image_preimage_coe _ _ ▸ inter_eq_right.mpr hCsub
        rw [himg]; exact hCpc)
    have himg_sub : (r '' C0).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ (r '' C0) (subset_univ _)
        (hC0pc.image r hr_cont.continuousOn)
    have hrx : r ⟨f_i xi, hCsub hxC⟩ = xi := by
      have hmem : f_i xi ∈ range f_i := mem_range_self xi
      change (if hw : f_i xi ∈ range f_i then e_i.symm ⟨f_i xi, hw⟩ else p_i) = xi
      split_ifs
      apply e_i.injective
      rw [e_i.apply_symm_apply]
      rfl
    have hry : r ⟨y, hCsub hyC⟩ = xi := by
      have heq := himg_sub (mem_image_of_mem r (show (⟨y, hCsub hyC⟩ : W0) ∈ C0 from hyC))
        (mem_image_of_mem r (show (⟨f_i xi, hCsub hxC⟩ : W0) ∈ C0 from hxC))
      exact heq.trans hrx
    by_cases hyr : y ∈ range f_i
    · have hry' : e_i.symm ⟨y, hyr⟩ = xi := by
        change (if hw : y ∈ range f_i then e_i.symm ⟨y, hw⟩ else p_i) = xi at hry
        split_ifs at hry
        exact hry
      have hval := congrArg (fun z ↦ (e_i z).val) hry'
      have hlhs : (e_i (e_i.symm ⟨y, hyr⟩)).val = y :=
        congrArg Subtype.val (e_i.apply_symm_apply ⟨y, hyr⟩)
      exact hlhs.symm.trans hval
    · have hry' : p_i = xi := by
        change (if hw : y ∈ range f_i then e_i.symm ⟨y, hw⟩ else p_i) = xi at hry
        split_ifs at hry
        exact hry
      exact False.elim (hxi_ne hry'.symm)
  intro a ha b hb
  by_cases ha0 : a = (p0 hCH).val
  · by_cases hb0 : b = (p0 hCH).val
    · exact ha0.trans hb0.symm
    · exact hfixed b hb hb0 a ha
  · exact (hfixed a ha ha0 b hb).symm

/-- The bouquet over `ω₁` admits a countable dispersion set: removing the countable set of
shared ports leaves a totally disconnected subspace. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Ordinal hCH) := by
  refine ⟨range (PortBouquet.shared OmegaOne (p0 hCH)), ?_, ?_⟩
  · have hcore_cnt : Countable Conj5Complete.Core :=
      let _ : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
      Function.Injective.countable MetricAmalgam.DiscreteCore.equiv.injective
    have hP_cnt : Countable (P hCH) :=
      (Set.countable_range (MetricAmalgam.core (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH))).to_subtype
    have hO_cnt : Countable (PortBouquet.Other (p0 hCH)) :=
      Function.Injective.countable (f := PortBouquet.Other.point) fun a b h ↦ by
        cases a; cases b; simp only at h; subst h; rfl
    exact Set.countable_range _
  · intro C hCsub hCpc
    have hproj_sub : PortBouquet.project OmegaOne (p0 hCH) '' C ⊆ (P hCH \ {(p0 hCH).val})ᶜ := by
      rintro _ ⟨x, hxC, rfl⟩ ⟨hP, hne⟩
      let hq : PortBouquet.Other (p0 hCH) :=
        ⟨⟨PortBouquet.project OmegaOne (p0 hCH) x, hP⟩, fun h ↦ hne (congrArg Subtype.val h)⟩
      have hxsh := PortBouquet.eq_shared_of_project_eq OmegaOne (p0 hCH) hq (x := x) rfl
      exact hCsub hxC ⟨hq, hxsh.symm⟩
    have hproj_subsing : (PortBouquet.project OmegaOne (p0 hCH) '' C).Subsingleton :=
      isTotallyDisconnected_model_sdiff_other hCH _ hproj_sub
        (hCpc.image _ (PortBouquet.continuous_project OmegaOne (p0 hCH)).continuousOn)
    intro a ha b hb
    have hpab : PortBouquet.project OmegaOne (p0 hCH) a =
        PortBouquet.project OmegaOne (p0 hCH) b :=
      hproj_subsing (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    by_cases hap : PortBouquet.project OmegaOne (p0 hCH) a = (p0 hCH).val
    · have hbase_sub : C ⊆ range (PortBouquet.base OmegaOne (p0 hCH)) := by
        intro x hxC
        have hxp : PortBouquet.project OmegaOne (p0 hCH) x = (p0 hCH).val :=
          (hproj_subsing (mem_image_of_mem _ hxC) (mem_image_of_mem _ ha)).trans hap
        cases x with
        | spine z =>
          cases z with
          | inl b₀ => exact ⟨b₀, rfl⟩
          | inr q => exact False.elim (hCsub hxC ⟨q, rfl⟩)
        | bulk b₀ y =>
          change y.val = (p0 hCH).val at hxp
          exact False.elim (y.property (hxp ▸ (p0 hCH).property))
      let e := PortBouquet.isClosedEmbedding_base OmegaOne (p0 hCH)
        (fun s hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs)
      have hpre_pc : IsPreconnected (PortBouquet.base OmegaOne (p0 hCH) ⁻¹' C) :=
        (e.isInducing.isPreconnected_image).mp (by
          rw [image_preimage_eq_iff.mpr hbase_sub]; exact hCpc)
      have hpre_ss : (PortBouquet.base OmegaOne (p0 hCH) ⁻¹' C).Subsingleton :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre_pc
      obtain ⟨ba, rfl⟩ := hbase_sub ha
      obtain ⟨bb, rfl⟩ := hbase_sub hb
      exact congrArg (PortBouquet.base OmegaOne (p0 hCH)) (hpre_ss ha hb)
    · have hbulk_a : ∃ ba ya, a = bulkEmb hCH ba ya := by
        cases a with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (hap rfl)
          | inr q => exact False.elim (hCsub ha ⟨q, rfl⟩)
        | bulk ba ya => exact ⟨ba, ya, rfl⟩
      have hbulk_b : ∃ bb yb, b = bulkEmb hCH bb yb := by
        cases b with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (hap (hpab.trans rfl))
          | inr q => exact False.elim (hCsub hb ⟨q, rfl⟩)
        | bulk bb yb => exact ⟨bb, yb, rfl⟩
      obtain ⟨ba, ya, rfl⟩ := hbulk_a
      obtain ⟨bb, yb, rfl⟩ := hbulk_b
      have hya : ya = yb := Subtype.ext hpab
      subst hya
      suffices hba : ba = bb by rw [hba]
      by_contra hne
      let U : Set (Ordinal hCH) := range (bulkEmb hCH ba)
      let V : Set (Ordinal hCH) := ⋃ b' ≠ ba, range (bulkEmb hCH b')
      have hUo : IsOpen U := isOpen_range_bulkEmb hCH ba
      have hVo : IsOpen V :=
        isOpen_iUnion fun b' ↦ isOpen_iUnion fun _ ↦ isOpen_range_bulkEmb hCH b'
      have hCcov : C ⊆ U ∪ V := by
        intro x hxC
        have hxp : PortBouquet.project OmegaOne (p0 hCH) x = ya.val :=
          (hproj_subsing (mem_image_of_mem _ hxC) (mem_image_of_mem _ ha))
        cases x with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (ya.property (hxp ▸ (p0 hCH).property))
          | inr q => exact False.elim (hCsub hxC ⟨q, rfl⟩)
        | bulk b' y' =>
          by_cases hb' : b' = ba
          · subst hb'; exact Or.inl ⟨y', rfl⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨b', hb', y', rfl⟩)
      have hCU : (C ∩ U).Nonempty := ⟨bulkEmb hCH ba ya, ha, mem_range_self _⟩
      have hCV : (C ∩ V).Nonempty :=
        ⟨bulkEmb hCH bb ya, hb, mem_iUnion₂.mpr ⟨bb, Ne.symm hne, mem_range_self _⟩⟩
      obtain ⟨w, -, ⟨y1, hy1⟩, hwV⟩ := hCpc U V hUo hVo hCcov hCU hCV
      simp only [V, mem_iUnion] at hwV
      obtain ⟨b', hb'ne, y2, hy2⟩ := hwV
      exact hb'ne (PortAdjunction.bulk.inj (hy2.trans hy1.symm)).1

end TopologyByExample.CHBouquet.Ordinal

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.FanTree
section _Consolidated_002

/-!
# A uniquely homogeneous tree with convergent fans

Impose a family of convergences on the countable tree of identical
blocks. Each first-letter coordinate is eventually constant along
the new sequences. The rigidity argument for homeomorphisms therefore
still applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FanTree

open FreeGroup BlockTrees
open FewMapsLimits (BlockOpen)

/-- First step backwards along a generator. -/
def p (i : ℕ) : G := (of i)⁻¹

/-- Second step backwards. -/
def q (i : ℕ) : G := p i * p i

private theorem word_p (i : ℕ) : (p i).toWord = [(i, false)] := by
  simp [p, toWord_inv, invRev]

private theorem word_q (i : ℕ) : (q i).toWord = [(i, false), (i, false)] := by
  rw [show q i = (of i * of i)⁻¹ by simp [q, p], toWord_inv, of, toWord_mul_mk_eq]
  simp [invRev]

private theorem p_inj : Function.Injective p := by
  intro i j h
  simpa only [word_p, List.cons.injEq, Prod.mk.injEq, and_true] using congrArg FreeGroup.toWord h

private theorem q_inj : Function.Injective q := by
  intro i j h
  simpa only [word_q, List.cons.injEq, Prod.mk.injEq, and_true,
      and_self] using congrArg FreeGroup.toWord h

private theorem p_ne_q (i j : ℕ) : p i ≠ q j := by
  intro h
  simpa only [word_p, word_q, List.cons.injEq, Prod.mk.injEq, and_true, List.ne_cons_self,
      and_false] using congrArg FreeGroup.toWord h

private theorem q_ne_one (i : ℕ) : q i ≠ 1 := by
  intro h
  simpa only [word_q, toWord_one, reduceCtorEq] using congrArg FreeGroup.toWord h

private theorem same_p (i : ℕ) : coord (p i) (q i) = 0 := by
  simp only [coord, q, inv_mul_cancel_left, word_p, List.head?_cons]

private theorem at_one (i : ℕ) : coord (p i) 1 = i + 1 := by
  rw [show (1 : G) = star (p i) (i+1) by simp [p, BlockTrees.star], own]

private theorem step_p {j g : G} {i : ℕ} (h : j ≠ g * p i) :
    coord j (g * p i) = coord j g := by
  have he : star (g * p i) (i+1) = g := by simp only [BlockTrees.star, p, inv_mul_cancel_right]
  exact (away h (i+1)).symm.trans (congrArg (coord j) he)

private theorem step_q {j g : G} {i : ℕ} (h : j ≠ g * q i) :
    coord j (g * q i) = coord j (g * p i) := by
  rw [q, ← mul_assoc] at h ⊢
  exact step_p h

private theorem other_p {i j : ℕ} (h : i ≠ j) : coord (p i) (p j) = i + 1 := by
  have he : p i ≠ 1 * p j := by simpa only [one_mul, ne_eq] using p_inj.ne h
  simpa only [one_mul, at_one] using step_p he

private theorem other_q {i j : ℕ} (h : i ≠ j) : coord (p i) (q j) = i + 1 := by
  have he : p i ≠ 1 * q j := by simpa only [one_mul, ne_eq] using p_ne_q i j
  simpa only [one_mul, other_p h] using step_q he

private theorem eventual_ne (f : ℕ → G) (hf : Function.Injective f) (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), j ≠ g * f i := by
  have hi : Function.Injective (fun i ↦ g * f i) := fun _ _ h ↦ hf (mul_left_cancel h)
  exact (hi.tendsto_cofinite.eventually (finite_singleton j).eventually_cofinite_notMem).mono
    fun _ h ↦ Ne.symm h

private theorem eventual_p (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), coord j (g * p i) = coord j g :=
  (eventual_ne p p_inj g j).mono fun _ h ↦ step_p h

private theorem eventual_q (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), coord j (g * q i) = coord j g := by
  filter_upwards [eventual_p g j, eventual_ne q q_inj g j] with i hi hi'
  exact (step_q hi').trans hi

private theorem along_row {P : ℕ → Prop} (n : ℕ) (h : ∀ᶠ i in cofinite, P i) :
    ∀ᶠ k in atTop, P (Nat.pair n k) := by
  have hi : Function.Injective (Nat.pair n) := by
    intro i j e
    simpa only [Nat.unpair_pair, Prod.mk.injEq, true_and] using congrArg Nat.unpair e
  rw [← Nat.cofinite_eq_atTop]
  exact hi.tendsto_cofinite.eventually h

/-- The vertices of the countable tree with extra convergent sequences. -/
def Space := G

/-- Identify words with points. -/
def pt : G ≃ Space := Equiv.refl _

/-- Parametrise one star. -/
def ray (g : G) := pt ∘ star g

/-- The kth point of row n, translated by g. -/
def row (g : G) (n k : ℕ) := pt (g * q (Nat.pair n k))

instance : TopologicalSpace Space where
  IsOpen U := (∀ g, BlockOpen 0 (ray g ⁻¹' U)) ∧
    ∀ g, pt g ∈ U → ∀ n, ∀ᶠ k in atTop, row g n k ∈ U
  isOpen_univ := ⟨fun _ ↦
    ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩,
    fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨fun g ↦ (hu.1 g).inter (hv.1 g),
    fun g h n ↦ (hu.2 g h.1 n).and (hv.2 g h.2 n)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro g
      constructor
      · rintro x ⟨W, ha, hx⟩
        exact ((hs _ ha).1 g |>.inside x hx).mono fun _ h ↦ mem_sUnion_of_mem h ha
      rintro ⟨x, W, ha, hx⟩
      filter_upwards [((hs _ ha).1 g).many ⟨x, hx⟩] with y hy
      exact hy.mono fun _ h ↦ mem_sUnion_of_mem h ha
    rintro g ⟨W, ha, hx⟩ n
    exact ((hs W ha).2 g hx n).mono fun _ h ↦ mem_sUnion_of_mem h ha

instance : Infinite Space := Infinite.of_injective pt pt.injective
instance : Countable Space := pt.surjective.countable

/-- The countable alphabet gives countably many vertices. -/
theorem size : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

instance : T1Space Space := by
  constructor
  intro x
  obtain ⟨j, rfl⟩ := pt.surjective x
  apply isOpen_compl_iff.mp
  constructor
  · intro g
    apply cofinite_open
    rw [preimage_compl, compl_compl]
    exact (finite_singleton _).preimage (arm_inj same g).injOn
  intro g _ n
  filter_upwards [along_row n (eventual_ne q q_inj g j)] with k hk
  exact fun he ↦ hk (pt.injective he).symm

private theorem open_projection (j : G) {U : Set ℕ} (hu : BlockOpen 0 U) :
    IsOpen ((coord j ∘ pt.symm) ⁻¹' U) := by
  constructor
  · exact op.mp (project_open (c := same) j hu)
  intro g hg n
  refine along_row (P := fun i ↦ pt (g * q i) ∈ (coord j ∘ pt.symm) ⁻¹' U) n ?_
  filter_upwards [eventual_q g j] with i hi
  simpa only [mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, hi] using hg

private theorem ray_image (f : Space ≃ₜ Space) (g : G) :
    ∃ j, ∀ n, f (ray g n) = ray j n := by
  let w (n : ℕ) := pt.symm (f (ray g n))
  have hc (k : G) : (∃ t, ∀ n, coord k (w n) = t) ∨
      (fun n ↦ coord k (w n)) = id := by
    have hh := FewMapsLimits.classify_blocks (i := 0) (j := 0)
      (f := fun n ↦ coord k (w n)) fun V hv ↦
        ((open_projection k hv).preimage f.continuous).1 g
    exact hh.imp_right And.right
  obtain ⟨j, hj⟩ : ∃ j, coord j (w 0) ≠ coord j (w 1) := by
    by_contra! he
    exact Nat.zero_ne_one (arm_inj same g (f.injective (pt.symm.injective (distinguish he))))
  have hid := (hc j).resolve_left (by
    rintro ⟨t, ht⟩
    exact hj ((ht 0).trans (ht 1).symm))
  have h (n) : coord j (w n) = n := congrFun hid n
  refine ⟨j, fun n ↦ pt.symm.injective (distinguish fun k ↦ ?_)⟩
  change coord k (w n) = coord k (pt.symm (pt (BlockTrees.star j n)))
  rw [Equiv.symm_apply_apply]
  by_cases hne : j = k
  · rw [← hne, h, own]
  rw [away (Ne.symm hne)]
  rcases hc k with ⟨t, ht⟩ | hi
  · let m := coord j k + 1
    have e := (pair hne (w m)).resolve_left (by rw [h]; exact Nat.succ_ne_self _)
    exact (ht n).trans ((ht m).symm.trans e)
  let m := coord j k + coord k j + 1
  have e := pair hne (w m)
  have e' : coord k (w m) = m := congrFun hi m
  rw [h, e'] at e
  omega

/-- The new topology still determines the action on each star, hence on every word. -/
theorem translations (f : Space ≃ₜ Space) (x y : G) :
    f (pt y) = pt (pt.symm (f (pt x)) * x⁻¹ * y) := by
  let F (g : G) := pt.symm (f (pt g))
  have h (g : G) (n : ℕ) : F (g * of n) = F g * of n := by
    obtain ⟨j, hj⟩ := ray_image f g
    have hh : F g = j := by simpa only [ray, Function.comp_apply, BlockTrees.star,
        Equiv.symm_apply_apply] using congrArg pt.symm (hj 0)
    rw [hh]
    simpa only [ray, Function.comp_apply, BlockTrees.star,
        Equiv.symm_apply_apply] using congrArg pt.symm (hj (n + 1))
  apply pt.symm.injective
  rw [Equiv.symm_apply_apply]
  apply propagate (fun g ↦ F g = F x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

private theorem continuous_shift (a : G) : Continuous (pt ∘ (a * ·) ∘ pt.symm) := by
  refine continuous_def.mpr fun W hu ↦ ?_
  constructor
  · intro g
    have he : (pt ∘ (a * ·) ∘ pt.symm) ∘ ray g = ray (a*g) := by
      funext n
      cases n <;> simp [ray, BlockTrees.star, mul_assoc]
    rw [← preimage_comp, he]
    exact hu.1 (a*g)
  intro g hg n
  have h : pt (a*g) ∈ W := by simpa only [mem_preimage, Function.comp_apply,
      Equiv.symm_apply_apply] using hg
  simpa only [row, mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, eventually_atTop,
      mul_assoc] using hu.2 _ h n

private def translate (a : G) : Space ≃ₜ Space where
  toFun := pt ∘ (a * ·) ∘ pt.symm
  invFun := pt ∘ (a⁻¹ * ·) ∘ pt.symm
  left_inv := by intro x; simp only [Function.comp_apply, Equiv.symm_apply_apply,
      inv_mul_cancel_left, Equiv.apply_symm_apply]
  right_inv := by intro x; simp only [Function.comp_apply, Equiv.symm_apply_apply,
      mul_inv_cancel_left, Equiv.apply_symm_apply]
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

/-- Left translations are all the homeomorphisms and act simply transitively. -/
theorem unique : UniquelyHomogeneousSpace Space := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := pt.surjective x
  obtain ⟨k, rfl⟩ := pt.surjective y
  refine ⟨translate (k * g⁻¹), by simp [translate], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := pt.surjective z
  simpa only [translate, mul_inv_rev, inv_inv, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      Function.comp_apply, Equiv.symm_apply_apply, he] using translations f g w

private theorem trace_single (r : ℕ → G)
    (hs : ∀ i, coord (p i) (r i) = 0)
    (ho : ∀ {i j}, i ≠ j → coord (p i) (r j) = i + 1)
    (g : G) (S : Set Space) (hsub : S ⊆ range (pt ∘ r)) : (ray g ⁻¹' S).Subsingleton := by
  intro x hx y hy
  obtain ⟨i, hi⟩ := hsub hx
  obtain ⟨j, hj⟩ := hsub hy
  have ei : r i = BlockTrees.star g x := pt.injective hi
  have ej : r j = BlockTrees.star g y := pt.injective hj
  have he {i j a b} (h : i ≠ j) (ha : r i = BlockTrees.star g a)
      (hb : r j = BlockTrees.star g b) : p i = g := by
    by_contra hn
    have hd := hs i
    have ht := ho h
    rw [ha, away hn] at hd
    rw [hb, away hn] at ht
    omega
  by_cases h : i = j
  · subst j
    exact arm_inj same g (hi.symm.trans hj)
  exact (h (p_inj ((he h ei ej).trans (he (Ne.symm h) ej ei).symm))).elim

private theorem avoid_elsewhere (r : ℕ → G)
    (h : ∀ j, ∀ᶠ i in cofinite, coord j (r i) = coord j 1)
    (g : G) (hg : g ≠ 1) : ∀ᶠ i in cofinite, g * q i ∉ range r := by
  obtain ⟨j, hj⟩ : ∃ j, coord j g ≠ coord j 1 := by
    by_contra! he
    exact hg (distinguish he)
  have hf : {k | coord j (r k) ≠ coord j 1}.Finite := mem_cofinite.mp (h j)
  have hi : Function.Injective (fun i ↦ g * q i) := fun _ _ e ↦ q_inj (mul_left_cancel e)
  filter_upwards [eventual_q g j, hi.tendsto_cofinite.eventually
    (hf.image r).eventually_cofinite_notMem] with i he hn
  rintro ⟨k, hk⟩
  exact hn ⟨k, fun e ↦ hj (he.symm.trans ((congrArg (coord j) hk.symm).trans e)), hk⟩

private theorem avoid_open (r : ℕ → G)
    (hs : ∀ i, coord (p i) (r i) = 0)
    (ho : ∀ {i j}, i ≠ j → coord (p i) (r j) = i + 1)
    (h : ∀ j, ∀ᶠ i in cofinite, coord j (r i) = coord j 1)
    (S : Set Space) (hsub : S ⊆ range (pt ∘ r))
    (havoid : ∀ n, ∀ᶠ k in atTop, row 1 n k ∉ S) : IsOpen Sᶜ := by
  constructor
  · intro g
    apply cofinite_open
    rw [preimage_compl, compl_compl]
    exact (trace_single r hs ho g S hsub).finite
  intro g _ n
  by_cases he : g = 1
  · subst g
    exact havoid n
  refine along_row (P := fun i ↦ pt (g * q i) ∉ S) n ?_
  filter_upwards [avoid_elsewhere r h g he] with i hi
  intro hz
  obtain ⟨j, hj⟩ := hsub hz
  exact hi ⟨j, pt.injective hj⟩

/-- Every row of the fan at g converges to g. -/
theorem tends (g : G) (n : ℕ) : Tendsto (row g n) atTop (𝓝 (pt g)) := by
  apply tendsto_nhds.mpr
  intro U hu hg
  exact hu.2 _ hg n

/-- Removing any one point per row at the identity leaves an open neighbourhood. -/
theorem diagonal (d : ℕ → ℕ) :
    IsOpen (range (fun i ↦ row 1 i (d i)))ᶜ ∧ pt 1 ∉ range (fun i ↦ row 1 i (d i)) := by
  constructor
  · refine avoid_open q same_p other_q (fun j ↦ by simpa using eventual_q 1 j) _ ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact ⟨Nat.pair i (d i), by simp [row]⟩
    intro n
    filter_upwards [eventually_gt_atTop (d n)] with k hk
    rintro ⟨i, hi⟩
    have he := q_inj (mul_left_cancel (pt.injective hi))
    have hf : (i, d i) = (n, k) := by simpa only [Prod.mk.injEq,
        Nat.unpair_pair] using congrArg Nat.unpair he
    obtain ⟨rfl, hh⟩ := Prod.mk.inj hf
    exact hk.ne hh
  rintro ⟨i, hi⟩
  exact q_ne_one _ (by simpa [row] using hi)

/-- The sequence of all rows at the identity witnesses failure of α₄. -/
theorem not_four : ¬ Alpha.Space .four Space := by
  apply Alpha.not_four_of_fan (pt 1) (row 1) _ (tends 1)
  · intro d
    exact ⟨_, (diagonal d).1.mem_nhds (diagonal d).2, fun n h ↦ h (mem_range_self n)⟩
  intro i j m n he
  have h := q_inj (mul_left_cancel (pt.injective he))
  simpa only [Nat.unpair_pair, Prod.mk.injEq] using congrArg Nat.unpair h

private def positive (j : G) := (coord j ∘ pt.symm) ⁻¹' {0}ᶜ
private def negative (j : G) := (positive j)ᶜ ∩ {pt j}ᶜ

private theorem positive_open (j : G) : IsOpen (positive j) :=
  open_projection _ (cofinite_open (by simp))

private theorem negative_open (j : G) : IsOpen (negative j) := by
  constructor
  · intro g
    by_cases he : j = g
    · subst g
      have ht : ∀ n, n ∉ ray j ⁻¹' negative j := by
        rintro (_ | n)
        · simp only [ray, negative, preimage_inter, preimage_compl, mem_inter_iff, mem_compl_iff,
            mem_preimage, Function.comp_apply, BlockTrees.star, mem_singleton_iff,
            not_true_eq_false, and_false, not_false_eq_true]
        simp only [ray, negative, positive, preimage_compl, compl_compl, preimage_inter,
            mem_inter_iff, mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, own,
            mem_singleton_iff, Nat.add_eq_zero_iff, one_ne_zero, and_false, mem_compl_iff,
            EmbeddingLike.apply_eq_iff_eq, false_and, not_false_eq_true]
      exact ⟨fun n hn ↦ (ht n hn).elim, fun ⟨n, hn⟩ ↦ (ht n hn).elim⟩
    by_cases hk : coord j g = 0
    · apply cofinite_open
      have ht : ray g ⁻¹' negative j = ray g ⁻¹' {pt j}ᶜ := by
        ext; simp only [ray, negative, positive, preimage_compl, compl_compl, preimage_inter,
            mem_inter_iff, mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, away he, hk,
            mem_singleton_iff, mem_compl_iff, EmbeddingLike.apply_eq_iff_eq, true_and]
      rw [ht, preimage_compl, compl_compl]
      exact (finite_singleton _).preimage (arm_inj same g).injOn
    have ht : ∀ n, n ∉ ray g ⁻¹' negative j := by simp only [ray, negative, positive,
        preimage_compl, compl_compl, preimage_inter, mem_inter_iff, mem_preimage,
        Function.comp_apply, Equiv.symm_apply_apply, away he, mem_singleton_iff, hk, mem_compl_iff,
        EmbeddingLike.apply_eq_iff_eq, false_and, not_false_eq_true, implies_true]
    exact ⟨fun n hn ↦ (ht n hn).elim, fun ⟨n, hn⟩ ↦ (ht n hn).elim⟩
  intro g hg n
  refine along_row (P := fun i ↦ pt (g * q i) ∈ negative j) n ?_
  filter_upwards [eventual_q g j, eventual_ne q q_inj g j] with i hi hn
  exact ⟨by simpa [positive, hi] using hg.1, fun e ↦ hn (pt.injective e).symm⟩

/-- The first predecessor separates the identity from the second predecessor. -/
theorem not_locally_connected : ¬ LocallyConnectedSpace Space := by
  intro h
  have ho : IsOpen (range (pt ∘ p))ᶜ := by
    refine avoid_open p (fun i ↦ center _) other_p (fun j ↦ by simpa using eventual_p 1 j)
      _ Subset.rfl ?_
    intro n
    refine Eventually.of_forall fun k ↦ ?_
    rintro ⟨i, hi⟩
    exact p_ne_q i _ (by simpa [row] using hi)
  have hx : pt 1 ∈ (range (pt ∘ p))ᶜ := by
    rintro ⟨i, hi⟩
    have he : p i = 1 := pt.injective hi
    simp only [p, inv_eq_one, of_ne_one] at he
  obtain ⟨V, ⟨hv, hv', hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis (pt 1)).mem_iff.mp (ho.mem_nhds hx)
  obtain ⟨k, hk⟩ := (hv.2 1 hv' 0).exists
  let i := Nat.pair 0 k
  have hm : pt (q i) ∈ V := by simpa only [row, one_mul] using hk
  have hy : pt 1 ∈ positive (p i) := by simp only [positive, preimage_compl, mem_compl_iff,
      mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, at_one, mem_singleton_iff,
      Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true]
  have hz : pt (q i) ∈ negative (p i) := by
    simp only [negative, positive, preimage_compl, compl_compl, mem_inter_iff, mem_preimage,
        Function.comp_apply, Equiv.symm_apply_apply, same_p, mem_singleton_iff, mem_compl_iff,
        EmbeddingLike.apply_eq_iff_eq, Ne.symm (p_ne_q i i), not_false_eq_true, and_self]
  have hcov : V ⊆ positive (p i) ∪ negative (p i) := by
    intro z he
    refine (em (z ∈ positive (p i))).imp_right fun hh ↦ ⟨hh, ?_⟩
    intro h'
    exact hs he ⟨i, (show z = pt (p i) from h').symm⟩
  obtain ⟨_, _, h1, h2⟩ := hc.2 _ _ (positive_open _) (negative_open _) hcov
    ⟨_, hv', hy⟩ ⟨_, hm, hz⟩
  exact h2.1 h1

end TopologyByExample.FanTree

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LeftRayOmegaPlusOne
section _Consolidated_003

/-!
# The left-ray topology on the successor of omega

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.LeftRayOmegaPlusOne

/-- The left-ray topology on omega plus one is infinite. -/
theorem not_finite : ¬ Finite (WithUpper (WithTop ℕ)ᵒᵈ) :=
  not_finite_iff_infinite.mpr (.of_injective _ (WithUpper.toUpper.injective.comp
    (OrderDual.toDual.injective.comp WithTop.coe_injective)))

end TopologyByExample.LeftRayOmegaPlusOne

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.OmegaOneDoubledLimits
section _Consolidated_004

/-!
# `ω₁` with every countable limit ordinal `ω`-fold doubled

`TopologyByExample.OmegaOneDoubledLimits` is the first uncountable ordinal `ω₁` with `ℕ`-many
additional copies `λ⁽ᵏ⁾` (`k : ℕ`) attached at each nonzero countable limit ordinal `λ < ω₁`.
A set `s` is open if and only if its trace on `ω₁` is open in the order topology and, for every
doubled point `λ⁽ᵏ⁾ ∈ s`, there is `α < λ` such that `(α, λ) ⊆ s`.

Each point of `ω₁` lies in the open metrizable countable neighbourhood `[0, a]`, and each doubled
point `λ⁽ᵏ⁾` lies in the open neighbourhood `{λ⁽ᵏ⁾} ∪ [0, λ)`, which is homeomorphic to `[0, λ]`.
Hence the space is locally countable and locally metrizable (so T₁), and it is scattered. It is
not Hausdorff (`λ` and `λ⁽⁰⁾` have no disjoint neighbourhoods), not countably metacompact (by a
pressing-down argument on the decreasing closed discrete sets `F_n = {λ⁽ᵏ⁾ : k ≥ n}`), and does
not have finitely many homeomorphism orbits (the Cantor–Bendixson rank of `ω^n` in `ω₁` is `n`).

## Main results

* `OmegaOneDoubledLimits.locallyCountableSpace`
* `OmegaOneDoubledLimits.locallyMetrizableSpace`
* `OmegaOneDoubledLimits.scatteredSpace`
* `OmegaOneDoubledLimits.not_t2Space`
* `OmegaOneDoubledLimits.not_collectionwiseHausdorffSpace`
* `OmegaOneDoubledLimits.not_countablyMetacompactSpace`
* `OmegaOneDoubledLimits.not_finitelyManyOrbitsSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order
open scoped Ordinal

namespace TopologyByExample

/-- The first uncountable ordinal `ω₁` with every countable limit ordinal `ω`-fold doubled. -/
inductive OmegaOneDoubledLimits : Type
  /-- An ordinal point `a < ω₁`. -/
  | ord : OmegaOne → OmegaOneDoubledLimits
  /-- The `k`-th doubled copy of a nonzero countable limit ordinal `l`. -/
  | dbl : {μ : OmegaOne // IsSuccLimit μ} → ℕ → OmegaOneDoubledLimits

namespace OmegaOneDoubledLimits

instance instTopologicalSpace : TopologicalSpace OmegaOneDoubledLimits where
  IsOpen s :=
    IsOpen {a : OmegaOne | ord a ∈ s} ∧
    ∀ (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ),
      dbl l k ∈ s → ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ s
  isOpen_univ := ⟨isOpen_univ, fun l _ _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h ↦
    l.property.not_isMin (h ▸ isMin_bot)), fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun l k h ↦ ?_⟩
    obtain ⟨α₁, hα₁, h₁⟩ := hs.2 l k h.1
    obtain ⟨α₂, hα₂, h₂⟩ := ht.2 l k h.2
    exact ⟨max α₁ α₂, max_lt hα₁ hα₂, fun β hβ₁ hβ₂ ↦
      ⟨h₁ β ((le_max_left _ _).trans_lt hβ₁) hβ₂,
       h₂ β ((le_max_right _ _).trans_lt hβ₁) hβ₂⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun l k h ↦ ?_⟩
    · have : {a : OmegaOne | ord a ∈ ⋃₀ S} = ⋃ s ∈ S, {a : OmegaOne | ord a ∈ s} := by
        ext a; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [this]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hs, hmem⟩ := mem_sUnion.1 h
      obtain ⟨α, hα, hsub⟩ := (hS s hs).2 l k hmem
      exact ⟨α, hα, fun β hβ₁ hβ₂ ↦ mem_sUnion.2 ⟨s, hs, hsub β hβ₁ hβ₂⟩⟩

theorem isOpen_iff {s : Set OmegaOneDoubledLimits} :
    IsOpen s ↔ IsOpen {a : OmegaOne | ord a ∈ s} ∧
      ∀ (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ),
        dbl l k ∈ s → ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ s :=
  Iff.rfl

instance : Nonempty OmegaOneDoubledLimits := ⟨ord ⊥⟩

instance : Nontrivial OmegaOneDoubledLimits :=
  ⟨⟨ord ⊥, ord (Order.succ ⊥), fun h ↦ by
    injection h with hEq
    exact (ne_of_lt (Order.lt_succ ⊥)) hEq⟩⟩

/-! ### Open embeddings of `ω₁` and of initial segments `[0, μ]` -/

theorem continuous_ord : Continuous ord :=
  continuous_def.2 fun _ hs ↦ hs.1

theorem isOpen_image_ord {V : Set OmegaOne} (hV : IsOpen V) : IsOpen (ord '' V) := by
  refine ⟨?_, fun l k h ↦ by rcases h with ⟨_, -, h⟩; simp at h⟩
  have : {a : OmegaOne | ord a ∈ ord '' V} = V := by ext a; simp only [mem_image, ord.injEq,
      exists_eq_right, ofPred_mem_eq]
  rw [this]; exact hV

theorem isOpenEmbedding_ord : IsOpenEmbedding ord :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_ord
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_image_ord hV)

/-- The chart identifying `[0, l]` with `{dbl l k} ∪ [0, l)`. -/
def chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) (x : Iic l.val) :
    OmegaOneDoubledLimits :=
  if x.val = l.val then dbl l k else ord x.val

theorem chart_injective (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    Function.Injective (chart l k) := by
  intro ⟨a, ha⟩ ⟨b, hb⟩ h
  simp only [chart] at h
  by_cases ha' : a = l.val <;> by_cases hb' : b = l.val
  · exact Subtype.ext (ha'.trans hb'.symm)
  · simp only [ha', ↓reduceIte, hb', reduceCtorEq] at h
  · simp only [ha', ↓reduceIte, hb', reduceCtorEq] at h
  · simp only [ha', hb', ↓reduceIte] at h
    injection h with hab
    exact Subtype.ext hab

theorem continuous_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    Continuous (chart l k) := by
  rw [continuous_iff_continuousAt]
  intro ⟨a, ha⟩
  rw [ContinuousAt, tendsto_nhds]
  intro s hs hmem
  rw [mem_nhds_iff]
  by_cases hal : a = l.val
  · subst hal
    simp only [chart, ↓reduceIte] at hmem
    obtain ⟨α, hα, hsub⟩ := hs.2 l k hmem
    refine ⟨Subtype.val ⁻¹' Ioi α, ?_, isOpen_Ioi.preimage continuous_subtypeVal, hα⟩
    rintro ⟨b, hb⟩ hαb
    simp only [mem_preimage, chart]
    by_cases hbl : b = l.val
    · simpa only [hbl, ↓reduceIte] using hmem
    · simp only [hbl, ↓reduceIte]
      exact hsub b (mem_Ioi.1 hαb) (lt_of_le_of_ne (mem_Iic.1 hb) hbl)
  · simp only [chart, hal, ↓reduceIte] at hmem
    refine ⟨Subtype.val ⁻¹' ({b : OmegaOne | ord b ∈ s} ∩ Iio l.val), ?_,
      (hs.1.inter isOpen_Iio).preimage continuous_subtypeVal,
      ⟨hmem, lt_of_le_of_ne (mem_Iic.1 ha) hal⟩⟩
    rintro ⟨b, hb⟩ ⟨hbs, hbl⟩
    have hbl' : b < l.val := mem_Iio.1 hbl
    simp only [mem_preimage, chart, ne_of_lt hbl', ↓reduceIte]
    exact hbs

theorem isOpen_image_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ)
    {V : Set (Iic l.val)} (hV : IsOpen V) : IsOpen (chart l k '' V) := by
  rw [isOpen_induced_iff] at hV
  obtain ⟨W, hWo, rfl⟩ := hV
  refine ⟨?_, fun l' k' hmem ↦ ?_⟩
  · have hEq : {a : OmegaOne | ord a ∈ chart l k '' (Subtype.val ⁻¹' W)} = W ∩ Iio l.val := by
      ext a
      constructor
      · rintro ⟨⟨b, hb⟩, hbW, hEq⟩
        simp only [chart] at hEq
        by_cases hbl : b = l.val
        · simp only [hbl, ↓reduceIte, reduceCtorEq] at hEq
        · simp only [hbl, ↓reduceIte] at hEq
          injection hEq with hba
          subst hba
          exact ⟨hbW, lt_of_le_of_ne (mem_Iic.1 hb) hbl⟩
      · rintro ⟨haW, hal⟩
        have hal' : a < l.val := mem_Iio.1 hal
        exact ⟨⟨a, mem_Iic.2 (le_of_lt hal')⟩, haW, by simp [chart, ne_of_lt hal']⟩
    rw [hEq]
    exact hWo.inter isOpen_Iio
  · rcases hmem with ⟨⟨b, hb⟩, hbW, hEq⟩
    simp only [chart] at hEq
    by_cases hbl : b = l.val
    · simp only [hbl, ↓reduceIte] at hEq
      injection hEq with hll hkk
      subst hll; subst hkk; subst hbl
      have hnhds : W ∈ 𝓝 l.val := hWo.mem_nhds hbW
      have hlt_l : ∃ a, a < l.val :=
        ⟨⊥, bot_lt_iff_ne_bot.2 fun h ↦ l.property.not_isMin (h ▸ isMin_bot)⟩
      obtain ⟨α, γ, ⟨hαl, hlγ⟩, hIoo⟩ :=
        (mem_nhds_iff_exists_Ioo_subset' hlt_l (exists_gt l.val)).1 hnhds
      refine ⟨α, hαl, fun β hαβ hβl ↦ ?_⟩
      exact ⟨⟨β, mem_Iic.2 (le_of_lt hβl)⟩, hIoo ⟨hαβ, hβl.trans hlγ⟩,
        by simp [chart, ne_of_lt hβl]⟩
    · simp only [hbl, ↓reduceIte, reduceCtorEq] at hEq

theorem isOpenEmbedding_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    IsOpenEmbedding (chart l k) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_chart l k)
    (chart_injective l k) (fun _ hV ↦ isOpen_image_chart l k hV)

theorem isOpen_range_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    IsOpen (range (chart l k)) :=
  (isOpenEmbedding_chart l k).isOpen_range

/-! ### Local countability, local metrizability, and scatteredness -/

theorem metrizableSpace_Iic (a : OmegaOne) : MetrizableSpace (Iic a : Set OmegaOne) := by
  have : Countable (Iic a : Set OmegaOne) := (OmegaOne.countable_Iic a).to_subtype
  have : SecondCountableTopology (Iic a : Set OmegaOne) := inferInstance
  have : T3Space (Iic a : Set OmegaOne) := inferInstance
  infer_instance

/-- The space is locally countable. -/
theorem locallyCountableSpace : LocallyCountableSpace OmegaOneDoubledLimits := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | ord a =>
    exact ⟨ord '' Iic a,
      (isOpen_image_ord (OmegaOne.isOpen_Iic a)).mem_nhds ⟨a, mem_Iic.2 le_rfl, rfl⟩,
      (OmegaOne.countable_Iic a).image ord⟩
  | dbl l k =>
    refine ⟨range (chart l k),
      (isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩, ?_⟩
    have : Countable (Iic l.val : Set OmegaOne) := (OmegaOne.countable_Iic l.val).to_subtype
    exact countable_range (chart l k)

/-- The space is locally metrizable. -/
theorem locallyMetrizableSpace : LocallyMetrizableSpace OmegaOneDoubledLimits := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | ord a =>
    let e : (Iic a : Set OmegaOne) ≃ₜ (ord '' Iic a : Set OmegaOneDoubledLimits) :=
      isOpenEmbedding_ord.homeomorphImage (Iic a)
    have : MetrizableSpace (Iic a : Set OmegaOne) := metrizableSpace_Iic a
    exact ⟨ord '' Iic a,
      (isOpen_image_ord (OmegaOne.isOpen_Iic a)).mem_nhds ⟨a, mem_Iic.2 le_rfl, rfl⟩,
      e.symm.isEmbedding.metrizableSpace⟩
  | dbl l k =>
    let e : (Iic l.val : Set OmegaOne) ≃ₜ (range (chart l k) : Set OmegaOneDoubledLimits) :=
      (isOpenEmbedding_chart l k).toHomeomorph
    have : MetrizableSpace (Iic l.val : Set OmegaOne) := metrizableSpace_Iic l.val
    exact ⟨range (chart l k),
      (isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩,
      e.symm.isEmbedding.metrizableSpace⟩

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace OmegaOneDoubledLimits := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  replace hne : s.Nonempty := Set.ne_empty_iff_nonempty.1 hne
  by_cases hord : ∃ a : OmegaOne, ord a ∈ s
  · obtain ⟨a, ha⟩ := hord
    let T : Set OmegaOne := {b | ord b ∈ s}
    have hTne : T.Nonempty := ⟨a, ha⟩
    let a₀ : OmegaOne := WellFounded.min wellFounded_lt T hTne
    have ha₀_mem : ord a₀ ∈ s := WellFounded.min_mem wellFounded_lt T hTne
    have hcl := hs (ord a₀) ha₀_mem
    rw [accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (ord '' Iic a₀)
      ((isOpen_image_ord (OmegaOne.isOpen_Iic a₀)).mem_nhds ⟨a₀, mem_Iic.2 le_rfl, rfl⟩)
    rcases hyU with ⟨b, hb, rfl⟩
    have hlt : b < a₀ := lt_of_le_of_ne (mem_Iic.1 hb) fun h ↦ hne_y (congrArg ord h)
    exact WellFounded.not_lt_min wellFounded_lt T hyS hlt
  · push Not at hord
    obtain ⟨x, hx⟩ := hne
    cases x with
    | ord a => exact absurd hx (hord a)
    | dbl l k =>
      have hcl := hs (dbl l k) hx
      rw [accPt_iff_nhds] at hcl
      obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (range (chart l k))
        ((isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩)
      rcases hyU with ⟨⟨b, hb⟩, rfl⟩
      simp only [chart] at hyS hne_y
      by_cases hbl : b = l.val
      · simp only [hbl, ↓reduceIte, ne_eq, not_true_eq_false] at hne_y
      · simp only [hbl, ↓reduceIte] at hyS
        exact hord b hyS

/-! ### Failure of Hausdorffness -/

theorem omega0_lt_omega_one : (ω : Ordinal.{0}) < ω₁ := by
  rw [← Ordinal.omega_zero]
  exact Ordinal.omega_lt_omega.2 zero_lt_one

@[simp]
theorem toOrd_bot : OmegaOne.toOrd (⊥ : OmegaOne) = 0 :=
  OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩

/-- The countable limit ordinal `ω` inside `OmegaOne`. -/
def omegaPt : OmegaOne :=
  OmegaOne.mk ⟨ω, omega0_lt_omega_one⟩

theorem isSuccLimit_omegaPt : IsSuccLimit omegaPt := by
  have h1 : IsSuccLimit (ω : Ordinal.{0}) := Ordinal.isSuccLimit_omega0
  rw [isSuccLimit_iff, not_isMin_iff, isSuccPrelimit_iff_succ_lt]
  refine ⟨⟨⊥, OmegaOne.toOrd_lt_toOrd.1 (by simp [omegaPt])⟩,
    fun b hlt ↦ ?_⟩
  have hlt' : OmegaOne.toOrd b < ω := by simpa only [omegaPt,
      OmegaOne.toOrd_mk] using OmegaOne.toOrd_lt_toOrd.2 hlt
  have hsucc_lt : Order.succ (OmegaOne.toOrd b) < ω := h1.succ_lt hlt'
  have hord_succ : OmegaOne.toOrd (Order.succ b) = Order.succ (OmegaOne.toOrd b) := by
    have hlt_s : Order.succ (OmegaOne.toOrd b) < ω₁ := hsucc_lt.trans omega0_lt_omega_one
    refine le_antisymm ?_ ?_
    · have hb_lt : b < OmegaOne.mk ⟨Order.succ (OmegaOne.toOrd b), hlt_s⟩ :=
        OmegaOne.toOrd_lt_toOrd.1 (by simp)
      simpa only [succ_eq_add_one, ge_iff_le,
          OmegaOne.toOrd_mk] using OmegaOne.toOrd_le_toOrd.2 (Order.succ_le_of_lt hb_lt)
    · exact Order.succ_le_of_lt (OmegaOne.toOrd_lt_toOrd.2 (Order.lt_succ b))
  exact OmegaOne.toOrd_lt_toOrd.1 (by simpa [omegaPt, hord_succ] using hsucc_lt)

/-- Any two open neighbourhoods of `ord ω` and `dbl ω 0` meet. -/
theorem not_disjoint_nhds_omegaPt {U V : Set OmegaOneDoubledLimits}
    (hUo : IsOpen U) (hVo : IsOpen V)
    (h1 : ord omegaPt ∈ U)
    (h2 : dbl ⟨omegaPt, isSuccLimit_omegaPt⟩ 0 ∈ V) :
    ¬ Disjoint U V := by
  intro hdisj
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  have hlt_l : ∃ a, a < l.val :=
    ⟨⊥, bot_lt_iff_ne_bot.2 fun h0 ↦ l.property.not_isMin (h0 ▸ isMin_bot)⟩
  obtain ⟨α₁, γ₁, ⟨hα₁, hlγ₁⟩, hIoo⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' hlt_l (exists_gt l.val)).1 (hUo.1.mem_nhds h1)
  obtain ⟨α₂, hα₂, hVsub⟩ := hVo.2 l 0 h2
  have hmax : max α₁ α₂ < l.val := max_lt hα₁ hα₂
  have hβ₁ : max α₁ α₂ < Order.succ (max α₁ α₂) := Order.lt_succ _
  have hβ₂ : Order.succ (max α₁ α₂) < l.val := l.property.succ_lt hmax
  have hβU : ord (Order.succ (max α₁ α₂)) ∈ U :=
    hIoo ⟨(le_max_left _ _).trans_lt hβ₁, hβ₂.trans hlγ₁⟩
  have hβV : ord (Order.succ (max α₁ α₂)) ∈ V :=
    hVsub _ ((le_max_right _ _).trans_lt hβ₁) hβ₂
  exact disjoint_left.1 hdisj hβU hβV

/-- The space is not Hausdorff: `ord ω` and `dbl ω 0` have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬ T2Space OmegaOneDoubledLimits := by
  intro h
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ :=
    t2_separation (show ord l.val ≠ dbl l 0 by simp)
  exact not_disjoint_nhds_omegaPt hUo hVo h1 h2 hdisj

/-- The space is not collectionwise Hausdorff: `{ord ω, dbl ω 0}` is closed and discrete, yet
its two points have no disjoint neighbourhoods. -/
theorem not_collectionwiseHausdorffSpace :
    ¬ CollectionwiseHausdorffSpace OmegaOneDoubledLimits := by
  intro h
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  let D : Set OmegaOneDoubledLimits := {ord l.val, dbl l 0}
  have hT1 : T1Space OmegaOneDoubledLimits := by
    refine ⟨fun x ↦ ?_⟩
    rw [← isOpen_compl_iff]
    cases x with
    | ord a =>
      refine ⟨by
        have : {b : OmegaOne | ord b ∈ ({ord a} : Set OmegaOneDoubledLimits)ᶜ} =
            ({a} : Set OmegaOne)ᶜ := by
          ext b; simp only [mem_compl_iff, mem_singleton_iff, ord.injEq, mem_ofPred_eq]
        rw [this]; exact isClosed_singleton.isOpen_compl, fun m k _ ↦ ?_⟩
      by_cases ham : a < m.val
      · exact ⟨a, ham, fun β hβ _ hEq ↦ by injection hEq with h; exact (ne_of_gt hβ) h⟩
      · exact ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦ m.property.not_isMin (h0 ▸ isMin_bot)),
          fun β _ hβm hEq ↦ by injection hEq with h; exact ham (h ▸ hβm)⟩
    | dbl m k =>
      refine ⟨by
        have : {a : OmegaOne | ord a ∈ ({dbl m k} : Set OmegaOneDoubledLimits)ᶜ} = univ := by
          ext a; simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true,
              ofPred_true, mem_univ]
        rw [this]; exact isOpen_univ,
        fun m' k' _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦ m'.property.not_isMin (h0 ▸ isMin_bot)),
          fun β _ _ hEq ↦ by simp at hEq⟩⟩
  have hDclosed : IsClosed D := (Set.toFinite D).isClosed
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology]
    have : Finite D := (Set.toFinite D).to_subtype
    infer_instance
  obtain ⟨U, hUo, hUmem, hUpair⟩ := h.expand D hDclosed hDdisc
  let i₁ : D := ⟨ord l.val, by simp [D]⟩
  let i₂ : D := ⟨dbl l 0, by simp [D]⟩
  have hne : i₁ ≠ i₂ := fun hEq ↦ by
    have := congrArg Subtype.val hEq
    simp only [reduceCtorEq, i₁, i₂] at this
  exact not_disjoint_nhds_omegaPt (hUo i₁) (hUo i₂) (hUmem i₁) (hUmem i₂) (hUpair hne)

/-! ### Failure of countable metacompactness (pressing-down argument) -/

/-- Pressing-down lemma on nonzero countable limit ordinals in `OmegaOne`. -/
theorem exists_unbounded_le_of_regressive
    (f : {μ : OmegaOne // IsSuccLimit μ} → OmegaOne)
    (hf : ∀ l, f l < l.val) :
    ∃ γ : OmegaOne, ∀ β : OmegaOne, ∃ l : {μ : OmegaOne // IsSuccLimit μ},
      β < l.val ∧ f l ≤ γ := by
  by_contra h
  push Not at h
  choose b hb using h
  let hfn : OmegaOne → OmegaOne := fun γ ↦ max γ (b γ)
  let c : ℕ → OmegaOne := Nat.rec ⊥ (fun _ x ↦ Order.succ (hfn x))
  have hc_lt : ∀ j, c j < c (j + 1) := fun j ↦
    lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ (hfn (c j)))
  have hbdd : BddAbove (range c) := OmegaOne.bddAbove_of_countable (countable_range c)
  let lam : OmegaOne := ⨆ j, c j
  have hle_lam : ∀ j, c j ≤ lam := fun j ↦ le_ciSup hbdd j
  have hlt_lam : ∀ j, c j < lam := fun j ↦ lt_of_lt_of_le (hc_lt j) (hle_lam (j + 1))
  have hlam_lim : IsSuccLimit lam := by
    rw [isSuccLimit_iff, not_isMin_iff, isSuccPrelimit_iff_succ_lt]
    refine ⟨⟨c 0, hlt_lam 0⟩, fun α hα ↦ ?_⟩
    have hex : ∃ j, α < c j := by
      by_contra hle
      push Not at hle
      exact not_le.2 hα (ciSup_le hle)
    obtain ⟨j, hj⟩ := hex
    exact lt_of_le_of_lt (Order.succ_le_of_lt hj) (hlt_lam j)
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨lam, hlam_lim⟩
  have hfl_lt : f l < lam := hf l
  have hex : ∃ j, f l < c j := by
    by_contra hle
    push Not at hle
    exact not_le.2 hfl_lt (ciSup_le hle)
  obtain ⟨j, hj⟩ := hex
  have hle_b : lam ≤ b (c j) :=
    le_of_not_gt fun hgt ↦ not_lt_of_ge (le_of_lt hj) (hb (c j) l hgt)
  have hle_hfn : lam ≤ hfn (c j) := hle_b.trans (le_max_right _ _)
  have hlt_next : lam < c (j + 1) := lt_of_le_of_lt hle_hfn (Order.lt_succ (hfn (c j)))
  exact not_lt_of_ge (hle_lam (j + 1)) hlt_next

/-- The space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace OmegaOneDoubledLimits := by
  intro h
  let F : ℕ → Set OmegaOneDoubledLimits := fun n ↦
    {x | ∃ l k, n ≤ k ∧ x = dbl l k}
  have hFc : ∀ n, IsClosed (F n) := by
    intro n
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun l k _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦
      l.property.not_isMin (h0 ▸ isMin_bot)),
      fun β _ _ hF ↦ by rcases hF with ⟨_, _, _, hEq⟩; simp at hEq⟩⟩
    have : {a : OmegaOne | ord a ∈ (F n)ᶜ} = univ := by
      ext a; simp only [Subtype.exists, mem_compl_iff, mem_ofPred_eq, reduceCtorEq, and_false,
          exists_const, exists_false, not_false_eq_true, ofPred_true, mem_univ, F]
    rw [this]; exact isOpen_univ
  have hFm : Antitone F := by
    intro m n hmn x ⟨l, k, hnk, hEq⟩
    exact ⟨l, k, hmn.trans hnk, hEq⟩
  have hFempty : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨l, k, -, rfl⟩ := mem_iInter.1 hx 0
    obtain ⟨l', k', hk', hEq⟩ := mem_iInter.1 hx (k + 1)
    injection hEq with _ hkk
    omega
  obtain ⟨G, hGo, hFG, hGempty⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFempty
  have hstep : ∀ n : ℕ, ∃ γ : OmegaOne, ∀ β : OmegaOne, γ < β → ord β ∈ G n := by
    intro n
    have hreg : ∀ l : {μ : OmegaOne // IsSuccLimit μ},
        ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ G n := fun l ↦
      (hGo n).2 l n (hFG n ⟨l, n, le_rfl, rfl⟩)
    choose f hf_lt hf_mem using hreg
    obtain ⟨γ, hγ⟩ := exists_unbounded_le_of_regressive f hf_lt
    refine ⟨γ, fun β hγβ ↦ ?_⟩
    obtain ⟨l, hβl, hfl⟩ := hγ β
    exact hf_mem l β (lt_of_le_of_lt hfl hγβ) hβl
  choose γ hγ using hstep
  obtain ⟨γ₀, hγ₀⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
  obtain ⟨β, hγ₀β⟩ := exists_gt γ₀
  have hmem : ord β ∈ ⋂ n, G n :=
    mem_iInter.2 fun n ↦ hγ n β (lt_of_le_of_lt (hγ₀ ⟨n, rfl⟩) hγ₀β)
  rw [hGempty] at hmem
  exact hmem

/-! ### Infinitely many homeomorphism orbits (Cantor–Bendixson rank) -/

/-- The `n`-th iterated derived set of a subset `s` in a topological space. -/
def cbIter {X : Type*} [TopologicalSpace X] : ℕ → Set X → Set X
  | 0, s => s
  | n + 1, s => {x | AccPt x (𝓟 (cbIter n s))}

theorem homeomorph_image_cbIter {X : Type*} [TopologicalSpace X] (e : X ≃ₜ X)
    (n : ℕ) (s : Set X) : e '' cbIter n s = cbIter n (e '' s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at hx ⊢
      intro U hU
      obtain ⟨z, ⟨hzU, hzs⟩, hzx⟩ := hx (e ⁻¹' U) (e.continuous.continuousAt.preimage_mem_nhds hU)
      exact ⟨e z, ⟨hzU, ih ▸ mem_image_of_mem e hzs⟩, fun h ↦ hzx (e.injective h)⟩
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at hy ⊢
      intro U hU
      have hU' : e.symm ⁻¹' U ∈ 𝓝 y := e.symm.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨z, ⟨hzU, hzs⟩, hzy⟩ := hy (e.symm ⁻¹' U) hU'
      rw [← ih] at hzs
      rcases hzs with ⟨w, hw, rfl⟩
      refine ⟨w, ⟨?_, hw⟩, fun h ↦ hzy (by rw [h, e.apply_symm_apply])⟩
      simpa only [mem_preimage, Homeomorph.symm_apply_apply] using hzU

theorem homeomorph_mem_cbIter_univ {X : Type*} [TopologicalSpace X] (e : X ≃ₜ X)
    (n : ℕ) (x : X) : x ∈ cbIter n univ ↔ e x ∈ cbIter n univ := by
  have h := homeomorph_image_cbIter e n univ
  rw [image_univ, e.surjective.range_eq] at h
  constructor
  · intro hx
    rw [← h]
    exact ⟨x, hx, rfl⟩
  · intro hx
    rw [← h] at hx
    rcases hx with ⟨y, hy, hxy⟩
    exact e.injective hxy ▸ hy

theorem ord_mem_cbIter_iff (n : ℕ) (a : OmegaOne) :
    ord a ∈ cbIter n (univ : Set OmegaOneDoubledLimits) ↔
      a ∈ cbIter n (univ : Set OmegaOne) := by
  induction n generalizing a with
  | zero => simp only [cbIter, mem_univ]
  | succ n ih =>
    simp only [cbIter, mem_ofPred_eq, accPt_iff_nhds]
    constructor
    · intro h U hU
      have hU' : ord '' U ∈ 𝓝 (ord a) := isOpenEmbedding_ord.isOpenMap.image_mem_nhds hU
      obtain ⟨y, ⟨⟨b, hbU, rfl⟩, hy⟩, hne⟩ := h (ord '' U) hU'
      exact ⟨b, ⟨hbU, (ih b).1 hy⟩, fun hba ↦ hne (congrArg ord hba)⟩
    · intro h U hU
      have hU' : ord ⁻¹' U ∈ 𝓝 a := continuous_ord.continuousAt.preimage_mem_nhds hU
      obtain ⟨b, ⟨hbU, hb⟩, hne⟩ := h (ord ⁻¹' U) hU'
      exact ⟨ord b, ⟨hbU, (ih b).2 hb⟩, fun hba ↦ hne (by injection hba)⟩

theorem omega_pow_lt_omega1 (n : ℕ) : (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) < ω₁ := by
  induction n with
  | zero =>
    simpa only [CharP.cast_eq_zero,
        Ordinal.opow_zero] using Ordinal.one_lt_omega0.trans omega0_lt_omega_one
  | succ n ih =>
    rw [Nat.cast_succ, Ordinal.opow_add_one]
    have hlt_iff : ∀ x : Ordinal.{0}, x < ω₁ ↔ x.card < Cardinal.aleph 1 := fun x ↦ by
      rw [← Cardinal.ord_aleph, Cardinal.lt_ord]
    rw [hlt_iff] at ih ⊢
    rw [Ordinal.card_mul]
    have h1 : (ω : Ordinal.{0}).card < Cardinal.aleph 1 :=
      (hlt_iff ω).1 omega0_lt_omega_one
    exact Cardinal.mul_lt_of_lt (Cardinal.aleph0_le_aleph 1) ih h1

/-- If an ordinal `o` is not a left multiple of `ω ^ (n + 1)`, then some `c < o` separates `o` from
all smaller left multiples of `ω ^ n`. -/
theorem exists_gap_of_mod_ne_zero (n : ℕ) {o : Ordinal.{0}}
    (hr_ne : o % ((ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})) ≠ 0) :
    ∃ c : Ordinal.{0}, c < o ∧ ∀ x : Ordinal.{0}, c < x → x < o →
      ¬ ∃ t : Ordinal.{0}, x = (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) * t := by
  set p : Ordinal.{0} := (ω : Ordinal.{0}) ^ (n : Ordinal.{0})
  set p1 : Ordinal.{0} := (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})
  have hp_pos : 0 < p := Ordinal.opow_pos _ Ordinal.omega0_pos
  have hp1_eq : p1 = p * ω := by
    dsimp only [p1, p]
    rw [Nat.cast_succ, Ordinal.opow_add_one]
  have hp1_pos : 0 < p1 := Ordinal.opow_pos _ Ordinal.omega0_pos
  let q := o / p1
  let r := o % p1
  have hdiv : p1 * q + r = o := Ordinal.div_add_mod o p1
  have hr_lt : r < p1 := Ordinal.mod_lt o (ne_of_gt hp1_pos)
  let k := r / p
  let s := r % p
  have hrdiv : p * k + s = r := Ordinal.div_add_mod r p
  have hs_lt : s < p := Ordinal.mod_lt r (ne_of_gt hp_pos)
  have hk_lt_omega : k < ω := by
    by_contra hge
    have h1 : p * ω ≤ p * k := mul_le_mul_right (le_of_not_gt hge) p
    have h2 : p1 ≤ r := by
      rw [hp1_eq, ← hrdiv]
      exact h1.trans (le_add_right le_rfl)
    exact not_lt_of_ge h2 hr_lt
  obtain ⟨m, hkm⟩ := Ordinal.lt_omega0.1 hk_lt_omega
  by_cases hs0 : s = 0
  · have hm_pos : 0 < m := by
      by_contra hm0
      have hm0' : m = 0 := Nat.eq_zero_of_le_zero (le_of_not_gt hm0)
      have : r = 0 := by rw [← hrdiv, hkm, hm0', hs0]; simp only [CharP.cast_eq_zero, mul_zero,
          add_zero]
      exact hr_ne this
    refine ⟨p1 * q + p * ((m - 1 : ℕ) : Ordinal.{0}), ?_, ?_⟩
    · rw [← hdiv, ← hrdiv, hkm, hs0, add_zero]
      exact add_lt_add_right
        ((mul_lt_mul_iff_right₀ hp_pos).2 (Nat.cast_lt.2 (Nat.sub_lt hm_pos Nat.one_pos))) _
    · rintro x hx1 hx2 ⟨t, rfl⟩
      rw [← hdiv, ← hrdiv, hkm, hs0, add_zero, hp1_eq, mul_assoc, ← mul_add] at hx2
      rw [hp1_eq, mul_assoc, ← mul_add] at hx1
      have ht1 : ω * q + ((m - 1 : ℕ) : Ordinal.{0}) < t :=
        (mul_lt_mul_iff_right₀ hp_pos).1 hx1
      have ht2 : t < ω * q + (m : Ordinal.{0}) :=
        (mul_lt_mul_iff_right₀ hp_pos).1 hx2
      have hsucc : Order.succ (ω * q + ((m - 1 : ℕ) : Ordinal.{0})) =
          ω * q + (m : Ordinal.{0}) := by
        rw [Order.succ_eq_add_one, add_assoc]
        congr 1
        rw [← Nat.cast_add_one, Nat.sub_add_cancel hm_pos]
      exact not_lt_of_ge (hsucc ▸ Order.succ_le_of_lt ht1) ht2
  · refine ⟨p1 * q + p * k, ?_, ?_⟩
    · rw [← hdiv, ← hrdiv]
      exact add_lt_add_right
        (lt_add_of_pos_right _ (pos_iff_ne_zero.2 hs0)) _
    · rintro x hx1 hx2 ⟨t, rfl⟩
      rw [hp1_eq, mul_assoc, ← mul_add] at hx1
      have ht1 : ω * q + k < t := (mul_lt_mul_iff_right₀ hp_pos).1 hx1
      have ht_ge : ω * q + k + 1 ≤ t := by
        rw [← Order.succ_eq_add_one]
        exact Order.succ_le_of_lt ht1
      have hx_ge : p * (ω * q + k) + p ≤ p * t := by
        have := mul_le_mul_right ht_ge p
        rwa [mul_add, mul_one] at this
      have ho_lt : o < p * (ω * q + k) + p := by
        rw [← hdiv, ← hrdiv, hp1_eq, mul_assoc, ← add_assoc, ← mul_add]
        exact add_lt_add_right hs_lt _
      exact not_lt_of_ge (hx_ge.trans (le_of_lt hx2)) ho_lt

theorem mem_cbIter_omegaOne_iff (n : ℕ) (a : OmegaOne) :
    a ∈ cbIter n (univ : Set OmegaOne) ↔
      (n = 0 ∨ a ≠ ⊥) ∧
        ∃ q : Ordinal.{0}, OmegaOne.toOrd a = (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) * q := by
  induction n generalizing a with
  | zero =>
    simp only [cbIter, mem_univ, ne_eq, true_or, CharP.cast_eq_zero, Ordinal.opow_zero, one_mul,
        exists_eq', and_self]
  | succ n ih =>
    constructor
    · intro ha
      have ha_ne : a ≠ ⊥ := by
        intro hbot
        subst hbot
        rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at ha
        obtain ⟨b, ⟨hb, -⟩, hne⟩ :=
          ha (Iic ⊥) ((OmegaOne.isOpen_Iic ⊥).mem_nhds (mem_Iic.2 le_rfl))
        exact hne (le_bot_iff.1 (mem_Iic.1 hb))
      refine ⟨Or.inr ha_ne, ?_⟩
      set o : Ordinal.{0} := OmegaOne.toOrd a
      set p1 : Ordinal.{0} := (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})
      have hdiv : p1 * (o / p1) + o % p1 = o := Ordinal.div_add_mod o p1
      suffices hr0 : o % p1 = 0 by
        exact ⟨o / p1, by simpa [hr0] using hdiv.symm⟩
      by_contra hr_ne
      obtain ⟨c, hco, hno⟩ := exists_gap_of_mod_ne_zero n hr_ne
      let cPt : OmegaOne := OmegaOne.mk ⟨c, hco.trans (OmegaOne.toOrd_lt_omega_one a)⟩
      have hcPt_lt : cPt < a := OmegaOne.toOrd_lt_toOrd.1 (by simpa [cPt] using hco)
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at ha
      obtain ⟨b, ⟨hbU, hb_cb⟩, hb_ne⟩ := ha (Ioc cPt a)
        ((isOpen_Ioi.inter (OmegaOne.isOpen_Iic a)).mem_nhds ⟨hcPt_lt, mem_Iic.2 le_rfl⟩)
      have hb_lt : b < a := lt_of_le_of_ne hbU.2 hb_ne
      obtain ⟨-, t, ht⟩ := (ih b).1 hb_cb
      exact hno (OmegaOne.toOrd b) (by simpa [cPt] using OmegaOne.toOrd_lt_toOrd.2 hbU.1)
        (OmegaOne.toOrd_lt_toOrd.2 hb_lt) ⟨t, ht⟩
    · rintro ⟨h0ne, q, hq⟩
      have ha_ne : a ≠ ⊥ := h0ne.resolve_left (Nat.succ_ne_zero n)
      have ho_pos : 0 < OmegaOne.toOrd a := by
        rw [pos_iff_ne_zero]
        intro h0
        apply ha_ne
        exact OmegaOne.toOrd_injective (by rw [h0, toOrd_bot])
      have hq_pos : 0 < q := by
        rw [pos_iff_ne_zero]
        intro hq0
        rw [hq0, mul_zero] at hq
        exact (ne_of_gt ho_pos) hq
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds]
      intro U hU
      have hlt_a : ∃ x, x < a := ⟨⊥, bot_lt_iff_ne_bot.2 ha_ne⟩
      obtain ⟨α, γ, ⟨hαa, haγ⟩, hIoo⟩ :=
        (mem_nhds_iff_exists_Ioo_subset' hlt_a (exists_gt a)).1 hU
      have hα_lt : OmegaOne.toOrd α < OmegaOne.toOrd a := OmegaOne.toOrd_lt_toOrd.2 hαa
      set p : Ordinal.{0} := (ω : Ordinal.{0}) ^ (n : Ordinal.{0})
      have hp_pos : 0 < p := Ordinal.opow_pos _ Ordinal.omega0_pos
      have hp1_eq : (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) = p * ω := by
        dsimp only [p]
        rw [Nat.cast_succ, Ordinal.opow_add_one]
      have hex : ∃ x : Ordinal.{0}, OmegaOne.toOrd α < x ∧ x < OmegaOne.toOrd a ∧
          0 < x ∧ ∃ t : Ordinal.{0}, x = p * t := by
        by_cases hlim : IsSuccLimit q
        · have hsup : ∃ q' < q,
              OmegaOne.toOrd α < (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q' := by
            by_contra hle
            push Not at hle
            have hle' :
                (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q ≤ OmegaOne.toOrd α := by
              rw [← hlim.sSup_Iio, Ordinal.mul_sSup]
              refine csSup_le ?_ ?_
              · exact ⟨_, ⟨0, hq_pos, rfl⟩⟩
              · rintro _ ⟨q', hq', rfl⟩
                exact hle q' hq'
            exact not_lt_of_ge (hq.symm ▸ hle') hα_lt
          obtain ⟨q', hq'q, hαq'⟩ := hsup
          let q'' := max q' 1
          have hq''_lt : q'' < q := max_lt hq'q (by
            have := hlim.succ_lt hq_pos
            simpa [Order.succ_eq_add_one] using this)
          refine ⟨(ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q'', ?_, ?_, ?_, ?_⟩
          · exact lt_of_lt_of_le hαq' (mul_le_mul_right (le_max_left _ _) _)
          · rw [hq]
            exact (mul_lt_mul_iff_right₀ (Ordinal.opow_pos _ Ordinal.omega0_pos)).2 hq''_lt
          · exact mul_pos (Ordinal.opow_pos _ Ordinal.omega0_pos)
              (lt_of_lt_of_le zero_lt_one (le_max_right _ _))
          · exact ⟨ω * q'', by rw [hp1_eq, mul_assoc]⟩
        · have hnotpre : ¬ IsSuccPrelimit q := fun hpre ↦
            hlim ((isSuccLimit_iff q).2 ⟨not_isMin_iff.2 ⟨0, hq_pos⟩, hpre⟩)
          rw [isSuccPrelimit_iff_succ_lt] at hnotpre
          push Not at hnotpre
          obtain ⟨q₀, hq₀_lt, hq₀_ge⟩ := hnotpre
          have hq₀ : q = Order.succ q₀ := le_antisymm hq₀_ge (Order.succ_le_of_lt hq₀_lt)
          have hsup : ∃ m : ℕ, OmegaOne.toOrd α <
              (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q₀ +
                p * ((m + 1 : ℕ) : Ordinal.{0}) := by
            by_contra hle
            push Not at hle
            have hle_sum :
                (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q ≤ OmegaOne.toOrd α := by
              rw [hq₀, Ordinal.mul_succ, hp1_eq]
              have hω : ω = ⨆ m : ℕ, ((m + 1 : ℕ) : Ordinal.{0}) := by
                have hbdd : BddAbove (range fun m : ℕ ↦ ((m + 1 : ℕ) : Ordinal.{0})) :=
                  ⟨ω, by rintro _ ⟨m, rfl⟩; exact le_of_lt (Ordinal.natCast_lt_omega0 (m + 1))⟩
                refine le_antisymm ?_
                  (ciSup_le fun m ↦ le_of_lt (Ordinal.natCast_lt_omega0 (m + 1)))
                rw [Ordinal.omega0_le]
                intro k
                exact le_trans (Nat.cast_le.2 (Nat.le_succ k)) (le_ciSup hbdd k)
              have hmul : p * ω = ⨆ m : ℕ, p * ((m + 1 : ℕ) : Ordinal.{0}) := by
                rw [hω]
                exact Ordinal.mul_iSup p _
              have hadd : p * ω * q₀ + p * ω =
                  ⨆ m : ℕ, (p * ω * q₀ + p * ((m + 1 : ℕ) : Ordinal.{0})) := by
                rw [hmul, Ordinal.add_iSup]
              rw [hadd]
              exact ciSup_le fun m ↦ by simpa only [Ordinal.opow_natCast, Nat.cast_add,
                  Nat.cast_one, Ordinal.opow_add_one, p] using hle m
            exact not_lt_of_ge (hq.symm ▸ hle_sum) hα_lt
          obtain ⟨m, hm⟩ := hsup
          refine ⟨(ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q₀ +
              p * ((m + 1 : ℕ) : Ordinal.{0}), hm, ?_, ?_, ?_⟩
          · rw [hq, hq₀, Ordinal.mul_succ, hp1_eq]
            exact add_lt_add_right
              ((mul_lt_mul_iff_right₀ hp_pos).2 (Ordinal.natCast_lt_omega0 (m + 1))) _
          · have hm_pos : (0 : Ordinal.{0}) < ((m + 1 : ℕ) : Ordinal.{0}) := by
              rw [Nat.cast_succ]
              exact lt_of_le_of_lt zero_le (lt_add_of_pos_right _ zero_lt_one)
            exact lt_of_le_of_lt zero_le
              (lt_add_of_pos_right _ (mul_pos hp_pos hm_pos))
          · exact ⟨ω * q₀ + ((m + 1 : ℕ) : Ordinal.{0}), by rw [hp1_eq, mul_assoc, mul_add]⟩
      obtain ⟨x, hαx, hxa, hxpos, t, hxt⟩ := hex
      let b : OmegaOne := OmegaOne.mk ⟨x, hxa.trans (OmegaOne.toOrd_lt_omega_one a)⟩
      have hαb : α < b := OmegaOne.toOrd_lt_toOrd.1 (by simpa [b] using hαx)
      have hba : b < a := OmegaOne.toOrd_lt_toOrd.1 (by simpa [b] using hxa)
      have hb_ne_bot : b ≠ ⊥ := by
        intro hbot
        have : x = 0 := by
          have := congrArg OmegaOne.toOrd hbot
          simpa [b] using this
        exact (ne_of_gt hxpos) this
      refine ⟨b, ⟨hIoo ⟨hαb, hba.trans haγ⟩, ?_⟩, ne_of_lt hba⟩
      exact (ih b).2 ⟨Or.inr hb_ne_bot, t, by simpa [b] using hxt⟩

/-- The space does not have finitely many homeomorphism orbits: the points `ord (ω ^ n)` lie in
pairwise distinct orbits by Cantor–Bendixson rank. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace OmegaOneDoubledLimits := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid OmegaOneDoubledLimits)) := h.out
  let seq : ℕ → Quotient (homeoOrbitSetoid OmegaOneDoubledLimits) := fun n ↦
    Quotient.mk (homeoOrbitSetoid OmegaOneDoubledLimits)
      (ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (n : Ordinal.{0}), omega_pow_lt_omega1 n⟩))
  have hinj : Function.Injective seq := by
    intro m n hmn
    obtain ⟨e, he⟩ := Quotient.exact hmn
    have hmem : ∀ k : ℕ,
        ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (k : Ordinal.{0}), omega_pow_lt_omega1 k⟩) ∈
          cbIter k (univ : Set OmegaOneDoubledLimits) := by
      intro k
      rw [ord_mem_cbIter_iff, mem_cbIter_omegaOne_iff]
      refine ⟨Or.inr (fun hbot ↦ ?_), 1, by simp⟩
      have h0 : (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) = 0 := by
        have := congrArg OmegaOne.toOrd hbot
        simp only [Ordinal.opow_natCast, OmegaOne.toOrd_mk, toOrd_bot, pow_eq_zero_iff',
            Ordinal.omega0_ne_zero, ne_eq, false_and] at this
      exact (ne_of_gt (Ordinal.opow_pos _ Ordinal.omega0_pos)) h0
    have hnotmem : ∀ k j : ℕ, k < j →
        ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (k : Ordinal.{0}), omega_pow_lt_omega1 k⟩) ∉
          cbIter j (univ : Set OmegaOneDoubledLimits) := by
      intro k j hkj hmem'
      rw [ord_mem_cbIter_iff, mem_cbIter_omegaOne_iff] at hmem'
      obtain ⟨-, q, hq⟩ := hmem'
      simp only [OmegaOne.toOrd_mk] at hq
      have hq_pos : 0 < q := by
        rw [pos_iff_ne_zero]
        intro hq0
        rw [hq0, mul_zero] at hq
        exact (ne_of_gt (Ordinal.opow_pos _ Ordinal.omega0_pos)) hq
      have hle : (ω : Ordinal.{0}) ^ (j : Ordinal.{0}) ≤
          (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) := by
        rw [hq]
        exact Ordinal.le_mul_left _ hq_pos
      have hlt : (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) <
          (ω : Ordinal.{0}) ^ (j : Ordinal.{0}) := by
        have hstep : ∀ d : ℕ, (ω : Ordinal.{0}) ^ (d : Ordinal.{0}) <
            (ω : Ordinal.{0}) ^ ((d + 1 : ℕ) : Ordinal.{0}) := fun d ↦ by
          rw [Nat.cast_succ, Ordinal.opow_add_one]
          have := (mul_lt_mul_iff_right₀ (Ordinal.opow_pos (d : Ordinal.{0}) Ordinal.omega0_pos)).2
            Ordinal.one_lt_omega0
          simpa only [mul_one] using this
        exact strictMono_nat_of_lt_succ hstep hkj
      exact not_lt_of_ge hle hlt
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := (homeomorph_mem_cbIter_univ e n _).2 (he ▸ hmem n)
      exact hnotmem m n hlt h1
    · have h1 := (homeomorph_mem_cbIter_univ e m _).1 (hmem m)
      rw [he] at h1
      exact hnotmem n m hgt h1
  have : Finite ℕ := Finite.of_injective seq hinj
  exact not_finite ℕ

end OmegaOneDoubledLimits

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.SymmetricFan
section _Consolidated_005

/-!
# A symmetrizable fan failing the fourth diagonal selection property

Each row converges to infinitely many intermediate points and these points
converge to the apex. Every open neighbourhood of the apex therefore contains
a tail of each row, although it may omit one point from every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SymmetricFan

/-- The apex, intermediate points and isolated row points. -/
inductive Point
  | apex
  | bridge (i j : ℕ)
  | row (i k : ℕ)


open Point

instance : Countable Point := by
  let f : Point → Option (Bool × ℕ × ℕ)
    | apex => none
    | bridge i j => some (false, i, j)
    | row i k => some (true, i, k)
  have hi : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hi.countable

instance : Nontrivial Point := ⟨apex, row 0 0, by simp⟩

/-- A link at level $n$ either meets the apex or joins two points in the same row. -/
def Link (n : ℕ) : Point → Point → Prop
  | apex, bridge _ j | bridge _ j, apex => n ≤ j
  | bridge i _, row l k | row l k, bridge i _ => i = l ∧ n ≤ k
  | _, _ => False

/-- The diagonal together with all neighbours linked at this level. -/
def ball (n : ℕ) (x : Point) := {y | x = y ∨ Link n x y}

private theorem mono (x : Point) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  rcases hy with rfl | hy
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> simp only [Link] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, ball n x ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h g x hx := by
    obtain ⟨n, hn⟩ := h x hx.1
    obtain ⟨m, hm⟩ := g x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left _ _)).trans hn)
      ((mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := h U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- These balls are symmetric, decreasing and separate points. -/
theorem symmetrizable : Develop.Symmetrizable Point := by
  refine ⟨ball, fun _ _ ↦ Or.inl rfl, ?_, mono, ?_, fun _ ↦ Iff.rfl⟩
  · intro n x y h
    rcases h with rfl | h
    · exact Or.inl rfl
    right
    cases x <;> cases y <;> exact h
  · intro x y h
    by_contra he
    have hs (n) : Link n x y := (h n).resolve_left he
    let index : Point → ℕ
      | apex => 0
      | bridge _ j | row _ j => j
    specialize hs (max (index x) (index y) + 1)
    cases x <;> cases y <;> simp only [Link, index] at hs <;> omega

private theorem tendsto (i : ℕ) : Tendsto (row i) atTop (𝓝 apex) := by
  rw [tendsto_def]
  intro U hu
  obtain ⟨V, hVU, ho, ha⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho apex ha
  obtain ⟨m, hm⟩ := ho (bridge i n) (hn (Or.inr (le_refl n)))
  exact eventually_atTop.2 ⟨m, fun _ hk ↦ hVU (hm (Or.inr ⟨rfl, hk⟩))⟩

private def avoid (d : ℕ → ℕ) : Set Point := {x | ∀ i, x ≠ row i (d i)}

private theorem open_avoid (d : ℕ → ℕ) : IsOpen (avoid d) := by
  intro x hx
  cases x with
  | apex =>
    refine ⟨0, fun y hy i he ↦ ?_⟩
    subst y
    simp only [ball, Link, zero_le, and_true, mem_ofPred_eq, reduceCtorEq, or_self] at hy
  | bridge i j =>
    refine ⟨d i + 1, fun y hy l he ↦ ?_⟩
    subst y
    simp only [ball, mem_ofPred_eq, Link] at hy
    grind
  | row i k =>
    refine ⟨k+1, fun y hy l he ↦ ?_⟩
    subst y
    exact hx l (hy.resolve_right (by simp [Link]))

/-- No set meeting infinitely many rows converges to the apex. -/
theorem not_alphaFour : ¬Alpha.Space .four Point := by
  refine Alpha.not_four_of_fan apex row (fun _ _ _ _ h ↦ by simpa using h)
    tendsto fun d ↦ ?_
  exact ⟨_, (open_avoid d).mem_nhds (show apex ∈ avoid d from fun i ↦ by simp),
    fun n h ↦ h n rfl⟩

end TopologyByExample.SymmetricFan

end
end _Consolidated_005
