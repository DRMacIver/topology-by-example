/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.DomainTheory.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.Separation.Bundle03
public import TopologyByExample.Theorems.SetTheoretic.Bundle09

/-!
# `TopologyByExample.Theorems.Compactness.Bundle05`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AlexandroffMetacompact
section _Consolidated_001

/-!
# Failure of metacompactness in the Alexandroff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.AlexandroffPlank

/-- The bottom edge is a closed embedded copy of the countable ordinals. -/
theorem isClosedEmbedding_bottom :
    IsClosedEmbedding (fun x : OmegaOne ↦ col x zero) := by
  refine ⟨IsEmbedding.of_comp
    (continuous_col_uncurry.comp (continuous_id.prodMk continuous_const))
    (continuous_fst.comp continuous_toP) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : OmegaOne ↦ col x zero) = bottom := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, ?_⟩
      change ofP ((x : OnePoint OmegaOne), zero) = z
      rw [← ofP_toP z]
      congr 1
      exact Prod.ext hx hy.symm
  rw [he]
  exact not_separated.1

/-- The Alexandroff plank is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace AlexandroffPlank := by
  intro h
  let := h
  let : MetacompactSpace OmegaOne := isClosedEmbedding_bottom.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.AlexandroffPlank

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AlexandroffCountablyMetacompact
section _Consolidated_002

/-!
# Countable metacompactness of the Alexandroff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.AlexandroffPlank

