/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeOfCopiesTransfers
public import TopologyByExample.Theorems.StrongFanProducts
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.LevelConeTransfers
import TopologyByExample.Theorems.ProductCovering
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TinyBundle003
import TopologyByExample.Theorems.TinyBundle008
import TopologyByExample.Theorems.TinyBundle027

/-!
# Further properties of wedges of copies

Pseudocompactness, σ-locally finite bases, and the covering properties and the Fréchet–Urysohn
property under assumptions on the space of indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L] {x₀ : X}

/-- Pseudocompactness passes to continuous images. -/
theorem pseudocompactSpace_of_surjective {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [hY : PseudocompactSpace Y] {f : Y → Z} (hf : Continuous f) (hs : Function.Surjective f) :
    PseudocompactSpace Z := by
  refine ⟨fun g ↦ ?_⟩
  have := hY.bddAbove_and_bddBelow_range (g.comp ⟨f, hf⟩)
  have he : range (g.comp ⟨f, hf⟩) = range g := hs.range_comp g
  rwa [he] at this

/-- If the wedge is pseudocompact and some continuous function on `X` is not constant, then `L` is
pseudocompact. -/
theorem pseudocompactSpace_right [T1Space X] [hW : PseudocompactSpace (Copies {x₀} L)]
    (hX : ¬StronglyConnectedSpace X) : PseudocompactSpace L := by
  obtain ⟨f, x, hx⟩ : ∃ (f : C(X, ℝ)) (x : X), f x ≠ f x₀ := by
    by_contra! h
    exact hX ⟨fun f x y ↦ (h f x).trans (h f y).symm⟩
  let c := |f x - f x₀| / 2
  have hc : 0 < c := by
    have := abs_pos.2 (sub_ne_zero.2 hx)
    positivity
  let u : X → ℝ := fun y ↦ max (|f y - f x₀| - c) 0
  have hu : Continuous u := by fun_prop
  have hux : u x = c := by
    have : |f x - f x₀| - c = c := by simp only [c]; ring
    simp only [u, this]
    exact max_eq_left hc.le
  have hu₀ : ∀ᶠ y in 𝓝 x₀, u y = 0 := by
    have : Tendsto (fun y ↦ |f y - f x₀|) (𝓝 x₀) (𝓝 0) := by
      have h : Continuous fun y ↦ |f y - f x₀| := by fun_prop
      simpa using h.tendsto x₀
    filter_upwards [this.eventually (gt_mem_nhds hc)] with y hy
    exact max_eq_right (by linarith)
  refine ⟨fun g ↦ ?_⟩
  let F : Copies {x₀} L → ℝ := Quotient.lift (fun p : X × L ↦ u p.1 * g p.2) (by
    rintro p q (rfl | ⟨h, h'⟩)
    · rfl
    · have h1 : p.1 = x₀ := h
      have h2 : q.1 = x₀ := h'
      simp [h1, h2, hu₀.self_of_nhds])
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun z ↦ ?_
    rcases vertex_or z with hz | ⟨p, rfl⟩
    · refine ContinuousAt.congr (f := fun _ ↦ 0) continuousAt_const ?_
      rw [EventuallyEq, nhds_vertex hz]
      filter_upwards [preimage_mem_comap hu₀] with w hw
      obtain ⟨p, rfl⟩ := mk_surjective _ w
      have hp : u p.1 = 0 := hw
      change 0 = u p.1 * g p.2
      rw [hp, zero_mul]
    · refine isOpenEmbedding_of.continuousAt_iff.1 ?_
      have : Continuous fun q : Off x₀ L ↦ u q.val.1 * g q.val.2 := by fun_prop
      exact this.continuousAt
  obtain ⟨⟨M, hM⟩, N, hN⟩ := hW.bddAbove_and_bddBelow_range ⟨F, hF⟩
  have hv (l : L) : F (mk _ (x, l)) = c * g l := by
    change u x * g l = _
    rw [hux]
  refine ⟨⟨M / c, forall_mem_range.2 fun l ↦ ?_⟩, N / c, forall_mem_range.2 fun l ↦ ?_⟩
  · rw [le_div_iff₀ hc, mul_comm, ← hv]
    exact hM ⟨mk _ (x, l), rfl⟩
  · rw [div_le_iff₀ hc, mul_comm, ← hv]
    exact hN ⟨mk _ (x, l), rfl⟩

theorem sigmaLocallyFiniteBase [T2Space X] [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase L] :
    SigmaLocallyFiniteBase (Copies {x₀} L) := by
  have : SigmaLocallyFiniteBase (X × L) := sigmaLocallyFiniteBase_prod
  have : SigmaLocallyFiniteBase (Off x₀ L) :=
    sigmaLocallyFiniteBase_of_isInducing IsEmbedding.subtypeVal.isInducing
  obtain ⟨B, hB, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Off x₀ L)
  obtain ⟨V, hV⟩ := (𝓝 x₀).exists_antitone_basis
  let T (n : ℕ) : Set (Copies {x₀} L) := proj x₀ ⁻¹' interior (V n)
  have hT (n) : IsOpen (T n) := isOpen_interior.preimage continuous_proj
  have hVn (n) : x₀ ∈ interior (V n) :=
    mem_interior_iff_mem_nhds.2 (hV.toHasBasis.mem_of_mem trivial)
  let low (m : ℕ) : Set (Off x₀ L) := {p | p.val.1 ∉ closure (interior (V m))}
  have hlow (m) : IsOpen (low m) :=
    isClosed_closure.isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)
  let C (n : ℕ) : Set (Set (Copies {x₀} L)) :=
    insert (T n.unpair.1) ((fun b ↦ of '' (b ∩ low n.unpair.2)) '' B n.unpair.1)
  refine ⟨C, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun n ↦ ?_⟩
  · intro s hs
    obtain ⟨n, rfl | ⟨b, hb, rfl⟩⟩ := mem_iUnion.1 hs
    · exact hT _
    · exact isOpenEmbedding_of.isOpenMap _ ((hB.isOpen (mem_iUnion.2 ⟨_, hb⟩)).inter (hlow _))
  · intro z U hz hU
    rcases vertex_or z with hz' | ⟨p, rfl⟩
    · obtain ⟨W, hW, hWU⟩ := (mem_nhds_vertex hz').1 (hU.mem_nhds hz)
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 hW
      refine ⟨_, mem_iUnion.2 ⟨Nat.pair n 0, .inl rfl⟩, ?_, ?_⟩
      · exact (congrArg (· ∈ interior (V _)) hz').mpr (hVn _)
      · refine Subset.trans (preimage_mono ?_) hWU
        simpa using interior_subset.trans hn
    · obtain ⟨b, hb, hpb, hbU⟩ := hB.exists_subset_of_mem_open
        (show p ∈ of ⁻¹' U from hz) (hU.preimage isOpenEmbedding_of.continuous)
      obtain ⟨n, hb⟩ := mem_iUnion.1 hb
      obtain ⟨m, hm⟩ : ∃ m, p ∈ low m := by
        obtain ⟨S, S', hS, hS', hpS, hxS, hd⟩ := t2_separation p.property
        obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.1 (hS'.mem_nhds hxS)
        refine ⟨m, fun h ↦ ?_⟩
        exact Set.disjoint_left.1 (hd.closure_right hS) hpS
          (closure_mono (interior_subset.trans hm) h)
      refine ⟨of '' (b ∩ low m), mem_iUnion.2 ⟨Nat.pair n m, .inr ⟨b, ?_, ?_⟩⟩,
        mem_image_of_mem _ ⟨hpb, hm⟩, image_subset_iff.2 (inter_subset_left.trans hbU)⟩
      · simpa using hb
      · simp
  · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
    rcases vertex_or z with hz | ⟨p, rfl⟩
    · refine ⟨_, (hT n.unpair.2).mem_nhds ((congrArg (· ∈ interior (V _)) hz).mpr (hVn _)),
        (finite_singleton (T n.unpair.1)).subset ?_⟩
      rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
      · rfl
      · obtain ⟨q, hq, rfl⟩ := hw
        exact absurd (subset_closure (show q.val.1 ∈ interior (V _) from hw')) hq.2
    · obtain ⟨W, hW, hWf⟩ := locallyFinite_subtype_iff.1 (hf n.unpair.1) p
      refine ⟨_, isOpenEmbedding_of.image_mem_nhds.2 hW,
        ((hWf.image fun b ↦ of '' (b ∩ low n.unpair.2)).insert (T n.unpair.1)).subset ?_⟩
      rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
      · exact .inl rfl
      · obtain ⟨q, hq, rfl⟩ := hw
        exact .inr ⟨b, ⟨hb, q, hq.1, of_injective.mem_set_image.1 hw'⟩, rfl⟩

end Copies

namespace WedgeOfCopies

universe u v

variable {X : Type u} {L : Type v} [TopologicalSpace X] [TopologicalSpace L]

omit [TopologicalSpace L] in
instance nonempty [Nonempty X] [Nonempty L] : Nonempty (WedgeOfCopies X L) :=
  ⟨Copies.mk _ (Classical.arbitrary X, Classical.arbitrary L)⟩

omit [TopologicalSpace L] in
theorem nontrivial [Nontrivial X] [Nonempty L] : Nontrivial (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact (Copies.proj_surjective (x₀ := basePoint X) (L := L)).nontrivial

/-! ### Pseudocompactness -/

theorem pseudocompactSpace_left [Nonempty X] [Nonempty L]
    [PseudocompactSpace (WedgeOfCopies X L)] : PseudocompactSpace X := by
  revert ‹PseudocompactSpace (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.pseudocompactSpace_of_surjective (Copies.continuous_proj (x₀ := basePoint X))
    (Copies.proj_surjective (L := L))

theorem pseudocompactSpace_right [Nonempty X] [T1Space X]
    [PseudocompactSpace (WedgeOfCopies X L)] (hX : ¬StronglyConnectedSpace X) :
    PseudocompactSpace L := by
  revert ‹PseudocompactSpace (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.pseudocompactSpace_right (x₀ := basePoint X) hX

theorem pseudocompactSpace_of_prod [Nonempty X] [PseudocompactSpace (X × L)] :
    PseudocompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.pseudocompactSpace_of_surjective (Copies.continuous_mk _) (Copies.mk_surjective _)

theorem pseudocompactSpace_of_seqCompact_right [Nonempty X] [PseudocompactSpace X]
    [SeqCompactSpace L] : PseudocompactSpace (WedgeOfCopies X L) :=
  have : PseudocompactSpace (X × L) := ProductFactors.pseudocompactSpace_prod
  pseudocompactSpace_of_prod

theorem pseudocompactSpace_of_seqCompact_left [Nonempty X] [SeqCompactSpace X]
    [PseudocompactSpace L] : PseudocompactSpace (WedgeOfCopies X L) :=
  have : PseudocompactSpace (X × L) := ProductFactors.pseudocompactSpace_prod'
  pseudocompactSpace_of_prod

theorem pseudocompactSpace_of_compact_right [Nonempty X] [PseudocompactSpace X]
    [CompactSpace L] : PseudocompactSpace (WedgeOfCopies X L) :=
  have : PseudocompactSpace (X × L) := PseudocompactSpace.prod_of_compactSpace
  pseudocompactSpace_of_prod

theorem pseudocompactSpace_of_compact_left [Nonempty X] [CompactSpace X]
    [PseudocompactSpace L] : PseudocompactSpace (WedgeOfCopies X L) :=
  have : PseudocompactSpace (L × X) := PseudocompactSpace.prod_of_compactSpace
  have : PseudocompactSpace (X × L) :=
    Copies.pseudocompactSpace_of_surjective continuous_swap Prod.swap_surjective
  pseudocompactSpace_of_prod

/-! ### Bases -/

theorem sigmaLocallyFiniteBase_iff [Nontrivial X] [Nonempty L] [T2Space X] :
    SigmaLocallyFiniteBase (WedgeOfCopies X L) ↔
      SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase L := by
  refine ⟨fun _ ↦ sigmaLocallyFiniteBase_factors, fun ⟨_, _⟩ ↦ ?_⟩
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.sigmaLocallyFiniteBase

/-- The wedge is a Fréchet–Urysohn space if both spaces are, and one of them is first countable and
the other has countable strong fan tightness. -/
theorem frechetUrysohnSpace_right [Nonempty X] [T1Space X] [FrechetUrysohnSpace X]
    (hX : FanTightness CoverGames.Size.one X) [FirstCountableTopology L] :
    FrechetUrysohnSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have := FanTightness.frechetUrysohnSpace_prod_left (X := L) (Y := X) hX
  have : FrechetUrysohnSpace (Copies.Off (basePoint X) L) :=
    IsEmbedding.subtypeVal.isInducing.frechetUrysohnSpace
  exact Copies.frechetUrysohnSpace_of_off

theorem frechetUrysohnSpace_left [Nonempty X] [T1Space X] [FirstCountableTopology X]
    [FrechetUrysohnSpace L] (hL : FanTightness CoverGames.Size.one L) :
    FrechetUrysohnSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have := FanTightness.frechetUrysohnSpace_prod_right (X := X) (Y := L) hL
  have : FrechetUrysohnSpace (Copies.Off (basePoint X) L) :=
    IsEmbedding.subtypeVal.isInducing.frechetUrysohnSpace
  exact Copies.frechetUrysohnSpace_of_off

/-! ### Covering properties -/

section Covering

variable [Nonempty X] [Nonempty L] [T1Space X]

theorem metacompactSpace_of_prod [MetacompactSpace (X × L)] :
    MetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_prod [CountablyMetacompactSpace (X × L)] :
    CountablyMetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.countablyMetacompactSpace_of_prod

theorem metacompactSpace_of_locallyCompact_right [MetacompactSpace X] [T2Space L]
    [SigmaCompactSpace L] [WeaklyLocallyCompactSpace L] : MetacompactSpace (WedgeOfCopies X L) :=
  have : MetacompactSpace (X × L) := ProductCovering.metacompactSpace_prod
  metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_locallyCompact_right [CountablyMetacompactSpace X]
    [T2Space L] [SigmaCompactSpace L] [WeaklyLocallyCompactSpace L] :
    CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (X × L) := ProductCovering.countablyMetacompactSpace_prod
  countablyMetacompactSpace_of_prod

theorem metacompactSpace_of_locallyCompact_left [T2Space X] [SigmaCompactSpace X]
    [WeaklyLocallyCompactSpace X] [MetacompactSpace L] : MetacompactSpace (WedgeOfCopies X L) :=
  have : MetacompactSpace (L × X) := ProductCovering.metacompactSpace_prod
  have : MetacompactSpace (X × L) := (Homeomorph.prodComm X L).isClosedEmbedding.metacompactSpace
  metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_locallyCompact_left [T2Space X] [SigmaCompactSpace X]
    [WeaklyLocallyCompactSpace X] [CountablyMetacompactSpace L] :
    CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (L × X) := ProductCovering.countablyMetacompactSpace_prod
  have : CountablyMetacompactSpace (X × L) :=
    (Homeomorph.prodComm X L).isClosedEmbedding.countablyMetacompactSpace
  countablyMetacompactSpace_of_prod

theorem metacompactSpace_of_discrete_right [MetacompactSpace X] [DiscreteTopology L] :
    MetacompactSpace (WedgeOfCopies X L) :=
  have : MetacompactSpace (X × L) := metacompactSpace_prod_of_pointFinite_nhds
    (O := fun l ↦ {l}) (fun _ ↦ ⟨isOpen_discrete _, rfl⟩) fun l ↦
      (finite_singleton l).subset fun _ h ↦ h.symm
  metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_discrete_right [CountablyMetacompactSpace X]
    [DiscreteTopology L] : CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (X × L) := countablyMetacompactSpace_prod_of_pointFinite_nhds
    (O := fun l ↦ {l}) (fun _ ↦ ⟨isOpen_discrete _, rfl⟩) fun l ↦
      (finite_singleton l).subset fun _ h ↦ h.symm
  countablyMetacompactSpace_of_prod

theorem countablyMetacompactSpace_of_compact_right [CountablyMetacompactSpace X]
    [CompactSpace L] : CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (X × L) := countablyMetacompactSpace_prod_compact
  countablyMetacompactSpace_of_prod

theorem countablyMetacompactSpace_of_compact_left [CompactSpace X]
    [CountablyMetacompactSpace L] : CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (L × X) := countablyMetacompactSpace_prod_compact
  have : CountablyMetacompactSpace (X × L) :=
    (Homeomorph.prodComm X L).isClosedEmbedding.countablyMetacompactSpace
  countablyMetacompactSpace_of_prod

theorem countablyMetacompactSpace_of_countablyCompact_right [SequentialSpace X]
    [CountablyMetacompactSpace X] [CountablyCompactSpace L] :
    CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (X × L) :=
    ProductCovering.countablyMetacompactSpace_prod_of_countablyCompactSpace
  countablyMetacompactSpace_of_prod

theorem countablyMetacompactSpace_of_countablyCompact_left [CountablyCompactSpace X]
    [SequentialSpace L] [CountablyMetacompactSpace L] :
    CountablyMetacompactSpace (WedgeOfCopies X L) :=
  have : CountablyMetacompactSpace (L × X) :=
    ProductCovering.countablyMetacompactSpace_prod_of_countablyCompactSpace
  have : CountablyMetacompactSpace (X × L) :=
    (Homeomorph.prodComm X L).isClosedEmbedding.countablyMetacompactSpace
  countablyMetacompactSpace_of_prod

end Covering

end WedgeOfCopies

end TopologyByExample
