/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Line
public import TopologyByExample.Spaces.WindowCone.Basic
public import TopologyByExample.Spaces.WindowCone.Separation
public import TopologyByExample.Spaces.WindowCone.Cover
public import TopologyByExample.Spaces.WindowCone.Cozero
public import TopologyByExample.Spaces.WindowCone.Dimension
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.UniformConeCovering

/-!
# A cone with open windows over an Aronszajn continuum

Retaining the interiors of the blocks at the top gives an uncountable
closed discrete set. The countable gaps property of the base allows
disjoint expansions even when a closed discrete set also has points
below the top.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Filter Topology

namespace TopologyByExample.WindowCone.Concrete

instance : Nonempty (Space W) :=
  ⟨⟨UniformCone.apex, Or.inl (show (0 : ℝ) < 1 from zero_lt_one)⟩⟩

theorem firstCountable : FirstCountableTopology (Space W) := WindowCone.firstCountable

theorem hausdorff : T2Space (Space W) := WindowCone.hausdorff

theorem locallyCompact : LocallyCompactSpace (Space W) := WindowCone.locallyCompact windows

theorem locallyConnected : LocallyConnectedSpace (Space W) := by
  have : LocallyConnectedSpace Line := locallyConnectedSpace_of_orderTopology
  exact WindowCone.locallyConnected windows

theorem contractible : ContractibleSpace (Space W) := WindowCone.contractible

theorem cardinal : #(Space W) ≤ 𝔠 := by
  have : CompactSpace (UniformCone Line) := UniformCone.compactSpace
  have : FirstCountableTopology (UniformCone Line) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  exact (mk_subtype_le _).trans CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weaklyLindelof : WeaklyLindelofSpace (Space W) := WindowCone.weaklyLindelof

theorem not_countableExtent :
    ¬ (∀ s : Set (Space W), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) :=
  WindowCone.not_countableExtent windows

theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace (Space W) :=
  WindowCone.collectionwiseHausdorff windows line_gaps

theorem cozero : CozeroComplementedSpace (Space W) := WindowCone.cozero line_gaps W

theorem metacompact : MetacompactSpace (Space W) := WindowCone.metacompact windows

theorem countableDimensional : CountableDimensionalSpace (Space W) :=
  WindowCone.countableDimensional W

theorem finiteDimensional : FiniteDimensionalSpace (Space W) := by
  have : GeneralizedOrderedSpace Line :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact WindowCone.finiteDimensional windows.open_union

