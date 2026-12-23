/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Branches
public import TopologyByExample.Theorems.CantorTree.Complete
public import TopologyByExample.Theorems.CantorTree.Curve
public import TopologyByExample.Theorems.CantorTree.Profiles
public import TopologyByExample.Theorems.CantorTree.Recursion
public import TopologyByExample.Theorems.CantorTree.Tree
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Two metric biconnected spaces without a dispersion point

The planar carrier is separable and fails complete metrizability. The complete metric
amalgam uses the carrier to control intersections and is nonseparable.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MetricZFC
open TopologicalSpace Conj5Carrier

/-- The two colouring requirements and all Baire requirements are realised on one transversal
in the plane. -/
theorem exists_plan : ∃ p : Plan, ComposantIndependent p.points ∧ BaireSpace p.points := by
  obtain ⟨D, ⟨T⟩⟩ := exists_tree
  obtain ⟨S⟩ := scheme_of_branches T T.hasBranches
  exact S.exists_plan

/-- A fixed choice of the planar carrier and its countable core. -/
def plan : Plan := exists_plan.choose

/-- The subspace of the bucket-handle continuum selected by the Cantor tree. -/
abbrev Planar := ↥plan.points

instance : Nontrivial Planar := plan.nontrivial

instance : BiconnectedSpace Planar := plan.biconnectedSpace

instance : WidelyConnectedSpace Planar := plan.widelyConnectedSpace exists_plan.choose_spec.1

instance : BaireSpace Planar := exists_plan.choose_spec.2

/-- The planar space has no dispersion point. -/
theorem planar_no_dispersion : ¬HasDispersionPoint Planar :=
  plan.not_hasDispersionPoint exists_plan.choose_spec.1

/-- There is no compatible complete metric on the planar space. -/
theorem planar_not_complete : ¬IsCompletelyMetrizableSpace Planar :=
  plan.not_isCompletelyMetrizableSpace exists_plan.choose_spec.1

/-- The complete metric amalgam of the thin pieces parametrised over the carrier. -/
abbrev Amalgam := Complete.Space plan

instance : BiconnectedSpace Amalgam := (Complete.biconnected_no_dispersion plan).1

/-- The complete metric amalgam has no dispersion point. -/
theorem amalgam_no_dispersion : ¬HasDispersionPoint Amalgam :=
  (Complete.biconnected_no_dispersion plan).2

/-- There are uncountably many disjoint nonempty open parts of pieces. -/
theorem amalgam_not_separable : ¬SeparableSpace Amalgam :=
  Complete.not_separableSpace plan

