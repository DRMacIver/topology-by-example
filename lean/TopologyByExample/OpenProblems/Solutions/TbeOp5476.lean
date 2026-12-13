/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional

/-!
# TBE-OP-5476: rigid, dim ≤ 1, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne`
using `RigidNowhereLocallyCompactPolish.Space`, which is `(ℕ → ℕ) × RigidDendrite` with one point
deleted above each element of a countable dense sequence in `ℕ → ℕ`. It is already proved rigid
and Polish. We prove:
1. It has no countable dispersion set: there are uncountably many untouched full vertical fibers
   `{q} × RigidDendrite` (`q ∉ range baseSeq`), each a nontrivial continuum, so any countable set
   misses some fiber.
2. It has covering dimension ≤ 1: `RigidDendrite` is compact with a countable dispersion set, so
   balls avoiding the dispersion set on their spheres form a basis with compact totally
   disconnected (hence zero-dimensional) frontiers, giving `ind(RigidDendrite) ≤ 1`. Thus
   `RigidDendrite = S₁ ∪ S₂` with `S₁, S₂` zero-dimensional, so `(ℕ → ℕ) × RigidDendrite` (and
   hence its subspace `Space`) is a union of two zero-dimensional subspaces, yielding `dim ≤ 1`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5476

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
open Set Metric Topology TopologicalSpace

private theorem not_countable_baire : ¬Countable (ℕ → ℕ) := fun _ ↦ by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → ℕ)
  let bad : ℕ → ℕ := fun n ↦ e n n + 1
  obtain ⟨k, hk⟩ := he bad
  have hkk : e k k = e k k + 1 := congrFun hk k
  omega

private theorem rigidNLC_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Space := by
  rintro ⟨D, hDc, hDtd⟩
  have hbad_c : (range baseSeq ∪ (fun x : Space ↦ x.val.1) '' D).Countable :=
    (countable_range baseSeq).union (hDc.image _)
  have hex : ∃ q : ℕ → ℕ, q ∉ range baseSeq ∧ q ∉ (fun x : Space ↦ x.val.1) '' D := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set (ℕ → ℕ)) ⊆ range baseSeq ∪ (fun x : Space ↦ x.val.1) '' D := by
      intro q _
      by_cases hq : q ∈ range baseSeq
      · exact Or.inl hq
      · exact Or.inr (hall q hq)
    have _ : Countable (univ : Set (ℕ → ℕ)) := (hbad_c.mono huniv).to_subtype
    exact not_countable_baire ((Equiv.Set.univ (ℕ → ℕ)).countable_iff.1 inferInstance)
  obtain ⟨q, hq_base, hq_D⟩ := hex
  let φ : RigidDendrite → Space := fun z ↦
    ⟨(q, z), fun ⟨n, hn⟩ ↦ hq_base ⟨n, congrArg Prod.fst hn⟩⟩
  have hφc : Continuous φ := (continuous_const.prodMk continuous_id).subtype_mk _
  have hsub : range φ ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hxD
    exact hq_D ⟨φ z, hxD, rfl⟩
  have _ : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have hconn : IsPreconnected (range φ) := isPreconnected_range hφc
  have hss : (range φ).Subsingleton := hDtd (range φ) hsub hconn
  obtain ⟨z₁, z₂, hne⟩ := RigidDendrite.nontrivial
  have heq : φ z₁ = φ z₂ := hss ⟨z₁, rfl⟩ ⟨z₂, rfl⟩
  exact hne (congrArg (Prod.snd ∘ Subtype.val) heq)

private theorem prod_zeroDimensional {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ZeroDimensionalSpace A] [ZeroDimensionalSpace B] : ZeroDimensionalSpace (A × B) := by
  have hA := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := A)).1 inferInstance
  have hB := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := B)).1 inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun p U hpU hUo ↦ ?_)
  obtain ⟨V, W, hVo, hWo, hpV, hpW, hsub⟩ := isOpen_prod_iff.1 hUo p.1 p.2 hpU
  obtain ⟨C, hCcl, hpC, hCV⟩ := hA.exists_subset_of_mem_open hpV hVo
  obtain ⟨D, hDcl, hpD, hDW⟩ := hB.exists_subset_of_mem_open hpW hWo
  exact ⟨C ×ˢ D, hCcl.prod hDcl, ⟨hpC, hpD⟩, (Set.prod_mono hCV hDW).trans hsub⟩

