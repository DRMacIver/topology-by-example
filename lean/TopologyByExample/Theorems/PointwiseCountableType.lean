/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFilterGame
public import TopologyByExample.Theorems.CompactPieceSelection
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.ForbiddenTriples.Games

/-!
# Pointwise countable type and compact-cover games

The local game with a compact target encompasses both W-spaces and spaces of
pointwise countable type. On either class the weakest k-selection principle
already implies the strongest of the corresponding strategies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Each point belongs to a compact set with a countable neighbourhood base.
No separation hypothesis is included. -/
@[expose] def PointwiseCountableType (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ K : Set X, x ∈ K ∧ IsCompact K ∧ (𝓝ˢ K).IsCountablyGenerated

variable {X : Type*} [TopologicalSpace X]

/-- Singletons witness pointwise countable type in first countable spaces. -/
theorem pointwiseCountableType_of_firstCountable [FirstCountableTopology X] :
    PointwiseCountableType X := by
  intro x
  exact ⟨{x}, rfl, isCompact_singleton, by rw [nhdsSet_singleton]; infer_instance⟩

/-- Čech-complete spaces are of pointwise countable type. -/
theorem pointwiseCountableType_of_cechComplete [h : CechCompleteSpace X] :
    PointwiseCountableType X := by
  have := h.t35
  intro x
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hc, hx, ho, -, hw, hb⟩ :=
    SatA.exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  refine ⟨C, hx, hc, ?_⟩
  suffices (𝓝ˢ C).HasBasis (fun _ ↦ True) W from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  constructor
  · intro hv
    obtain ⟨O, hO, hco, hov⟩ := mem_nhdsSet_iff_exists.mp hv
    obtain ⟨n, hn⟩ := hb O hO hco
    exact ⟨n, trivial, hn.trans hov⟩
  · rintro ⟨n, -, hn⟩
    exact mem_of_superset ((ho n).mem_nhdsSet.mpr (hw n)) hn

namespace CoverGames

open CompactTests

/-- A countable neighbourhood base at a compact set through the point gives
a rule independent of the replies. -/
theorem canHitCompact_of_pointwiseCountableType (h : PointwiseCountableType X) (x : X) :
    CanHitCompact (𝓝 x) := by
  obtain ⟨K, hx, hk, hgen⟩ := h x
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  refine ⟨K, hk, fun n _ ↦ U n, fun n _ ↦ mem_nhdsSet_iff_forall.mp (hu.mem n) x hx,
    fun s hs V ho hv ↦ ?_⟩
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (ho.mem_nhdsSet.mpr hv)
  exact ⟨n, hn (hs n)⟩

/-- The neighbourhood player in a W-space can take a singleton as target. -/
theorem canHitCompact_of_wSpace [h : WSpace X] (x : X) : CanHitCompact (𝓝 x) := by
  obtain ⟨U, hu, hw⟩ := h.out x
  refine ⟨{x}, isCompact_singleton, U, hu, fun s hs V ho hv ↦ ?_⟩
  exact ((hw s hs).eventually (ho.mem_nhds (singleton_subset_iff.mp hv))).exists

/-- A countable cofinal family of compact sets is equivalent to a Markov
strategy for single choices, including the case of no legal covers. -/
theorem hemicompact_iff_markovKRothberger :
    Hemicompact X ↔ Wins .compact .one .current X :=
  ⟨fun h ↦ by_contra (ForbiddenTriples.k1_1 X h), fun h ↦ by_contra (ForbiddenTriples.k1_2 X h)⟩

/-- Hemicompactness suffices for all four information rules and either size. -/
theorem wins_of_hemicompact (h : Hemicompact X) (r : Size) (m : Memory) :
    Wins .compact r m X := by
  have h₁ := hemicompact_iff_markovKRothberger.mp h
  have h₂ : Wins .compact .one m X := by
    cases m
    · exact h₁.strategic.selection
    · exact h₁.strategic
    · exact h₁.two
    · exact h₁
  cases r
  · exact h₂
  · exact h₂.finite

/-- On a k-Menger space, local play with compact targets is equivalent to
the existence of compact neighbourhoods. -/
theorem weaklyLocallyCompact_iff_canHitCompact (h : Wins .compact .fin .sequence X) :
    WeaklyLocallyCompactSpace X ↔ ∀ x : X, CanHitCompact (𝓝 x) := by
  constructor
  · intro hloc x
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    exact (canHitCompact_iff h _).mpr ⟨K, hx, hk⟩
  · intro hh
    constructor
    intro x
    obtain ⟨K, hx, hk⟩ := (canHitCompact_iff h _).mp (hh x)
    exact ⟨K, hk, hx⟩

/-- The local game hypothesis turns k-Menger selection into hemicompactness. -/
theorem kMenger_iff_hemicompact (hh : ∀ x : X, CanHitCompact (𝓝 x)) :
    Wins .compact .fin .sequence X ↔ Hemicompact X := by
  refine ⟨fun h ↦ ?_, fun h ↦ wins_of_hemicompact h _ _⟩
  have := menger_lindelof h.point_finite
  have := (weaklyLocallyCompact_iff_canHitCompact h).mpr hh
  have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
  exact weak_sigma_hemi

/-- For every response size and information rule the compact-cover game
characterises hemicompactness under the local game hypothesis. -/
theorem wins_iff_hemicompact (hh : ∀ x : X, CanHitCompact (𝓝 x)) (r : Size) (m : Memory) :
    Wins .compact r m X ↔ Hemicompact X := by
  refine ⟨fun h ↦ (kMenger_iff_hemicompact hh).mp ?_, fun h ↦ wins_of_hemicompact h r m⟩
  have hf : Wins .compact .fin m X := by cases r <;> [exact h.finite; exact h]
  cases m
  · exact hf
  · exact hf.selection
  · exact hf.history.selection
  · exact hf.strategic.selection

/-- In spaces of pointwise countable type, k-Menger selection characterises
hemicompactness. -/
theorem pointwiseCountableType_kMenger_iff (h : PointwiseCountableType X) :
    Wins .compact .fin .sequence X ↔ Hemicompact X :=
  kMenger_iff_hemicompact (canHitCompact_of_pointwiseCountableType h)

/-- The first-countable case needs no separation assumption. -/
theorem firstCountable_kMenger_iff [FirstCountableTopology X] :
    Wins .compact .fin .sequence X ↔ Hemicompact X :=
  pointwiseCountableType_kMenger_iff pointwiseCountableType_of_firstCountable

/-- The Čech-complete case. -/
theorem cechComplete_kMenger_iff [CechCompleteSpace X] :
    Wins .compact .fin .sequence X ↔ Hemicompact X :=
  pointwiseCountableType_kMenger_iff pointwiseCountableType_of_cechComplete

/-- The W-space case. -/
theorem wSpace_kMenger_iff [WSpace X] :
    Wins .compact .fin .sequence X ↔ Hemicompact X :=
  kMenger_iff_hemicompact canHitCompact_of_wSpace

/-- The structural condition corresponding to k-Menger selection in this class. -/
theorem kMenger_iff_lindelof_weaklyLocallyCompact (hh : ∀ x : X, CanHitCompact (𝓝 x)) :
    Wins .compact .fin .sequence X ↔ LindelofSpace X ∧ WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    exact ⟨menger_lindelof h.point_finite, (weaklyLocallyCompact_iff_canHitCompact h).mpr hh⟩
  · rintro ⟨_, _⟩
    have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
    exact wins_of_hemicompact weak_sigma_hemi _ _

end CoverGames

namespace CrossFan

open CoverGames

/-- The history strategy on the cross fan cannot be made Markov. -/
theorem not_markovKRothberger : ¬Wins .compact .one .current CrossFan :=
  fun h ↦ not_hemicompact (hemicompact_iff_markovKRothberger.mpr h)

/-- The local game fails at some point of the cross fan. -/
theorem exists_not_canHitCompact : ∃ x : CrossFan, ¬CanHitCompact (𝓝 x) := by
  by_contra! hh
  exact not_hemicompact ((wins_iff_hemicompact hh _ _).mp strategicKRothberger)

end CrossFan

end TopologyByExample