/-- The Aronszajn continuum cannot be locally path-connected, because every point would have an
open interval covered by a continuous path from `[0, 1]` and hence meeting only countably many
disjoint open windows; compactness then contradicts uncountability of `ω₁`. -/
private theorem line_not_locallyPathConnected : ¬ LocallyPathConnectedSpace Line := by
  intro hLPC
  have hpoint : ∀ x : Line, ∃ V : Set Line, IsOpen V ∧ x ∈ V ∧
      {i : OmegaOne | (V ∩ windows.piece i).Nonempty}.Countable := by
    intro x
    obtain ⟨U, ⟨hnhds, hUpc⟩, -⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp Filter.univ_mem
    have hUx : x ∈ U := mem_of_mem_nhds hnhds
    have hcov : ∃ (V : Set Line) (a b : Line),
        IsOpen V ∧ x ∈ V ∧ a ∈ U ∧ b ∈ U ∧ V ⊆ Set.Icc a b := by
      by_cases hbot : ∃ a, a < x
      · obtain ⟨a₀, ha₀⟩ := hbot
        by_cases htop : ∃ b, x < b
        · obtain ⟨b₀, hb₀⟩ := htop
          obtain ⟨a, b, ⟨ha, hb⟩, hab⟩ :=
            (mem_nhds_iff_exists_Ioo_subset' ⟨a₀, ha₀⟩ ⟨b₀, hb₀⟩).mp hnhds
          obtain ⟨a', ha'₁, ha'₂⟩ := exists_between ha
          obtain ⟨b', hb'₁, hb'₂⟩ := exists_between hb
          exact ⟨Set.Ioo a' b', a', b', isOpen_Ioo, ⟨ha'₂, hb'₁⟩,
            hab ⟨ha'₁, ha'₂.trans hb⟩, hab ⟨ha.trans hb'₁, hb'₂⟩, Set.Ioo_subset_Icc_self⟩
        · have hxt : x = ⊤ := le_antisymm le_top (le_of_not_gt fun h ↦ htop ⟨⊤, h⟩)
          have : Nontrivial Line := ⟨a₀, x, ha₀.ne⟩
          obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.mp (hxt ▸ hnhds)
          obtain ⟨a', ha'₁, ha'₂⟩ := exists_between ha
          refine ⟨Set.Ioi a', a', ⊤, isOpen_Ioi, hxt ▸ ha'₂, hsub ha'₁, hxt ▸ hUx, ?_⟩
          intro y hy
          exact ⟨hy.le, le_top⟩
      · have hxb : x = ⊥ := le_antisymm (le_of_not_gt fun h ↦ hbot ⟨⊥, h⟩) bot_le
        have htop : ∃ b : Line, ⊥ < b := by
          obtain ⟨i⟩ := (inferInstance : Nonempty OmegaOne)
          obtain ⟨y, hy⟩ := windows.nonempty i
          by_cases h : (⊥ : Line) < y
          · exact ⟨y, h⟩
          · have hyb : y = ⊥ := le_antisymm (not_lt.mp h) bot_le
            obtain ⟨z, hz, _⟩ : ∃ z : Line, z ≠ ⊥ ∧ True := by
              obtain ⟨j, hj⟩ := exists_ne i
              obtain ⟨z, hz⟩ := windows.nonempty j
              exact ⟨z, fun hzb ↦ Set.disjoint_left.mp (windows.disjoint hj.symm)
                (hyb ▸ hy) (hzb ▸ hz), trivial⟩
            exact ⟨z, bot_lt_iff_ne_bot.mpr hz⟩
        obtain ⟨b₀, hb₀⟩ := htop
        have : Nontrivial Line := ⟨⊥, b₀, hb₀.ne⟩
        obtain ⟨b, hb, hsub⟩ := nhds_bot_basis.mem_iff.mp (hxb ▸ hnhds)
        obtain ⟨b', hb'₁, hb'₂⟩ := exists_between hb
        refine ⟨Set.Iio b', ⊥, b', isOpen_Iio, hxb ▸ hb'₁, hxb ▸ hUx, hsub hb'₂, ?_⟩
        intro y hy
        exact ⟨bot_le, hy.le⟩
    obtain ⟨V, a, b, hVo, hxV, haU, hbU, hVsub⟩ := hcov
    obtain ⟨γ, hγ⟩ := hUpc.joinedIn a haU b hbU
    have hIcc : Set.Icc a b ⊆ Set.range γ := by
      have hconn : IsPreconnected (Set.range γ) :=
        Set.image_univ ▸ isPreconnected_univ.image γ γ.continuous.continuousOn
      simpa only [Path.source, Path.target] using
        hconn.Icc_subset ⟨0, Path.source γ⟩ ⟨1, Path.target γ⟩
    refine ⟨V, hVo, hxV, ?_⟩
    let S : Set OmegaOne := {i | (V ∩ windows.piece i).Nonempty}
    have hdisj : Pairwise (fun i j : S ↦
        Disjoint (γ ⁻¹' (V ∩ windows.piece i.val)) (γ ⁻¹' (V ∩ windows.piece j.val))) := by
      intro i j hij
      refine Set.disjoint_left.mpr fun t hti htj ↦ ?_
      exact Set.disjoint_left.mp (windows.disjoint (Subtype.coe_ne_coe.mpr hij)) hti.2 htj.2
    have hopen : ∀ i : S, IsOpen (γ ⁻¹' (V ∩ windows.piece i.val)) :=
      fun i ↦ (hVo.inter (windows.isOpen i.val)).preimage γ.continuous
    have hne : ∀ i : S, (γ ⁻¹' (V ∩ windows.piece i.val)).Nonempty := by
      intro i
      obtain ⟨y, hyV, hyW⟩ := i.property
      obtain ⟨t, rfl⟩ := hIcc (hVsub hyV)
      exact ⟨t, hyV, hyW⟩
    have : Countable S := hdisj.countable_of_isOpen_disjoint hopen hne
    exact Set.countable_coe_iff.mp this
  choose V hVo hxV hVcnt using hpoint
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover V hVo
    (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, hxV x⟩)
  have hAll : (Set.univ : Set OmegaOne) ⊆
      ⋃ x ∈ F, {i : OmegaOne | (V x ∩ windows.piece i).Nonempty} := by
    intro i _
    obtain ⟨y, hy⟩ := windows.nonempty i
    obtain ⟨x, hxF, hyV⟩ := Set.mem_iUnion₂.mp (hFcov (Set.mem_univ y))
    exact Set.mem_iUnion₂.mpr ⟨x, hxF, y, hyV, hy⟩
  have hcnt : (Set.univ : Set OmegaOne).Countable :=
    (F.countable_toSet.biUnion fun x _ ↦ hVcnt x).mono hAll
  have : Countable OmegaOne := Set.countable_univ_iff.mp hcnt
  exact not_countable this

/-- The cone with open windows over an Aronszajn continuum is not locally path-connected,
because its open mid-height cylinder `Line × (0, 1)` reflects local path-connectedness to `Line`. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace (Space W) := by
  intro hLPC
  apply line_not_locallyPathConnected
  let f : Line × Set.Ioo (0 : ℝ) 1 → Space W := fun p ↦
    ⟨UniformCone.of (p.1, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩), Or.inl p.2.property.2⟩
  have hf_open : IsOpenEmbedding f := by
    let g : Line × Set.Ioo (0 : ℝ) 1 → Line × ConeHeight := fun p ↦
      (p.1, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
    have hg : IsOpenEmbedding g := by
      have hIoo : IsOpenEmbedding (fun t : Set.Ioo (0 : ℝ) 1 ↦
          (⟨t.val, t.property.1, t.property.2.le⟩ : ConeHeight)) := by
        refine ⟨⟨?_, ?_⟩, ?_⟩
        · exact IsInducing.subtypeVal.of_comp_iff.mp IsInducing.subtypeVal
        · intro a b hab
          exact Subtype.ext (congrArg (Subtype.val : ConeHeight → ℝ) hab)
        · have hr : Set.range (fun t : Set.Ioo (0 : ℝ) 1 ↦
              (⟨t.val, t.property.1, t.property.2.le⟩ : ConeHeight)) =
              {t : ConeHeight | t.val < 1} := by
            ext t
            constructor
            · rintro ⟨s, rfl⟩; exact s.property.2
            · intro ht; exact ⟨⟨t.val, t.property.1, ht⟩, rfl⟩
          rw [hr]
          exact isOpen_lt continuous_subtypeVal continuous_const
      exact IsOpenEmbedding.id.prodMap hIoo
    have hcomp : IsOpenEmbedding (UniformCone.of ∘ g) := UniformCone.isOpenEmbedding_of.comp hg
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · exact IsInducing.subtypeVal.of_comp_iff.mp hcomp.isInducing
    · exact fun a b hab ↦ hcomp.injective (congrArg Subtype.val hab)
    · have hr : Set.range f = Subtype.val ⁻¹' Set.range (UniformCone.of ∘ g) := by
        ext z
        constructor
        · rintro ⟨p, rfl⟩; exact ⟨p, rfl⟩
        · rintro ⟨p, hp⟩; exact ⟨p, Subtype.ext hp⟩
      rw [hr]
      exact hcomp.isOpen_range.preimage continuous_subtypeVal
  have : LocallyPathConnectedSpace (Line × Set.Ioo (0 : ℝ) 1) :=
    hf_open.locallyPathConnectedSpace
  refine ⟨fun x ↦ ?_⟩
  let t₀ : Set.Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  refine Filter.hasBasis_iff.mpr fun s ↦ ?_
  constructor
  · intro hs
    have hpre : Prod.fst ⁻¹' s ∈ 𝓝 (x, t₀) := continuous_fst.continuousAt.preimage_mem_nhds hs
    obtain ⟨U, ⟨hU_nhds, hUpc⟩, hUsub⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis (x, t₀)).mem_iff.mp hpre
    refine ⟨Prod.fst '' U, ⟨isOpenMap_fst.image_mem_nhds hU_nhds,
      hUpc.image continuous_fst⟩, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    exact hUsub hp
  · rintro ⟨U, ⟨hU_nhds, -⟩, hUsub⟩
    exact Filter.mem_of_superset hU_nhds hUsub

end TopologyByExample.WindowCone.Concrete