private theorem rigidDendrite_ind_le_one :
    HasSmallInductiveDimensionLE RigidDendrite 1 := by
  have _ : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have _ : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have _ : HasCountableDispersionSet RigidDendrite := RigidDendrite.hasCountableDispersionSet
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := RigidDendrite)
  let B : Set (Set RigidDendrite) := {U | IsOpen U ∧ frontier U ⊆ Dᶜ}
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x W hxW hWo ↦ ?_
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hWo x hxW
    have hIoo_unc : ¬(Ioo (0 : ℝ) r).Countable := fun hc ↦ by
      have h1 : Cardinal.mk (Ioo (0 : ℝ) r) ≤ Cardinal.aleph0 :=
        Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [Cardinal.mk_Ioo_real hr] at h1
      exact not_lt_of_ge h1 Cardinal.aleph0_lt_continuum
    have hex_t : ∃ t ∈ Ioo (0 : ℝ) r, t ∉ (fun y : RigidDendrite ↦ dist y x) '' D := by
      by_contra hnone
      push Not at hnone
      exact hIoo_unc ((hDc.image (fun y : RigidDendrite ↦ dist y x)).mono hnone)
    obtain ⟨t, ⟨ht0, htr⟩, htD⟩ := hex_t
    refine ⟨ball x t, ⟨isOpen_ball, ?_⟩, mem_ball_self ht0, (ball_subset_ball htr.le).trans hball⟩
    intro y hy hyD
    have hys : y ∈ sphere x t := frontier_ball_subset_sphere hy
    exact htD ⟨y, hyD, hys⟩
  refine .succ 1 B hB fun U ⟨_, hfrD⟩ ↦ ?_
  have _ : CompactSpace (frontier U) := isCompact_iff_compactSpace.1 isClosed_frontier.isCompact
  have _ : TotallyDisconnectedSpace (frontier U) := by
    refine ⟨fun s _ hs ↦ ?_⟩
    have hsub : Subtype.val '' s ⊆ Dᶜ := by
      rintro _ ⟨y, _, rfl⟩; exact hfrD y.property
    have hconn : IsPreconnected (Subtype.val '' s) :=
      hs.image Subtype.val continuous_subtypeVal.continuousOn
    have hss := hDtd _ hsub hconn
    intro a ha b hb
    exact Subtype.ext (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

private theorem rigidNLC_dimAtMostOne : DimAtMostOneSpace Space := by
  have _ : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have _ : SecondCountableTopology RigidDendrite := RigidDendrite.secondCountableTopology
  have _ : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have _ : HasSmallInductiveDimensionLE RigidDendrite 1 := rigidDendrite_ind_le_one
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  obtain ⟨S₁, S₂, hcov, hS₁, hS₂⟩ :=
    exists_two_zeroDimensional_cover_of_ind_le_one (X := RigidDendrite)
  have _ : PolishSpace Space := polishSpace
  let _ : MetricSpace Space := completelyMetrizableMetric Space
  let T₁ : Set Space := {x : Space | x.val.2 ∈ S₁}
  let T₂ : Set Space := {x : Space | x.val.2 ∈ S₂}
  have hTcov : T₁ ∪ T₂ = univ := by
    ext x
    have hx : x.val.2 ∈ S₁ ∪ S₂ := hcov ▸ trivial
    simpa [T₁, T₂] using hx
  have hT₁ : ZeroDimensionalSpace T₁ := by
    have _ : ZeroDimensionalSpace ((ℕ → ℕ) × S₁) := prod_zeroDimensional
    let g : T₁ → (ℕ → ℕ) × S₁ := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    have hind : IsInducing g := by
      have hi : IsInducing (fun x : T₁ ↦ x.val.val) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hj : IsInducing (fun p : (ℕ → ℕ) × S₁ ↦ (p.1, p.2.val)) :=
        IsInducing.id.prodMap IsInducing.subtypeVal
      exact hj.of_comp_iff.1 hi
    exact zeroDimensionalSpace_of_isInducing hind
  have hT₂ : ZeroDimensionalSpace T₂ := by
    have _ : ZeroDimensionalSpace ((ℕ → ℕ) × S₂) := prod_zeroDimensional
    let g : T₂ → (ℕ → ℕ) × S₂ := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    have hind : IsInducing g := by
      have hi : IsInducing (fun x : T₂ ↦ x.val.val) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hj : IsInducing (fun p : (ℕ → ℕ) × S₂ ↦ (p.1, p.2.val)) :=
        IsInducing.id.prodMap IsInducing.subtypeVal
      exact hj.of_comp_iff.1 hi
    exact zeroDimensionalSpace_of_isInducing hind
  exact dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hTcov

/-- TBE-OP-5476: `RigidNowhereLocallyCompactPolish.Space` is a rigid Polish space of covering
dimension ≤ 1 without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne := by
  exact ⟨Space, inferInstance, isCompletelyMetrizableSpace, rigidNLC_dimAtMostOne,
    rigidNLC_not_hasCountableDispersionSet, rigidSpace, separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5476
