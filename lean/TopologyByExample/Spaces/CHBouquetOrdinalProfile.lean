/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Baire.CompleteMetrizable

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
      ext z; simp [bulkEmb]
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
        ext w; simp [S, bulkEmb]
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