/-- The complement of the bottom edge is sigma-compact. -/
theorem isSigmaCompact_compl_bottom : IsSigmaCompact bottomᶜ := by
  let K (n : ℕ) : Set Base := {z | 1 / ((n : ℝ) + 1) ≤ |(z.2 : ℝ)|}
  have hKc (n : ℕ) : IsCompact (K n) :=
    (isClosed_le continuous_const ((continuous_subtypeVal.comp continuous_snd).abs)).isCompact
  have havoid (n : ℕ) (z : K n) : (z : Base) ≠ corner := by
    intro hz
    have hp := z.property
    change 1 / ((n : ℝ) + 1) ≤ |((z : Base).2 : ℝ)| at hp
    rw [hz] at hp
    norm_num [corner, zero] at hp
    linarith [show (0 : ℝ) < (n : ℝ) + 1 by positivity]
  have hcont (n : ℕ) : ContinuousOn ofP (K n) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact continuous_ofP_comp continuous_subtypeVal (havoid n)
  have hI (n : ℕ) : IsCompact (ofP '' K n) := (hKc n).image_of_continuousOn (hcont n)
  have he : bottomᶜ = {ofP corner} ∪ ⋃ n, ofP '' K n := by
    ext x
    constructor
    · intro hx
      by_cases hy : (toP x).2 = zero
      · left
        have hx1 : (toP x).1 = ∞ := by
          by_contra h
          exact hx ⟨hy, h⟩
        exact congrArg ofP (Prod.ext hx1 hy)
      · right
        have hy' : (0 : ℝ) < |((toP x).2 : ℝ)| := abs_pos.mpr (by
          intro h
          apply hy
          exact Subtype.ext h)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hy'
        exact mem_iUnion.mpr ⟨n, toP x, hn.le, ofP_toP x⟩
    · rintro (hx | hx)
      · rw [mem_singleton_iff] at hx
        rw [hx]
        exact not_separated.2.1
      · obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.mp hx
        intro hb
        have hzy : z.2 = zero := hb.1
        have h0 : |(z.2 : ℝ)| = 0 := by rw [hzy]; norm_num [zero]
        change 1 / ((n : ℝ) + 1) ≤ |(z.2 : ℝ)| at hz
        rw [h0] at hz
        exact (not_le.mpr (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hz
  rw [he]
  exact ⟨fun n ↦ {ofP corner} ∪ ofP '' K n,
    fun n ↦ isCompact_singleton.union (hI n), by rw [iUnion_union_distrib, iUnion_const]⟩

/-- The Alexandroff plank is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace AlexandroffPlank := by
  let : SigmaCompactSpace ↥(bottomᶜ : Set AlexandroffPlank) :=
    isSigmaCompact_iff_sigmaCompactSpace.mp isSigmaCompact_compl_bottom
  let : MetacompactSpace ↥(bottomᶜ : Set AlexandroffPlank) :=
    metacompactSpace_of_sigmaCompactSpace_of_t2Space
  apply countablyMetacompactSpace_of_open_of_countablyCompact_compl
    not_separated.1.isOpen_compl
  rw [compl_compl]
  have he : bottom = (fun x : OmegaOne ↦ col x zero) '' univ := by
    ext z
    constructor
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, mem_univ _, ?_⟩
      rw [← ofP_toP z]
      exact congrArg ofP (Prod.ext hx hy.symm)
    · rintro ⟨x, _, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
  rw [he]
  exact CountablyCompactSpace.isCountablyCompact_univ.image
    isClosedEmbedding_bottom.continuous

end TopologyByExample.AlexandroffPlank

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClosedExtensionSelectionGames
section _Consolidated_003

/-!
# Selection games and operators

* Continuous surjections carry a winning strategy of a pointwise selection game from the domain
  to the codomain.
* The closed extension `X⁺` wins a pointwise game exactly when `X` does (every memory and size).
* If `X` wins the Menger game and `Y` is compact, then `X × Y` wins it (tube lemma).
* The uniform-height cone of a Menger space is Menger (a continuous image of `X × [0, 1]`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.CoverGames

namespace TopologyByExample.SatX3

section Games

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size} {m : Memory}

/-- The current move is always visible. -/
theorem sees_self (m : Memory) (n : ℕ) : m.sees n n := by
  cases m <;> simp [Memory.sees]

/-- A cover of the pointwise game covers every point. -/
theorem covers_point_iff {U : Set (Set X)} : Covers .point U ↔ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h x ↦ by
    obtain ⟨u, hu, hs⟩ := h {x} ⟨x, rfl⟩
    exact ⟨u, hu, hs rfl⟩,
   fun h s ⟨x, hx⟩ ↦ by
    obtain ⟨u, hu, hxu⟩ := h x
    exact ⟨u, hu, hx ▸ singleton_subset_iff.mpr hxu⟩⟩

/-- A legal move of the pointwise game. -/
theorem legal_point_iff {U : Set (Set X)} :
    Legal .point U ↔ U.Nonempty ∧ (∀ u ∈ U, IsOpen u) ∧ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h ↦ ⟨h.1, h.2.1, covers_point_iff.mp h.2.2.2⟩,
   fun h ↦ ⟨h.1, h.2.1, fun hk ↦ absurd rfl hk, covers_point_iff.mpr h.2.2⟩⟩

/-- Images preserve the size constraint. -/
theorem allows_image {α β : Type*} (g : α → β) {s : Set α} (hs : r.allows s) :
    r.allows (g '' s) := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := hs
    exact ⟨g a, image_singleton⟩
  | fin => exact Set.Finite.image _ hs

/-- Pulling a response back along an injection preserves the size constraint. -/
theorem allows_pullback {α β : Type*} (g : α → β) (hg : Function.Injective g) {S : Set α}
    {T : Set β} (hT : r.allows T) (hTS : T ⊆ g '' S) : r.allows {a ∈ S | g a ∈ T} := by
  cases r with
  | one =>
    obtain ⟨b, rfl⟩ := hT
    obtain ⟨a0, ha0, hga0⟩ := hTS (mem_singleton b)
    refine ⟨a0, ?_⟩
    ext a
    constructor
    · rintro ⟨-, ha⟩
      exact hg (ha.trans hga0.symm)
    · rintro rfl
      exact ⟨ha0, hga0⟩
  | fin =>
    exact (hT.preimage hg.injOn).subset fun a ha ↦ ha.2

/-- A countable space wins every pointwise game. -/
theorem wins_of_countable [Countable X] : Wins .point r m X := by
  have h1 : Wins .point .one .current X := markov_of_countable
  have h2 : Wins .point .one m X :=
    h1.more fun n i hi ↦ (show i = n from hi) ▸ sees_self m n
  cases r with
  | one => exact h2
  | fin => exact h2.finite

/-- A continuous surjection carries a winning strategy of a pointwise game to the codomain. -/
theorem wins_of_surjective {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (h : Wins .point r m X) : Wins .point r m Y := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  have hinj : Function.Injective (fun u : Set Y ↦ f ⁻¹' u) := Set.preimage_injective.mpr hs
  let pull : (ℕ → Set (Set Y)) → ℕ → Set (Set X) := fun U n ↦ (fun u ↦ f ⁻¹' u) '' U n
  refine ⟨fun U n ↦ {u ∈ U n | f ⁻¹' u ∈ F (pull U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage hf
      · obtain ⟨u, hu, hxu⟩ := hcov (f x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ hinj (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, hxw⟩

end Games

section ClosedExtension

open TopologyByExample.ClosedExtension

local notation "σ" => TopologyByExample.ClosedExtension.some

variable {X : Type*} [TopologicalSpace X] {r : Size} {m : Memory}

/-- The lift used to move a response from `X` to its closed extension: a member of the cover with
the given trace, if there is one. -/
noncomputable def lift (U : Set (Set (ClosedExtension X))) (w : Set X) :
    Set (ClosedExtension X) :=
  Classical.epsilon fun u ↦ u ∈ U ∧ σ ⁻¹' u = w

omit [TopologicalSpace X] in
theorem lift_spec {U : Set (Set (ClosedExtension X))} {w : Set X}
    (h : ∃ u ∈ U, σ ⁻¹' u = w) : lift U w ∈ U ∧ σ ⁻¹' lift U w = w :=
  Classical.epsilon_spec (p := fun u ↦ u ∈ U ∧ σ ⁻¹' u = w) (by
    obtain ⟨u, hu, e⟩ := h
    exact ⟨u, hu, e⟩)

/-- If `X` wins a pointwise game, so does its closed extension. -/
theorem wins_closedExtension (h : Wins .point r m X) : Wins .point r m (ClosedExtension X) := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
  · have : Countable X := inferInstance
    have : Countable (ClosedExtension X) := inferInstanceAs (Countable (Option X))
    exact wins_of_countable
  obtain ⟨F, hg, hw⟩ := h.out
  let pull : (ℕ → Set (Set (ClosedExtension X))) → ℕ → Set (Set X) :=
    fun U n ↦ (fun u ↦ σ ⁻¹' u) '' U n
  refine ⟨fun U n ↦ lift (U n) '' F (pull U) n, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage continuous_some
      · obtain ⟨u, hu, hxu⟩ := hcov (σ x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    have hlift : ∀ n, ∀ w ∈ F (pull U) n, lift (U n) w ∈ U n ∧ σ ⁻¹' lift (U n) w = w :=
      fun n w hwn ↦ lift_spec (by obtain ⟨u, hu, e⟩ := (hsel n).1 hwn; exact ⟨u, hu, e⟩)
    refine ⟨fun n ↦ ⟨?_, allows_image _ (hsel n).2⟩, ?_⟩
    · rintro _ ⟨w, hwn, rfl⟩
      exact (hlift n w hwn).1
    refine covers_point_iff.mpr fun z ↦ ?_
    have key : ∀ x : X, ∃ u ∈ ⋃ n, lift (U n) '' F (pull U) n, σ x ∈ u := fun x ↦ by
      obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      refine ⟨lift (U n) w, mem_iUnion.mpr ⟨n, w, hn, rfl⟩, ?_⟩
      have hmem : x ∈ σ ⁻¹' lift (U n) w := by rw [(hlift n w hn).2]; exact hxw
      exact hmem
    cases z with
    | coe x => exact key x
    | point =>
      obtain ⟨u, hu, hxu⟩ := key x0
      obtain ⟨n, w, hwn, rfl⟩ := mem_iUnion.mp hu
      refine ⟨_, hu, point_mem_of_isOpen ?_ ⟨_, hxu⟩⟩
      exact (legal_point_iff.mp (hU n)).2.1 _ (hlift n w hwn).1

/-- The new point is added to a set of `X`. -/
def push (u : Set X) : Set (ClosedExtension X) := insert point (σ '' u)

omit [TopologicalSpace X] in
theorem push_injective : Function.Injective (push : Set X → Set (ClosedExtension X)) := by
  intro u v h
  have := congrArg (fun s ↦ σ ⁻¹' s) h
  simpa [push] using this

omit [TopologicalSpace X] in
theorem mem_push {x : X} {u : Set X} : (σ x : ClosedExtension X) ∈ push u ↔ x ∈ u := by
  simp [push]

/-- If the closed extension of `X` wins a pointwise game, so does `X`. -/
theorem wins_of_closedExtension (h : Wins .point r m (ClosedExtension X)) :
    Wins .point r m X := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let pushU : (ℕ → Set (Set X)) → ℕ → Set (Set (ClosedExtension X)) :=
    fun U n ↦ push '' U n
  refine ⟨fun U n ↦ {u ∈ U n | push u ∈ F (pushU U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pushU U) (pushU V) n fun i hi ↦ by simp only [pushU]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pushU U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun z ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact isOpen_insert_point_image (hop u hu)
      · cases z with
        | point =>
          obtain ⟨u, hu⟩ := hne
          exact ⟨_, ⟨u, hu, rfl⟩, mem_insert _ _⟩
        | coe x =>
          obtain ⟨u, hu, hxu⟩ := hcov x
          exact ⟨_, ⟨u, hu, rfl⟩, mem_push.mpr hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pushU U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ push_injective (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun x ↦ ?_
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov (σ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, mem_push.mp hxw⟩

/-- A closed extension wins a pointwise game exactly when the space does. -/
theorem wins_closedExtension_iff :
    Wins .point r m (ClosedExtension X) ↔ Wins .point r m X :=
  ⟨wins_of_closedExtension, wins_closedExtension⟩

/-- A closed extension is σ-relatively compact exactly when the space is. -/
theorem sigmaRelative_closedExtension_iff :
    SigmaRelative (ClosedExtension X) ↔ SigmaRelative X :=
  ⟨fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mp markov_of_sigmaRelative),
   fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mpr markov_of_sigmaRelative)⟩

end ClosedExtension

section Product

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Menger space and a compact space is Menger. -/
theorem wins_prod_compact [CompactSpace Y] (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (X × Y) := by
  classical
  obtain ⟨F, -, hw⟩ := h.out
  -- the tubes: open sets of `X` whose cylinder over `Y` lies in finitely many members
  let T : Set (Set (X × Y)) → Set (Set X) := fun U ↦
    {W | IsOpen W ∧ ∃ A ⊆ U, A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A}
  have hT : ∀ U : Set (Set (X × Y)), Legal .point U → Legal .point (T U) := by
    intro U hU
    obtain ⟨-, hop, hcov⟩ := legal_point_iff.mp hU
    refine legal_point_iff.mpr ⟨⟨∅, isOpen_empty, ∅, empty_subset _, finite_empty, by simp⟩, ?_, ?_⟩
    · exact fun W hW ↦ hW.1
    · intro x
      have hc : IsCompact (({x} : Set X) ×ˢ (univ : Set Y)) :=
        isCompact_singleton.prod isCompact_univ
      have hsub : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃ u ∈ U, id u := by
        rintro ⟨a, b⟩ ⟨ha, -⟩
        obtain ⟨u, hu, hmem⟩ := hcov (a, b)
        exact mem_iUnion₂.mpr ⟨u, hu, hmem⟩
      obtain ⟨A, hAU, hAfin, hAsub⟩ := hc.elim_finite_subcover_image (c := id) hop hsub
      have hAsub' : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃₀ A := by
        simpa only [id_eq, sUnion_eq_biUnion] using hAsub
      have hAopen : IsOpen (⋃₀ A) := isOpen_sUnion fun u hu ↦ hop u (hAU hu)
      obtain ⟨W, V, hW, -, hxW, hV, hWV⟩ := generalized_tube_lemma isCompact_singleton
        isCompact_univ hAopen hAsub'
      refine ⟨W, ⟨hW, A, hAU, hAfin, (prod_mono_right hV).trans hWV⟩, hxW rfl⟩
  let pick : Set (Set (X × Y)) → Set X → Set (Set (X × Y)) := fun U W ↦
    Classical.epsilon fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A
  have hpick : ∀ U W, W ∈ T U → pick U W ⊆ U ∧ (pick U W).Finite ∧
      W ×ˢ (univ : Set Y) ⊆ ⋃₀ pick U W := by
    intro U W hW
    obtain ⟨A, hAU, hAfin, hA⟩ := hW.2
    exact Classical.epsilon_spec (p := fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A)
      ⟨A, hAU, hAfin, hA⟩
  refine ⟨fun U n ↦ ⋃ W ∈ F (fun i ↦ T (U i)) n, pick (U n) W, ?_, ?_⟩
  · intro U V n he
    have : U = V := funext fun i ↦ he i trivial
    subst this
    rfl
  · intro U hU
    obtain ⟨hsel, hcov⟩ := hw (fun i ↦ T (U i)) fun i ↦ hT _ (hU i)
    refine ⟨fun n ↦ ⟨?_, ?_⟩, ?_⟩
    · exact iUnion₂_subset fun W hW ↦ (hpick _ W ((hsel n).1 hW)).1
    · exact (hsel n).2.biUnion fun W hW ↦ (hpick _ W ((hsel n).1 hW)).2.1
    · refine covers_point_iff.mpr fun p ↦ ?_
      obtain ⟨W, hw', hpW⟩ := covers_point_iff.mp hcov p.1
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      have hp := (hpick _ W ((hsel n).1 hn)).2.2 ⟨hpW, mem_univ p.2⟩
      obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp hp
      exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨W, hn, hu⟩⟩, hpu⟩

end Product

section Cone

variable {X : Type*} [TopologicalSpace X]

open TopologyByExample.UniformCone

/-- The collapse of `X × [0, 1]` onto the cone: height zero goes to the apex. -/
noncomputable def coneMap (p : X × unitInterval) : UniformCone X :=
  open scoped Classical in
  if h : 0 < (p.2 : ℝ) then of (p.1, ⟨(p.2 : ℝ), h, p.2.property.2⟩) else apex

omit [TopologicalSpace X] in
theorem height_coneMap (p : X × unitInterval) : height (coneMap p) = (p.2 : ℝ) := by
  unfold coneMap
  split_ifs with h
  · simp
  · have : (p.2 : ℝ) = 0 := le_antisymm (not_lt.mp h) p.2.property.1
    simp [this]

theorem continuous_coneMap : Continuous (coneMap : X × unitInterval → UniformCone X) := by
  rw [continuous_iff_continuousAt]
  intro q
  by_cases hq : 0 < (q.2 : ℝ)
  · let V : Set (X × unitInterval) := {p | 0 < (p.2 : ℝ)}
    have hV : IsOpen V := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hco : ContinuousOn coneMap V := by
      rw [continuousOn_iff_continuous_domRestrict]
      let ρ : V → X × ConeHeight := fun p ↦
        (p.val.1, ⟨(p.val.2 : ℝ), p.property, p.val.2.property.2⟩)
      have hρ : Continuous ρ :=
        (continuous_fst.comp continuous_subtypeVal).prodMk
          (Continuous.subtype_mk (continuous_subtypeVal.comp
            (continuous_snd.comp continuous_subtypeVal)) _)
      have : V.domRestrict coneMap = of ∘ ρ := by
        funext p
        have hp : 0 < ((p.val.2 : unitInterval) : ℝ) := p.property
        simp [Set.domRestrict, coneMap, hp, ρ]
      rw [this]
      exact continuous_of.comp hρ
    exact hco.continuousAt (hV.mem_nhds hq)
  · have hq0 : (q.2 : ℝ) = 0 := le_antisymm (not_lt.mp hq) q.2.property.1
    have hqa : coneMap q = apex := by simp [coneMap, hq]
    rw [ContinuousAt, hqa, Filter.tendsto_def]
    intro s hs
    obtain ⟨ε, hε, hsub⟩ := exists_strip_subset hs
    have hopen : IsOpen {p : X × unitInterval | (p.2 : ℝ) < ε} :=
      isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const
    refine Filter.mem_of_superset (hopen.mem_nhds (by simpa [hq0] using hε)) fun p hp ↦ ?_
    exact hsub (by simpa [height_coneMap] using hp)

omit [TopologicalSpace X] in
theorem surjective_coneMap [Nonempty X] :
    Function.Surjective (coneMap : X × unitInterval → UniformCone X) := by
  intro z
  cases z with
  | none =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨(x, 0), by simp [coneMap, apex]; rfl⟩
  | some p =>
    refine ⟨(p.1, ⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩), ?_⟩
    have h : 0 < ((⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩ : unitInterval) : ℝ) :=
      p.2.property.1
    simp only [coneMap, h, ↓reduceDIte]
    rfl

/-- The uniform-height cone over a Menger space is Menger. -/
theorem wins_uniformCone (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (UniformCone X) := by
  rcases isEmpty_or_nonempty X with hX | hX
  · have : IsEmpty (X × ConeHeight) := ⟨fun p ↦ hX.false p.1⟩
    have : Countable (UniformCone X) :=
      inferInstanceAs (Countable (Option (X × ConeHeight)))
    exact wins_of_countable
  · exact wins_of_surjective continuous_coneMap surjective_coneMap (wins_prod_compact h)

end Cone

end TopologyByExample.SatX3

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CocountablePointMetacompact
section _Consolidated_004

/-!
# Metacompactness of the real line with a cocountable point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.RealsCocountablePoint

/-- Adding the cocountable point preserves metacompactness of the real line. -/
theorem metacompactSpace : MetacompactSpace RealsCocountablePoint := by
  let O := range ofReal
  let e : ℝ ≃ₜ O := isOpenEmbedding_ofReal.isEmbedding.toHomeomorph
  let : MetacompactSpace O :=
    (TopologyByExample.Homeomorph.metacompactSpace_iff e).mp inferInstance
  apply metacompactSpace_of_open_of_compact_compl isOpen_range_ofReal
  have he : (range ofReal)ᶜ = {infty} := by
    ext x
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · simp [ofReal_ne_infty]
    · simp [ofReal_ne_infty]
  rw [he]
  exact isCompact_singleton

end TopologyByExample.RealsCocountablePoint

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactSupportBounds
section _Consolidated_005

/-!
# Compact support bounds and concentration of bounding scales

A compact set of infinite-support binary sequences gives a pointwise bound
on their increasing enumerations. Compactness of the finite-support cores
proves this directly from finite prefixes. It follows that the scale space
is b-concentrated on its countable finite-support subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact set in an open Cantor set admits a common prefix depth. -/
theorem exists_uniform_cylinder {K U : Set (ℕ → Bool)} (hK : IsCompact K)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, PiNat.cylinder x n ⊆ U := by
  let e := Homeomorph.piUnique (fun _ : Fin 1 ↦ ℕ → Bool)
  obtain ⟨n, hn⟩ := IsCompact.exists_uniform_prefix
    (e.isClosedEmbedding.isCompact_preimage hK) (hU.preimage e.continuous)
    (fun _ hx ↦ hKU hx)
  refine ⟨n, ?_⟩
  intro x hx y hy
  exact hn (e.symm x) hx (show e.symm y ∈ prefixBox (e.symm x) n from fun _ ↦ hy)

/-- Compactness away from finite supports bounds all increasing enumerations pointwise. -/
theorem exists_bound_of_compact_disjoint_finiteSupport {K : Set (ℕ → Bool)}
    (hK : IsCompact K) (hdisj : Disjoint K finiteSupport) :
    ∃ g : ℕ → ℕ, ∀ f : ℕ → ℕ, StrictMono f → rangeCode f ∈ K → ∀ n, f n ≤ g n := by
  have hcore (n : ℕ) : supportBound n ⊆ Kᶜ := by
    intro x hx hxK
    exact Set.disjoint_left.mp hdisj hxK (supportBound_subset_finiteSupport n hx)
  choose g hg using fun n ↦ exists_uniform_cylinder (isCompact_supportBound n)
    hK.isClosed.isOpen_compl (hcore n)
  refine ⟨g, ?_⟩
  intro f hf hfk n
  by_contra! hfn
  have ht : truncate (rangeCode f) (g n) ∈ supportBound n :=
    truncate_mem_supportBound (rangeCode_sparse_prefix hf hfn)
  exact hg n _ ht (fun k hk ↦ (truncate_apply_of_lt _ hk).symm) hfk

/-- Concentration means every open superset of the specified core leaves fewer than κ points. -/
def ConcentratedOn (A Q : Set (ℕ → Bool)) (κ : Cardinal) : Prop :=
  ∀ U : Set (ℕ → Bool), IsOpen U → Q ⊆ U → #(A \ U : Set (ℕ → Bool)) < κ

/-- A bounding scale with finite supports is b-concentrated on those finite-support points. -/
theorem concentrated_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) :
    ConcentratedOn (withFiniteSupport f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hd : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hd
  obtain ⟨a, ha⟩ : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hu ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  have hs : withFiniteSupport f \ U ⊆ range (fun b : Iio a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hxf, hxU⟩
    rcases hxf with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · have hbg : f b ≤ᶠ[atTop] g := Eventually.of_forall (hg _ (hf b) hxU)
      have hba : b < a := by
        by_contra! hab
        apply ha
        rcases hab.eq_or_lt with he | hlt
        · exact he ▸ hbg
        · have hab : f a ≤ᶠ[atTop] f b := (hi a b hlt).mono fun _ hn ↦ hn.le
          exact hab.trans hbg
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

end TopologyByExample.ScaleSets

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
section _Consolidated_006

/-!
# Metacompactness of deleted products with isolated coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Deleting the corner from the product of two spaces whose other points are
isolated yields a metacompact space. -/
theorem metacompactSpace_deleted_prod_of_isolated
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (p : X) (q : Y)
    (hp : ∀ x ≠ p, IsOpen ({x} : Set X)) (hq : ∀ y ≠ q, IsOpen ({y} : Set Y)) :
    MetacompactSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  classical
  let Z := ({(p, q)}ᶜ : Set (X × Y))
  let K (z : Z) : Set Z := if z.val.1 = p then {w | w.val.2 = z.val.2}
    else if z.val.2 = q then {w | w.val.1 = z.val.1} else {z}
  have hK (z : Z) : IsOpen (K z) ∧ z ∈ K z := by
    by_cases hzp : z.val.1 = p
    · have hzq : z.val.2 ≠ q := by
        intro h
        exact z.property (Prod.ext hzp h)
      simp only [K, hzp, ite_true]
      exact ⟨(hq _ hzq).preimage (continuous_snd.comp continuous_subtypeVal), rfl⟩
    · by_cases hzq : z.val.2 = q
      · simp only [K, hzp, ite_false, hzq, ite_true]
        exact ⟨(hp _ hzp).preimage (continuous_fst.comp continuous_subtypeVal), rfl⟩
      · simp only [K, hzp, ite_false, hzq]
        have he : ({z} : Set Z) = Subtype.val ⁻¹' ({z.val.1} ×ˢ {z.val.2}) := by
          ext w; simp [Subtype.ext_iff, Prod.ext_iff]
        exact ⟨he ▸ ((hp _ hzp).prod (hq _ hzq)).preimage continuous_subtypeVal, rfl⟩
  have hindex (x : Z) : {z : Z | x ∈ K z}.Finite := by
    apply ((Set.toFinite ({(p, x.val.2), (x.val.1, q), x.val} : Set (X × Y))).preimage
      Subtype.val_injective.injOn).subset
    intro z hz
    change x ∈ K z at hz
    change z.val ∈ ({(p, x.val.2), (x.val.1, q), x.val} : Set (X × Y))
    by_cases hzp : z.val.1 = p
    · have hz2 : x.val.2 = z.val.2 := by simpa only [K, hzp, ite_true, mem_ofPred_eq] using hz
      exact mem_insert_iff.mpr (Or.inl (Prod.ext hzp hz2.symm))
    · by_cases hzq : z.val.2 = q
      · have hz1 : x.val.1 = z.val.1 := by
          simpa only [K, hzp, ite_false, hzq, ite_true, mem_ofPred_eq] using hz
        simp only [mem_insert_iff, mem_singleton_iff]
        exact Or.inr (Or.inl (Prod.ext hz1.symm hzq))
      · have hxz : x = z := by simpa only [K, hzp, ite_false, hzq, mem_singleton_iff] using hz
        simp [← hxz]
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (z : Z) : ∃ u ∈ U, z ∈ u := mem_sUnion.mp (hU ▸ mem_univ z)
  choose u hu hzu using hex
  let v (z : Z) := u z ∩ K z
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (hUo _ (hu z)).inter (hK z).1
  · apply eq_univ_of_forall
    intro z
    exact mem_sUnion.mpr ⟨v z, mem_range_self z, hzu z, (hK z).2⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hindex x).image v).subset
    rintro _ ⟨⟨_, z, rfl⟩, hx, rfl⟩
    exact ⟨z, hx.2, rfl⟩
  · rintro _ ⟨z, rfl⟩
    exact ⟨u z, hu z, inter_subset_left⟩

/-- The deleted Dieudonné plank is metacompact. -/
theorem DeletedDieudonnePlank.metacompactSpace : MetacompactSpace DeletedDieudonnePlank := by
  apply metacompactSpace_deleted_prod_of_isolated
  · intro x hx
    cases x with
    | point => exact (hx rfl).elim
    | coe x => exact Fortissimo.isOpen_singleton_some x
  · intro y hy
    cases y with
    | infty => exact (hy rfl).elim
    | coe n => exact FortSpaces.isOpen_singleton_coe n

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
section _Consolidated_007

/-!
# Countable metacompactness of the deleted Tychonoff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.DeletedTychonoffPlank

/-- The union of the finite-height rows is an open copy of a compact space times
countably many isolated points. -/
theorem isOpenEmbedding_rows :
    IsOpenEmbedding (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) := by
  have hc : Continuous (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) :=
    (continuous_fst.prodMk (continuous_coe.comp continuous_snd)).subtype_mk _
  refine ⟨IsEmbedding.of_comp hc continuous_subtypeVal
    (IsEmbedding.id.prodMap isOpenEmbedding_coe.isEmbedding), ?_⟩
  have he : range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) =
      (fun z : DeletedTychonoffPlank ↦ z.val.2) ⁻¹' range ((↑) : ℕ → OnePoint ℕ) := by
    ext ⟨⟨x, y⟩, hz⟩
    constructor
    · rintro ⟨⟨a, n⟩, h⟩
      exact ⟨n, congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) h⟩
    · rintro ⟨n, hn⟩
      change (n : OnePoint ℕ) = y at hn
      subst y
      exact ⟨(x, n), rfl⟩
  rw [he]
  exact isOpen_range_coe.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The complement of the finite-height rows is the top edge. -/
theorem compl_range_rows :
    (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2))ᶜ =
      range (fun x : OmegaOne ↦ mkCoe x ∞) := by
  ext ⟨⟨x, y⟩, hz⟩
  cases y with
  | coe n =>
    simp only [mem_compl_iff, mem_range]
    constructor
    · intro h; exact (h ⟨(x, n), rfl⟩).elim
    · rintro ⟨a, ha⟩
      exact (coe_ne_infty n (congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) ha.symm)).elim
  | infty =>
    cases x with
    | infty => exact (hz rfl).elim
    | coe a =>
      constructor
      · intro _; exact ⟨a, rfl⟩
      · rintro _ ⟨⟨x, n⟩, h⟩
        exact coe_ne_infty n (congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) h)

/-- The deleted Tychonoff plank is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedTychonoffPlank := by
  let O := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  let e : (OnePoint OmegaOne × ℕ) ≃ₜ O := isOpenEmbedding_rows.isEmbedding.toHomeomorph
  let : CountablyMetacompactSpace O :=
    (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff e).mp inferInstance
  apply countablyMetacompactSpace_of_open_of_countablyCompact_compl
    isOpenEmbedding_rows.isOpen_range
  rw [compl_range_rows, ← image_univ]
  exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)

end TopologyByExample.DeletedTychonoffPlank

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.DeletedTychonoffMetacompact
section _Consolidated_008

/-!
# Failure of metacompactness in the deleted Tychonoff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.DeletedTychonoffPlank

/-- The top edge is a closed embedded copy of the countable ordinals. -/
theorem isClosedEmbedding_mkCoe_infty :
    IsClosedEmbedding (fun x : OmegaOne ↦ mkCoe x ∞) := by
  refine ⟨IsEmbedding.of_comp (continuous_mkCoe_left _)
    (continuous_fst.comp continuous_subtypeVal) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : OmegaOne ↦ mkCoe x ∞) =
      (fun z : DeletedTychonoffPlank ↦ z.val.2) ⁻¹' {∞} := by
    ext ⟨⟨x, y⟩, hz⟩
    constructor
    · rintro ⟨a, ha⟩
      exact congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) ha.symm
    · intro hy
      change y = ∞ at hy
      subst y
      cases x with
      | infty => exact (hz rfl).elim
      | coe a => exact ⟨a, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The deleted Tychonoff plank is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace DeletedTychonoffPlank := by
  intro h
  let := h
  let : MetacompactSpace OmegaOne := isClosedEmbedding_mkCoe_infty.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.DeletedTychonoffPlank

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.KhalimskyOmegaOneNotMetacompact
section _Consolidated_009

/-!
# The Khalimsky topology on `ω₁` is not metacompact

The Khalimsky topology on `ω₁` is locally relatively compact, strongly connected and countably
compact, but not Lindelöf. A metacompact countably compact space is compact, hence Lindelöf, so
this space is not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample


/-- The Khalimsky topology on `ω₁` is not metacompact: it is countably compact but not
Lindelöf. -/
theorem not_metacompactSpace_khalimskyOmegaOneOpen : ¬ MetacompactSpace KhalimskyOmegaOneOpen := by
  intro h
  have := KhalimskyOmegaOneOpen.countablyCompactSpace
  have : CompactSpace KhalimskyOmegaOneOpen :=
    compactSpace_of_metacompactSpace_of_countablyCompactSpace
  exact KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.MengerSquare
section _Consolidated_010

/-!
# Lindelöf squares and the deleted radius plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- Apply the countable subcover condition to finite unions covering small squares. -/
theorem lindelof_square (h : CountableSubcover .omega X) : LindelofSpace (X × X) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  let V (F : Finset ι) := ⋃ i ∈ F, U i
  let A := {s : Set X | IsOpen s ∧ ∃ F : Finset ι, s ×ˢ s ⊆ V F}
  have ha (s : Set X) (hs : s.Finite) : ∃ t ∈ A, s ⊆ t := by
    obtain ⟨F, hf⟩ := (hs.prod hs).isCompact.elim_finite_subcover U ho
      (fun _ _ ↦ hc (mem_univ _))
    let p (f : Bool → X) := (f false, f true)
    have hp : Continuous p := (continuous_apply _).prodMk (continuous_apply _)
    have hw : IsOpen (V F) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
    obtain ⟨t, ht, hst, ht'⟩ := SelectionPrinciples.exists_open_uniform_power hs.toFinset
      (hw.preimage hp) (fun f h ↦ hf ⟨hs.mem_toFinset.mp (h false trivial),
        hs.mem_toFinset.mp (h true trivial)⟩)
    refine ⟨t, ⟨ht, F, ?_⟩, by simpa using hst⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    exact ht' (a := fun b ↦ if b then y else x) (fun b _ ↦ by cases b <;> assumption)
  by_cases hu : univ ∈ A
  · obtain ⟨-, F, hF⟩ := hu
    exact ⟨F, F.countable_toSet, fun _ _ ↦ hF ⟨trivial, trivial⟩⟩
  obtain ⟨t, ht, -⟩ := ha ∅ finite_empty
  obtain ⟨B, hb, hct, hcov⟩ := h.out A
    ⟨⟨t, ht⟩, fun _ h ↦ h.1, fun _ ↦ hu, ha⟩
  choose! F hF using fun s (hs : s ∈ B) ↦ (hb hs).2
  refine ⟨⋃ s ∈ B, (F s : Set ι), hct.biUnion fun s _ ↦ (F s).countable_toSet, ?_⟩
  rintro ⟨x, y⟩ _
  obtain ⟨s, hs, hxy⟩ := hcov {x, y} (finite_singleton y |>.insert x)
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp
    (hF s hs (show (x, y) ∈ s ×ˢ s from ⟨hxy (by simp), hxy (by simp)⟩))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨s, hs, hi⟩, hm⟩

theorem sorgenfrey_omega : ¬CountableSubcover .omega SorgenfreyLine :=
  fun h ↦ SorgenfreyLine.not_lindelofSpace_prod (lindelof_square h)



open DeletedRadius DeletedDiscPlane in
theorem deleted_omega : ¬CountableSubcover .omega DeletedRadius := by
  intro h
  have := lindelof_square h
  let D := {x : DeletedRadius | (DeletedRadius.toPlane x).2 = 0}
  have hd : IsClosed D := isClosed_eq (continuous_snd.comp DeletedRadius.continuous_toPlane)
    continuous_const
  let g (x : D) : SorgenfreyLine := SorgenfreyLine.toReal.symm (-(DeletedRadius.toPlane x).1)
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (SorgenfreyLine.nhds_basis_Ico (g x)).tendsto_right_iff.mpr
    intro y hy
    have hc : Continuous (fun z : D ↦ SorgenfreyLine.toReal (g z)) :=
      (continuous_fst.comp (DeletedRadius.continuous_toPlane.comp continuous_subtypeVal)).neg
    have hlt : ∀ᶠ z : D in 𝓝 x, g z < y :=
      hc.continuousAt.eventually (gt_mem_nhds
        (show SorgenfreyLine.toReal (g x) < SorgenfreyLine.toReal y from hy))
    let p := DeletedRadius.toPlane x
    have ho : IsOpen (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) p 1 : Set DeletedRadius) :=
      isOpen_nbhd add_notMem p 1
    filter_upwards [hlt, (ho.preimage continuous_subtypeVal).mem_nhds
      (show x ∈ _ from ⟨p, mem_nbhd_self zero_notMem _ one_pos, rfl⟩)] with z hz hm
    obtain ⟨w, hw, he⟩ := hm
    have he' : w = DeletedRadius.toPlane z := he
    subst w
    have hl : (DeletedRadius.toPlane z).1 ≤ p.1 := le_of_not_gt fun hh ↦
      hw.2 ⟨(show (DeletedRadius.toPlane z).2 = 0 from z.property).trans
        (show p.2 = 0 from x.property).symm, sub_pos.mpr hh⟩
    exact ⟨neg_le_neg hl, hz⟩
  have hs : Function.Surjective g := fun r ↦
    ⟨⟨DeletedRadius.ofPlane (-SorgenfreyLine.toReal r, 0), rfl⟩,
      SorgenfreyLine.toReal.injective (neg_neg _)⟩
  have hl : LindelofSpace (D × D) := isLindelof_univ_iff.mp (IsClosedEmbedding.isLindelof_preimage
    (hd.isClosedEmbedding_subtypeVal.prodMap hd.isClosedEmbedding_subtypeVal)
    isLindelof_univ)
  apply SorgenfreyLine.not_lindelofSpace_prod
  apply isLindelof_univ_iff.mp
  rw [← (hs.prodMap hs).range_eq]
  exact isLindelof_range (hg.prodMap hg)

end TopologyByExample.MengerMore

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.MengerTree
section _Consolidated_011

/-!
# Finite selections on trees of countable open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames

variable {X S : Type} [TopologicalSpace X]

/-- An increasing sequence of open sets covering the space. -/
structure Sweep (X : Type) [TopologicalSpace X] where
  /-- The member at each index of the cover. -/
  sets : ℕ → Set X
  opened : ∀ n, IsOpen (sets n)
  mono : Monotone sets
  full : ∀ x, ∃ n, x ∈ sets n

/-- In increasing covers finite selections can be replaced by one bound. -/
theorem bounded (V : ℕ → Sweep X) (h : Wins .point .fin .sequence X) :
    ∃ b : ℕ → ℕ, ∀ x, ∃ n, x ∈ (V n).sets (b n) := by
  classical
  let U n := range (V n).sets
  have hu (n : ℕ) : Legal .point (U n) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (V n).opened,
      fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨k, hk⟩ := (V n).full x
    exact ⟨_, mem_range_self k, singleton_subset_iff.mpr hk⟩
  obtain ⟨F, -, hf⟩ := h.out
  obtain ⟨hs, hc⟩ := hf U hu
  have aux (n : ℕ) : ∃ b, ∀ A ∈ F U n, A ⊆ (V n).sets b := by
    choose! f hsel using fun A (ha : A ∈ F U n) ↦ (hs n).1 ha
    have hfin : (F U n).Finite := (hs n).2
    obtain ⟨b, hb⟩ := (hfin.image f).bddAbove
    exact ⟨b, fun A ha ↦ (hsel A ha) ▸ (V n).mono (hb (mem_image_of_mem f ha))⟩
  choose b hb using aux
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨A, ha, hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨n, hb n A hn (hx (mem_singleton x))⟩

/-- Duncan's sequences can grow faster than any prescribed bounds. -/
theorem duncan : ¬Wins .point .fin .sequence DuncanSpace := by
  intro h
  let V (n : ℕ) : Sweep DuncanSpace :=
    { sets := fun k ↦ {x | x.val.1 n ≤ k}
      opened := fun k ↦ (isOpen_discrete (Iic k)).preimage
        ((continuous_apply n).comp DuncanSpace.continuous_sequence)
      mono := fun _ _ h _ hx ↦ le_trans hx h
      full := fun x ↦ ⟨x.val.1 n, le_refl (x.val.1 n)⟩ }
  obtain ⟨b, hb⟩ := bounded V h
  obtain ⟨n, hn⟩ := hb (DuncanSpace.sparsePoint b)
  exact (DuncanSpace.bound_sparseAbove b n).not_ge hn

/-- At a node, admit points covered by some initial move j ≤ k for which
all responses up to j lead to points admitted by the corresponding child. -/
private def combine (U : Sweep X) (V : ℕ → Sweep X) : Sweep X where
  sets k := ⋃ j ≤ k, U.sets j ∩ ⋂ i ∈ Finset.Iic j, (V i).sets k
  opened k := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (U.opened j).inter
    (isOpen_biInter_finset (s := Finset.Iic j) (fun i _ ↦ (V i).opened k))
  mono := by
    intro k l h x hx
    obtain ⟨j, hj, hx, hm⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨j, hj.trans h, hx,
      mem_iInter₂.mpr fun i hi ↦ (V i).mono h (mem_iInter₂.mp hm i hi)⟩
  full x := by
    obtain ⟨j, hj⟩ := U.full x
    choose k hk using fun i ↦ (V i).full x
    obtain ⟨m, hm⟩ := ((finite_Iic j).image k).bddAbove
    exact ⟨max m j, mem_iUnion₂.mpr ⟨j, le_max_right .., hj, mem_iInter₂.mpr fun i hi ↦
      (V i).mono ((hm (mem_image_of_mem _ (Finset.mem_Iic.mp hi))).trans (le_max_left ..)) (hk i)⟩⟩


private def depth (U : S → Sweep X) (next : S → ℕ → S) : ℕ → S → Sweep X
  | 0, s => U s
  | n+1, s => combine (U s) (fun k ↦ depth U next n (next s k))

/-- A tree of increasing covers refutes Menger when every branch misses a point. -/
theorem tree (U : S → Sweep X) (next : S → ℕ → S) (root : S)
    (miss : ∀ b : ℕ → ℕ, ∃ (s : ℕ → S) (x : X), s 0 = root ∧
      (∀ i, s (i+1) = next (s i) (b i)) ∧ ∀ i, x ∉ (U (s i)).sets (b i)) :
    ¬Wins .point .fin .sequence X := by
  intro h
  obtain ⟨b, hb⟩ := bounded (fun n ↦ depth U next n root) h
  obtain ⟨s, x, h0, hs, hx⟩ := miss b
  have aux (n i : ℕ) : x ∉ (depth U next n (s i)).sets (b (i+n)) := by
    induction n generalizing i with
    | zero => exact hx i
    | succ n ih =>
      intro ht
      obtain ⟨j, _, hj, hm⟩ := mem_iUnion₂.mp ht
      have hlt : b i < j := lt_of_not_ge fun h ↦ hx i ((U (s i)).mono h hj)
      apply ih (i+1)
      rw [hs, show i+1+n = i+(n+1) by omega]
      exact mem_iInter₂.mp hm _ (Finset.mem_Iic.mpr hlt.le)
  obtain ⟨n, hn⟩ := hb x
  exact aux n 0 (by simpa [h0] using hn)

end TopologyByExample.MengerMore

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.MengerErdos
section _Consolidated_012

/-!
# A sequence of open covers for Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames ErdosSpace

/-- Avoid the selections at each coordinate by choosing a nearby rational. -/
theorem erdos : ¬Wins .point .fin .sequence ErdosSpace := by
  intro h
  choose r hi hp hu using fun n : ℕ ↦
    exists_irrational_btwn (show 0 < (1/2 : ℝ)^n by positivity)
  let V (n : ℕ) : Sweep ErdosSpace :=
    { sets := fun k ↦ {x | 1 / ((k : ℝ)+1) < |inclusion x n - r n|}
      opened := fun k ↦ isOpen_lt continuous_const
        ((continuous_coordinate n).sub continuous_const).abs
      mono := by
        intro k l h x hx
        change 1 / ((l : ℝ)+1) < |inclusion x n - r n|
        apply lt_of_le_of_lt _ (show 1 / ((k : ℝ)+1) < |inclusion x n - r n| from hx)
        exact one_div_le_one_div_of_le (by positivity) (by gcongr)
      full := by
        intro x
        have hn : inclusion x n ≠ r n :=
          fun he ↦ hi n ⟨coordinate x n, (coordinate_cast x n).trans he⟩
        exact exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hn)) }
  obtain ⟨b, hb⟩ := bounded V h
  have aux (n : ℕ) : ∃ q : ℚ, ‖q‖ ≤ (1/2 : ℝ)^n ∧
      |(q : ℝ) - r n| ≤ 1 / ((b n : ℝ)+1) := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (max_lt (hp n)
      (show r n - 1 / ((b n : ℝ)+1) < r n from sub_lt_self _ (by positivity)))
    obtain ⟨hl, hr⟩ := max_lt_iff.mp hq
    refine ⟨q, ?_, ?_⟩
    · rw [← Rat.norm_cast_real, Real.norm_eq_abs, abs_of_pos hl]
      exact (hq'.trans (hu n)).le
    rw [abs_of_neg (sub_neg.mpr hq')]
    linarith
  choose q hq hclose using aux
  let x : ErdosSpace :=
    ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q hq⟩, fun n ↦ ⟨q n, rfl⟩⟩
  obtain ⟨n, hn⟩ := hb x
  exact (hclose n).not_gt hn

end TopologyByExample.MengerMore

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.MengerIntervals
section _Consolidated_013

/-!
# Nested rational cuts obstructing finite selections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames

private structure Band where
  lo : ℝ
  hi : ℚ
  lt : lo < (hi : ℝ)
  index : ℕ

private def threshold (s : Band) (k : ℕ) : ℝ := s.hi - 1 / ((k : ℝ) + 1)

private def Step (s : Band) (k : ℕ) (q : ℚ) (t : Band) : Prop :=
  s.lo < t.lo ∧ threshold s k < t.lo ∧ (t.hi : ℝ) < s.hi ∧
  (q : ℝ) ∉ Icc t.lo t.hi ∧ t.index = s.index + 1

private theorem step (s : Band) (k : ℕ) (q : ℚ) : ∃ t, Step s k q t := by
  have ht : threshold s k < s.hi := sub_lt_self _ (by positivity)
  have h := max_lt s.lt ht
  by_cases hq : (q : ℝ) < s.hi
  · obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (max_lt h hq)
    obtain ⟨a, ha, ha'⟩ := exists_between hr
    obtain ⟨⟨hl, hk⟩, hq'⟩ := (max_lt_iff.mp ha).imp_left max_lt_iff.mp
    exact ⟨⟨a, r, ha', s.index+1⟩, hl, hk, hr', fun he ↦ hq'.not_ge he.1, rfl⟩
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
  obtain ⟨a, ha, ha'⟩ := exists_between hr
  exact ⟨⟨a, r, ha', s.index+1⟩, (max_lt_iff.mp ha).1, (max_lt_iff.mp ha).2, hr',
    fun he ↦ hq (lt_of_le_of_lt he.2 hr'), rfl⟩

variable {X : Type} [TopologicalSpace X]

/-- A closed part carrying an interval of irrational values and admitting
relatively open final rays at rational cuts gives a tree of bad covers. -/
theorem cuts (D : Set X) (g : X → ℝ) (hg : Continuous g)
    (ho : ∀ q : ℚ, IsOpen {x | x ∉ D ∨ (q : ℝ) ≤ g x})
    (hr : ∀ r : ℝ, r ∈ Ioo (0 : ℝ) (1/4) → Irrational r → ∃ x ∈ D, g x = r) :
    ¬Wins .point .fin .sequence X := by
  let U (s : Band) : Sweep X :=
    { sets := fun k ↦ {x | x ∉ D ∨ (s.hi : ℝ) ≤ g x} ∪ g ⁻¹' Iio (threshold s k)
      opened := fun k ↦ (ho _).union (isOpen_Iio.preimage hg)
      mono := by
        intro k l h
        apply union_subset_union_right
        apply preimage_mono
        apply Iio_subset_Iio
        apply sub_le_sub_left
        exact one_div_le_one_div_of_le (by positivity) (by gcongr)
      full := by
        intro x
        by_cases hx : (s.hi : ℝ) ≤ g x
        · exact ⟨0, Or.inl (.inr hx)⟩
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr (lt_of_not_ge hx))
        exact ⟨n, Or.inr (show g x < threshold s n by unfold threshold; linarith)⟩ }
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  choose next hn using fun (s : Band) (k : ℕ) ↦ step s k (e s.index)
  let root : Band := ⟨0, 1/4, by norm_num, 0⟩
  apply tree U next root
  intro b
  let s : ℕ → Band := Nat.rec root (fun i u ↦ next u (b i))
  have hs (i : ℕ) : Step (s i) (b i) (e (s i).index) (s (i+1)) := hn _ _
  have hl : StrictMono (fun i ↦ (s i).lo) := strictMono_nat_of_lt_succ fun i ↦ (hs i).1
  have hu : StrictAnti (fun i ↦ ((s i).hi : ℝ)) :=
    strictAnti_nat_of_succ_lt fun i ↦ (hs i).2.2.1
  have cross (i j : ℕ) : (s i).lo ≤ (s j).hi := by
    rcases le_total i j with h | h
    · exact (hl.monotone h).trans (s j).lt.le
    exact (s i).lt.le.trans (hu.antitone h)
  let r := sSup (range fun i ↦ (s i).lo)
  have hr' (i : ℕ) : r ≤ (s i).hi :=
    csSup_le (range_nonempty _) (forall_mem_range.mpr fun j ↦ cross j i)
  have hl' (i : ℕ) : (s i).lo < r :=
    (hs i).1.trans_le (le_csSup ⟨_, forall_mem_range.mpr fun j ↦ cross j 0⟩ ⟨i+1, rfl⟩)
  have hu' (i : ℕ) : r < (s i).hi := (hr' (i+1)).trans_lt (hs i).2.2.1
  have hi (i : ℕ) : (s i).index = i := by
    induction i with
    | zero => rfl
    | succ i ih => rw [(hs i).2.2.2.2, ih]
  have hirr : Irrational r := by
    rintro ⟨q, hq⟩
    obtain ⟨i, rfl⟩ := he q
    have hm := (hs i).2.2.2.1
    rw [hi, hq] at hm
    exact hm ⟨(hl' (i+1)).le, hr' (i+1)⟩
  have h0 : r < 1/4 := by
    have hh : r < ((1/4 : ℚ) : ℝ) := hu' 0
    simpa using hh
  obtain ⟨x, hx, hgx⟩ := hr r ⟨hl' 0, h0⟩ hirr
  refine ⟨s, x, rfl, fun _ ↦ rfl, fun i h ↦ ?_⟩
  rcases h with (h | h) | h
  · exact h hx
  · exact (hu' i).not_ge (hgx ▸ h)
  exact ((hs i).2.1.trans (hl' (i+1))).not_gt (show r < threshold (s i) (b i) by rwa [← hgx])


private theorem irr {D : Set X} {g : X → ℝ} (hg : Continuous g) (hd : IsClosed D)
    (hi : ∀ x ∈ D, Irrational (g x))
    (hr : ∀ r : ℝ, r ∈ Ioo (0 : ℝ) (1/4) → Irrational r → ∃ x ∈ D, g x = r) :
    ¬Wins .point .fin .sequence X := by
  apply cuts D g hg _ hr
  intro q
  convert hd.isOpen_compl.union ((isOpen_Ioi (a := (q : ℝ))).preimage hg) using 1
  ext x
  change (x ∉ D ∨ (q : ℝ) ≤ g x) ↔ x ∉ D ∨ (q : ℝ) < g x
  by_cases h : x ∈ D
  · have hn : (q : ℝ) ≠ g x := fun he ↦ hi x h ⟨q, he⟩
    simp [h, le_iff_lt_or_eq, hn]
  simp [h]

open IndiscreteExtension in
theorem indiscrete_rational : ¬Wins .point .fin .sequence IndiscreteRationalExtension := by
  exact irr (g := toReal) continuous_toReal isOpen_preimage.isClosed_compl
    (fun _ hx ↦ hx) (fun r _ hr ↦ ⟨toReal.symm r, hr, rfl⟩)

open DiscreteExtension in
theorem discrete_rational : ¬Wins .point .fin .sequence DiscreteRationalExtension := by
  have ho : IsOpen (toReal ⁻¹' range ((↑) : ℚ → ℝ) : Set DiscreteRationalExtension) :=
    isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((DiscreteExtension.isOpen_singleton (x := x) hx).mem_nhds (mem_singleton x))
      (singleton_subset_iff.mpr hx)
  exact irr (g := toReal) continuous_toReal ho.isClosed_compl
    (fun _ hx ↦ hx) (fun r _ hr ↦ ⟨toReal.symm r, hr, rfl⟩)

open SorgenfreyLine in
theorem sorgenfrey : ¬Wins .point .fin .sequence SorgenfreyLine := by
  apply cuts univ toReal continuous_toReal
  · intro q
    convert SorgenfreyLine.isOpen_Ici (toReal.symm q) using 1
    ext x
    simp only [mem_ofPred_eq, mem_univ, not_true_eq_false, false_or]
    rfl
  exact fun r _ _ ↦ ⟨toReal.symm r, mem_univ _, rfl⟩

open DeletedRadius DeletedDiscPlane in
theorem deleted : ¬Wins .point .fin .sequence DeletedRadius := by
  let D := {x : DeletedRadius | (DeletedRadius.toPlane x).2 = 0}
  have hd : IsClosed D := isClosed_eq (continuous_snd.comp DeletedRadius.continuous_toPlane)
    continuous_const
  apply cuts D (fun x ↦ -(DeletedRadius.toPlane x).1)
    (continuous_fst.comp DeletedRadius.continuous_toPlane).neg
  · intro q
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases h : x ∈ D
    · have hb := hx.resolve_left (not_not.mpr h)
      let p := DeletedRadius.toPlane x
      have ho : IsOpen (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) p 1 : Set DeletedRadius) :=
        isOpen_nbhd add_notMem p 1
      refine mem_of_superset (ho.mem_nhds ⟨p, mem_nbhd_self zero_notMem _ one_pos, rfl⟩) ?_
      rintro _ ⟨w, hw, rfl⟩
      refine or_iff_not_imp_left.mpr fun hn ↦ ?_
      have he : w.2 = 0 := not_not.mp hn
      have hl : w.1 ≤ p.1 := le_of_not_gt fun hh ↦ hw.2
        ⟨he.trans (show p.2 = 0 from h).symm, sub_pos.mpr hh⟩
      exact hb.trans (neg_le_neg hl)
    exact mem_of_superset (hd.isOpen_compl.mem_nhds h) fun _ hz ↦ .inl hz
  exact fun r _ _ ↦ ⟨DeletedRadius.ofPlane (-r, 0), rfl, neg_neg r⟩


open KnasterKuratowski in
theorem fan : ¬Wins .point .fin .sequence KnasterKuratowskiFan := by
  obtain ⟨c, hc, hne, -⟩ := exists_not_mem_endpoints zero_mem_cantorSet one_pos
  let g (x : KnasterKuratowskiFan) := x.val.2
  let D := {x : KnasterKuratowskiFan | g x ≤ 1/4 ∧ x.val.1 = c * (1 - 2 * g x) + g x}
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have hd : IsClosed D := (isClosed_le hg continuous_const).inter
    (isClosed_eq (continuous_fst.comp continuous_subtypeVal)
      ((continuous_const.mul (continuous_const.sub (continuous_const.mul hg))).add hg))
  apply irr hg hd
  · intro x hx
    have he : legPoint (c, g x) = x.val := Prod.ext hx.2.symm rfl
    have hp : x.val ∈ puncturedFan := by
      rcases x.property with h | h
      · have hh : g x = 1/2 := congrArg Prod.snd (show x.val = apex from h)
        linarith [hx.1]
      exact h
    obtain ⟨h₁, h₂⟩ := mem_puncturedFan_iff.mp hp
    rw [← he, legParam_legPoint (show (c, g x).2 ≠ 1/2 from h₁)] at h₂
    exact fun h ↦ hne (h₂.2.2.mpr h)
  intro r hr hi
  have hp : (c, r) ∈ params :=
    ⟨hc, ⟨hr.1.le, show r < 1/2 by linarith [hr.2]⟩, iff_of_false hne hi⟩
  exact ⟨⟨legPoint (c, r), .inr ⟨_, hp, rfl⟩⟩, ⟨hr.2.le, rfl⟩, rfl⟩

end TopologyByExample.MengerMore

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.NaturalsPowerMetacompact
section _Consolidated_014

/-!
# Countable metacompactness of uncountable discrete powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NaturalsPowerMetacompact

/-- The omega-one power of the discrete naturals. -/
abbrev X := OmegaOne → ℕ
/-- A finite set of coordinate-value requirements. -/
abbrev Partial := Finset (OmegaOne × ℕ)

/-- The functions satisfying a finite set of requirements. -/
def cylinder (p : Partial) : Set X := {x | ∀ a ∈ p, x a.1 = a.2}
/-- The coordinates mentioned by a finite set of requirements. -/
def dom (p : Partial) : Finset OmegaOne := p.image Prod.fst

/-- A realizable finite requirement with no repeated values at distinct coordinates. -/
def good (p : Partial) : Prop :=
  (cylinder p).Nonempty ∧ ∀ a ∈ p, ∀ b ∈ p, a.2 = b.2 → a.1 = b.1

/-- Functions whose values at most n occur at most once. -/
def smallFibres (n : ℕ) : Set X :=
  {f | ∀ a b, f a ≤ n → f a = f b → a = b}

/-- Adding requirements shrinks a cylinder. -/
lemma cylinder_antitone {p q : Partial} (hpq : p ⊆ q) : cylinder q ⊆ cylinder p :=
  fun _ hx a ha ↦ hx a (hpq ha)

/-- A coordinate in the domain has a prescribed value. -/
lemma graph_mem_dom {p : Partial} {a : OmegaOne} (ha : a ∈ dom p) :
    ∃ n, (a, n) ∈ p := by
  obtain ⟨⟨b, n⟩, hp, he⟩ := Finset.mem_image.mp ha
  exact ⟨n, he ▸ hp⟩

/-- Injective finite requirements extend injectively over a prescribed countable segment. -/
lemma extend_good (p : Partial) (hp : good p) (α : OmegaOne) (n : ℕ) :
    ∃ f ∈ cylinder p, f ∈ smallFibres n ∧ Set.InjOn f (Iic α) := by
  classical
  obtain ⟨x, hx⟩ := hp.1
  let : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat (Iic α)
  let K := n + (dom p).sup x + 1
  let f : X := fun a ↦ if a ∈ dom p then x a else
    if h : a ≤ α then K + e ⟨a, h⟩ else K
  have hK : n < K := by dsimp [K]; omega
  have hxK : ∀ a ∈ dom p, x a < K := by
    intro a ha
    have hh := Finset.le_sup ha (f := x)
    dsimp [K]
    omega
  have hfix : ∀ a ∈ dom p, f a = x a := fun a ha ↦ by simp [f, ha]
  have hlarge : ∀ a ∉ dom p, K ≤ f a := by
    intro a ha
    simp only [f, ite_eq_right ha]
    split_ifs <;> omega
  have hinj : Set.InjOn x (dom p) := by
    intro a ha b hb hab
    obtain ⟨i, hi⟩ := graph_mem_dom ha
    obtain ⟨j, hj⟩ := graph_mem_dom hb
    exact hp.2 (a, i) hi (b, j) hj ((hx _ hi).symm.trans (hab.trans (hx _ hj)))
  refine ⟨f, ?_, ?_, ?_⟩
  · intro a ha
    rw [hfix a.1 (Finset.mem_image_of_mem Prod.fst ha)]
    exact hx a ha
  · intro a b hsmall hab
    have ha : a ∈ dom p := by
      by_contra h
      have := hlarge a h
      omega
    have hb : b ∈ dom p := by
      by_contra h
      have := hlarge b h
      omega
    exact hinj ha hb (by simpa only [hfix a ha, hfix b hb] using hab)
  · intro a ha b hb hab
    by_cases hap : a ∈ dom p
    · by_cases hbp : b ∈ dom p
      · exact hinj hap hbp (by simpa only [hfix a hap, hfix b hbp] using hab)
      · have h1 := hxK a hap
        have h2 := hlarge b hbp
        rw [hfix a hap] at hab
        omega
    · by_cases hbp : b ∈ dom p
      · have h1 := hxK b hbp
        have h2 := hlarge a hap
        rw [hfix b hbp] at hab
        omega
      · have heq : e ⟨a, ha⟩ = e ⟨b, hb⟩ := by
          simpa [f, hap, hbp, show a ≤ α from ha, show b ≤ α from hb] using hab
        exact congrArg Subtype.val (he heq)

/-- An open neighbourhood contains a cylinder extending prescribed finite requirements. -/
lemma choose_cylinder {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U)
    (p : Partial) (hxp : x ∈ cylinder p) :
    ∃ q : Partial, p ⊆ q ∧ x ∈ cylinder q ∧ cylinder q ⊆ U := by
  classical
  obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp hU x hx
  refine ⟨p ∪ F.image (fun a ↦ (a, x a)), Finset.subset_union_left, ?_, ?_⟩
  · intro a ha
    rcases Finset.mem_union.mp ha with ha | ha
    · exact hxp a ha
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp ha
      rfl
  · intro y hy
    apply hsub
    intro a ha
    have he := hy (a, x a) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ ha))
    rw [he]
    exact (hA a ha).2

/-- Open supersets of small-fibre sets have injective kernels with countably avoidable petals. -/
lemma kernel_step (p : Partial) (hp : good p) (n : ℕ) (U : Set X)
    (hU : IsOpen U) (hnU : smallFibres n ⊆ U) :
    ∃ r : Partial, good r ∧ p ⊆ r ∧ ∀ C : Set OmegaOne, C.Countable →
      ∃ q : Partial, r ⊆ q ∧ cylinder q ⊆ U ∧ (cylinder q).Nonempty ∧
        ∀ a ∈ q, a.1 ∈ C → a ∈ r := by
  classical
  choose f hfp hfn hfi using fun α ↦ extend_good p hp α n
  choose q hpq hfq hqU using fun α ↦ choose_cylinder hU (hnU (hfn α)) p (hfp α)
  obtain ⟨r, hr⟩ := finiteSupportKernel Set.univ (not_countable_univ) q
  have hpR : p ⊆ r := by
    obtain ⟨α, _, _, hRq, havoid⟩ := hr ∅ countable_empty p p.countable_toSet
    exact fun a ha ↦ havoid a (hpq α ha) ha
  have hgood : good r := by
    obtain ⟨β, hβ⟩ := (dom r).finite_toSet.bddAbove
    obtain ⟨α, _, hα, hRq, _⟩ := hr (Iic β) (OmegaOne.countable_Iic β)
      ∅ countable_empty
    refine ⟨⟨f α, cylinder_antitone hRq (hfq α)⟩, ?_⟩
    intro a ha b hb hab
    have haa : a.1 ≤ α := (hβ (Finset.mem_image_of_mem Prod.fst ha)).trans
      (lt_of_not_ge hα).le
    have hba : b.1 ≤ α := (hβ (Finset.mem_image_of_mem Prod.fst hb)).trans
      (lt_of_not_ge hα).le
    exact hfi α haa hba ((hfq α a (hRq ha)).trans (hab.trans (hfq α b (hRq hb)).symm))
  refine ⟨r, hgood, hpR, fun C hC ↦ ?_⟩
  obtain ⟨α, _, _, hRq, havoid⟩ := hr ∅ countable_empty (C ×ˢ (Set.univ : Set ℕ))
    (hC.prod (countable_univ))
  exact ⟨q α, hRq, hqU α, ⟨f α, hfq α⟩, fun a ha hC ↦ havoid a ha ⟨hC, mem_univ _⟩⟩

/-- Requirements are consistent when equal coordinates have equal values. -/
def consistent (s : Set (OmegaOne × ℕ)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a.1 = b.1 → a.2 = b.2

/-- Consistent requirements admit a total extension. -/
lemma exists_extension {s : Set (OmegaOne × ℕ)} (hs : consistent s) :
    ∃ f : X, ∀ a ∈ s, f a.1 = a.2 := by
  classical
  let f : X := fun i ↦ if h : ∃ n, (i, n) ∈ s then h.choose else 0
  refine ⟨f, fun a ha ↦ ?_⟩
  have hex : ∃ n, (a.1, n) ∈ s := ⟨a.2, ha⟩
  simp only [f, dite_eq_left hex]
  exact hs (a.1, hex.choose) hex.choose_spec a ha rfl

/-- A realizable finite requirement is consistent. -/
lemma consistent_of_nonempty {p : Partial} (hp : (cylinder p).Nonempty) :
    consistent p := by
  obtain ⟨x, hx⟩ := hp
  intro a ha b hb he
  exact (hx a ha).symm.trans ((congrArg x he).trans (hx b hb))

/-- Countable open supersets of the small-fibre sets have nonempty intersection. -/
lemma open_supersets_inter_nonempty (U : ℕ → Set X) (hU : ∀ n, IsOpen (U n))
    (hF : ∀ n, smallFibres n ⊆ U n) : (⋂ n, U n).Nonempty := by
  classical
  let P := {p : Partial // good p}
  have hstep (n : ℕ) (p : P) : ∃ r : P, p.val ⊆ r.val ∧
      ∀ C : Set OmegaOne, C.Countable → ∃ q : Partial,
        r.val ⊆ q ∧ cylinder q ⊆ U n ∧ (cylinder q).Nonempty ∧
          ∀ a ∈ q, a.1 ∈ C → a ∈ r.val := by
    obtain ⟨r, hr, hpr, hrest⟩ := kernel_step p.val p.property n (U n) (hU n) (hF n)
    exact ⟨⟨r, hr⟩, hpr, hrest⟩
  choose next hnext using hstep
  have hempty : good ∅ := ⟨⟨fun _ ↦ 0, by simp [cylinder]⟩, by simp⟩
  let R : ℕ → P := Nat.rec ⟨∅, hempty⟩ (fun n p ↦ next n p)
  have hRstep (n : ℕ) : (R n).val ⊆ (R (n + 1)).val := (hnext n (R n)).1
  have hRmono : Monotone (fun n ↦ (R n).val) := monotone_nat_of_le_succ hRstep
  let H : Set (OmegaOne × ℕ) := ⋃ n, ((R n).val : Set (OmegaOne × ℕ))
  have hHcount : H.Countable := countable_iUnion fun n ↦ (R n).val.countable_toSet
  have hH : consistent H := by
    intro a ha b hb hab
    obtain ⟨m, hm⟩ := mem_iUnion.mp ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact consistent_of_nonempty (R (max m n)).property.1 a
      (hRmono (le_max_left _ _) hm) b (hRmono (le_max_right _ _) hn) hab
  let compatible (p : Partial) : Prop :=
    ∀ a ∈ p, ∀ b ∈ H, a.1 = b.1 → a.2 = b.2
  let S := {p : Partial // consistent p ∧ compatible p}
  have hemptyS : consistent (∅ : Partial) ∧ compatible ∅ := by
    constructor <;> intro a ha <;> simp at ha
  have step (n : ℕ) (s : S) : ∃ t : S,
      s.val ⊆ t.val ∧ cylinder t.val ⊆ U n := by
    let C : Set OmegaOne := Prod.fst '' H ∪ dom s.val
    have hC : C.Countable := (hHcount.image Prod.fst).union (dom s.val).countable_toSet
    obtain ⟨q, hrq, hqU, hqne, havoid⟩ := (hnext n (R n)).2 C hC
    have hqH : compatible q := by
      intro a ha b hb hab
      have har : a ∈ (R (n + 1)).val := havoid a ha (Or.inl ⟨b, hb, hab.symm⟩)
      exact hH a (mem_iUnion.mpr ⟨n + 1, har⟩) b hb hab
    have hcross : ∀ a ∈ s.val, ∀ b ∈ q, a.1 = b.1 → a.2 = b.2 := by
      intro a ha b hb hab
      have hbr : b ∈ (R (n + 1)).val := havoid b hb
        (Or.inr (hab ▸ Finset.mem_image_of_mem Prod.fst ha))
      exact s.property.2 a ha b (mem_iUnion.mpr ⟨n + 1, hbr⟩) hab
    have ht : consistent (s.val ∪ q : Partial) ∧ compatible (s.val ∪ q) := by
      constructor
      · intro a ha b hb hab
        rcases Finset.mem_union.mp ha with ha | ha <;>
          rcases Finset.mem_union.mp hb with hb | hb
        · exact s.property.1 a ha b hb hab
        · exact hcross a ha b hb hab
        · exact (hcross b hb a ha hab.symm).symm
        · exact consistent_of_nonempty hqne a ha b hb hab
      · intro a ha b hb hab
        rcases Finset.mem_union.mp ha with ha | ha
        · exact s.property.2 a ha b hb hab
        · exact hqH a ha b hb hab
    exact ⟨⟨s.val ∪ q, ht⟩, Finset.subset_union_left,
      (cylinder_antitone Finset.subset_union_right).trans hqU⟩
  choose nextS hnextS using step
  let T : ℕ → S := Nat.rec ⟨∅, hemptyS⟩ (fun n s ↦ nextS n s)
  have hTmono : Monotone (fun n ↦ (T n).val) :=
    monotone_nat_of_le_succ fun n ↦ (hnextS n (T n)).1
  have hTall : consistent (⋃ n, ((T n).val : Set (OmegaOne × ℕ))) := by
    intro a ha b hb hab
    obtain ⟨m, hm⟩ := mem_iUnion.mp ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact (T (max m n)).property.1 a (hTmono (le_max_left _ _) hm)
      b (hTmono (le_max_right _ _) hn) hab
  obtain ⟨f, hf⟩ := exists_extension hTall
  refine ⟨f, mem_iInter.mpr fun n ↦ (hnextS n (T n)).2 ?_⟩
  exact fun a ha ↦ hf a (mem_iUnion.mpr ⟨n + 1, ha⟩)

/-- The small-fibre condition is closed. -/
lemma isClosed_smallFibres (n : ℕ) : IsClosed (smallFibres n) := by
  have hc (a b : OmegaOne) : Continuous (fun f : X ↦ (f a, f b)) :=
    (continuous_apply a).prodMk (continuous_apply b)
  have hh (a b : OmegaOne) : IsClosed {f : X | f a ≤ n → f a = f b → a = b} :=
    (isClosed_discrete {v : ℕ × ℕ | v.1 ≤ n → v.1 = v.2 → a = b}).preimage (hc a b)
  simpa only [smallFibres, ofPred_forall] using isClosed_iInter fun a ↦ isClosed_iInter (hh a)

/-- An uncountable power of the discrete naturals is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace X := by
  intro h
  have hanti : Antitone smallFibres := fun n m hnm f hf a b hfa hab ↦
    hf a b (hfa.trans hnm) hab
  have hempty : ⋂ n, smallFibres n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro f hf
    have hinj : Function.Injective f := fun a b hab ↦ mem_iInter.mp hf (f a) a b le_rfl hab
    exact not_countable (α := OmegaOne) hinj.countable
  obtain ⟨U, hU, hF, hbad⟩ := exists_open_supersets_of_countablyMetacompactSpace
    smallFibres isClosed_smallFibres hanti hempty
  exact (open_supersets_inter_nonempty U hU hF).ne_empty hbad

/-- A discrete power indexed by a set containing omega one cannot be countably metacompact. -/
theorem not_countablyMetacompactSpace_of_embedding {ι : Type*} (e : OmegaOne ↪ ι) :
    ¬CountablyMetacompactSpace (ι → ℕ) := by
  classical
  intro h
  let r : (ι → ℕ) → X := fun f a ↦ f (e a)
  let s : X → (ι → ℕ) := fun f i ↦ if h : ∃ a, e a = i then f h.choose else 0
  have hs : Continuous s := by
    apply continuous_pi
    intro i
    dsimp [s]
    split_ifs
    · exact continuous_apply _
    · exact continuous_const
  have hr : Continuous r := continuous_pi fun a ↦ continuous_apply (e a)
  have hrs : Function.LeftInverse r s := by
    intro f
    funext a
    have he : ∃ b, e b = e a := ⟨a, rfl⟩
    simp only [r, s, dite_eq_left he]
    exact congrArg f (e.injective he.choose_spec)
  exact not_countablyMetacompactSpace (countablyMetacompactSpace_of_retract hs hr hrs)

/-- The continuum power of the naturals is not countably metacompact. -/
theorem not_countablyMetacompactContinuum :
    ¬CountablyMetacompactSpace NaturalsContinuumPower := by
  have hΩ : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk ((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle : Cardinal.mk OmegaOne ≤ Cardinal.mk unitInterval := by
    rw [hΩ, Cardinal.mk_unitInterval]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  exact not_countablyMetacompactSpace_of_embedding e

end TopologyByExample.NaturalsPowerMetacompact

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.SigmaRelativelyCompact
section _Consolidated_015

/-!
# Core-compact Lindelöf spaces and regular σ-relatively compact spaces

A Lindelöf core-compact space is σ-relatively compact: every point has an open neighbourhood
way below the whole space, and such a neighbourhood is covered by finitely many members of every
open cover. In a regular space the closure of a set covered by finitely many members of every
open cover is compact, so a regular σ-relatively compact space is σ-compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X]

/-- A Lindelöf core-compact space is σ-relatively compact. -/
theorem coreCompact_lindelof_sigmaRelative [CoreCompactSpace X] [LindelofSpace X] :
    CoverGames.SigmaRelative X := by
  have hc : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V univ :=
    fun x ↦ CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  choose V hVo hxV hVw using hc
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := X)).elim_countable_subcover V hVo
    fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩
  by_cases hne : r.Nonempty
  · obtain ⟨f, hf⟩ := hr.exists_eq_range hne
    refine ⟨fun n ↦ V (f n), eq_univ_of_forall fun x ↦ ?_, fun n U hU ↦ ?_⟩
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
      obtain ⟨n, rfl⟩ : y ∈ range f := hf ▸ hy
      exact mem_iUnion.mpr ⟨n, hxy⟩
    · have hsub : univ ⊆ ⋃₀ U := fun x _ ↦ by
        obtain ⟨u, hu, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
        exact ⟨u, hu, hx rfl⟩
      obtain ⟨F, hF, hFfin, hVF⟩ := (hVw (f n)).2 U hU.2.1 hsub
      exact ⟨F, hF, hFfin, hVF⟩
  · rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    refine ⟨fun _ ↦ ∅, ?_, fun n U _ ↦ ⟨∅, empty_subset _, finite_empty, by simp⟩⟩
    simp only [iUnion_empty]
    ext x
    simpa using (mem_iUnion₂.mp (hcov (mem_univ x))).elim fun y hy ↦ by simp at hy

/-- In a regular space, the closure of a set covered by finitely many members of every open cover is
compact. -/
theorem isCompact_closure_of_bounded [RegularSpace X] {A : Set X}
    (hA : ∀ U : Set (Set X), CoverGames.Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) :
    IsCompact (closure A) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
  by_cases hne : (closure A).Nonempty
  · have hc : ∀ x : closure A, ∃ (i : ι) (O : Set X), IsOpen O ∧ (x : X) ∈ O ∧ closure O ⊆ W i := by
      intro x
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
      obtain ⟨s, ⟨hs, hsc⟩, hsW⟩ := (closed_nhds_basis (x : X)).mem_iff.mp ((hWo i).mem_nhds hi)
      refine ⟨i, interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, ?_⟩
      exact (closure_minimal interior_subset hsc).trans hsW
    choose i O hOo hxO hOW using hc
    let g : Option (closure A) → Set X := fun o ↦ o.elim (closure A)ᶜ fun x ↦ O x
    have hL : CoverGames.Legal .point (range g) := by
      refine ⟨⟨_, ⟨none, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨o, rfl⟩
        cases o with
        | none => exact isClosed_closure.isOpen_compl
        | some x => exact hOo x
      · rintro _ ⟨y, rfl⟩
        by_cases hy : y ∈ closure A
        · exact ⟨_, ⟨some ⟨y, hy⟩, rfl⟩, singleton_subset_iff.mpr (hxO ⟨y, hy⟩)⟩
        · exact ⟨_, ⟨none, rfl⟩, singleton_subset_iff.mpr hy⟩
    obtain ⟨V, hV, hVfin, hAV⟩ := hA _ hL
    obtain ⟨t, -, htfin, hAt⟩ := (Set.exists_subset_image_finite_and (f := g) (s := univ)
      (p := fun V : Set (Set X) ↦ A ⊆ ⋃₀ V)).mp ⟨V, by simpa using hV, hVfin, hAV⟩
    have hTfin : {x : closure A | some x ∈ t}.Finite :=
      htfin.preimage (Option.some_injective _).injOn
    have hAT : A ⊆ ⋃ x ∈ {x : closure A | some x ∈ t}, O x := by
      intro a ha
      obtain ⟨_, ⟨o, ho, rfl⟩, hao⟩ := hAt ha
      cases o with
      | none => exact absurd (subset_closure ha) hao
      | some x => exact mem_iUnion₂.mpr ⟨x, ho, hao⟩
    refine ⟨hTfin.toFinset.image i, ?_⟩
    calc closure A ⊆ closure (⋃ x ∈ {x : closure A | some x ∈ t}, O x) := closure_mono hAT
      _ = ⋃ x ∈ {x : closure A | some x ∈ t}, closure (O x) := hTfin.closure_biUnion _
      _ ⊆ _ := by
        refine iUnion₂_subset fun x hx ↦ (hOW x).trans ?_
        exact subset_iUnion₂_of_subset (i x) (Finset.mem_image_of_mem _ (hTfin.mem_toFinset.mpr hx))
          subset_rfl
  · rw [not_nonempty_iff_eq_empty] at hne
    exact ⟨∅, by simp [hne]⟩

/-- A regular σ-relatively compact space is σ-compact. -/
theorem regular_sigmaRelative_sigmaCompact [RegularSpace X] [h : CoverGames.SigmaRelative X] :
    SigmaCompactSpace X := by
  obtain ⟨s, hs, hp⟩ := h.out
  refine ⟨⟨fun n ↦ closure (s n), fun n ↦ isCompact_closure_of_bounded (hp n), ?_⟩⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  exact mem_iUnion.mpr ⟨n, subset_closure hn⟩

end TopologyByExample.SatE

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.StrategicSelection
section _Consolidated_016

/-!
# Selecting from ω-covers using an ordinary winning strategy

For each history of an ordinary strategy, the intersections of the possible responses to
subcovers of an ω-cover form another ω-cover, possibly including the whole space. Select
from these to catch all sets of size at most n, and use a fresh block of innings for each
of the countably many resulting histories. Along a branch that keeps catching n prescribed
points the ordinary strategy must eventually catch the last point too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {r : Size}

private abbrev Move (X : Type*) [TopologicalSpace X] :=
  {A : Set (Set X) // Legal .point A}

private def Large (A : Set (Set X)) : Prop := (∀ u ∈ A, IsOpen u) ∧ Covers .omega A

private def Selects (r : Size) (X : Type*) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ j, Large (U j)) →
    ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ n → ∃ j, ∃ u ∈ W j, ↑s ⊆ u

private theorem finiteResponse {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | fin => exact h
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact finite_singleton _

private theorem block {k : ℕ} (ih : Selects r X k)
    (F : Move X → Set (Set X)) (hf : ∀ A, F A ⊆ A.val ∧ r.allows (F A))
    (U : ℕ → Set (Set X)) (hU : ∀ j, Large (U j)) :
    ∃ (W : ℕ → Set (Set X)) (g : ℕ → Move X),
      (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ k → ∃ i j, F (g i) ⊆ W j ∧ ↑s ⊆ ⋂₀ F (g i) := by
  classical
  let B (j : ℕ) := {v | ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v}
  have hb (j : ℕ) : Large (B j) := by
    constructor
    · rintro _ ⟨A, hA, rfl⟩
      exact (finiteResponse (hf A).2).isOpen_sInter fun u hu ↦
        (hU j).1 _ (hA ((hf A).1 hu))
    intro s hs
    let V := {u ∈ U j | s ⊆ u}
    obtain ⟨a, ha, hsa⟩ := (hU j).2 s hs
    have hv : Legal .point V := by
      refine ⟨⟨a, ha, hsa⟩, fun u hu ↦ (hU j).1 u hu.1, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨b, hb, hsb⟩ := (hU j).2 _ (Set.Finite.insert x hs)
      exact ⟨b, ⟨hb, (subset_insert _ _).trans hsb⟩, singleton_subset_iff.mpr (hsb (by simp))⟩
    let A : Move X := ⟨V, hv⟩
    exact ⟨_, ⟨A, fun _ h ↦ h.1, rfl⟩, subset_sInter fun _ hu ↦ ((hf A).1 hu).2⟩
  obtain ⟨T, ht, hc⟩ := ih _ hb
  have pick (j : ℕ) (v : T j) : ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v.val :=
    (ht j).1 v.property
  choose a ha he using pick
  let W (j : ℕ) := ⋃ v : T j, F (a j v)
  have hfT (j : ℕ) := finiteResponse (ht j).2
  have hW (j : ℕ) : W j ⊆ U j ∧ r.allows (W j) := by
    refine ⟨iUnion_subset fun v ↦ (hf _).1.trans (ha j v), ?_⟩
    have hall := (ht j).2
    have hr (v : T j) := (hf (a j v)).2
    cases r with
    | fin =>
      have := (hfT j).to_subtype
      exact finite_iUnion fun v ↦ hr v
    | one =>
      obtain ⟨u, hu⟩ := hall
      let v : T j := ⟨u, hu.symm ▸ mem_singleton _⟩
      have eq : W j = F (a j v) := by
        refine Subset.antisymm (iUnion_subset fun w ↦ ?_) (subset_iUnion (fun z ↦ F (a j z)) v)
        have hw : w = v := Subtype.ext (show w.val ∈ ({u} : Set (Set X)) from hu ▸ w.property)
        exact hw ▸ Subset.rfl
      rw [eq]
      exact hr v
  let D := ⋃ j, range (a j)
  have hd : D.Countable := countable_iUnion fun j ↦ by
    have := (hfT j).to_subtype
    exact countable_range _
  obtain ⟨j, u, hu, -⟩ := hc ∅ (by simp)
  obtain ⟨g, hg⟩ := hd.exists_eq_range
    ⟨_, mem_iUnion.mpr ⟨j, mem_range_self (f := a j) ⟨u, hu⟩⟩⟩
  refine ⟨W, g, hW, fun s hs ↦ ?_⟩
  obtain ⟨l, w, hw, hsw⟩ := hc s hs
  let v : T l := ⟨w, hw⟩
  have hmem : a l v ∈ D := mem_iUnion.mpr ⟨l, mem_range_self v⟩
  obtain ⟨i, hi⟩ := show a l v ∈ range g from hg ▸ hmem
  exact ⟨i, l, hi.symm ▸ subset_iUnion (fun z ↦ F (a l z)) v, by rw [hi, he]; exact hsw⟩

private def node (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) : List ℕ → ℕ → Move X
  | [] => initial
  | i :: a => Function.update (node g initial a) a.length (g a (node g initial a) i)

private def branch (next : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => next (branch next n) :: branch next n

private theorem along (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) (next : List ℕ → ℕ) :
    ∃ P : ℕ → Move X, ∀ n, (branch next n).length = n ∧
      ∀ i, i ≤ n → P i = node g initial (branch next (n + 1)) i := by
  refine ⟨fun i ↦ node g initial (branch next (i + 1)) i, ?_⟩
  intro n
  induction n with
  | zero => exact ⟨rfl, fun i hi ↦ by rw [Nat.eq_zero_of_le_zero hi]⟩
  | succ n ih =>
    have hl : (branch next (n + 1)).length = n + 1 := by
      rw [branch, List.length_cons, ih.1]
    refine ⟨hl, fun i hi ↦ ?_⟩
    rcases hi.eq_or_lt with rfl | hlt
    · rfl
    rw [ih.2 i (Nat.le_of_lt_succ hlt), show branch next (n + 2) =
      next (branch next (n+1)) :: branch next (n+1) from by rw [branch], node, hl,
      Function.update_of_ne hlt.ne]

private theorem selects [Nonempty X] (h : Wins .point r .history X) (n : ℕ) : Selects r X n := by
  classical
  induction n with
  | zero =>
    intro U hU
    choose v hv _ using fun j ↦ (hU j).2 ∅ (finite_empty)
    refine ⟨fun j ↦ {v j}, fun j ↦ ⟨singleton_subset_iff.mpr (hv j), ?_⟩, fun s hs ↦ ?_⟩
    · cases r
      · exact ⟨_, rfl⟩
      · exact finite_singleton _
    · rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs)]
      exact ⟨0, _, mem_singleton _, by simp⟩
  | succ n ih =>
    intro U hU
    obtain ⟨F, agree, wins⟩ := h.out
    let e := Denumerable.eqv (List ℕ × ℕ)
    let response (a : List ℕ) (H : ℕ → Move X) (A : Move X) :=
      F (fun i ↦ (Function.update H a.length A i).val) a.length
    have valid (a : List ℕ) (H : ℕ → Move X) (A : Move X) :
        response a H A ⊆ A.val ∧ r.allows (response a H A) := by
      have hv := (wins (fun i ↦ (Function.update H a.length A i).val)
        (fun i ↦ (Function.update H a.length A i).property)).1 a.length
      exact ⟨by simpa only [Function.update_self] using hv.1, hv.2⟩
    choose W g hw catchSet using fun (a : List ℕ) (H : ℕ → Move X) ↦
      block ih _ (valid a H) (fun j ↦ U (e (a, j))) (fun j ↦ hU _)
    let initial (i : ℕ) : Move X :=
      ⟨{univ}, ⟨⟨_, mem_singleton _⟩, by simp, fun h ↦ (h rfl).elim,
        fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩⟩⟩
    let R (a : List ℕ) := W a (node g initial a)
    refine ⟨fun j ↦ R (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply, R] using
        hw (e.symm j).1 (node g initial (e.symm j).1) (e.symm j).2
    have hex : ∃ x : X, (s.erase x).card ≤ n := by
      by_cases he : s = ∅
      · exact ⟨Classical.arbitrary X, by simp [he]⟩
      obtain ⟨x, hx⟩ := Finset.ne_empty_iff_nonempty.mp he
      exact ⟨x, by rw [Finset.card_erase_of_mem hx]; omega⟩
    obtain ⟨x, hcard⟩ := hex
    choose next j sub hit using fun a ↦ catchSet a (node g initial a) (s.erase x) hcard
    obtain ⟨P, hp⟩ := along g initial next
    obtain ⟨u, hu, hxu⟩ := (wins (fun i ↦ (P i).val) (fun i ↦ (P i).property)).2
      {x} ⟨x, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hu
    let a := branch next m
    have hresp : u ∈ response a (node g initial a) (g a (node g initial a) (next a)) := by
      have eq := agree (fun i ↦ (P i).val)
        (fun i ↦ (node g initial (branch next (m + 1)) i).val) m
        (fun i hi ↦ congrArg Subtype.val ((hp m).2 i hi))
      rw [eq] at hm
      unfold response
      rw [show a.length = m from (hp m).1]
      simpa only [branch, node, (hp m).1, a] using hm
    refine ⟨e (a, j a), u, by simp only [Equiv.symm_apply_apply]; exact sub a hresp, ?_⟩
    intro y hy
    by_cases hxy : y = x
    · exact hxu (by simp [hxy])
    exact mem_sInter.mp (hit a (Finset.mem_erase.mpr ⟨hxy, hy⟩)) u hresp

/-- An ordinary winning strategy gives selections capturing all finite sets. -/
theorem Wins.omegaSelection (h : Wins .point r .history X) : Wins .omega r .sequence X := by
  classical
  have pick (U : ℕ → Set (Set X)) (hU : ∀ j, Legal .omega (U j)) :
      ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧ Covers .omega (⋃ j, W j) := by
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := (hU 0).1
      have heq : u = univ := eq_univ_of_forall fun x ↦ isEmptyElim x
      exact (hU 0).2.2.1 (by simp) (heq ▸ hu)
    let e := Denumerable.eqv (ℕ × ℕ)
    choose W hw cover using fun n ↦ selects h n (fun j ↦ U (e (n, j)))
      (fun _ ↦ ⟨(hU _).2.1, (hU _).2.2.2⟩)
    refine ⟨fun j ↦ W (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply] using hw (e.symm j).1 (e.symm j).2
    change s.Finite at hs
    obtain ⟨j, u, hu, hsu⟩ := cover hs.toFinset.card hs.toFinset le_rfl
    exact ⟨u, mem_iUnion.mpr ⟨e (hs.toFinset.card, j),
      by simp only [Equiv.symm_apply_apply]; exact hu⟩,
      by simpa using hsu⟩
  choose! W hw using pick
  refine ⟨W, fun U V n he ↦ ?_, hw⟩
  exact congrArg (fun Z ↦ W Z n) (funext fun i ↦ he i trivial)

end TopologyByExample.CoverGames

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.StrategicSelectionGames
section _Consolidated_017

/-!
# Strategically Rothberger spaces with `Gδ` points are countable

Galvin's theorem: if the second player has a winning strategy in the Rothberger game and every point
is a `Gδ`, then the space is countable. The proof builds a countable tree of histories of the
game, in which the nodes are indexed by finite sequences of natural numbers. The tree
construction (`node`, `path`, `play`) is stated for an arbitrary rule `c` choosing the next move
from the history so far, and is reused for the games theorem of Telgársky in
`TopologyByExample.Theorems.TelgarskyMenger`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*}

/-- The history `p` up to turn `n`, followed by the move `U` at every later turn. -/
def extend (p : ℕ → Set (Set X)) (n : ℕ) (U : Set (Set X)) : ℕ → Set (Set X) :=
  fun i ↦ if i < n then p i else U

theorem extend_of_lt {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : i < n) :
    extend p n U i = p i := by
  simp [extend, h]

theorem extend_of_le {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : n ≤ i) :
    extend p n U i = U := by
  simp [extend, not_lt.mpr h]

/-- The history reached by following the sequence of choices `s` (most recent choice first):
the choice `k` after the history `p` of length `n` is the move `c p n k`. -/
def node (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) : List ℕ → ℕ → Set (Set X)
  | [] => fun _ ↦ ∅
  | k :: s => Function.update (node c s) s.length (c (node c s) s.length k)

/-- The branch of choices determined by a rule `g` choosing the next number from the previous
ones (most recent first). -/
def path (g : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => g (path g n) :: path g n

/-- The sequence of moves along the branch `path g`. -/
def play (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) (g : List ℕ → ℕ) (n : ℕ) : Set (Set X) :=
  c (node c (path g n)) n (g (path g n))

theorem length_path (g : List ℕ → ℕ) (n : ℕ) : (path g n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [path, ih]

theorem node_cons_self {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k : ℕ} :
    node c (k :: s) s.length = c (node c s) s.length k := by
  simp [node]

theorem play_def {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ} {n : ℕ} :
    play c g n = c (node c (path g n)) n (g (path g n)) := by
  simp [play]

theorem node_cons_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k i : ℕ}
    (h : i < s.length) : node c (k :: s) i = node c s i := by
  simp [node, Function.update_of_ne h.ne]

/-- The history along the branch agrees with the moves played. -/
theorem node_path_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ}
    {i m : ℕ} (h : i < m) : node c (path g m) i = play c g i := by
  have h' : i + 1 ≤ m := h
  induction m, h' using Nat.le_induction with
  | base =>
    simp [path, node, play, length_path]
  | succ m hm ih =>
    rw [path, node_cons_of_lt (by rw [length_path]; omega)]
    exact ih (by omega)

/-- A history-dependent response to the branch only sees the history so far and the current move. -/
theorem response_play {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hF : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n) (g : List ℕ → ℕ) (n : ℕ) :
    F (play c g) n = F (extend (node c (path g n)) n (play c g n)) n := by
  refine hF _ _ n fun i hi ↦ ?_
  rcases hi.lt_or_eq with hi | rfl
  · simp [extend, hi, node_path_of_lt hi]
  · simp [extend]

variable [TopologicalSpace X]

/-- The legal moves along the branch, if the rule always makes legal moves after legal
histories. -/
theorem play_legal {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} (g : List ℕ → ℕ)
    (hc : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) → CoverGames.Legal .point (c p n k)) :
    ∀ n, CoverGames.Legal .point (play c g n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    refine hc _ _ _ fun i hi ↦ ?_
    rw [node_path_of_lt hi]
    exact ih i hi

/-- **Galvin's theorem.** A strategically Rothberger space with `Gδ` points is countable. -/
theorem countable_of_strategicallyRothberger_gdeltaPoints
    (hG : ∀ x : X, IsGδ ({x} : Set X)) (h : CoverGames.Wins .point .one .history X) :
    Countable X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  choose V hVo hV using fun x : X ↦ (hG x).eq_iInter_nat
  have claim : ∀ (p : ℕ → Set (Set X)) (n : ℕ), ∃ (x : X) (c : ℕ → Set (Set X)),
      (∀ i < n, CoverGames.Legal .point (p i)) → ∀ k, CoverGames.Legal .point (c k) ∧
        ∃ w ∈ F (extend p n (c k)) n, w ⊆ V x k := by
    intro p n
    by_cases hp : ∀ i < n, CoverGames.Legal .point (p i)
    · have sub : ∃ x : X, ∀ W : Set X, IsOpen W → x ∈ W → ∃ U, CoverGames.Legal .point U ∧
          ∃ w ∈ F (extend p n U) n, w ⊆ W := by
        by_contra hcon
        push Not at hcon
        choose W hWo hxW hW using hcon
        have hL : CoverGames.Legal .point (range W) := by
          refine ⟨⟨_, ⟨hX.some, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
          · rintro _ ⟨x, rfl⟩
            exact hWo x
          · rintro _ ⟨x, rfl⟩
            exact ⟨_, ⟨x, rfl⟩, singleton_subset_iff.mpr (hxW x)⟩
        have hLe : ∀ i, CoverGames.Legal .point (extend p n (range W) i) := by
          intro i
          by_cases hi : i < n
          · simpa [extend, hi] using hp i hi
          · simpa [extend, hi] using hL
        obtain ⟨hs, -⟩ := hw _ hLe
        obtain ⟨a, ha⟩ : ∃ a, F (extend p n (range W)) n = {a} := (hs n).2
        have hmem : a ∈ range W := by
          have := (hs n).1 (show a ∈ F (extend p n (range W)) n by rw [ha]; rfl)
          simpa [extend] using this
        obtain ⟨y, rfl⟩ := hmem
        exact hW y (range W) hL (W y) (by rw [ha]; rfl) subset_rfl
      obtain ⟨x, hx⟩ := sub
      have hxk : ∀ k, x ∈ V x k := fun k ↦ by
        have : x ∈ ({x} : Set X) := rfl
        rw [hV x] at this
        exact mem_iInter.mp this k
      choose c hc using fun k ↦ hx (V x k) (hVo x k) (hxk k)
      exact ⟨x, c, fun _ k ↦ hc k⟩
    · exact ⟨hX.some, fun _ ↦ ∅, fun hp' ↦ absurd hp' hp⟩
  choose xs cs hxc using claim
  refine Function.Surjective.countable (f := fun s : List ℕ ↦ xs (node cs s) s.length) ?_
  intro y
  by_contra hy
  push Not at hy
  have hk : ∀ s : List ℕ, ∃ k, y ∉ V (xs (node cs s) s.length) k := by
    intro s
    by_contra hcon
    push Not at hcon
    have : y ∈ ({xs (node cs s) s.length} : Set X) := by
      rw [hV]
      exact mem_iInter.mpr hcon
    exact hy s this.symm
  choose g hg using hk
  have hlegal : ∀ n, CoverGames.Legal .point (play cs g n) :=
    play_legal g fun p n k hp ↦ (hxc p n hp k).1
  obtain ⟨hs, hcov⟩ := hw (play cs g) hlegal
  obtain ⟨u, hu, hyu⟩ := hcov {y} ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hpre : ∀ i < n, CoverGames.Legal .point (node cs (path g n) i) := fun i hi ↦ by
    rw [node_path_of_lt hi]
    exact hlegal i
  obtain ⟨w, hw1, hw2⟩ := (hxc _ n hpre (g (path g n))).2
  have hplay : play cs g n = cs (node cs (path g n)) n (g (path g n)) := rfl
  rw [← hplay, ← response_play hF'] at hw1
  obtain ⟨a, ha⟩ : ∃ a, F (play cs g) n = {a} := (hs n).2
  rw [ha] at hn hw1
  have hua : u = a := hn
  have hwa : w = a := hw1
  have := hg (path g n)
  rw [length_path] at this
  exact this (hw2 (hwa.trans hua.symm ▸ hyu rfl))

end TopologyByExample.SatE

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.ThomasMetacompact
section _Consolidated_018

/-!
# Metacompactness of the Thomas plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.ThomasPlank

/-- The Thomas plank is metacompact by the deleted-product criterion. -/
theorem metacompactSpace : MetacompactSpace ThomasPlank := by
  apply metacompactSpace_deleted_prod_of_isolated
  · intro x hx
    cases x with
    | infty => exact (hx rfl).elim
    | coe x => exact FortSpaces.isOpen_singleton_coe x
  · intro y hy
    cases y with
    | infty => exact (hy rfl).elim
    | coe n => exact FortSpaces.isOpen_singleton_coe n

end TopologyByExample.ThomasPlank

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.UniformConeCompact
section _Consolidated_019

/-!
# Compact perfectly normal uniform cones

The registered uniform cone uses the bounded height interval `(0, 1]`.
Its existing continuous cylinder collapse gives compactness and perfect
normality. Local connectedness is reflected by the open positive cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A second-countable compact second factor preserves compact perfect normality. -/
theorem perfectlyNormalSpace_prod_of_secondCountable_right
    [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [CompactSpace Y] [T2Space Y] [PerfectlyNormalSpace Y] [SecondCountableTopology Y] :
    PerfectlyNormalSpace (X × Y) := by
  let : PerfectlyNormalSpace (Y × X) := SuslinCantorCone.perfectlyNormalSpace_prod
  exact (Homeomorph.prodComm X Y).isInducing.perfectlyNormalSpace

namespace UniformCone

omit [TopologicalSpace X] in
/-- A nonempty base gives distinct apex and height-one points. -/
theorem nontrivial [Nonempty X] : Nontrivial (UniformCone X) :=
  ⟨⟨apex, base (Classical.arbitrary X), (of_ne_apex _).symm⟩⟩

/-- The bounded uniform cone over a nonempty compact space is compact. -/
theorem compactSpace [Nonempty X] [CompactSpace X] : CompactSpace (UniformCone X) :=
  surjective_collapse.compactSpace continuous_collapse

/-- The bounded uniform cone over a nonempty compact perfectly normal Hausdorff
space is perfectly normal. -/
theorem perfectlyNormalSpace [Nonempty X] [CompactSpace X] [T2Space X]
    [PerfectlyNormalSpace X] : PerfectlyNormalSpace (UniformCone X) := by
  let : PerfectlyNormalSpace (X × unitInterval) :=
    perfectlyNormalSpace_prod_of_secondCountable_right
  exact SuslinCantorCone.perfectlyNormalSpace_image continuous_collapse surjective_collapse

/-- Local connectedness of the uniform cone forces local connectedness of its base. -/
theorem locallyConnectedSpace_of [LocallyConnectedSpace (UniformCone X)] :
    LocallyConnectedSpace X := by
  let : LocallyConnectedSpace (X × ConeHeight) := isOpenEmbedding_of.locallyConnectedSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  exact locallyConnectedSpace_of_prod_left (Y := ConeHeight)

/-- Metrizability of the cone passes to its embedded height-one copy. -/
theorem metrizableSpace_of [MetrizableSpace (UniformCone X)] : MetrizableSpace X :=
  isEmbedding_base.metrizableSpace

end UniformCone
end TopologyByExample

end

end _Consolidated_019