/-- The complete metric amalgam is not homogeneous: a non-core point lies in the separable open
bulk of its single piece, whereas every neighbourhood of a core port meets uncountably many
disjoint open piece bulks. -/
theorem amalgam_not_homogeneous : ¬HomogeneousSpace Amalgam := by
  intro hHom
  let d := Conj5ThinSeed.actualStripData
  let Q : Complete.Index plan d := Classical.choice (Complete.nonempty_index plan d)
  let e := Complete.port plan
  let he := Complete.isometry_port plan
  let i₀ : Complete.Copies plan := (Q, (0 : ℝ))
  obtain ⟨x₀, hx₀⟩ := d.exists_nonport
  let u₀ : Amalgam := MetricAmalgam.ofPiece e he i₀ (Conj5CompletePieces.inclusion Q x₀)
  let b₀ : Set Amalgam :=
    Set.range (MetricAmalgam.ofPiece e he i₀) \ Set.range (MetricAmalgam.core e he)
  have hb₀_open : IsOpen b₀ := MetricAmalgam.isOpen_bulk e he i₀
  have hu₀_mem : u₀ ∈ b₀ := by
    refine ⟨Set.mem_range_self _, ?_⟩
    rintro ⟨k, hk⟩
    rw [MetricAmalgam.core_eq_ofPiece e he i₀ k] at hk
    exact Conj5CompletePieces.inclusion_notMem_range_port Q hx₀
      ⟨k, (MetricAmalgam.isometry_ofPiece e he i₀).injective hk⟩
  -- Every piece bulk `b₀` is contained in the separable image of `d.Space`.
  have hb₀_sub : b₀ ⊆
      Set.range (MetricAmalgam.ofPiece e he i₀ ∘ Conj5CompletePieces.inclusion Q) := by
    rintro z ⟨⟨y, rfl⟩, hz⟩
    rcases y with ⟨y⟩
    cases y with
    | inl y' =>
      refine ⟨(Conj5CompletePieces.normalizedHomeomorph Q) y', ?_⟩
      change MetricAmalgam.ofPiece e he i₀ (Conj5CompletePieces.inclusion Q _) = _
      simp [Conj5CompletePieces.inclusion, MetricAmalgam.UnitSum.inl]
    | inr k =>
      exfalso
      apply hz
      refine ⟨⟨k.val.val⟩, ?_⟩
      rw [MetricAmalgam.core_eq_ofPiece e he i₀ ⟨k.val.val⟩]
      congr 1
      exact MetricAmalgam.Padding.port_notMem Q.labels (Conj5CompletePieces.normalizedPort Q)
        k.val.val k.val.property
  have hb₀_sep : IsSeparable b₀ := by
    let f : d.Space → Amalgam :=
      MetricAmalgam.ofPiece e he i₀ ∘ Conj5CompletePieces.inclusion Q
    have hcont : Continuous f :=
      (MetricAmalgam.isometry_ofPiece e he i₀).continuous.comp
        (Conj5CompletePieces.continuous_inclusion Q)
    have : SeparableSpace d.Space := inferInstance
    have hrange_sep : IsSeparable (Set.range f) := isSeparable_range hcont
    have : SeparableSpace (Set.range f) := hrange_sep.separableSpace
    have : SecondCountableTopology (Set.range f) := UniformSpace.secondCountable_of_separable _
    let inc : b₀ → Set.range f := fun z ↦ ⟨z.val, hb₀_sub z.property⟩
    have hinc_emb : Topology.IsInducing inc :=
      (Topology.IsInducing.subtypeVal.of_comp_iff.mp Topology.IsInducing.subtypeVal)
    have : SecondCountableTopology b₀ := hinc_emb.secondCountableTopology
    have : SeparableSpace b₀ := inferInstance
    simpa only [Subtype.range_coe] using
      isSeparable_range (continuous_subtypeVal : Continuous (Subtype.val : b₀ → Amalgam))
  -- Core point `k₀` coming from `d.boundaryPort 0`.
  have hmem : d.boundaryPort 0 ∈ Set.range Q.port := by
    rw [Q.range_port]
    exact Set.mem_range_self 0
  obtain ⟨l₀, hl₀⟩ := hmem
  let k₀ : Complete.Core plan := ⟨l₀.val⟩
  let c₀ : Amalgam := MetricAmalgam.core e he k₀
  obtain ⟨h, hh⟩ := hHom.out u₀ c₀
  let V : Set Amalgam := h '' b₀
  have hV_open : IsOpen V := h.isOpenMap _ hb₀_open
  have hc₀_mem : c₀ ∈ V := ⟨u₀, hu₀_mem, hh⟩
  have hV_sep : IsSeparable V := hb₀_sep.image h.continuous
  have hbulk_meet : ∀ r : ℝ, (V ∩ (Set.range (MetricAmalgam.ofPiece e he (Q, r)) \
      Set.range (MetricAmalgam.core e he))).Nonempty := by
    intro r
    let f : d.Space → Amalgam :=
      MetricAmalgam.ofPiece e he (Q, r) ∘ Conj5CompletePieces.inclusion Q
    have hf_cont : Continuous f :=
      (MetricAmalgam.isometry_ofPiece e he (Q, r)).continuous.comp
        (Conj5CompletePieces.continuous_inclusion Q)
    have hf_port : f (d.boundaryPort 0) = c₀ := by
      change MetricAmalgam.ofPiece e he (Q, r)
        (Conj5CompletePieces.inclusion Q (d.boundaryPort 0)) = _
      rw [← hl₀, ← Conj5CompletePieces.port_eq_inclusion Q l₀]
      exact (MetricAmalgam.core_eq_ofPiece e he (Q, r) k₀).symm
    have hpre_open : IsOpen (f ⁻¹' V) := hV_open.preimage hf_cont
    have hpre_ne : (f ⁻¹' V).Nonempty := ⟨d.boundaryPort 0, by simpa [hf_port] using hc₀_mem⟩
    have hdense : Dense {x : d.Space | x.val ∈ d.genericPoints ∅} :=
      d.dense_genericPoints_intermediate Set.countable_empty
        (fun p hp ↦ (d.genericPoints_subset hp).1) Set.Subset.rfl
    obtain ⟨x, hxgen, hxV⟩ := hdense.exists_mem_open hpre_open hpre_ne
    have hx_nonport : x ∉ Set.range d.boundaryPort := by
      rintro ⟨m, hm⟩
      have hcoord : d.coordinate (0, m) = x.val.1 :=
        congrArg (fun p : d.Space ↦ d.projection p) hm
      exact hxgen.2.2 (Or.inl ⟨(0, m), hcoord⟩)
    refine ⟨f x, hxV, Set.mem_range_self _, ?_⟩
    rintro ⟨k, hk⟩
    rw [MetricAmalgam.core_eq_ofPiece e he (Q, r) k] at hk
    exact Conj5CompletePieces.inclusion_notMem_range_port Q hx_nonport
      ⟨k, (MetricAmalgam.isometry_ofPiece e he (Q, r)).injective hk⟩
  have : SeparableSpace V := hV_sep.separableSpace
  let pieceV (r : ℝ) : Set V := Subtype.val ⁻¹'
    (Set.range (MetricAmalgam.ofPiece e he (Q, r)) \ Set.range (MetricAmalgam.core e he))
  have hdisjV : Pairwise (fun r s : ℝ ↦ Disjoint (pieceV r) (pieceV s)) := by
    intro r s hrs
    have hne : ((Q, r) : Complete.Copies plan) ≠ (Q, s) := fun h ↦ hrs (congrArg Prod.snd h)
    exact (MetricAmalgam.pairwise_disjoint_bulk e he hne).preimage Subtype.val
  have hopenV (r : ℝ) : IsOpen (pieceV r) :=
    (MetricAmalgam.isOpen_bulk e he (Q, r)).preimage continuous_subtypeVal
  have hneV (r : ℝ) : (pieceV r).Nonempty := by
    obtain ⟨z, hzV, hzb⟩ := hbulk_meet r
    exact ⟨⟨z, hzV⟩, hzb⟩
  have hR_cnt : Countable ℝ := hdisjV.countable_of_isOpen_disjoint hopenV hneV
  exact not_countable hR_cnt

end TopologyByExample.MetricZFC
