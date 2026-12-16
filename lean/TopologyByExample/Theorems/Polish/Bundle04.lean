/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle08
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# `TopologyByExample.Theorems.Polish.Bundle04`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CdhSigmaCompactLocallyCompact
section _Consolidated_001

/-!
# TBE-OP-4921: σ-compact second-countable Hausdorff CDH spaces are locally compact

We prove `FrontierMined.SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire`: every
σ-compact, second-countable Hausdorff space `X` which is countable dense homogeneous is locally
compact. No Baire hypothesis is needed.

The argument works with the orbits of the homeomorphism group of `X`.

* Every orbit `O` is open, hence clopen. If `O` had empty interior, a countable set `D` dense in
  the complement of `O` would be dense in `X`, and a homeomorphism carrying `D` onto `D ∪ {p}`
  (with `p ∈ O`) would carry a point outside `O` to `p`.
* Countable sets `A, B ⊆ O` dense in `O` can be matched by a homeomorphism: add a fixed countable
  set dense in the complement of `O` to both, and use that homeomorphisms preserve `O`.
* If some compact set has interior meeting the orbit of `x`, transporting it by a homeomorphism
  gives a compact neighbourhood of `x`. So it suffices to rule out an orbit `O` meeting the
  interior of no compact set. Such an `O` has no isolated points and is uncountable. Using a
  countable basis and the compact covering `Kₙ` of `O`, pick a countable `D` dense in `O` with
  each `D ∩ Kₙ` finite; then `O \ D` is an `F_σ` set. By the Cantor–Bendixson theorem some `Kₙ`
  contains a nonempty perfect compact set `P`; let `E` be `D` together with a countable dense
  subset of `P`. A homeomorphism carries `D` onto `E`, so `O \ E` is also `F_σ`, and then the
  dense `G_δ` subsets `P ∖ (O \ E)` and `P \ E` of the compact Hausdorff (hence Baire) space `P`
  are disjoint, a contradiction.

The argument adapts the two-dense-sets technique of M. Hrušák and B. Zamora Avilés, *Countable
dense homogeneity of definable spaces* (arXiv:math/0402442): Lemma 2.1 there (after Fitzpatrick
and Zhou), the decomposition Lemma 2.2 and Theorem 2.3, all stated for separable metric spaces,
were read. The adaptation to Hausdorff σ-compact spaces (compact covering together with the
Cantor–Bendixson theorem, instead of metrizability of `X`) was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. No
published source stating the result for Hausdorff spaces that are not assumed metrizable was
found. It is not claimed as new, and has not been checked by a human. The result removes the
Baire hypothesis from
`TopologyByExample.PolishSpaces.sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- The orbit of `p` under the homeomorphism group of `X`. -/
def orbit (p : X) : Set X := {x | ∃ h : X ≃ₜ X, h p = x}

/-- A point lies in its own orbit. -/
theorem mem_orbit_self (p : X) : p ∈ orbit p := ⟨Homeomorph.refl X, rfl⟩

/-- Homeomorphisms preserve orbits. -/
theorem map_mem_orbit (h : X ≃ₜ X) {p x : X} (hx : x ∈ orbit p) : h x ∈ orbit p := by
  obtain ⟨g, rfl⟩ := hx
  exact ⟨g.trans h, rfl⟩

/-- A point lies in an orbit iff its image under a homeomorphism does. -/
theorem map_mem_orbit_iff (h : X ≃ₜ X) {p x : X} : h x ∈ orbit p ↔ x ∈ orbit p :=
  ⟨fun hx => by simpa using map_mem_orbit h.symm hx, map_mem_orbit h⟩

/-- Any two points of an orbit are related by a homeomorphism. -/
theorem exists_map_eq {p x y : X} (hx : x ∈ orbit p) (hy : y ∈ orbit p) :
    ∃ h : X ≃ₜ X, h x = y := by
  obtain ⟨g, rfl⟩ := hx
  obtain ⟨g', rfl⟩ := hy
  exact ⟨g.symm.trans g', by simp⟩

/-- Orbits that meet coincide: if `y` is in the orbits of `x` and `p`, then `x` is in the
orbit of `p`. -/
theorem mem_orbit_of_mem_orbit {p x y : X} (hy : y ∈ orbit x) (hyp : y ∈ orbit p) :
    x ∈ orbit p := by
  obtain ⟨g, rfl⟩ := hy
  exact (map_mem_orbit_iff g).1 hyp

/-- In a second-countable space every set has a countable subset whose closure contains it. -/
theorem exists_countable_subset_closure [SecondCountableTopology X] (S : Set X) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C := by
  obtain ⟨T, hTc, hTd⟩ := exists_countable_dense S
  refine ⟨Subtype.val '' T, image_subset_iff.2 fun x _ => x.property, hTc.image _, fun x hx => ?_⟩
  have : (⟨x, hx⟩ : S) ∈ closure T := hTd.closure_eq ▸ mem_univ _
  exact image_closure_subset_closure_image continuous_subtypeVal ⟨_, this, rfl⟩

variable [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]

/-- In a second-countable CDH space, two countable subsets of an orbit, each with closure
containing the orbit, are matched by a homeomorphism. -/
theorem exists_homeomorph_image_eq {p : X} {A B : Set X} (hA : A ⊆ orbit p) (hB : B ⊆ orbit p)
    (hAc : A.Countable) (hBc : B.Countable) (hAd : orbit p ⊆ closure A)
    (hBd : orbit p ⊆ closure B) : ∃ h : X ≃ₜ X, h '' A = B := by
  obtain ⟨C, hCO, hCc, hCd⟩ := exists_countable_subset_closure (orbit p)ᶜ
  have hdense : ∀ S : Set X, orbit p ⊆ closure S → Dense (S ∪ C) := fun S hS x => by
    by_cases hx : x ∈ orbit p
    · exact closure_mono subset_union_left (hS hx)
    · exact closure_mono subset_union_right (hCd hx)
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (A ∪ C) (B ∪ C) (hAc.union hCc)
    (hdense A hAd) (hBc.union hCc) (hdense B hBd)
  refine ⟨h, Subset.antisymm ?_ fun y hy => ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    have : h a ∈ B ∪ C := hh ▸ ⟨a, Or.inl ha, rfl⟩
    rcases this with hb | hc
    · exact hb
    · exact absurd ((map_mem_orbit_iff h).2 (hA ha)) (hCO hc)
  · have : y ∈ h '' (A ∪ C) := hh ▸ Or.inl hy
    obtain ⟨z, hz | hz, rfl⟩ := this
    · exact ⟨z, hz, rfl⟩
    · exact absurd ((map_mem_orbit_iff h).1 (hB hy)) (hCO hz)

/-- In a second-countable CDH space every orbit of the homeomorphism group is open. -/
theorem isOpen_orbit (p : X) : IsOpen (orbit p) := by
  have hne : (interior (orbit p)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, interior_eq_empty_iff_dense_compl] at hemp
    obtain ⟨D, hDO, hDc, hDd⟩ := exists_countable_subset_closure (orbit p)ᶜ
    have hD : Dense D := dense_closure.1 (hemp.mono hDd)
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hDc hD
      (hDc.insert p) (hD.mono (subset_insert _ _))
    have : p ∈ h '' D := hh ▸ mem_insert _ _
    obtain ⟨d, hd, hdp⟩ := this
    exact hDO hd ((map_mem_orbit_iff h).1 (hdp ▸ mem_orbit_self p))
  obtain ⟨q, hq⟩ := hne
  rw [isOpen_iff_mem_nhds]
  intro r hr
  obtain ⟨h, rfl⟩ := exists_map_eq (interior_subset hq) hr
  have hsub : h '' interior (orbit p) ⊆ orbit p := by
    rintro _ ⟨y, hy, rfl⟩
    exact map_mem_orbit h (interior_subset hy)
  exact mem_of_superset ((h.isOpenMap _ isOpen_interior).mem_nhds ⟨q, hq, rfl⟩) hsub

/-- In a second-countable CDH space every orbit of the homeomorphism group is closed. -/
theorem isClosed_orbit (p : X) : IsClosed (orbit p) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  exact mem_of_superset ((isOpen_orbit x).mem_nhds (mem_orbit_self x))
    fun y hy hyp => hx (mem_orbit_of_mem_orbit hy hyp)

variable [T2Space X] [SigmaCompactSpace X]

/-- In a σ-compact, second-countable Hausdorff CDH space, every orbit meets the interior of some
compact set. -/
theorem exists_isCompact_interior_inter_orbit (p : X) :
    ∃ K, IsCompact K ∧ (interior K ∩ orbit p).Nonempty := by
  by_contra H
  simp only [not_exists, not_and, not_nonempty_iff_eq_empty] at H
  set O := orbit p with hO
  have hOo : IsOpen O := isOpen_orbit p
  have hOc : IsClosed O := isClosed_orbit p
  have hsub : ∀ K U : Set X, IsCompact K → IsOpen U → U.Nonempty → U ⊆ O → ¬U ⊆ K := by
    intro K U hK hU ⟨u, hu⟩ hUO hUK
    exact (H K hK).subset (⟨interior_maximal hUK hU hu, hUO hu⟩ : u ∈ interior K ∩ O)
  -- No point of `O` is isolated.
  have hiso : ∀ x ∈ O, {x} ∉ 𝓝 x := fun x hx hn =>
    hsub {x} (interior {x}) isCompact_singleton isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.2 hn⟩ (interior_subset.trans (singleton_subset_iff.2 hx))
      interior_subset
  -- `O` is uncountable.
  have hunc : ¬O.Countable := by
    intro hc
    have hd : O ⊆ closure (O \ {p}) := by
      intro x hx
      rw [mem_closure_iff_nhds]
      intro U hU
      by_cases hxp : x = p
      · subst hxp
        by_contra hne
        refine hiso x hx (mem_of_superset (inter_mem hU (hOo.mem_nhds hx)) ?_)
        rintro y ⟨hyU, hyO⟩
        by_contra hyx
        exact hne ⟨y, hyU, hyO, hyx⟩
      · exact ⟨x, mem_of_mem_nhds hU, hx, hxp⟩
    obtain ⟨h, hh⟩ := exists_homeomorph_image_eq subset_rfl sdiff_subset hc
      (hc.mono sdiff_subset) subset_closure hd
    have hp : p ∈ h '' O := ⟨h.symm p, map_mem_orbit h.symm (mem_orbit_self p), by simp⟩
    rw [hh] at hp
    exact hp.2 rfl
  -- The compact covering of `O`.
  set K : ℕ → Set X := fun n => compactCovering X n ∩ O with hK
  have hKc : ∀ n, IsCompact (K n) := fun n => (isCompact_compactCovering X n).inter_right hOc
  have hKmono : ∀ {m n}, m ≤ n → K m ⊆ K n := fun h =>
    inter_subset_inter_left _ (compactCovering_subset X h)
  have hKU : O ⊆ ⋃ n, K n := fun x hx => by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (iUnion_compactCovering X ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, hn, hx⟩
  -- A countable set `D`, dense in `O`, meeting each `K n` in a finite set.
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis X
  let S : Set (Set X) := {U ∈ b | U ⊆ O ∧ U.Nonempty}
  have hSne : S.Nonempty := by
    obtain ⟨U, hUb, hpU, hUO⟩ := hb.exists_subset_of_mem_open (mem_orbit_self p) hOo
    exact ⟨U, hUb, hUO, p, hpU⟩
  obtain ⟨f, hf⟩ : ∃ f : ℕ → Set X, S = range f :=
    (hbc.mono (sep_subset _ _)).exists_eq_range hSne
  have hfS : ∀ n, f n ∈ S := fun n => hf ▸ mem_range_self n
  have hx : ∀ n, ∃ x, x ∈ f n ∧ x ∉ K n := fun n => by
    obtain ⟨hb', hO', hne⟩ := hfS n
    by_contra! hall
    exact hsub (K n) (f n) (hKc n) (hb.isOpen hb') hne hO' hall
  choose x hxf hxK using hx
  set D := range x with hD
  have hDO : D ⊆ O := range_subset_iff.2 fun n => (hfS n).2.1 (hxf n)
  have hDc : D.Countable := countable_range x
  have hDd : O ⊆ closure D := by
    intro y hy
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨V, hVb, hyV, hVU⟩ := hb.mem_nhds_iff.1 (inter_mem hU (hOo.mem_nhds hy))
    have hVS : V ∈ S := ⟨hVb, hVU.trans inter_subset_right, y, hyV⟩
    rw [hf] at hVS
    obtain ⟨n, rfl⟩ := hVS
    exact ⟨x n, (hVU (hxf n)).1, n, rfl⟩
  have hDK : ∀ n, (D ∩ K n).Finite := fun n => by
    refine ((finite_lt_nat n).image x).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hmn
    exact hxK m (hKmono (not_lt.1 hmn) hm)
  -- `O \ D` is `F_σ`.
  have hG : IsGδ (O \ D)ᶜ := by
    have : (O \ D)ᶜ = ⋂ n, ((K n)ᶜ ∪ (D ∩ K n)) := by
      ext y
      simp only [mem_compl_iff, Set.mem_sdiff, mem_iInter, mem_union, mem_inter_iff, not_and,
        not_not]
      constructor
      · intro hy n
        by_cases hyK : y ∈ K n
        · exact Or.inr ⟨hy hyK.2, hyK⟩
        · exact Or.inl hyK
      · intro hy hyO
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hKU hyO)
        rcases hy n with h | h
        · exact absurd hn h
        · exact h.1
    rw [this]
    exact IsGδ.iInter fun n => (hKc n).isClosed.isOpen_compl.isGδ.union (hDK n).isGδ
  -- A nonempty perfect compact set `P ⊆ O`.
  obtain ⟨m, hm⟩ : ∃ m, ¬(K m).Countable := by
    by_contra! hall
    exact hunc ((countable_iUnion hall).mono hKU)
  obtain ⟨P, hPperf, hPne, hPK⟩ :=
    exists_perfect_nonempty_of_isClosed_of_not_countable (hKc m).isClosed hm
  have hPO : P ⊆ O := hPK.trans inter_subset_right
  have : CompactSpace P :=
    isCompact_iff_compactSpace.1 ((hKc m).of_isClosed_subset hPperf.isClosed hPK)
  have : Nonempty P := hPne.to_subtype
  obtain ⟨T, hTc, hTd⟩ := exists_countable_dense P
  set E := Subtype.val '' T ∪ D with hE
  have hEO : E ⊆ O := union_subset (image_subset_iff.2 fun y _ => hPO y.property) hDO
  have hEc : E.Countable := (hTc.image _).union hDc
  have hEd : O ⊆ closure E := hDd.trans (closure_mono subset_union_right)
  -- A homeomorphism carries `D` onto `E`, so `O \ E` is `F_σ`.
  obtain ⟨h, hh⟩ := exists_homeomorph_image_eq hDO hEO hDc hEc hDd hEd
  have hG' : IsGδ (O \ E)ᶜ := by
    have hDE : ∀ y, h.symm y ∈ D ↔ y ∈ E := fun y => by
      rw [← hh]
      constructor
      · intro hd
        exact ⟨_, hd, h.apply_symm_apply y⟩
      · rintro ⟨z, hz, rfl⟩
        simpa using hz
    have : (O \ E)ᶜ = h.symm ⁻¹' (O \ D)ᶜ := by
      ext y
      simp only [mem_compl_iff, mem_preimage, Set.mem_sdiff, hO, map_mem_orbit_iff, hDE]
    rw [this]
    exact hG.preimage h.symm.continuous
  -- Two disjoint dense `G_δ` subsets of the Baire space `P`.
  have hEP : (Subtype.val ⁻¹' E : Set P).Countable := hEc.preimage Subtype.val_injective
  have hG1 : IsGδ (Subtype.val ⁻¹' (O \ E)ᶜ : Set P) := hG'.preimage continuous_subtypeVal
  have hG1d : Dense (Subtype.val ⁻¹' (O \ E)ᶜ : Set P) :=
    hTd.mono fun y hy hyOE => hyOE.2 (Or.inl ⟨y, hy, rfl⟩)
  have hG2d : Dense (Subtype.val ⁻¹' E : Set P)ᶜ := by
    have : (Subtype.val ⁻¹' E : Set P)ᶜ = ⋂ e ∈ (Subtype.val ⁻¹' E : Set P), ({e}ᶜ : Set P) := by
      ext y
      simp only [mem_compl_iff, mem_preimage, mem_iInter, mem_singleton_iff]
      exact ⟨fun hy e he hye => hy (hye ▸ he), fun hy hyE => hy y hyE rfl⟩
    rw [this]
    refine dense_biInter_of_isOpen (fun e _ => isOpen_compl_singleton) hEP fun e _ => ?_
    rw [dense_compl_singleton_iff_not_open]
    intro ho
    obtain ⟨U, hU, hUe⟩ := isOpen_induced_iff.1 ho
    have heU : (e : X) ∈ U := by
      have : e ∈ Subtype.val ⁻¹' U := hUe ▸ rfl
      exact this
    obtain ⟨z, ⟨hzU, hzP⟩, hze⟩ :=
      preperfect_iff_nhds.1 hPperf.preperfect e e.property U (hU.mem_nhds heU)
    have : (⟨z, hzP⟩ : P) ∈ Subtype.val ⁻¹' U := hzU
    rw [hUe] at this
    exact hze (congrArg Subtype.val this)
  obtain ⟨y, hy1, hy2⟩ := (Dense.inter_of_Gδ hG1 hEP.isGδ_compl hG1d hG2d).nonempty
  exact hy1 ⟨hPO y.property, hy2⟩

/-- Every σ-compact, second-countable Hausdorff countable dense homogeneous space is locally
compact. -/
theorem locallyCompactSpace : LocallyCompactSpace X := by
  have : WeaklyLocallyCompactSpace X := ⟨fun x => by
    obtain ⟨K, hK, q, hqK, hqO⟩ := exists_isCompact_interior_inter_orbit x
    obtain ⟨h, rfl⟩ := hqO
    exact ⟨h ⁻¹' K, h.isCompact_preimage.2 hK,
      h.continuous.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.1 hqK)⟩⟩
  infer_instance

end TopologyByExample.CdhLocallyCompact

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
section _Consolidated_002

/-!
# Pure-ZFC theorems for Parcel 3A (compactness, paracompactness, indiscrete products)

This file establishes:

* `TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace`:
  every compact normal biconnected space is strongly connected (no `T₀`/`T₁`/`T₂` needed).
* `TopologyByExample.countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace`:
  every ultraconnected countably metacompact space is countably compact.
* `TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace`:
  every locally connected zero-dimensional space is paracompact.
* Left-factor indiscrete product transfers for normality, complete normality, and perfect normality.
* Large indiscrete product transfers from local path connectedness to local arc connectedness.
* Countable metacompactness preservation for `PointAttachment`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-! ### Compact normal biconnected spaces are strongly connected -/

section CompactNormalBiconnected

variable {X : Type*} [TopologicalSpace X]

/-- In a compact normal space, if a closed subset `Y` admits no partition into disjoint closed
subsets separating `Y ∩ A` from `Y ∩ B` (where `A, B` are disjoint closed subsets of `X`), then
`Y` contains a preconnected closed subset meeting both `A` and `B`. -/
private theorem exists_preconnected_inter_both_of_no_closed_separation
    [CompactSpace X] [NormalSpace X] {Y A B : Set X}
    (hY : IsClosed Y) (hA : IsClosed A) (hB : IsClosed B)
    (hno : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ →
      Y ⊆ F₁ ∪ F₂ → Disjoint (Y ∩ F₁) (Y ∩ F₂) → Y ∩ A ⊆ F₁ → Y ∩ B ⊆ F₂ → False) :
    ∃ K : Set X, IsClosed K ∧ K ⊆ Y ∧ IsPreconnected K ∧
      (K ∩ A).Nonempty ∧ (K ∩ B).Nonempty := by
  classical
  let S : Set (Set X) :=
    { C | IsClosed C ∧ C ⊆ Y ∧
      ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ →
        C ⊆ F₁ ∪ F₂ → Disjoint (C ∩ F₁) (C ∩ F₂) → C ∩ A ⊆ F₁ → C ∩ B ⊆ F₂ → False }
  have hYS : Y ∈ S := ⟨hY, Subset.rfl, hno⟩
  have hchain : ∀ c ⊆ S, IsChain (· ⊇ ·) c → c.Nonempty → ∃ lb ∈ S, ∀ a ∈ c, lb ⊆ a := by
    intro c hcS hc_chain hc_ne
    let K : Set X := ⋂₀ c
    have hKc : IsClosed K := isClosed_sInter fun C hC ↦ (hcS hC).1
    have hKY : K ⊆ Y := by
      obtain ⟨C₀, hC₀⟩ := hc_ne
      exact (sInter_subset_of_mem hC₀).trans (hcS hC₀).2.1
    refine ⟨K, ⟨hKc, hKY, fun F₁ F₂ hF₁ hF₂ hKsub hKdisj hKA hKB ↦ ?_⟩,
      fun C hC ↦ sInter_subset_of_mem hC⟩
    let K₁ : Set X := K ∩ F₁
    let K₂ : Set X := K ∩ F₂
    obtain ⟨U₁, U₂, hU₁, hU₂, hK₁U₁, hK₂U₂, hU₁₂⟩ :=
      normal_separation (hKc.inter hF₁) (hKc.inter hF₂) hKdisj
    have hKsubU : K ⊆ U₁ ∪ U₂ := fun x hxK ↦
      (hKsub hxK).elim (fun h1 ↦ Or.inl (hK₁U₁ ⟨hxK, h1⟩)) (fun h2 ↦ Or.inr (hK₂U₂ ⟨hxK, h2⟩))
    have hfin_cov : ∀ {U : Set X} {E : Set X}, IsOpen U → IsClosed E → K ∩ E ⊆ U →
        ∃ C ∈ c, C ∩ E ⊆ U := by
      intro U E hU hE hKEU
      by_contra hnone
      push Not at hnone
      have hne_inter : ∀ t : Finset c, (⋂ C ∈ t, ((C : Set X) ∩ E) \ U).Nonempty := by
        intro t
        rcases t.eq_empty_or_nonempty with rfl | htne
        · obtain ⟨C₀, hC₀⟩ := hc_ne
          obtain ⟨x, hx⟩ := Set.not_subset.1 (hnone C₀ hC₀)
          exact ⟨x, by simp⟩
        · have hmin : ∃ C₀ ∈ t, ∀ C ∈ t, (C₀ : Set X) ⊆ (C : Set X) := by
            induction htne using Finset.Nonempty.cons_induction with
            | singleton a => exact ⟨a, Finset.mem_singleton_self a, fun _ h ↦ by
                rw [Finset.mem_singleton.1 h]⟩
            | cons a s has hs ih =>
              obtain ⟨b, hbs, hble⟩ := ih
              rcases hc_chain.total a.property b.property with hba | hab
              · refine ⟨b, Finset.mem_cons_of_mem hbs, fun x hx ↦ ?_⟩
                rcases Finset.mem_cons.1 hx with rfl | hxs
                · exact hba
                · exact hble x hxs
              · refine ⟨a, Finset.mem_cons_self a s, fun x hx ↦ ?_⟩
                rcases Finset.mem_cons.1 hx with rfl | hxs
                · exact Subset.rfl
                · exact hab.trans (hble x hxs)
          obtain ⟨C₀, hC₀t, hC₀min⟩ := hmin
          obtain ⟨x, hxCE, hxU⟩ := Set.not_subset.1 (hnone C₀.val C₀.property)
          exact ⟨x, mem_iInter₂.2 fun C hCt ↦ ⟨⟨hC₀min C hCt hxCE.1, hxCE.2⟩, hxU⟩⟩
      have hcompact := isCompact_univ.elim_finite_subfamily_closed
        (fun C : c ↦ ((C : Set X) ∩ E) \ U)
        (fun C ↦ ((hcS C.property).1.inter hE).sdiff hU)
      have hEmpty : Disjoint (univ : Set X) (⋂ C : c, ((C : Set X) ∩ E) \ U) := by
        rw [disjoint_left]
        intro x _ hx
        rw [mem_iInter] at hx
        obtain ⟨C₀, hC₀⟩ := hc_ne
        have hxK : x ∈ K := mem_sInter.2 fun C hC ↦ (hx ⟨C, hC⟩).1.1
        have hxE : x ∈ E := (hx ⟨C₀, hC₀⟩).1.2
        exact (hx ⟨C₀, hC₀⟩).2 (hKEU ⟨hxK, hxE⟩)
      obtain ⟨t, ht⟩ := hcompact hEmpty
      obtain ⟨x, hx⟩ := hne_inter t
      exact disjoint_left.1 ht trivial hx
    obtain ⟨C₁, hC₁c, hC₁sub⟩ := hfin_cov (hU₁.union hU₂) isClosed_univ
      (by simpa [inter_univ] using hKsubU)
    obtain ⟨C₂, hC₂c, hC₂sub⟩ := hfin_cov hU₁ hA
      (fun x hx ↦ hK₁U₁ ⟨hx.1, hKA hx⟩)
    obtain ⟨C₃, hC₃c, hC₃sub⟩ := hfin_cov hU₂ hB
      (fun x hx ↦ hK₂U₂ ⟨hx.1, hKB hx⟩)
    have hmin3 : ∃ C ∈ c, C ⊆ C₁ ∧ C ⊆ C₂ ∧ C ⊆ C₃ := by
      rcases hc_chain.total hC₁c hC₂c with h21 | h12
      · rcases hc_chain.total hC₂c hC₃c with h32 | h23
        · exact ⟨C₃, hC₃c, h32.trans h21, h32, Subset.rfl⟩
        · exact ⟨C₂, hC₂c, h21, Subset.rfl, h23⟩
      · rcases hc_chain.total hC₁c hC₃c with h31 | h13
        · exact ⟨C₃, hC₃c, h31, h31.trans h12, Subset.rfl⟩
        · exact ⟨C₁, hC₁c, Subset.rfl, h12, h13⟩
    obtain ⟨C, hCc, hCC₁, hCC₂, hCC₃⟩ := hmin3
    have hCsubU : C ⊆ U₁ ∪ U₂ := fun x hxC ↦ hC₁sub ⟨hCC₁ hxC, trivial⟩
    have hCAsub : C ∩ A ⊆ U₁ := fun x hx ↦ hC₂sub ⟨hCC₂ hx.1, hx.2⟩
    have hCBsub : C ∩ B ⊆ U₂ := fun x hx ↦ hC₃sub ⟨hCC₃ hx.1, hx.2⟩
    refine (hcS hCc).2.2 (C \ U₂) (C \ U₁)
      ((hcS hCc).1.sdiff hU₂) ((hcS hCc).1.sdiff hU₁) ?_ ?_ ?_ ?_
    · intro x hxC
      rcases hCsubU hxC with h1 | h2
      · exact Or.inl ⟨hxC, fun h2 ↦ disjoint_left.1 hU₁₂ h1 h2⟩
      · exact Or.inr ⟨hxC, fun h1 ↦ disjoint_left.1 hU₁₂ h1 h2⟩
    · refine disjoint_left.2 fun x hx1 hx2 ↦ ?_
      rcases hCsubU hx1.1 with h1 | h2
      · exact hx2.2.2 h1
      · exact hx1.2.2 h2
    · intro x hx
      have h1 : x ∈ U₁ := hCAsub hx
      exact ⟨hx.1, fun h2 ↦ disjoint_left.1 hU₁₂ h1 h2⟩
    · intro x hx
      have h2 : x ∈ U₂ := hCBsub hx
      exact ⟨hx.1, fun h1 ↦ disjoint_left.1 hU₁₂ h1 h2⟩
  obtain ⟨K, -, hKS, hKmin⟩ := zorn_superset_nonempty S (fun c hcS hc_chain hc_ne ↦
    hchain c hcS hc_chain.symm hc_ne) Y hYS
  have hKA_ne : (K ∩ A).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hKS.2.2 ∅ univ isClosed_empty isClosed_univ (fun _ _ ↦ Or.inr trivial)
      (by simp) (by simp [hemp]) (subset_univ _)
  have hKB_ne : (K ∩ B).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hKS.2.2 univ ∅ isClosed_univ isClosed_empty (fun _ _ ↦ Or.inl trivial)
      (by simp) (subset_univ _) (by simp [hemp])
  have hKconn : IsPreconnected K := by
    rw [isPreconnected_iff_subset_of_disjoint_closed]
    intro E₁ E₂ hE₁ hE₂ hKE hdisj
    by_contra hnot
    push Not at hnot
    obtain ⟨h1, h2⟩ := hnot
    let K₁ : Set X := K ∩ E₁
    let K₂ : Set X := K ∩ E₂
    have hK₁_sub : K₁ ⊆ K := inter_subset_left
    have hK₂_sub : K₂ ⊆ K := inter_subset_left
    have hK₁_ne : K₁ ≠ K := fun heq ↦ h1 fun x hxK ↦ (heq.symm ▸ hxK).2
    have hK₂_ne : K₂ ≠ K := fun heq ↦ h2 fun x hxK ↦ (heq.symm ▸ hxK).2
    have hK₁_notS : K₁ ∉ S := fun hmem ↦ hK₁_ne (hK₁_sub.antisymm (hKmin hmem hK₁_sub))
    have hK₂_notS : K₂ ∉ S := fun hmem ↦ hK₂_ne (hK₂_sub.antisymm (hKmin hmem hK₂_sub))
    have hK₁_sep : ∃ F₁ F₂ : Set X, IsClosed F₁ ∧ IsClosed F₂ ∧
        K₁ ⊆ F₁ ∪ F₂ ∧ Disjoint (K₁ ∩ F₁) (K₁ ∩ F₂) ∧ K₁ ∩ A ⊆ F₁ ∧ K₁ ∩ B ⊆ F₂ := by
      by_contra h
      push Not at h
      exact hK₁_notS ⟨hKS.1.inter hE₁, hK₁_sub.trans hKS.2.1, h⟩
    have hK₂_sep : ∃ G₁ G₂ : Set X, IsClosed G₁ ∧ IsClosed G₂ ∧
        K₂ ⊆ G₁ ∪ G₂ ∧ Disjoint (K₂ ∩ G₁) (K₂ ∩ G₂) ∧ K₂ ∩ A ⊆ G₁ ∧ K₂ ∩ B ⊆ G₂ := by
      by_contra h
      push Not at h
      exact hK₂_notS ⟨hKS.1.inter hE₂, hK₂_sub.trans hKS.2.1, h⟩
    obtain ⟨F₁, F₂, hF₁, hF₂, hK₁F, hK₁disj, hK₁A, hK₁B⟩ := hK₁_sep
    obtain ⟨G₁, G₂, hG₁, hG₂, hK₂G, hK₂disj, hK₂A, hK₂B⟩ := hK₂_sep
    have hK₁₂disj : Disjoint K₁ K₂ := disjoint_left.2 fun x hx1 hx2 ↦ by
      have : x ∈ K ∩ (E₁ ∩ E₂) := ⟨hx1.1, hx1.2, hx2.2⟩
      rw [hdisj] at this
      exact this
    let H₁ : Set X := (K₁ ∩ F₁) ∪ (K₂ ∩ G₁)
    let H₂ : Set X := (K₁ ∩ F₂) ∪ (K₂ ∩ G₂)
    refine hKS.2.2 H₁ H₂
      (((hKS.1.inter hE₁).inter hF₁).union ((hKS.1.inter hE₂).inter hG₁))
      (((hKS.1.inter hE₁).inter hF₂).union ((hKS.1.inter hE₂).inter hG₂)) ?_ ?_ ?_ ?_
    · intro x hxK
      rcases hKE hxK with hE1 | hE2
      · rcases hK₁F ⟨hxK, hE1⟩ with hf1 | hf2
        · exact Or.inl (Or.inl ⟨⟨hxK, hE1⟩, hf1⟩)
        · exact Or.inr (Or.inl ⟨⟨hxK, hE1⟩, hf2⟩)
      · rcases hK₂G ⟨hxK, hE2⟩ with hg1 | hg2
        · exact Or.inl (Or.inr ⟨⟨hxK, hE2⟩, hg1⟩)
        · exact Or.inr (Or.inr ⟨⟨hxK, hE2⟩, hg2⟩)
    · refine disjoint_left.2 fun x ⟨_, hxH₁⟩ ⟨_, hxH₂⟩ ↦ ?_
      rcases hxH₁ with h1 | h2 <;> rcases hxH₂ with h3 | h4
      · exact disjoint_left.1 hK₁disj h1 h3
      · exact disjoint_left.1 hK₁₂disj h1.1 h4.1
      · exact disjoint_left.1 hK₁₂disj h3.1 h2.1
      · exact disjoint_left.1 hK₂disj h2 h4
    · intro x ⟨hxK, hxA⟩
      rcases hKE hxK with hE1 | hE2
      · exact Or.inl ⟨⟨hxK, hE1⟩, hK₁A ⟨⟨hxK, hE1⟩, hxA⟩⟩
      · exact Or.inr ⟨⟨hxK, hE2⟩, hK₂A ⟨⟨hxK, hE2⟩, hxA⟩⟩
    · intro x ⟨hxK, hxB⟩
      rcases hKE hxK with hE1 | hE2
      · exact Or.inl ⟨⟨hxK, hE1⟩, hK₁B ⟨⟨hxK, hE1⟩, hxB⟩⟩
      · exact Or.inr ⟨⟨hxK, hE2⟩, hK₂B ⟨⟨hxK, hE2⟩, hxB⟩⟩
  exact ⟨K, hKS.1, hKS.2.1, hKconn, hKA_ne, hKB_ne⟩

/-- In a compact normal preconnected space, for any continuous `g : X → ℝ` with `g x₀ = 0` and
`g x₁ = 1` and any `0 < c < 1`, the closed sublevel set `g ⁻¹' Iic c` contains a nondegenerate
preconnected subset. -/
private theorem exists_nontrivial_preconnected_sublevel
    [CompactSpace X] [NormalSpace X] [PreconnectedSpace X]
    {g : X → ℝ} (hg : Continuous g) {x₀ x₁ : X} (hx₀ : g x₀ = 0) (hx₁ : g x₁ = 1)
    {c : ℝ} (hc0 : 0 < c) (hc1 : c < 1) :
    ∃ K : Set X, K ⊆ g ⁻¹' Iic c ∧ IsPreconnected K ∧ ¬K.Subsingleton := by
  let Y : Set X := g ⁻¹' Iic c
  let A : Set X := g ⁻¹' Iic 0
  let B : Set X := g ⁻¹' {c}
  have hY : IsClosed Y := isClosed_Iic.preimage hg
  have hA : IsClosed A := isClosed_Iic.preimage hg
  have hB : IsClosed B := isClosed_singleton.preimage hg
  have hno : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ →
      Y ⊆ F₁ ∪ F₂ → Disjoint (Y ∩ F₁) (Y ∩ F₂) → Y ∩ A ⊆ F₁ → Y ∩ B ⊆ F₂ → False := by
    intro F₁ F₂ hF₁ hF₂ hYsub hYdisj hYA hYB
    let U : Set X := Y ∩ F₁
    have hUc : IsClosed U := hY.inter hF₁
    have hUo : IsOpen U := by
      have heq : U = (Y ∩ F₂)ᶜ ∩ g ⁻¹' Iio c := by
        ext x
        constructor
        · rintro ⟨hxY, hxF₁⟩
          refine ⟨fun hx2 ↦ disjoint_left.1 hYdisj ⟨hxY, hxF₁⟩ hx2, ?_⟩
          refine lt_of_le_of_ne hxY fun hgc ↦ ?_
          have hxB : x ∈ Y ∩ B := ⟨hxY, hgc⟩
          exact disjoint_left.1 hYdisj ⟨hxY, hxF₁⟩ ⟨hxY, hYB hxB⟩
        · rintro ⟨hxnot2, hlt⟩
          have hxY : x ∈ Y := le_of_lt hlt
          exact ⟨hxY, (hYsub hxY).resolve_right fun hxF₂ ↦ hxnot2 ⟨hxY, hxF₂⟩⟩
      rw [heq]
      exact (hY.inter hF₂).isOpen_compl.inter (isOpen_Iio.preimage hg)
    have hx₀U : x₀ ∈ U := by
      have hx₀Y : x₀ ∈ Y := by change g x₀ ≤ c; linarith
      have hx₀A : x₀ ∈ A := by change g x₀ ≤ 0; linarith
      exact ⟨hx₀Y, hYA ⟨hx₀Y, hx₀A⟩⟩
    have hUuniv : U = univ := IsClopen.eq_univ ⟨hUc, hUo⟩ ⟨x₀, hx₀U⟩
    have hx₁U : x₁ ∈ U := hUuniv ▸ mem_univ x₁
    have hx₁Y : g x₁ ≤ c := hx₁U.1
    linarith
  obtain ⟨K, -, hKY, hKconn, ⟨a, haK, haA⟩, ⟨b, hbK, hbB⟩⟩ :=
    exists_preconnected_inter_both_of_no_closed_separation hY hA hB hno
  refine ⟨K, hKY, hKconn, fun hsub ↦ ?_⟩
  have hab : a = b := hsub haK hbK
  have hga : g a ≤ 0 := haA
  have hgb : g b = c := hbB
  rw [hab] at hga
  linarith

/-- Every compact normal biconnected space is strongly connected. -/
theorem stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace
    [CompactSpace X] [NormalSpace X] [BiconnectedSpace X] : StronglyConnectedSpace X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  refine ⟨fun f x y ↦ ?_⟩
  by_contra hxy
  wlog hlt : f x < f y generalizing x y
  · exact this y x (Ne.symm hxy) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hxy))
  have hpos : 0 < f y - f x := sub_pos.2 hlt
  let g : X → ℝ := fun z ↦ (f z - f x) / (f y - f x)
  have hg : Continuous g := (f.continuous.sub continuous_const).div_const _
  have hgx : g x = 0 := by simp [g]
  have hgy : g y = 1 := by simp [g, div_self hpos.ne']
  obtain ⟨K₁, hK₁sub, hK₁conn, hK₁nt⟩ :=
    exists_nontrivial_preconnected_sublevel hg hgx hgy (c := 1 / 3) (by norm_num) (by norm_num)
  let g' : X → ℝ := fun z ↦ 1 - g z
  have hg' : Continuous g' := continuous_const.sub hg
  have hg'y : g' y = 0 := by simp [g', hgy]
  have hg'x : g' x = 1 := by simp [g', hgx]
  obtain ⟨K₂, hK₂sub, hK₂conn, hK₂nt⟩ :=
    exists_nontrivial_preconnected_sublevel hg' hg'y hg'x (c := 1 / 3) (by norm_num) (by norm_num)
  have hdisj : Disjoint K₁ K₂ := disjoint_left.2 fun z hz1 hz2 ↦ by
    have h1 : g z ≤ 1 / 3 := hK₁sub hz1
    have h2 : 1 - g z ≤ 1 / 3 := hK₂sub hz2
    linarith
  exact (BiconnectedSpace.subsingleton_or_subsingleton hK₁conn hK₂conn hdisj).elim hK₁nt hK₂nt

end CompactNormalBiconnected

/-! ### Ultraconnected countably metacompact spaces are countably compact -/

section UltraconnectedCountablyMetacompact

variable {X : Type*} [TopologicalSpace X]

/-- In a nonempty ultraconnected countably metacompact space, every countable open cover contains
the whole space. -/
theorem exists_eq_univ_of_countable_cover_of_ultraconnectedSpace_of_countablyMetacompactSpace
    [UltraconnectedSpace X] [CountablyMetacompactSpace X] [Nonempty X]
    {U : Set (Set X)} (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ) :
    univ ∈ U := by
  classical
  by_contra huniv
  obtain ⟨V, hVo, hVcov, hVf, hVU⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement U hUc hUo hU
  obtain ⟨F, hFc, hFV, hFcov⟩ := exists_closed_shrinking_of_pointFinite
    (fun v : V ↦ (v : Set X)) (fun v ↦ hVo v v.property) (by rwa [← sUnion_eq_iUnion]) hVf
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨v, hx₀v⟩ := mem_iUnion.mp (hFcov.symm ▸ mem_univ x₀ : x₀ ∈ ⋃ v : V, F v)
  have hvne : (v : Set X) ≠ univ := by
    obtain ⟨u, huU, hvu⟩ := hVU v v.property
    intro hveq
    exact huniv (eq_univ_of_subset hvu hveq ▸ huU)
  obtain ⟨y, hyv⟩ : ∃ y, y ∉ (v : Set X) := by
    by_contra! hall
    exact hvne (eq_univ_of_forall hall)
  obtain ⟨z, hzx₀, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x₀ y
  have hzF : z ∈ F v := closure_minimal (singleton_subset_iff.mpr hx₀v) (hFc v) hzx₀
  have hzv : z ∉ (v : Set X) :=
    closure_minimal (singleton_subset_iff.mpr hyv) (hVo v v.property).isClosed_compl hzy
  exact hzv (hFV v hzF)

/-- Every ultraconnected countably metacompact space is countably compact. -/
theorem countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace
    [UltraconnectedSpace X] [CountablyMetacompactSpace X] : CountablyCompactSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  · refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
    have huniv : univ ∈ range U :=
      exists_eq_univ_of_countable_cover_of_ultraconnectedSpace_of_countablyMetacompactSpace
        (countable_range U) (forall_mem_range.2 hUo)
        (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ hU (mem_univ x))
    obtain ⟨n, hn⟩ := huniv
    exact ⟨{n}, Set.finite_singleton n, fun x _ ↦
      mem_iUnion₂.2 ⟨n, mem_singleton n, hn.symm ▸ mem_univ x⟩⟩

end UltraconnectedCountablyMetacompact

/-! ### Locally connected zero-dimensional spaces are paracompact -/

section LocallyConnectedZeroDimensional

variable {X : Type*} [TopologicalSpace X]

/-- Every locally connected zero-dimensional space is paracompact: its connected components form
a partition into pairwise disjoint open sets that refines every open cover. -/
theorem paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] : ParacompactSpace X := by
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  let V : Set (Set X) := range (connectedComponent : X → Set X)
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_connectedComponent
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨connectedComponent x, ⟨x, rfl⟩,
      mem_connectedComponent⟩
  · refine locallyFinite_subtype_iff.2 fun x ↦ ?_
    refine ⟨connectedComponent x, isOpen_connectedComponent.mem_nhds mem_connectedComponent,
      (finite_singleton (connectedComponent x)).subset ?_⟩
    rintro _ ⟨⟨y, rfl⟩, z, hzy, hzx⟩
    have h1 : connectedComponent y = connectedComponent z := connectedComponent_eq hzy
    have h2 : connectedComponent x = connectedComponent z := connectedComponent_eq hzx
    exact mem_singleton_iff.2 (h1.trans h2.symm)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨W, ⟨hWclopen, hxW⟩, hWu⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 ‹_› x).mem_iff.1 ((hUo u huU).mem_nhds hxu)
    refine ⟨u, huU, Subset.trans ?_ hWu⟩
    intro y hy
    have hconn : IsPreconnected (connectedComponent x) := isPreconnected_connectedComponent
    have hsub : connectedComponent x ⊆ W ∪ Wᶜ := fun _ _ ↦ em _
    exact hconn.subset_left_of_subset_union hWclopen.isOpen hWclopen.isClosed.isOpen_compl
      disjoint_compl_right hsub ⟨x, mem_connectedComponent, hxW⟩ hy

end LocallyConnectedZeroDimensional

/-! ### Left-factor indiscrete product transfers -/

section ProductIndiscreteLeft

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` is indiscrete and nonempty, `X × Y` is normal if and only if `Y` is. -/
theorem normalSpace_prod_iff_of_indiscreteTopology_left [IndiscreteTopology X] [Nonempty X] :
    NormalSpace (X × Y) ↔ NormalSpace Y :=
  (Homeomorph.normalSpace_iff (Homeomorph.prodComm X Y)).trans
    normalSpace_prod_iff_of_indiscreteTopology

/-- If `X` is indiscrete and nonempty, `X × Y` is completely normal if and only if `Y` is. -/
theorem completelyNormalSpace_prod_iff_of_indiscreteTopology_left
    [IndiscreteTopology X] [Nonempty X] :
    CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace Y :=
  (Homeomorph.completelyNormalSpace_iff (Homeomorph.prodComm X Y)).trans
    completelyNormalSpace_prod_iff_of_indiscreteTopology

/-- If `X` is indiscrete and nonempty, `X × Y` is perfectly normal if and only if `Y` is. -/
theorem perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left
    [IndiscreteTopology X] [Nonempty X] :
    PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace Y :=
  (Homeomorph.perfectlyNormalSpace_iff (Homeomorph.prodComm X Y)).trans
    perfectlyNormalSpace_prod_iff_of_indiscreteTopology

/-- If `X` is locally path connected and `Y` is indiscrete of cardinality at least continuum, then
`X × Y` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small
    [LocallyPathConnectedSpace X] [IndiscreteTopology Y]
    (hY : ¬CardinalityLessThanContinuum Y) :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, y⟩ W hWo hxyW ↦ ?_⟩
  obtain ⟨U, hUo, rfl⟩ := isOpen_prod_iff_of_indiscreteTopology.1 hWo
  let C : Set X := pathComponentIn U x
  have hCo : IsOpen C := by
    rw [isOpen_iff_mem_nhds]
    intro z hz
    have hzU : z ∈ U := pathComponentIn_subset hz
    obtain ⟨V, hVnhds, hVpc, hVU⟩ :=
      (hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis z)) U (hUo.mem_nhds hzU)
    refine Filter.mem_of_superset hVnhds fun w hw ↦ ?_
    exact hz.trans ((hVpc.joinedIn z (mem_of_mem_nhds hVnhds) w hw).mono hVU)
  have hxC : x ∈ C := mem_pathComponentIn_self hxyW.1
  have hCU : C ⊆ U := pathComponentIn_subset
  have hPCsub : PathPreconnectedSpace C := by
    refine ⟨fun a b ↦ ?_⟩
    have hab : JoinedIn U a.val b.val := a.property.symm.trans b.property
    obtain ⟨γ, hγU⟩ := hab
    have hγC : ∀ t, γ t ∈ C := fun t ↦ by
      have hja : JoinedIn U a.val (γ t) := by
        refine ⟨{ toFun := fun s ↦ γ ⟨s.val * t.val,
                    mul_nonneg s.property.1 t.property.1,
                    (mul_le_mul_of_nonneg_right s.property.2 t.property.1).trans
                      (by simpa using t.property.2)⟩
                  continuous_toFun := γ.continuous.comp
                    ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
                  source' := by
                    convert γ.source using 2
                    apply Subtype.ext
                    simp
                  target' := by
                    congr 1
                    apply Subtype.ext
                    simp }, fun s ↦ hγU _⟩
      exact a.property.trans hja
    exact ⟨{ toFun := fun t ↦ ⟨γ t, hγC t⟩
             continuous_toFun := γ.continuous.subtype_mk _
             source' := Subtype.ext γ.source
             target' := Subtype.ext γ.target }⟩
  refine ⟨C ×ˢ univ, hCo.prod isOpen_univ, ⟨hxC, trivial⟩, prod_mono hCU Subset.rfl, ?_⟩
  have hAC : InjectivelyPathConnectedSpace (C × Y)
      := injectivelyPathConnectedSpace_prod_indiscrete_of_not_small hY
  let e : C × Y ≃ₜ (C ×ˢ (univ : Set Y)) :=
    { toFun := fun p ↦ ⟨(p.1.val, p.2), p.1.property, trivial⟩
      invFun := fun q ↦ (⟨q.val.1, q.property.1⟩, q.val.2)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).1 hAC

/-- If `X` is indiscrete of cardinality at least continuum and `Y` is locally path connected, then
`X × Y` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small
    [IndiscreteTopology X] (hX : ¬CardinalityLessThanContinuum X)
    [LocallyPathConnectedSpace Y] :
    LocallyInjectivelyPathConnectedSpace (X × Y) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm X Y)).2
    (locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small hX)

end ProductIndiscreteLeft

/-! ### Countable metacompactness of `PointAttachment` -/

namespace PointAttachment

variable {X : Type*} [TopologicalSpace X]

/-- Countable metacompactness lifts through the retraction of a `PointAttachment`. -/
instance countablyMetacompactSpace [CountablyMetacompactSpace X] {p : X} :
    CountablyMetacompactSpace (PointAttachment p) where
  pointFinite_refinement U hUc hUo hUcov := by
    have hbc : ⋃₀ (preimage (base p) '' U) = univ := by
      rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hUcov, preimage_univ]
    obtain ⟨V, hVo, hVcov, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
      (preimage (base p) '' U) (hUc.image _)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage (continuous_base p)) hbc
    refine ⟨preimage (retract p) '' V,
      forall_mem_image.2 fun v hv ↦ (hVo v hv).preimage (continuous_retract p), ?_, ?_, ?_⟩
    · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hVcov, preimage_univ]
    · intro z
      have hfin : {v : V | retract p z ∈ (v : Set X)}.Finite := hVf (retract p z)
      refine (hfin.image fun v : V ↦ (⟨retract p ⁻¹' (v : Set X),
        mem_image_of_mem _ v.property⟩ : (preimage (retract p) '' V))).subset ?_
      rintro ⟨w, hw⟩ hzw
      obtain ⟨v, hv, rfl⟩ := hw
      exact ⟨⟨v, hv⟩, hzw, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      refine ⟨u, hu, fun z hz ↦ ?_⟩
      exact (specializes_base_retract p z).mem_open (hUo u hu) (hvu hz)

end PointAttachment

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ExtensionBiconnected
section _Consolidated_003

/-!
# Biconnectedness and open extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample.OpenExtension

/-- A connected space whose open extension is biconnected is biconnected. -/
theorem biconnectedSpace_of_openExtension {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [BiconnectedSpace (OpenExtension X)] : BiconnectedSpace X where
  partition_subsingleton s t hs ht hd hu := by
    by_cases hte : t = ∅
    · exact Or.inr (hte ▸ subsingleton_empty)
    have htn : t.Nonempty := Set.ne_empty_iff_nonempty.mp hte
    have hA : IsPreconnected (some '' s : Set (OpenExtension X)) :=
      hs.image _ continuous_some.continuousOn
    have hB : IsPreconnected (insert point (some '' t) : Set (OpenExtension X)) := by
      apply (ht.image _ continuous_some.continuousOn).subset_closure (subset_insert _ _)
      exact insert_subset (point_mem_closure (htn.image some)) subset_closure
    have hdis : Disjoint (some '' s : Set (OpenExtension X)) (insert point (some '' t)) := by
      apply Set.disjoint_left.mpr
      rintro z ⟨x, hx, rfl⟩ hz
      rcases hz with hz | ⟨y, hy, he⟩
      · exact some_ne_point x hz
      · exact Set.disjoint_left.mp hd hx (some_injective he ▸ hy)
    have hcover : (some '' s ∪ insert point (some '' t) : Set (OpenExtension X)) = univ := by
      apply eq_univ_of_forall
      intro z
      induction z using OpenExtension.rec with
      | point => exact Or.inr (mem_insert _ _)
      | coe x =>
        have hx : x ∈ s ∪ t := hu ▸ mem_univ x
        exact hx.elim (fun h ↦ Or.inl ⟨x, h, rfl⟩)
          (fun h ↦ Or.inr (mem_insert_of_mem _ ⟨x, h, rfl⟩))
    rcases BiconnectedSpace.partition_subsingleton _ _ hA hB hdis hcover with h | h
    · exact Or.inl fun x hx y hy ↦ some_injective (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    · exact Or.inr fun x hx y hy ↦ some_injective
        (h (mem_insert_of_mem _ ⟨x, hx, rfl⟩) (mem_insert_of_mem _ ⟨y, hy, rfl⟩))

end TopologyByExample.OpenExtension

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PolishHomogeneousCut
section _Consolidated_004

/-!
# Local compactness from local cuts

In a homogeneous locally connected Polish space with a countable dispersion set,
failure of local compactness would force every point to be a local cut point.
Then a countable family of paths would cover the space, contradicting Baire category.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A homogeneous locally connected Polish space with a countable dispersion set
is locally compact. -/
theorem locallyCompact_of_homogeneous_locallyConnected_cds {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [LocallyConnectedSpace X]
    [HomogeneousSpace X] [HasCountableDispersionSet X] :
    LocallyCompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    by_contra hn
    have _ : NowhereLocallyCompactSpace X :=
      homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact (fun _ ↦ hn inferInstance)
    obtain ⟨V, x, ho, hc, hx, hcut⟩ := exists_local_cut_of_cds (X := X)
    apply hn
    have _ : SigmaCompactSpace X := by
      apply sigmaCompact_of_locallyConnected_localCut
      intro y
      obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
      refine ⟨e '' V, e.isOpenMap _ ho, hc.isPreconnected.image _ e.continuous.continuousOn,
        mem_image_of_mem _ hx, fun hpre ↦ hcut ?_⟩
      rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
      simpa using hpre.image e.symm e.symm.continuous.continuousOn
    exact homogeneous_sigmaCompact_t2_baire_locallyCompact

end TopologyByExample.PolishSpaces

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PolishSpacesCompactDim
section _Consolidated_005

/-!
# Compactness, punctiformity, dimension, CDH, and discrete groups for Polish spaces

This file proves six structural theorems for the Polish spaces study:

* `connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton`: a connected Hausdorff
  punctiform space that is not nowhere locally compact has at most one point.
* `locallyCompact_t2_punctiform_totallyDisconnected`: every locally compact Hausdorff punctiform
  space is totally disconnected.
* `sigmaCompact_regular_t1_punctiform_zeroDimensional`: every σ-compact regular T₁ punctiform
  space is zero-dimensional (via the countable sum theorem for `dim = 0` in normal spaces).
* `sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne`: every σ-compact regular T₁
  space with a countable dispersion set has covering dimension at most `1`.
* `sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact`: every σ-compact second-countable
  Hausdorff Baire countable-dense-homogeneous space is locally compact.
* `discrete_countable_nonempty_admitsTopologicalGroupStructure`: every nonempty countable discrete
  space admits a topological group structure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.PolishSpaces

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Private helpers -/

/-- Every subspace of a punctiform space is punctiform. -/
private theorem punctiform_subtype [PunctiformSpace X] (S : Set X) : PunctiformSpace S := by
  refine ⟨fun K hKcmp hKconn a ha b hb ↦ ?_⟩
  have hsub : (Subtype.val '' K).Subsingleton :=
    PunctiformSpace.out _ (hKcmp.image continuous_subtypeVal)
      (hKconn.image Subtype.val continuous_subtypeVal.continuousOn)
  exact Subtype.ext (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A closed subspace of a σ-compact space is σ-compact. -/
private theorem sigmaCompact_of_isClosed [SigmaCompactSpace X] {F : Set X} (hFc : IsClosed F) :
    SigmaCompactSpace F := by
  refine ⟨⟨fun n ↦ Subtype.val ⁻¹' (compactCovering X n), fun n ↦ ?_, ?_⟩⟩
  · have hcmp : IsCompact (F ∩ compactCovering X n) :=
      (isCompact_compactCovering X n).inter_left hFc
    rw [Topology.IsInducing.subtypeVal.isCompact_iff]
    have himg : Subtype.val '' (Subtype.val ⁻¹' compactCovering X n : Set F) =
        F ∩ compactCovering X n := by
      ext x
      simp only [mem_image, mem_preimage, mem_inter_iff]
      constructor
      · rintro ⟨y, hy, rfl⟩; exact ⟨y.property, hy⟩
      · rintro ⟨hxF, hxK⟩; exact ⟨⟨x, hxF⟩, hxK, rfl⟩
    rwa [himg]
  · ext x
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    have hx : x.val ∈ ⋃ n, compactCovering X n := (iUnion_compactCovering X) ▸ trivial
    exact mem_iUnion.1 hx

/-- An open subspace of a Baire space is a Baire space. -/
private theorem baireSpace_of_isOpen [BaireSpace X] {U : Set X} (hUo : IsOpen U) :
    BaireSpace U := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  let g : ℕ → Set X := fun n ↦ (Subtype.val '' f n) ∪ (closure U)ᶜ
  have hgo : ∀ n, IsOpen (g n) := fun n ↦
    (hUo.isOpenMap_subtypeVal _ (hfo n)).union isClosed_closure.isOpen_compl
  have hgd : ∀ n, Dense (g n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_cases hWU : (W ∩ U).Nonempty
    · obtain ⟨x, hxW, hxU⟩ := hWU
      obtain ⟨y, hyW, hyf⟩ := (hfd n).inter_open_nonempty (Subtype.val ⁻¹' W)
        (hWo.preimage continuous_subtypeVal) ⟨⟨x, hxU⟩, hxW⟩
      exact ⟨y.val, hyW, Or.inl ⟨y, hyf, rfl⟩⟩
    · rw [not_nonempty_iff_eq_empty] at hWU
      obtain ⟨x, hxW⟩ := hWne
      have hxcl : x ∉ closure U := fun hx ↦ by
        obtain ⟨z, hzW, hzU⟩ := mem_closure_iff.1 hx W hWo hxW
        have : z ∈ W ∩ U := ⟨hzW, hzU⟩
        rw [hWU] at this
        exact this
      exact ⟨x, hxW, Or.inr hxcl⟩
  have hdense : Dense (⋂ n, g n) := dense_iInter_of_isOpen hgo hgd
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨y₀, hy₀⟩ := hVne
  have hV'o : IsOpen (Subtype.val '' V) := hUo.isOpenMap_subtypeVal _ hVo
  obtain ⟨x, ⟨y, hyV, rfl⟩, hxint⟩ := hdense.inter_open_nonempty (Subtype.val '' V) hV'o
    ⟨y₀.val, y₀, hy₀, rfl⟩
  refine ⟨y, hyV, mem_iInter.2 fun n ↦ ?_⟩
  rcases mem_iInter.1 hxint n with ⟨z, hzf, hzy⟩ | hnotcl
  · exact (Subtype.ext hzy) ▸ hzf
  · exact (hnotcl (subset_closure y.property)).elim

/-! ### Punctiformity and local compactness -/

/-- A connected Hausdorff punctiform space that is not nowhere locally compact has at most one
point. -/
theorem connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton
    [PreconnectedSpace X] [T2Space X] [PunctiformSpace X]
    (hnlc : ¬NowhereLocallyCompactSpace X) : Subsingleton X := by
  by_contra hsub
  have _ : Nontrivial X := not_subsingleton_iff_nontrivial.1 hsub
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds] at hnlc
  push Not at hnlc
  obtain ⟨x, K, hKnhds, hKcmp⟩ := hnlc
  obtain ⟨y, hyx⟩ := exists_ne x
  let V : Set X := interior K \ {y}
  have hVo : IsOpen V := isOpen_interior.sdiff isClosed_singleton
  have hxV : x ∈ V := ⟨mem_interior_iff_mem_nhds.2 hKnhds, fun h ↦ hyx h.symm⟩
  have hVK : V ⊆ K := sdiff_subset.trans interior_subset
  have _ : CompactSpace K := isCompact_iff_compactSpace.1 hKcmp
  have _ : RegularSpace K := inferInstance
  let xK : K := ⟨x, hVK hxV⟩
  have hV'o : IsOpen (Subtype.val ⁻¹' V : Set K) := hVo.preimage continuous_subtypeVal
  obtain ⟨F', hxF'nhds, hF'c, hF'V'⟩ :=
    exists_mem_nhds_isClosed_subset (hV'o.mem_nhds (show xK ∈ Subtype.val ⁻¹' V from hxV))
  let U' : Set K := interior F'
  have hU'o : IsOpen U' := isOpen_interior
  have hxU' : xK ∈ U' := mem_interior_iff_mem_nhds.2 hxF'nhds
  let U : Set X := Subtype.val '' U'
  let F : Set X := Subtype.val '' F'
  have hUo : IsOpen U := by
    obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.1 hU'o
    have hUV : U = G ∩ V := by
      ext z
      constructor
      · rintro ⟨w, hwU', rfl⟩
        have hwG : w.val ∈ G := by
          have : w ∈ Subtype.val ⁻¹' G := hGpre.symm ▸ hwU'
          exact this
        exact ⟨hwG, hF'V' (interior_subset hwU')⟩
      · rintro ⟨hzG, hzV⟩
        refine ⟨⟨z, hVK hzV⟩, ?_, rfl⟩
        rw [← hGpre]
        exact hzG
    rw [hUV]
    exact hGo.inter hVo
  have hFcmp : IsCompact F := hF'c.isCompact.image continuous_subtypeVal
  have hFV : F ⊆ V := by
    rintro z ⟨w, hw, rfl⟩
    exact hF'V' hw
  have hUF : U ⊆ F := image_mono interior_subset
  have hxU : x ∈ U := ⟨xK, hxU', rfl⟩
  have hxF : x ∈ F := hUF hxU
  have hyF : y ∉ F := fun hy ↦ (hFV hy).2 rfl
  have _ : CompactSpace F := isCompact_iff_compactSpace.1 hFcmp
  have _ : PunctiformSpace F := punctiform_subtype F
  have _ : TotallyDisconnectedSpace F := compact_t2_punctiform_totallyDisconnected
  let xF : F := ⟨x, hxF⟩
  have hU_Fo : IsOpen (Subtype.val ⁻¹' U : Set F) := hUo.preimage continuous_subtypeVal
  obtain ⟨W', hW'cl, hxW', hW'U⟩ := exists_clopen_of_closed_subset_open (X := F)
    (isClosed_singleton (x := xF)) hU_Fo (singleton_subset_iff.2 hxU)
  let W : Set X := Subtype.val '' W'
  have hWc : IsClosed W :=
    (hW'cl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hWo : IsOpen W := by
    obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.1 hW'cl.isOpen
    have hWU : W = G ∩ U := by
      ext z
      constructor
      · rintro ⟨w, hwW', rfl⟩
        have hwG : w.val ∈ G := by
          have : w ∈ Subtype.val ⁻¹' G := hGpre.symm ▸ hwW'
          exact this
        exact ⟨hwG, hW'U hwW'⟩
      · rintro ⟨hzG, hzU⟩
        refine ⟨⟨z, hUF hzU⟩, ?_, rfl⟩
        rw [← hGpre]
        exact hzG
    rw [hWU]
    exact hGo.inter hUo
  have hWclopen : IsClopen W := ⟨hWc, hWo⟩
  have hxW : x ∈ W := ⟨xF, hxW' rfl, rfl⟩
  have hWuniv : W = univ := hWclopen.eq_univ ⟨x, hxW⟩
  have hyW : y ∈ W := hWuniv ▸ trivial
  obtain ⟨w, _, hwy⟩ := hyW
  exact hyF (hwy ▸ w.property)

/-- Every locally compact Hausdorff punctiform space is totally disconnected. -/
theorem locallyCompact_t2_punctiform_totallyDisconnected
    [LocallyCompactSpace X] [T2Space X] [PunctiformSpace X] : TotallyDisconnectedSpace X := by
  refine ⟨fun s _ hs ↦ ?_⟩
  by_cases hsne : s.Nonempty
  · obtain ⟨x₀, hx₀⟩ := hsne
    let Y := (closure s : Set X)
    have _ : PreconnectedSpace Y := isPreconnected_iff_preconnectedSpace.1 hs.closure
    have _ : PunctiformSpace Y := punctiform_subtype (closure s)
    have _ : LocallyCompactSpace Y := isClosed_closure.locallyCompactSpace
    have hnlc : ¬NowhereLocallyCompactSpace Y := fun _ ↦
      (locallyCompact_nowhereLocallyCompact_isEmpty (X := Y)).false ⟨x₀, subset_closure hx₀⟩
    have _ : Subsingleton Y :=
      connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton hnlc
    intro a ha b hb
    exact congrArg Subtype.val
      (Subsingleton.elim (⟨a, subset_closure ha⟩ : Y) ⟨b, subset_closure hb⟩)
  · rw [not_nonempty_iff_eq_empty.1 hsne]
    exact subsingleton_empty

/-! ### Countable sum theorem for zero-dimensionality of σ-compact punctiform spaces -/

/-- A pair of disjoint closed sets used in the inductive separation construction. -/
private structure ClosedDisjointPair (X : Type u) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

/-- Inductive extension step across a compact punctiform subset of a normal Hausdorff space. -/
private theorem extend_closed_pair_punctiform [NormalSpace X] [T2Space X] [PunctiformSpace X]
    (p : ClosedDisjointPair X) (D : Set X) (hD : IsCompact D) :
    ∃ q : ClosedDisjointPair X, p.left ⊆ interior q.left ∧
      p.right ⊆ interior q.right ∧ D ⊆ interior q.left ∪ interior q.right := by
  have _ : CompactSpace D := isCompact_iff_compactSpace.1 hD
  have _ : PunctiformSpace D := punctiform_subtype D
  have _ : TotallyDisconnectedSpace D := compact_t2_punctiform_totallyDisconnected
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open (X := D)
    (p.closed_left.preimage continuous_subtypeVal)
    (p.closed_right.preimage continuous_subtypeVal).isOpen_compl
    (fun y hy hz ↦ p.disjoint.le_bot ⟨hy, hz⟩)
  let L : Set X := p.left ∪ (Subtype.val '' C)
  let R : Set X := p.right ∪ (Subtype.val '' Cᶜ)
  have hL : IsClosed L := p.closed_left.union
    (hC.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hR : IsClosed R := p.closed_right.union
    (hC.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hdis : Disjoint L R := by
    refine Set.disjoint_left.2 fun x hx hy ↦ ?_
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact p.disjoint.le_bot ⟨hx, hy⟩
    · obtain ⟨y, hy, rfl⟩ := hy
      exact hy (hAC hx)
    · obtain ⟨y, hx, rfl⟩ := hx
      exact hCB hx hy
    · obtain ⟨y, hCy, hye⟩ := hx
      obtain ⟨z, hz, hze⟩ := hy
      exact hz ((Subtype.ext (hye.trans hze.symm)) ▸ hCy)
  obtain ⟨U, V, hU, hV, hLU, hRV, hUV⟩ := normal_separation hL hR hdis
  obtain ⟨U', hU', hLU', hU'U⟩ := normal_exists_closure_subset hL hU hLU
  obtain ⟨V', hV', hRV', hV'V⟩ := normal_exists_closure_subset hR hV hRV
  refine ⟨⟨closure U', closure V', isClosed_closure, isClosed_closure,
    hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLU'.trans hU'.subset_interior_closure)
  · exact subset_union_left.trans (hRV'.trans hV'.subset_interior_closure)
  · intro x hx
    by_cases hxc : (⟨x, hx⟩ : D) ∈ C
    · exact Or.inl (hU'.subset_interior_closure (hLU' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))
    · exact Or.inr (hV'.subset_interior_closure (hRV' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))

/-- In a normal Hausdorff σ-compact punctiform space, any two disjoint closed sets are separated
by a clopen set. -/
private theorem exists_isClopen_separator_of_sigmaCompact_punctiform
    [SigmaCompactSpace X] [NormalSpace X] [T2Space X] [PunctiformSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  let D : ℕ → Set X := compactCovering X
  have hD : ∀ n, IsCompact (D n) := isCompact_compactCovering X
  have hcover : (⋃ n, D n) = univ := iUnion_compactCovering X
  choose next hnext using fun (n : ℕ) (p : ClosedDisjointPair X) ↦
    extend_closed_pair_punctiform p (D n) (hD n)
  let S : ℕ → ClosedDisjointPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
  have hstep : ∀ n : ℕ, (S n).left ⊆ interior (S (n + 1)).left ∧
      (S n).right ⊆ interior (S (n + 1)).right ∧
      D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := fun n ↦ hnext n (S n)
  have hmonoL : Monotone (fun n ↦ (S n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
  have hmonoR : Monotone (fun n ↦ (S n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
  let U : Set X := ⋃ n, interior (S n).left
  let V : Set X := ⋃ n, interior (S n).right
  have hUV : Disjoint U V := by
    refine Set.disjoint_left.2 fun x hxU hxV ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxU
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxV
    exact (S (max n m)).disjoint.le_bot
      ⟨hmonoL (le_max_left _ _) (interior_subset hn),
        hmonoR (le_max_right _ _) (interior_subset hm)⟩
  have hfull : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ n, D n := hcover.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    rcases (hstep n).2.2 hn with h | h
    · exact Or.inl (mem_iUnion.2 ⟨n + 1, h⟩)
    · exact Or.inr (mem_iUnion.2 ⟨n + 1, h⟩)
  have hcomp : Uᶜ = V := by
    ext x
    have hf : x ∈ U ∪ V := hfull.symm ▸ mem_univ x
    exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
  have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.2 ⟨1, (hstep 0).2.1 hx⟩
  refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩, ?_, hUV.mono_right hBU⟩
  · rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun x hx ↦ mem_iUnion.2 ⟨1, (hstep 0).1 hx⟩

/-- Every σ-compact regular T₁ punctiform space is zero-dimensional. -/
theorem sigmaCompact_regular_t1_punctiform_zeroDimensional
    [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [PunctiformSpace X] :
    ZeroDimensionalSpace X := by
  have _ : LindelofSpace X := inferInstance
  have _ : T2Space X := inferInstance
  have _ : NormalSpace X := inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) fun x U hx hU ↦ ?_
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_separator_of_sigmaCompact_punctiform
    (isClosed_singleton (x := x)) hU.isClosed_compl (by simpa using hx)
  refine ⟨V, hV, hxV (mem_singleton x), fun y hy ↦ ?_⟩
  by_contra hyU
  exact hVU.le_bot ⟨hy, hyU⟩

/-! ### Covering dimension ≤ 1 from a countable dispersion set -/

/-- Finite shrinking lemma in normal spaces: every finite open cover `(U i)_{i : Fin m}` shrinks
to an open cover `(V i)` with `closure (V i) ⊆ U i`. -/
private theorem normal_finite_shrinking [NormalSpace X] {m : ℕ} (U : Fin m → Set X)
    (hUo : ∀ i, IsOpen (U i)) (hUcov : (⋃ i, U i) = univ) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, closure (V i) ⊆ U i) ∧
      (⋃ i, V i) = univ := by
  have hstep : ∀ k ≤ m, ∃ W : Fin m → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      (∀ i : Fin m, i.val < k → closure (W i) ⊆ U i) ∧
      (∀ i : Fin m, k ≤ i.val → W i = U i) := by
    intro k
    induction k with
    | zero =>
      intro _
      exact ⟨U, hUo, hUcov, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ _ ↦ rfl⟩
    | succ k ih =>
      intro hkm
      have hklt : k < m := Nat.lt_of_succ_le hkm
      obtain ⟨W, hWo, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hkm)
      let i₀ : Fin m := ⟨k, hklt⟩
      let F : Set X := (⋃ (j : Fin m) (_ : j ≠ i₀), W j)ᶜ
      have hFc : IsClosed F :=
        (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j).isClosed_compl
      have hFW : F ⊆ W i₀ := by
        intro x hxF
        have hx : x ∈ ⋃ j, W j := hWcov ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        by_cases hji : j = i₀
        · exact hji ▸ hj
        · exact (hxF (mem_iUnion₂.2 ⟨j, hji, hj⟩)).elim
      obtain ⟨V₀, hV₀o, hFV₀, hclV₀⟩ := normal_exists_closure_subset hFc (hWo i₀) hFW
      classical
      let W' : Fin m → Set X := fun j ↦ if j = i₀ then V₀ else W j
      refine ⟨W', fun j ↦ ?_, ?_, ?_, ?_⟩
      · by_cases hji : j = i₀ <;> simp [W', hji, hV₀o, hWo j]
      · refine eq_univ_of_forall fun x ↦ ?_
        by_cases hxF : x ∈ F
        · exact mem_iUnion.2 ⟨i₀, by simp [W', hFV₀ hxF]⟩
        · simp only [F, mem_compl_iff, not_not] at hxF
          obtain ⟨j, hji, hj⟩ := mem_iUnion₂.1 hxF
          exact mem_iUnion.2 ⟨j, by simp [W', hji, hj]⟩
      · intro j hjlt
        by_cases hji : j = i₀
        · subst hji
          simpa [W', hWge i₀ le_rfl] using hclV₀
        · have hjlt' : j.val < k := by
            have hne : j.val ≠ k := fun h ↦ hji (Fin.ext h)
            omega
          simpa [W', hji] using hWlt j hjlt'
      · intro j hjge
        have hji : j ≠ i₀ := fun h ↦ by
          have : j.val = k := congrArg Fin.val h
          omega
        simp [W', hji, hWge j (Nat.le_of_succ_le hjge)]
  obtain ⟨V, hVo, hVcov, hVlt, _⟩ := hstep m le_rfl
  exact ⟨V, hVo, fun i ↦ hVlt i i.isLt, hVcov⟩

/-- Thickening finitely many pairwise-disjoint closed sets inside open neighbourhoods in a normal
space to pairwise-disjoint open sets. -/
private theorem normal_disjoint_open_thickening [NormalSpace X] :
    ∀ {m : ℕ} (C U : Fin m → Set X),
      (∀ i, IsClosed (C i)) → Pairwise (Disjoint on C) →
      (∀ i, IsOpen (U i)) → (∀ i, C i ⊆ U i) →
      ∃ G : Fin m → Set X, (∀ i, IsOpen (G i)) ∧ Pairwise (Disjoint on G) ∧
        (∀ i, C i ⊆ G i) ∧ (∀ i, G i ⊆ U i)
  | 0, _, _, _, _, _, _ =>
    ⟨fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  | m + 1, C, U, hCc, hCdisj, hUo, hCU => by
    let F : Set X := ⋃ j : Fin m, C j.succ
    have hFc : IsClosed F := isClosed_iUnion_of_finite fun j ↦ hCc j.succ
    have hdis0 : Disjoint (C 0) F := by
      refine Set.disjoint_left.2 fun x hx0 hxF ↦ ?_
      obtain ⟨j, hj⟩ := mem_iUnion.1 hxF
      exact Set.disjoint_left.1 (hCdisj (Fin.succ_ne_zero j).symm) hx0 hj
    obtain ⟨G₀, H, hG₀o, hHo, hC0G₀, hFH, hG₀H⟩ := normal_separation (hCc 0) hFc hdis0
    have hC'disj : Pairwise (Disjoint on fun j : Fin m ↦ C j.succ) :=
      fun j₁ j₂ hne ↦ hCdisj fun h ↦ hne (Fin.succ_injective m h)
    have hC'U' : ∀ j : Fin m, C j.succ ⊆ U j.succ ∩ H :=
      fun j x hx ↦ ⟨hCU j.succ hx, hFH (mem_iUnion.2 ⟨j, hx⟩)⟩
    obtain ⟨G', hG'o, hG'disj, hCG', hG'U'⟩ := normal_disjoint_open_thickening
      (fun j : Fin m ↦ C j.succ) (fun j : Fin m ↦ U j.succ ∩ H)
      (fun j ↦ hCc j.succ) hC'disj (fun j ↦ (hUo j.succ).inter hHo) hC'U'
    let G : Fin (m + 1) → Set X := Fin.cases (G₀ ∩ U 0) G'
    refine ⟨G, ?_, ?_, ?_, ?_⟩
    · intro i
      refine Fin.cases ((hG₀o).inter (hUo 0)) hG'o i
    · intro i₁ i₂ hne
      cases i₁ using Fin.cases with
      | zero =>
        cases i₂ using Fin.cases with
        | zero => exact (hne rfl).elim
        | succ j₂ => exact hG₀H.mono inter_subset_left ((hG'U' j₂).trans inter_subset_right)
      | succ j₁ =>
        cases i₂ using Fin.cases with
        | zero => exact hG₀H.symm.mono ((hG'U' j₁).trans inter_subset_right) inter_subset_left
        | succ j₂ => exact hG'disj fun h ↦ hne (congrArg Fin.succ h)
    · intro i
      refine Fin.cases (subset_inter hC0G₀ (hCU 0)) hCG' i
    · intro i
      refine Fin.cases inter_subset_right (fun j ↦ (hG'U' j).trans inter_subset_left) i

/-- Helper: given a closed zero-dimensional Lindelöf set `L ⊆ ⋃ i, U i` in a normal space,
there are pairwise-disjoint open sets `G i ⊆ U i` covering `L`. -/
private theorem normal_open_disjoint_cover_of_closed_zd_lindelof [NormalSpace X]
    {m : ℕ} {L : Set X} (hLc : IsClosed L) [LindelofSpace L] [ZeroDimensionalSpace L]
    (U : Fin m → Set X) (hUo : ∀ i, IsOpen (U i)) (hLU : L ⊆ ⋃ i, U i) :
    ∃ G : Fin m → Set X, (∀ i, IsOpen (G i)) ∧ Pairwise (Disjoint on G) ∧
      (∀ i, G i ⊆ U i) ∧ L ⊆ ⋃ i, G i := by
  have hcovL : (⋃ i : Fin m, (Subtype.val ⁻¹' U i : Set L)) = univ := by
    ext y
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.1 (hLU y.property)
  obtain ⟨C', hC'o, hC'sub, hC'cov, hC'ord⟩ := zeroDimensional_lindelof_coveringDimLe_zero (X := L)
    m (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_subtypeVal) hcovL
  have hC'disj : Pairwise (Disjoint on C') := by
    intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
    have hsub : ({i₁, i₂} : Set (Fin m)) ⊆ {i : Fin m | y ∈ C' i} := by
      rintro i (rfl | rfl) <;> assumption
    have h2 : ({i₁, i₂} : Set (Fin m)).ncard = 2 := ncard_pair hne
    have hle := hC'ord y
    have hge := ncard_le_ncard hsub (toFinite _)
    omega
  have hC'c : ∀ i, IsClosed (C' i) := fun i ↦ by
    have heq : (C' i)ᶜ = ⋃ (j : Fin m) (_ : j ≠ i), C' j := by
      ext y
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hyi
        have hy : y ∈ ⋃ j, C' j := hC'cov ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hy
        exact ⟨j, fun h ↦ hyi (h ▸ hj), hj⟩
      · rintro ⟨j, hji, hj⟩ hyi
        exact Set.disjoint_left.1 (hC'disj hji) hj hyi
    rw [← isOpen_compl_iff, heq]
    exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hC'o j
  let C : Fin m → Set X := fun i ↦ Subtype.val '' C' i
  have hCc : ∀ i, IsClosed (C i) := fun i ↦
    hLc.isClosedEmbedding_subtypeVal.isClosedMap _ (hC'c i)
  have hCdisj : Pairwise (Disjoint on C) := fun i₁ i₂ hne ↦
    Set.disjoint_image_of_injective Subtype.val_injective (hC'disj hne)
  have hCU : ∀ i, C i ⊆ U i := by
    rintro i _ ⟨y, hy, rfl⟩
    exact hC'sub i hy
  obtain ⟨G, hGo, hGdisj, hCG, hGU⟩ := normal_disjoint_open_thickening C U hCc hCdisj hUo hCU
  refine ⟨G, hGo, hGdisj, hGU, fun x hxL ↦ ?_⟩
  have hy : (⟨x, hxL⟩ : L) ∈ ⋃ i, C' i := hC'cov ▸ trivial
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  exact mem_iUnion.2 ⟨i, hCG i ⟨⟨x, hxL⟩, hi, rfl⟩⟩

/-- Every σ-compact regular T₁ space with a countable dispersion set has covering dimension at most
`1`. -/
theorem sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
    [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [HasCountableDispersionSet X] :
    DimAtMostOneSpace X := by
  classical
  have _ : LindelofSpace X := inferInstance
  have _ : T2Space X := inferInstance
  have _ : NormalSpace X := inferInstance
  obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine ⟨fun m U hUo hUcov ↦ ?_⟩
  obtain ⟨V, hVo, hclVU, hVcov⟩ := normal_finite_shrinking U hUo hUcov
  have hury : ∀ i : Fin m, ∃ f : C(X, ℝ),
      EqOn f 0 (closure (V i)) ∧ EqOn f 1 (U i)ᶜ := fun i ↦ by
    have hdisj : Disjoint (closure (V i)) (U i)ᶜ :=
      Set.disjoint_compl_right_iff_subset.2 (hclVU i)
    obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      (hUo i).isClosed_compl hdisj
    exact ⟨f, hf0, hf1⟩
  choose f hf0 hf1 using hury
  have hIoo_unc : ¬(Ioo (0 : ℝ) 1).Countable := by
    intro hc
    have h1 : Cardinal.mk (Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
      Cardinal.le_aleph0_iff_set_countable.2 hc
    have h2 : Cardinal.mk (Ioo (0 : ℝ) 1) = Cardinal.continuum :=
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)
    rw [h2] at h1
    exact not_lt_of_ge h1 Cardinal.aleph0_lt_continuum
  have hpick_t : ∀ i : Fin m, ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ f i '' D := fun i ↦ by
    by_contra hnone
    push Not at hnone
    exact hIoo_unc ((hDc.image (f i)).mono hnone)
  choose t htIoo htD using hpick_t
  let W : Fin m → Set X := fun i ↦ f i ⁻¹' Iio (t i)
  let L : Fin m → Set X := fun i ↦ f i ⁻¹' {t i}
  let Lall : Set X := ⋃ i, L i
  have hWo : ∀ i, IsOpen (W i) := fun i ↦ isOpen_Iio.preimage (f i).continuous
  have hWLc : ∀ i, IsClosed (W i ∪ L i) := fun i ↦ by
    have heq : W i ∪ L i = f i ⁻¹' Iic (t i) := by
      ext x
      simp only [W, L, mem_union, mem_preimage, mem_Iio, mem_singleton_iff, mem_Iic,
        le_iff_lt_or_eq]
    rw [heq]
    exact isClosed_Iic.preimage (f i).continuous
  have hVW : ∀ i, V i ⊆ W i := fun i x hx ↦ by
    change f i x < t i
    rw [hf0 i (subset_closure hx)]
    exact (htIoo i).1
  have hWLU : ∀ i, W i ∪ L i ⊆ U i := fun i x hx ↦ by
    by_contra hxU
    have hfx : f i x = 1 := hf1 i hxU
    have hle : f i x ≤ t i := by
      rcases hx with hlt | heq
      · exact le_of_lt hlt
      · exact le_of_eq heq
    linarith [(htIoo i).2]
  have hLallc : IsClosed Lall :=
    isClosed_iUnion_of_finite fun i ↦ isClosed_singleton.preimage (f i).continuous
  have hLall_sub_Dc : Lall ⊆ Dᶜ := by
    intro x hx hxD
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact htD i ⟨x, hxD, hi⟩
  have _ : SigmaCompactSpace Lall := sigmaCompact_of_isClosed hLallc
  have _ : LindelofSpace Lall := inferInstance
  have _ : TotallyDisconnectedSpace Lall := by
    refine ⟨fun s _ hs a ha b hb ↦ ?_⟩
    have hsub : Subtype.val '' s ⊆ Dᶜ := by
      rintro _ ⟨y, _, rfl⟩
      exact hLall_sub_Dc y.property
    have hconn : IsPreconnected (Subtype.val '' s) :=
      hs.image Subtype.val continuous_subtypeVal.continuousOn
    exact Subtype.ext (hDtd _ hsub hconn ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  have _ : PunctiformSpace Lall := totallyDisconnected_punctiform
  have _ : ZeroDimensionalSpace Lall := sigmaCompact_regular_t1_punctiform_zeroDimensional
  obtain ⟨G, hGo, hGdisj, hGU, hLG⟩ := normal_open_disjoint_cover_of_closed_zd_lindelof hLallc
    U hUo (hUcov ▸ subset_univ _)
  let H : Fin m → Set X := fun i ↦ W i \ ⋃ (j : Fin m) (_ : j.val < i.val), (W j ∪ L j)
  have hHo : ∀ i, IsOpen (H i) := fun i ↦
    (hWo i).sdiff (isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ hWLc j)
  have hHU : ∀ i, H i ⊆ U i := fun i ↦ sdiff_subset.trans (subset_union_left.trans (hWLU i))
  have hHdisj : Pairwise (Disjoint on H) := by
    intro i₁ i₂ hne
    have hval : i₁.val ≠ i₂.val := fun h ↦ hne (Fin.ext h)
    rcases lt_or_gt_of_ne hval with hlt | hgt
    · exact Set.disjoint_left.2 fun x hx₁ hx₂ ↦
        hx₂.2 (mem_iUnion₂.2 ⟨i₁, hlt, Or.inl hx₁.1⟩)
    · exact Set.disjoint_left.2 fun x hx₁ hx₂ ↦
        hx₁.2 (mem_iUnion₂.2 ⟨i₂, hgt, Or.inl hx₂.1⟩)
  refine ⟨fun i ↦ G i ∪ H i, fun i ↦ (hGo i).union (hHo i),
    fun i ↦ union_subset (hGU i) (hHU i), ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxL : x ∈ Lall
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hLG hxL)
      exact mem_iUnion.2 ⟨i, Or.inl hi⟩
    · have hex : ∃ k : ℕ, ∃ hk : k < m, x ∈ W ⟨k, hk⟩ := by
        have hx : x ∈ ⋃ i, V i := hVcov ▸ trivial
        obtain ⟨i, hi⟩ := mem_iUnion.1 hx
        exact ⟨i.val, i.isLt, hVW i hi⟩
      let k₀ := Nat.find hex
      obtain ⟨hk₀, hxk₀⟩ := Nat.find_spec hex
      refine mem_iUnion.2 ⟨⟨k₀, hk₀⟩, Or.inr ⟨hxk₀, ?_⟩⟩
      intro hmem
      obtain ⟨j, hjlt, hjWL⟩ := mem_iUnion₂.1 hmem
      rcases hjWL with hjW | hjL
      · exact Nat.find_min hex hjlt ⟨j.isLt, hjW⟩
      · exact hxL (mem_iUnion.2 ⟨j, hjL⟩)
  · intro x
    have hsub : {i : Fin m | x ∈ G i ∪ H i} ⊆ {i : Fin m | x ∈ G i} ∪ {i : Fin m | x ∈ H i} :=
      fun _ hi ↦ hi
    have hncard_le_one : ∀ {S : Set (Fin m)}, S.Subsingleton → S.ncard ≤ 1 := by
      intro S hS
      by_cases hne : S.Nonempty
      · obtain ⟨a, ha⟩ := hne
        have hSa : S ⊆ {a} := fun b hb ↦ hS hb ha
        exact (ncard_le_ncard hSa (finite_singleton a)).trans (by simp)
      · rw [not_nonempty_iff_eq_empty.1 hne, ncard_empty]
        exact Nat.zero_le 1
    have hGcard : {i : Fin m | x ∈ G i}.ncard ≤ 1 :=
      hncard_le_one fun i₁ hi₁ i₂ hi₂ ↦ by
        by_contra hne
        exact Set.disjoint_left.1 (hGdisj hne) hi₁ hi₂
    have hHcard : {i : Fin m | x ∈ H i}.ncard ≤ 1 :=
      hncard_le_one fun i₁ hi₁ i₂ hi₂ ↦ by
        by_contra hne
        exact Set.disjoint_left.1 (hHdisj hne) hi₁ hi₂
    calc {i : Fin m | x ∈ G i ∪ H i}.ncard
        ≤ ({i : Fin m | x ∈ G i} ∪ {i : Fin m | x ∈ H i}).ncard :=
          ncard_le_ncard hsub (toFinite _)
      _ ≤ {i : Fin m | x ∈ G i}.ncard + {i : Fin m | x ∈ H i}.ncard :=
          ncard_union_le _ _
      _ ≤ 1 + 1 := Nat.add_le_add hGcard hHcard

/-! ### Local compactness of σ-compact Baire CDH spaces -/

/-- In a second-countable countable-dense-homogeneous space, every autohomeomorphism-invariant
subset is closed. -/
private theorem isClosed_of_homeomorph_invariant
    [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]
    {U : Set X} (hUinv : ∀ h : X ≃ₜ X, h '' U = U) : IsClosed U := by
  obtain ⟨D₁, hD₁c, hD₁d⟩ := exists_countable_dense U
  obtain ⟨D₂, hD₂c, hD₂d⟩ := exists_countable_dense ((closure U)ᶜ : Set X)
  let D : Set X := (Subtype.val '' D₁) ∪ (Subtype.val '' D₂)
  have hDc : D.Countable := (hD₁c.image _).union (hD₂c.image _)
  have hDd : Dense D := by
    rw [dense_iff_closure_eq]
    have h1 : closure U ⊆ closure (Subtype.val '' D₁) := by
      refine closure_minimal (fun z hz ↦ ?_) isClosed_closure
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨⟨w, hwU⟩, hwW, hwD₁⟩ := hD₁d.inter_open_nonempty (Subtype.val ⁻¹' W)
        (hWo.preimage continuous_subtypeVal) ⟨⟨z, hz⟩, hzW⟩
      exact ⟨w, hwW, ⟨w, hwU⟩, hwD₁, rfl⟩
    have h2 : (closure U)ᶜ ⊆ closure (Subtype.val '' D₂) := by
      intro z hz
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨⟨w, hwc⟩, hwW, hwD₂⟩ := hD₂d.inter_open_nonempty (Subtype.val ⁻¹' W)
        (hWo.preimage continuous_subtypeVal) ⟨⟨z, hz⟩, hzW⟩
      exact ⟨w, hwW, ⟨w, hwc⟩, hwD₂, rfl⟩
    rw [closure_union]
    exact eq_univ_of_forall fun z ↦ by
      by_cases hz : z ∈ closure U
      · exact Or.inl (h1 hz)
      · exact Or.inr (h2 hz)
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_contra hzU
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert z D) D
    (hDc.insert z) (hDd.mono (subset_insert z D)) hDc hDd
  have hhzD : h z ∈ D := hh ▸ ⟨z, mem_insert z D, rfl⟩
  have hhzcl : h z ∈ closure U := by
    have hcl : h '' closure U = closure U := by rw [h.image_closure, hUinv h]
    rw [← hcl]
    exact ⟨z, hz, rfl⟩
  have hhzU : h z ∉ U := fun hmem ↦ by
    rw [← hUinv h] at hmem
    obtain ⟨w, hwU, hweq⟩ := hmem
    exact hzU (h.injective hweq ▸ hwU)
  rcases hhzD with ⟨⟨w, hwU⟩, _, hweq⟩ | ⟨⟨w, hwc⟩, _, hweq⟩
  · exact hhzU (hweq ▸ hwU)
  · exact hwc (by rw [show w = h z from hweq]; exact hhzcl)

/-- Every σ-compact second-countable Hausdorff Baire countable-dense-homogeneous space is locally
compact. -/
theorem sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact
    [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X] [BaireSpace X]
    [CountableDenseHomogeneousSpace X] : LocallyCompactSpace X := by
  let L : Set X := {x : X | ∃ K ∈ 𝓝 x, IsCompact K}
  have hLo : IsOpen L := by
    rw [isOpen_iff_mem_nhds]
    rintro x ⟨K, hKnhds, hKcmp⟩
    refine Filter.mem_of_superset (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.2 hKnhds))
      fun y hy ↦ ⟨K, mem_interior_iff_mem_nhds.1 hy, hKcmp⟩
  have hLinv : ∀ h : X ≃ₜ X, h '' L = L := by
    have hsub : ∀ h : X ≃ₜ X, h '' L ⊆ L := by
      rintro h _ ⟨x, ⟨K, hKnhds, hKcmp⟩, rfl⟩
      refine ⟨h '' K, ?_, hKcmp.image h.continuous⟩
      have hxint : h x ∈ interior (h '' K) := by
        rw [← h.image_interior]
        exact ⟨x, mem_interior_iff_mem_nhds.2 hKnhds, rfl⟩
      exact mem_interior_iff_mem_nhds.1 hxint
    intro h
    refine Subset.antisymm (hsub h) fun y hy ↦ ?_
    exact ⟨h.symm y, hsub h.symm ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  have hLc : IsClosed L := isClosed_of_homeomorph_invariant hLinv
  let F : Set X := Lᶜ
  have hFc : IsClosed F := hLo.isClosed_compl
  have hFo : IsOpen F := hLc.isOpen_compl
  have _ : SigmaCompactSpace F := sigmaCompact_of_isClosed hFc
  have _ : BaireSpace F := baireSpace_of_isOpen hFo
  have _ : NowhereLocallyCompactSpace F := by
    rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
    rintro x ⟨K', hK'nhds, hK'cmp⟩
    have hKcmp : IsCompact (Subtype.val '' K') := hK'cmp.image continuous_subtypeVal
    have hKnhds : Subtype.val '' K' ∈ 𝓝 x.val :=
      hFo.isOpenMap_subtypeVal.image_mem_nhds hK'nhds
    exact x.property ⟨Subtype.val '' K', hKnhds, hKcmp⟩
  have hFemp : IsEmpty F := sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
  have _ : WeaklyLocallyCompactSpace X := by
    refine ⟨fun x ↦ ?_⟩
    have hxL : x ∈ L := by
      by_contra hxF
      exact hFemp.false ⟨x, hxF⟩
    obtain ⟨K, hKnhds, hKcmp⟩ := hxL
    exact ⟨K, hKcmp, hKnhds⟩
  exact inferInstance

/-! ### Topological group structures on countable discrete spaces -/

/-- Any discrete space equivalent to an additive group admits a topological group structure. -/
private theorem admitsTopologicalGroupStructure_of_discrete_equiv_addGroup
    {G : Type*} [AddGroup G] [DiscreteTopology X] (e : G ≃ X) :
    AdmitsTopologicalGroupStructure X := by
  let g : Group X :=
    { mul := fun a b ↦ e (e.symm a + e.symm b)
      one := e 0
      inv := fun a ↦ e (-e.symm a)
      mul_assoc := fun a b c ↦ by
        change e (e.symm (e (e.symm a + e.symm b)) + e.symm c) =
          e (e.symm a + e.symm (e (e.symm b + e.symm c)))
        simp [add_assoc]
      one_mul := fun a ↦ by
        change e (e.symm (e 0) + e.symm a) = a
        simp
      mul_one := fun a ↦ by
        change e (e.symm a + e.symm (e 0)) = a
        simp
      inv_mul_cancel := fun a ↦ by
        change e (e.symm (e (-e.symm a)) + e.symm a) = e 0
        simp }
  exact ⟨g, { continuous_mul := continuous_of_discreteTopology
              continuous_inv := continuous_of_discreteTopology }⟩

/-- Every nonempty countable discrete space admits a topological group structure. -/
theorem discrete_countable_nonempty_admitsTopologicalGroupStructure
    [DiscreteTopology X] [Countable X] [Nonempty X] : AdmitsTopologicalGroupStructure X := by
  by_cases hfin : Finite X
  · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.card_pos (α := X)).ne'
    let e : ZMod (k + 1) ≃ X := (Finite.equivFinOfCardEq hk).symm
    exact admitsTopologicalGroupStructure_of_discrete_equiv_addGroup e
  · have _ : Infinite X := not_finite_iff_infinite.1 hfin
    have _ : Encodable X := Encodable.ofCountable X
    let _ : Denumerable X := Denumerable.ofEncodableOfInfinite X
    let e : ℤ ≃ X := Equiv.intEquivNat.trans (Denumerable.eqv X).symm
    exact admitsTopologicalGroupStructure_of_discrete_equiv_addGroup e

end TopologyByExample.PolishSpaces

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PolishSpacesExamples
section _Consolidated_006

/-!
# Seed Polish space evaluations for the Polish spaces study

This file establishes the new Polish-study properties for our initial seed library of Polish
spaces:

* `Empty` (`empty-space`) and `Unit` (`one-point-space`).
* `Bool` (`finite-discrete`) and `ℕ` (`discrete-naturals`).
* `Set.Iio (ω + 1)` (`countable-successor-ordinal`).
* `ℕ → Bool` (`cantor-set`) and `ℕ → ℕ` (`baire-space`).
* `unitInterval` (`unit-interval`), `Set.Ico (0 : ℝ) 1` (`half-open-interval`), and `ℝ`
  (`real-line`), including covering dimension `≤ 1` for `[0, 1]` and `[0, 1)`.
* `Circle` (`circle`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.PolishSpaces

/-! ### Empty space (`Empty`) -/

/-- `Empty` is not contractible. -/
theorem empty_not_contractible : ¬ContractibleSpace Empty := fun _ ↦
  (nonempty_of_contractible (X := Empty)).elim isEmptyElim

/-- `Empty` does not have the fixed-point property. -/
theorem empty_not_fixedPointProperty : ¬FixedPointProperty Empty := fun _ ↦
  (nonempty_of_fixedPointProperty (X := Empty)).elim isEmptyElim

/-- `Empty` does not admit a topological group structure. -/
theorem empty_not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure Empty :=
  fun _ ↦ (admitsTopologicalGroupStructure_nonempty (X := Empty)).elim isEmptyElim

/-! ### One-point space (`Unit`) -/

/-- `Unit` is contractible. -/
theorem unit_contractible : ContractibleSpace Unit := inferInstance

/-- `Unit` is not nowhere locally compact. -/
theorem unit_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace Unit := by
  have _ : HasIsolatedPoint Unit := ⟨(), isOpen_discrete _⟩
  exact hasIsolatedPoint_not_nowhereLocallyCompact

/-! ### Discrete spaces (`Bool` and `ℕ`) -/

/-- Every discrete space is countable dense homogeneous (its only dense subset is `univ`). -/
theorem countableDenseHomogeneous_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : CountableDenseHomogeneousSpace X := by
  refine ⟨fun D₁ D₂ _ hD₁ _ hD₂ ↦ ⟨Homeomorph.refl X, ?_⟩⟩
  have h1 : D₁ = univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨y, hy1, hy2⟩ := hD₁.inter_open_nonempty {x} (isOpen_discrete _) (singleton_nonempty x)
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  have h2 : D₂ = univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨y, hy1, hy2⟩ := hD₂.inter_open_nonempty {x} (isOpen_discrete _) (singleton_nonempty x)
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  simp [h1, h2]

/-- `Bool` admits a topological group structure (via `xor`). -/
theorem bool_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Bool := by
  let g : Group Bool :=
    { mul := xor
      one := false
      inv := id
      mul_assoc := fun a b c ↦ by cases a <;> cases b <;> cases c <;> rfl
      one_mul := fun a ↦ by cases a <;> rfl
      mul_one := fun a ↦ by cases a <;> rfl
      inv_mul_cancel := fun a ↦ by cases a <;> rfl }
  refine ⟨g, { continuous_mul := continuous_of_discreteTopology
               continuous_inv := continuous_of_discreteTopology }⟩

/-- `Bool` embeds into `ℝ`. -/
theorem bool_embeddableInRealLine : EmbeddableInRealLine Bool := by
  classical
  let f : Bool → ℝ := fun b ↦ if b then 1 else 0
  refine ⟨f, Topology.IsEmbedding.mk (Topology.IsInducing.mk ?_) ?_⟩
  · ext U
    rw [isOpen_induced_iff]
    refine ⟨fun _ ↦ ?_, fun _ ↦ isOpen_discrete U⟩
    refine ⟨(if false ∈ U then Ioo (-1 / 2 : ℝ) (1 / 2) else ∅) ∪
        (if true ∈ U then Ioo (1 / 2 : ℝ) (3 / 2) else ∅), ?_, ?_⟩
    · have h1 : IsOpen (if false ∈ U then Ioo (-1 / 2 : ℝ) (1 / 2) else ∅) := by
        by_cases h : false ∈ U <;> simp [h, isOpen_Ioo]
      have h2 : IsOpen (if true ∈ U then Ioo (1 / 2 : ℝ) (3 / 2) else ∅) := by
        by_cases h : true ∈ U <;> simp [h, isOpen_Ioo]
      exact h1.union h2
    · ext b
      cases b <;> by_cases hf : false ∈ U <;> by_cases ht : true ∈ U <;>
        simp [f, hf, ht] <;> norm_num
  · intro a b hab
    cases a <;> cases b <;> simp [f] at hab ⊢

/-- Any additive topological group admits a multiplicative topological group structure. -/
theorem admitsTopologicalGroupStructure_of_addGroup {X : Type*} [TopologicalSpace X] [AddGroup X]
    [IsTopologicalAddGroup X] : AdmitsTopologicalGroupStructure X := by
  let g : Group X :=
    { mul := (· + ·)
      one := 0
      inv := Neg.neg
      div := fun a b ↦ a + (-b)
      npow := fun n a ↦ n • a
      zpow := fun n a ↦ n • a
      mul_assoc := add_assoc
      one_mul := zero_add
      mul_one := add_zero
      inv_mul_cancel := neg_add_cancel
      div_eq_mul_inv := fun _ _ ↦ rfl
      npow_zero := fun a ↦ zero_nsmul a
      npow_succ := fun n a ↦ succ_nsmul a n
      zpow_zero' := fun a ↦ zero_zsmul a
      zpow_succ' := fun n a ↦ by
        change ((n : ℤ) + 1) • a = (n : ℤ) • a + a
        rw [add_zsmul, one_zsmul]
      zpow_neg' := fun n a ↦ by
        change (Int.negSucc n) • a = -(((n : ℤ) + 1) • a)
        rw [negSucc_zsmul, ← Nat.cast_succ, natCast_zsmul] }
  exact ⟨g, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩

/-- `ℕ` admits a topological group structure (via `ℕ ≃ ℤ`). -/
theorem nat_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure ℕ := by
  let e : ℤ ≃ₜ ℕ :=
    { toEquiv := Equiv.intEquivNat
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have hZ : AdmitsTopologicalGroupStructure ℤ := admitsTopologicalGroupStructure_of_addGroup
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).1 hZ

/-- `ℕ` embeds into `ℝ`. -/
theorem nat_embeddableInRealLine : EmbeddableInRealLine ℕ := by
  refine ⟨((↑) : ℕ → ℝ), Topology.IsEmbedding.mk (Topology.IsInducing.mk ?_) Nat.cast_injective⟩
  ext U
  rw [isOpen_induced_iff]
  refine ⟨fun _ ↦ ?_, fun _ ↦ isOpen_discrete U⟩
  refine ⟨⋃ n ∈ U, Ioo ((n : ℝ) - 1 / 2) ((n : ℝ) + 1 / 2),
    isOpen_biUnion fun _ _ ↦ isOpen_Ioo, ?_⟩
  ext k
  simp only [mem_preimage, mem_iUnion, mem_Ioo]
  constructor
  · rintro ⟨n, hnU, h1, h2⟩
    have hkn : k = n := by
      have hlt1 : (n : ℤ) - 1 < (k : ℤ) := by exact_mod_cast (by linarith : (n : ℝ) - 1 < (k : ℝ))
      have hlt2 : (k : ℤ) < (n : ℤ) + 1 := by exact_mod_cast (by linarith : (k : ℝ) < (n : ℝ) + 1)
      omega
    rwa [hkn]
  · intro hkU
    exact ⟨k, hkU, by linarith, by linarith⟩

/-! ### Countable successor ordinal (`ω + 1`) -/

/-- The countable successor ordinal `ω + 1` embeds into `ℝ`. -/
theorem countableSuccessorOrdinal_embeddableInRealLine :
    EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  let X := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
  let f : X → ℝ := fun x ↦
    if h : x.val < Ordinal.omega0 then
      1 - 1 / ((Ordinal.lt_omega0.1 h).choose + 1 : ℝ)
    else 1
  have hval_lt : ∀ (x : X) (hx : x.val < Ordinal.omega0),
      x.val = ((Ordinal.lt_omega0.1 hx).choose : Ordinal.{0}) :=
    fun x hx ↦ (Ordinal.lt_omega0.1 hx).choose_spec
  have hval_eq : ∀ (x : X), ¬x.val < Ordinal.omega0 → x.val = Ordinal.omega0 := fun x hx ↦ by
    have hlt : x.val < Order.succ Ordinal.omega0 := by
      rw [Order.succ_eq_add_one]
      exact x.property
    exact le_antisymm (Order.lt_succ_iff.1 hlt) (not_lt.1 hx)
  have hf_inj : Injective f := by
    intro x y hxy
    by_cases hx : x.val < Ordinal.omega0 <;> by_cases hy : y.val < Ordinal.omega0
    · simp only [f, hx, hy, ↓reduceDIte] at hxy
      have hpos1 : (0 : ℝ) < ((Ordinal.lt_omega0.1 hx).choose + 1 : ℝ) := by positivity
      have hpos2 : (0 : ℝ) < ((Ordinal.lt_omega0.1 hy).choose + 1 : ℝ) := by positivity
      have h1 : 1 / ((Ordinal.lt_omega0.1 hx).choose + 1 : ℝ) =
          1 / ((Ordinal.lt_omega0.1 hy).choose + 1 : ℝ) := by linarith
      have heq : ((Ordinal.lt_omega0.1 hx).choose + 1 : ℝ) =
          ((Ordinal.lt_omega0.1 hy).choose + 1 : ℝ) := inv_injective (by simpa [one_div] using h1)
      have hnat : (Ordinal.lt_omega0.1 hx).choose = (Ordinal.lt_omega0.1 hy).choose := by
        exact_mod_cast (by linarith : ((Ordinal.lt_omega0.1 hx).choose : ℝ) =
          ((Ordinal.lt_omega0.1 hy).choose : ℝ))
      exact Subtype.ext ((hval_lt x hx).trans (by rw [hnat]; exact (hval_lt y hy).symm))
    · simp only [f, hx, hy, ↓reduceDIte] at hxy
      have hpos : (0 : ℝ) < 1 / ((Ordinal.lt_omega0.1 hx).choose + 1 : ℝ) := by positivity
      linarith
    · simp only [f, hx, hy, ↓reduceDIte] at hxy
      have hpos : (0 : ℝ) < 1 / ((Ordinal.lt_omega0.1 hy).choose + 1 : ℝ) := by positivity
      linarith
    · exact Subtype.ext ((hval_eq x hx).trans (hval_eq y hy).symm)
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x.val < Ordinal.omega0
    · let n := (Ordinal.lt_omega0.1 hx).choose
      have hxn : x.val = (n : Ordinal.{0}) := hval_lt x hx
      have hopen_x : IsOpen ({x} : Set X) := by
        rcases n with _ | k
        · have h1lt : (1 : Ordinal.{0}) < Ordinal.omega0 + 1 := by
            have h1 : ((1 : ℕ) : Ordinal.{0}) < Ordinal.omega0 := Ordinal.natCast_lt_omega0 1
            rw [Nat.cast_one] at h1
            exact h1.trans (lt_add_of_pos_right _ zero_lt_one)
          have heq : ({x} : Set X) = Iio (⟨1, h1lt⟩ : X) := by
            ext y
            simp only [mem_singleton_iff, mem_Iio, Subtype.ext_iff, hxn, Nat.cast_zero]
            refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
            · change y.val < 1
              rw [h]
              exact zero_lt_one
            · have hlt : y.val < Order.succ (0 : Ordinal.{0}) := by
                rw [Order.succ_eq_add_one, zero_add]
                exact h
              exact le_antisymm (Order.lt_succ_iff.1 hlt) (bot_le)
          rw [heq]
          exact isOpen_Iio
        · have hklt : (k : Ordinal.{0}) < Ordinal.omega0 + 1 :=
            (Ordinal.natCast_lt_omega0 k).trans (lt_add_of_pos_right _ zero_lt_one)
          have hk2lt : ((k + 2 : ℕ) : Ordinal.{0}) < Ordinal.omega0 + 1 :=
            (Ordinal.natCast_lt_omega0 (k + 2)).trans (lt_add_of_pos_right _ zero_lt_one)
          have heq : ({x} : Set X) = Ioo ⟨(k : Ordinal.{0}), hklt⟩
              ⟨((k + 2 : ℕ) : Ordinal.{0}), hk2lt⟩ := by
            ext y
            simp only [mem_singleton_iff, mem_Ioo, Subtype.ext_iff, hxn]
            constructor
            · intro hy
              change (k : Ordinal.{0}) < y.val ∧ y.val < ((k + 2 : ℕ) : Ordinal.{0})
              rw [hy]
              exact ⟨by exact_mod_cast Nat.lt_succ_self k,
                by exact_mod_cast Nat.lt_succ_self (k + 1)⟩
            · rintro ⟨h1, h2⟩
              change (k : Ordinal.{0}) < y.val at h1
              change y.val < ((k + 2 : ℕ) : Ordinal.{0}) at h2
              have hyω : y.val < Ordinal.omega0 := h2.trans (Ordinal.natCast_lt_omega0 (k + 2))
              obtain ⟨m, hm⟩ := Ordinal.lt_omega0.1 hyω
              rw [hm] at h1 h2 ⊢
              have hm1 : k < m := by exact_mod_cast h1
              have hm2 : m < k + 2 := by exact_mod_cast h2
              have hmeq : m = k + 1 := by omega
              rw [hmeq]
          rw [heq]
          exact isOpen_Ioo
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure (x := x)).1 hopen_x]
      exact tendsto_pure_nhds f x
    · rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      have hNlt : (N : Ordinal.{0}) < Ordinal.omega0 + 1 :=
        (Ordinal.natCast_lt_omega0 N).trans (lt_add_of_pos_right _ zero_lt_one)
      have hmem : Ioi (⟨(N : Ordinal.{0}), hNlt⟩ : X) ∈ 𝓝 x :=
        isOpen_Ioi.mem_nhds (by
          change (N : Ordinal.{0}) < x.val
          rw [hval_eq x hx]
          exact Ordinal.natCast_lt_omega0 N)
      filter_upwards [hmem] with y hy
      simp only [f, hx, ↓reduceDIte]
      by_cases hyω : y.val < Ordinal.omega0
      · simp only [hyω, ↓reduceDIte, Real.dist_eq]
        have hN_lt_m : N < (Ordinal.lt_omega0.1 hyω).choose := by
          have : (N : Ordinal.{0}) < ((Ordinal.lt_omega0.1 hyω).choose : Ordinal.{0}) := by
            rw [← hval_lt y hyω]
            exact hy
          exact_mod_cast this
        have hpos1 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
        have hle : (N : ℝ) + 1 ≤ ((Ordinal.lt_omega0.1 hyω).choose : ℝ) + 1 := by
          exact_mod_cast Nat.succ_le_succ hN_lt_m.le
        have hdiv : 1 / (((Ordinal.lt_omega0.1 hyω).choose : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le hpos1 hle
        have hpos2 : (0 : ℝ) < 1 / (((Ordinal.lt_omega0.1 hyω).choose : ℝ) + 1) := by positivity
        rw [show 1 - 1 / (((Ordinal.lt_omega0.1 hyω).choose : ℝ) + 1) - 1 =
            -(1 / (((Ordinal.lt_omega0.1 hyω).choose : ℝ) + 1)) by ring, abs_neg,
            abs_of_pos hpos2]
        exact hdiv.trans_lt hN
      · simp [hyω, hε]
  have _ : CompactSpace X :=
    OrdinalSpace.compactSpace (α := Ordinal.omega0 + 1) (by
      rw [← Order.succ_eq_add_one]
      exact Order.not_isSuccLimit_succ _)
  exact ⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩

/-! ### Cantor set (`ℕ → Bool`) and Baire space (`ℕ → ℕ`) -/

/-- The Cantor set `ℕ → Bool` admits a topological group structure (pointwise `xor`). -/
theorem cantorSet_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure (ℕ → Bool) := by
  let gBool : Group Bool :=
    { mul := xor
      one := false
      inv := id
      mul_assoc := fun a b c ↦ by cases a <;> cases b <;> cases c <;> rfl
      one_mul := fun a ↦ by cases a <;> rfl
      mul_one := fun a ↦ by cases a <;> rfl
      inv_mul_cancel := fun a ↦ by cases a <;> rfl }
  have _ : IsTopologicalGroup Bool :=
    { continuous_mul := continuous_of_discreteTopology
      continuous_inv := continuous_of_discreteTopology }
  exact ⟨inferInstance, inferInstance⟩

/-- The Cantor set `ℕ → Bool` embeds into `ℝ`. -/
theorem cantorSet_embeddableInRealLine : EmbeddableInRealLine (ℕ → Bool) := by
  obtain ⟨e⟩ := CantorSet.nonempty_homeomorph_cantorSet
  exact ⟨Subtype.val ∘ e, Topology.IsEmbedding.subtypeVal.comp e.isEmbedding⟩

/-- The Baire space `ℕ → ℕ` admits a topological group structure (via `ℤ → ℤ`). -/
theorem baireSpace_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure (ℕ → ℕ) := by
  obtain ⟨e⟩ := BaireSpace.nonempty_homeomorph_int_pi_int
  have hpi : AdmitsTopologicalGroupStructure (ℤ → ℤ) := admitsTopologicalGroupStructure_of_addGroup
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).1 hpi

/-! ### Unit interval (`unitInterval`), half-open interval (`Ico 0 1`), and real line (`ℝ`) -/

/-- The unit interval is contractible. -/
theorem unitInterval_contractible : ContractibleSpace I :=
  (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, left_mem_Icc.2 zero_le_one⟩

/-- The unit interval has the fixed-point property. -/
theorem unitInterval_fixedPointProperty : FixedPointProperty I :=
  ⟨fun _ hf ↦ UnitInterval.exists_isFixedPt hf⟩

/-- The unit interval embeds into `ℝ`. -/
theorem unitInterval_embeddableInRealLine : EmbeddableInRealLine I :=
  ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩

/-- The unit interval is not punctiform. -/
theorem unitInterval_not_punctiform : ¬PunctiformSpace I := fun ⟨h⟩ ↦ by
  have hsub := h univ isCompact_univ isPreconnected_univ
  exact zero_ne_one (hsub trivial trivial)

/-- Every autohomeomorphism of `[0, 1]` maps the endpoints `{0, 1}` into `{0, 1}` (since deleting
an interior point disconnects `[0, 1]`, while deleting an endpoint leaves a connected space). -/
theorem unitInterval_homeomorph_maps_zero (h : I ≃ₜ I) : h 0 = 0 ∨ h 0 = 1 := by
  by_contra hnot
  push Not at hnot
  obtain ⟨h0, h1⟩ := hnot
  have hpos : (0 : ℝ) < (h 0 : ℝ) :=
    lt_of_le_of_ne (h 0).property.1 (fun heq ↦ h0 (Subtype.ext heq.symm))
  have hlt1 : (h 0 : ℝ) < 1 :=
    lt_of_le_of_ne (h 0).property.2 (fun heq ↦ h1 (Subtype.ext heq))
  have hconn0 : IsPreconnected ({(0 : I)}ᶜ : Set I) := by
    have heq : ({(0 : I)}ᶜ : Set I) = Subtype.val ⁻¹' Ioc (0 : ℝ) 1 := by
      ext x
      simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, mem_Ioc, Subtype.ext_iff]
      change x.val ≠ 0 ↔ 0 < x.val ∧ x.val ≤ 1
      exact ⟨fun hx ↦ ⟨lt_of_le_of_ne x.property.1 (Ne.symm hx), x.property.2⟩,
        fun hx ↦ ne_of_gt hx.1⟩
    rw [heq]
    have himg : (Subtype.val : I → ℝ) '' (Subtype.val ⁻¹' Ioc (0 : ℝ) 1) = Ioc (0 : ℝ) 1 := by
      rw [image_preimage_eq_iff]
      intro t ht
      exact ⟨⟨t, ht.1.le, ht.2⟩, rfl⟩
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image (s := Subtype.val ⁻¹' Ioc (0 : ℝ) 1)]
    rw [himg]
    exact isPreconnected_Ioc
  have hconn_img : IsPreconnected ({h 0}ᶜ : Set I) := by
    have himg : h '' ({(0 : I)}ᶜ : Set I) = ({h 0}ᶜ : Set I) := by
      ext y
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨x, hx0, rfl⟩ hy; exact hx0 (h.injective hy)
      · intro hy
        exact ⟨h.symm y, fun hx ↦ hy (by simpa using congrArg h hx), h.apply_symm_apply y⟩
    rw [← himg]
    exact hconn0.image h h.continuous.continuousOn
  let U : Set I := Iio (h 0)
  let V : Set I := Ioi (h 0)
  have hcov : ({h 0}ᶜ : Set I) ⊆ U ∪ V := fun x hx ↦
    lt_or_gt_of_ne (Subtype.coe_ne_coe.2 (show x ≠ h 0 from hx))
  have hUne : (({h 0}ᶜ : Set I) ∩ U).Nonempty := ⟨0, Ne.symm h0, hpos⟩
  have hVne : (({h 0}ᶜ : Set I) ∩ V).Nonempty := ⟨1, Ne.symm h1, hlt1⟩
  obtain ⟨z, _, hzU, hzV⟩ := hconn_img U V isOpen_Iio isOpen_Ioi hcov hUne hVne
  exact lt_asymm hzU hzV

/-- The unit interval is not homogeneous. -/
theorem unitInterval_not_homogeneous : ¬HomogeneousSpace I := fun ⟨h⟩ ↦ by
  let mid : I := ⟨(1 / 2 : ℝ), by norm_num, by norm_num⟩
  obtain ⟨e, he⟩ := h 0 mid
  rcases unitInterval_homeomorph_maps_zero e with h0 | h1
  · have : (1 / 2 : ℝ) = 0 := congrArg Subtype.val (he.symm.trans h0)
    norm_num at this
  · have : (1 / 2 : ℝ) = 1 := congrArg Subtype.val (he.symm.trans h1)
    norm_num at this

/-- The unit interval is not countable dense homogeneous. -/
theorem unitInterval_not_countableDenseHomogeneous : ¬CountableDenseHomogeneousSpace I := by
  intro ⟨hcdh⟩
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let D₁ : Set I := (Subtype.val ⁻¹' Q) ∩ Ioo (0 : I) 1
  let D₂ : Set I := insert 0 (insert 1 D₁)
  have hD₁c : D₁.Countable := ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono
    inter_subset_left
  have hD₂c : D₂.Countable := (hD₁c.insert 1).insert 0
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hUo
    have hxW : (x : ℝ) ∈ W := by
      have : x ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hxU
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (x : ℝ) hxW
    -- Pick a rational in (max 0 (x - ε), min 1 (x + ε))
    let lo : ℝ := max 0 ((x : ℝ) - ε)
    let hi : ℝ := min 1 ((x : ℝ) + ε)
    have hlohi : lo < hi := by
      have hx0 := x.property.1
      have hx1 := x.property.2
      simp only [lo, hi, lt_min_iff, max_lt_iff]
      refine ⟨⟨by norm_num, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlohi
    have hq0 : (0 : ℝ) < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq1
    have hq1' : (q : ℝ) < 1 := lt_of_lt_of_le hq2 (min_le_left _ _)
    let y : I := ⟨(q : ℝ), hq0.le, hq1'.le⟩
    refine ⟨y, ?_, ⟨⟨q, rfl⟩, hq0, hq1'⟩⟩
    rw [← hWpre]
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have h1 : (x : ℝ) - ε < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
    have h2 : (q : ℝ) < (x : ℝ) + ε := lt_of_lt_of_le hq2 (min_le_right _ _)
    constructor <;> linarith
  have hD₂d : Dense D₂ := hD₁d.mono (subset_insert 1 D₁ |>.trans (subset_insert 0 _))
  obtain ⟨e, he⟩ := hcdh D₂ D₁ hD₂c hD₂d hD₁c hD₁d
  have h0in : e 0 ∈ D₁ := he ▸ ⟨0, mem_insert 0 _, rfl⟩
  rcases unitInterval_homeomorph_maps_zero e with h0 | h1
  · have hlt : (0 : I) < e 0 := h0in.2.1
    rw [h0] at hlt
    exact lt_irrefl (0 : I) hlt
  · have hlt : e 0 < (1 : I) := h0in.2.2
    rw [h1] at hlt
    exact lt_irrefl (1 : I) hlt

/-- Covering dimension of `[0, 1]` is at most `1` (via uniform dyadic / grid shrinking from the
Lebesgue number lemma). -/
theorem unitInterval_dimAtMostOne : DimAtMostOneSpace I := by
  classical
  refine ⟨fun m U hUo hUcov ↦ ?_⟩
  obtain ⟨δ, hδpos, hLeb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hUo
    (hUcov ▸ Subset.rfl)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show (0 : ℝ) < δ / 3 by linarith)
  have hNpos : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  let step : ℝ := 1 / ((N : ℝ) + 1)
  have hstep_pos : 0 < step := by positivity
  have hstep_lt : step < δ / 3 := hN
  -- Cover [0, 1] by N + 1 overlapping open intervals J_k = (k*step - step/4, (k+1)*step + step/4)
  -- Each J_k has diameter <= 1.5 * step < δ / 2 < δ, so lies inside some U (idx k),
  -- and every x ∈ [0, 1] lies in at most 2 of the J_k's!
  let J : Fin (N + 1) → Set I := fun k ↦
    Subtype.val ⁻¹' Ioo ((k.val : ℝ) * step - step / 4) (((k.val : ℝ) + 1) * step + step / 4)
  have hJo : ∀ k, IsOpen (J k) := fun k ↦ isOpen_Ioo.preimage continuous_subtypeVal
  have hJcov : ∀ x : I, ∃ k : Fin (N + 1), x ∈ J k := by
    intro x
    let k0 : ℕ := min N (Nat.floor ((x : ℝ) * ((N : ℝ) + 1)))
    have hk0lt : k0 < N + 1 := Nat.lt_succ_of_le (min_le_left _ _)
    refine ⟨⟨k0, hk0lt⟩, ?_⟩
    simp only [J, mem_preimage, mem_Ioo]
    have hx0 := x.property.1
    have hx1 := x.property.2
    have hmul : ((N : ℝ) + 1) * step = 1 := mul_one_div_cancel hNpos.ne'
    by_cases hle : Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) ≤ N
    · have hk0eq : k0 = Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) := min_eq_right hle
      have hfl1 : (k0 : ℝ) ≤ (x : ℝ) * ((N : ℝ) + 1) := by
        rw [hk0eq]
        exact Nat.floor_le (by positivity)
      have hfl2 : (x : ℝ) * ((N : ℝ) + 1) < (k0 : ℝ) + 1 := by
        rw [hk0eq]
        exact Nat.lt_floor_add_one _
      have h1 : (k0 : ℝ) * step ≤ (x : ℝ) := by
        calc (k0 : ℝ) * step ≤ ((x : ℝ) * ((N : ℝ) + 1)) * step :=
              mul_le_mul_of_nonneg_right hfl1 hstep_pos.le
          _ = (x : ℝ) * (((N : ℝ) + 1) * step) := by ring
          _ = (x : ℝ) := by rw [hmul, mul_one]
      have h2 : (x : ℝ) < ((k0 : ℝ) + 1) * step := by
        calc (x : ℝ) = (x : ℝ) * (((N : ℝ) + 1) * step) := by rw [hmul, mul_one]
          _ = ((x : ℝ) * ((N : ℝ) + 1)) * step := by ring
          _ < ((k0 : ℝ) + 1) * step := mul_lt_mul_of_pos_right hfl2 hstep_pos
      constructor <;> linarith
    · have hgt : N < Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) := not_le.1 hle
      have hk0eq : k0 = N := min_eq_left hgt.le
      have hfl1 : (N : ℝ) ≤ (x : ℝ) * ((N : ℝ) + 1) :=
        le_trans (by exact_mod_cast hgt.le) (Nat.floor_le (by positivity))
      have h1 : (N : ℝ) * step ≤ (x : ℝ) := by
        calc (N : ℝ) * step ≤ ((x : ℝ) * ((N : ℝ) + 1)) * step :=
              mul_le_mul_of_nonneg_right hfl1 hstep_pos.le
          _ = (x : ℝ) * (((N : ℝ) + 1) * step) := by ring
          _ = (x : ℝ) := by rw [hmul, mul_one]
      rw [hk0eq]
      constructor
      · linarith
      · linarith [hmul, hx1]
  have hJsub : ∀ k : Fin (N + 1), ∃ i : Fin m, J k ⊆ U i := by
    intro k
    let cℝ : ℝ := min 1 (((k.val : ℝ) + 1 / 2) * step)
    have hc0 : 0 ≤ cℝ := le_min (by norm_num) (by positivity)
    have hc1 : cℝ ≤ 1 := min_le_left _ _
    let c : I := ⟨cℝ, hc0, hc1⟩
    obtain ⟨i, hi⟩ := hLeb c trivial
    refine ⟨i, fun y hy ↦ hi ?_⟩
    rw [Metric.mem_ball]
    change |(y : ℝ) - cℝ| < δ
    have hmul : ((N : ℝ) + 1) * step = 1 := mul_one_div_cancel hNpos.ne'
    have hk_le : (k.val : ℝ) ≤ (N : ℝ) := by exact_mod_cast Nat.lt_succ_iff.1 k.isLt
    have hc_eq : cℝ = ((k.val : ℝ) + 1 / 2) * step := by
      apply min_eq_right
      calc ((k.val : ℝ) + 1 / 2) * step ≤ ((N : ℝ) + 1) * step :=
            mul_le_mul_of_nonneg_right (by linarith) hstep_pos.le
        _ = 1 := hmul
    rw [hc_eq, abs_lt]
    simp only [J, mem_preimage, mem_Ioo] at hy
    constructor <;> linarith [hy.1, hy.2, hstep_lt]
  choose idx hidx using hJsub
  let V : Fin m → Set I := fun i ↦ ⋃ (k : Fin (N + 1)) (_ : idx k = i), J k
  refine ⟨V, fun i ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hJo k, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨k, rfl, hxk⟩ := mem_iUnion₂.1 hx
    exact hidx k hxk
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨k, hxk⟩ := hJcov x
    exact ⟨idx k, mem_iUnion₂.2 ⟨k, rfl, hxk⟩⟩
  · intro x
    -- Any two k₁, k₂ with x ∈ J k₁ and x ∈ J k₂ satisfy |k₁ - k₂| ≤ 1, so at most 2 indices k!
    have hpair : ∀ k₁ k₂ : Fin (N + 1), x ∈ J k₁ → x ∈ J k₂ → (k₁.val : ℝ) < (k₂.val : ℝ) + 2 := by
      intro k₁ k₂ h1 h2
      simp only [J, mem_preimage, mem_Ioo] at h1 h2
      have hdiff : ((k₁.val : ℝ) - (k₂.val : ℝ) - 3 / 2) * step < 0 := by linarith
      nlinarith
    have hcardJ : {k : Fin (N + 1) | x ∈ J k}.ncard ≤ 2 := by
      by_cases hne : ({k : Fin (N + 1) | x ∈ J k}).Nonempty
      · have hfin : ({k : Fin (N + 1) | x ∈ J k}).Finite := toFinite _
        let S : Finset (Fin (N + 1)) := hfin.toFinset
        have hSne : S.Nonempty := hfin.toFinset_nonempty.2 hne
        let kmin := S.min' hSne
        have hkmin : x ∈ J kmin := hfin.mem_toFinset.1 (S.min'_mem hSne)
        have hsub : {k : Fin (N + 1) | x ∈ J k} ⊆
            {kmin, ⟨min N (kmin.val + 1), Nat.lt_succ_of_le (min_le_left _ _)⟩} := by
          intro k hk
          have hge : kmin.val ≤ k.val := S.min'_le k (hfin.mem_toFinset.2 hk)
          have hlt : (k.val : ℝ) < (kmin.val : ℝ) + 2 := hpair k kmin hk hkmin
          have hltN : k.val < kmin.val + 2 := by exact_mod_cast hlt
          have hcases : k.val = kmin.val ∨ k.val = kmin.val + 1 := by omega
          rcases hcases with heq | heq
          · exact Or.inl (Fin.ext heq)
          · refine Or.inr (Fin.ext ?_)
            change k.val = min N (kmin.val + 1)
            have hkN : k.val ≤ N := Nat.lt_succ_iff.1 k.isLt
            omega
        exact (ncard_le_ncard hsub (toFinite _)).trans
          ((ncard_insert_le _ _).trans (by simp))
      · rw [not_nonempty_iff_eq_empty.1 hne, ncard_empty]
        exact Nat.zero_le 2
    have hsubV : {i : Fin m | x ∈ V i} ⊆ idx '' {k : Fin (N + 1) | x ∈ J k} := by
      intro i hi
      obtain ⟨k, hki, hxk⟩ := mem_iUnion₂.1 hi
      exact ⟨k, hxk, hki⟩
    exact (ncard_le_ncard hsubV (toFinite _)).trans
      ((ncard_image_le (toFinite _)).trans hcardJ)

/-- The real line is contractible. -/
theorem realLine_contractible : ContractibleSpace ℝ := inferInstance

/-- The real line does not have the fixed-point property (`x ↦ x + 1`). -/
theorem realLine_not_fixedPointProperty : ¬FixedPointProperty ℝ := fun ⟨h⟩ ↦ by
  obtain ⟨x, hx⟩ := h (fun x ↦ x + 1) (continuous_id.add continuous_const)
  linarith

/-- The real line admits a topological group structure (additive group `(ℝ, +)`). -/
theorem realLine_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure ℝ :=
  admitsTopologicalGroupStructure_of_addGroup

/-- The real line embeds into `ℝ`. -/
theorem realLine_embeddableInRealLine : EmbeddableInRealLine ℝ :=
  ⟨id, Topology.IsEmbedding.id⟩

/-- The real line is not punctiform. -/
theorem realLine_not_punctiform : ¬PunctiformSpace ℝ := fun ⟨h⟩ ↦ by
  have hsub := h (Icc 0 1) isCompact_Icc isPreconnected_Icc
  have h01 : (0 : ℝ) = 1 := hsub (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one)
  norm_num at h01

/-- The real line is not nowhere locally compact. -/
theorem realLine_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace ℝ := fun _ ↦
  (locallyCompact_nowhereLocallyCompact_isEmpty (X := ℝ)).false 0

/-- The real line is linearly orderable. -/
theorem realLine_linearlyOrderable :
    ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The real line is countable dense homogeneous (by Cantor's back-and-forth theorem on countable
dense subsets of `ℝ`, extended by Dedekind suprema). -/
theorem realLine_countableDenseHomogeneous : CountableDenseHomogeneousSpace ℝ := by
  classical
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  have hdense_btwn : ∀ {D : Set ℝ}, Dense D →
      ∀ x y : ℝ, x < y → ∃ d : D, x < d.val ∧ d.val < y := by
    intro D hDd x y hxy
    obtain ⟨d, ⟨h1, h2⟩, hdD⟩ :=
      hDd.inter_open_nonempty (Ioo x y) isOpen_Ioo ⟨(x + y) / 2, by linarith, by linarith⟩
    exact ⟨⟨d, hdD⟩, h1, h2⟩
  have _ : Countable D₁ := hD₁c.to_subtype
  have _ : Countable D₂ := hD₂c.to_subtype
  have _ : DenselyOrdered D₁ := ⟨fun a b hab ↦ by
    obtain ⟨d, h1, h2⟩ := hdense_btwn hD₁d a.val b.val hab
    exact ⟨d, h1, h2⟩⟩
  have _ : DenselyOrdered D₂ := ⟨fun a b hab ↦ by
    obtain ⟨d, h1, h2⟩ := hdense_btwn hD₂d a.val b.val hab
    exact ⟨d, h1, h2⟩⟩
  have _ : NoMinOrder D₁ := ⟨fun a ↦ by
    obtain ⟨d, _, h2⟩ := hdense_btwn hD₁d (a.val - 1) a.val (by linarith)
    exact ⟨d, h2⟩⟩
  have _ : NoMinOrder D₂ := ⟨fun a ↦ by
    obtain ⟨d, _, h2⟩ := hdense_btwn hD₂d (a.val - 1) a.val (by linarith)
    exact ⟨d, h2⟩⟩
  have _ : NoMaxOrder D₁ := ⟨fun a ↦ by
    obtain ⟨d, h1, _⟩ := hdense_btwn hD₁d a.val (a.val + 1) (by linarith)
    exact ⟨d, h1⟩⟩
  have _ : NoMaxOrder D₂ := ⟨fun a ↦ by
    obtain ⟨d, h1, _⟩ := hdense_btwn hD₂d a.val (a.val + 1) (by linarith)
    exact ⟨d, h1⟩⟩
  have _ : Nonempty D₁ := by
    obtain ⟨d, _, _⟩ := hdense_btwn hD₁d 0 1 zero_lt_one; exact ⟨d⟩
  have _ : Nonempty D₂ := by
    obtain ⟨d, _, _⟩ := hdense_btwn hD₂d 0 1 zero_lt_one; exact ⟨d⟩
  obtain ⟨e⟩ := Order.iso_of_countable_dense (α := D₁) (β := D₂)
  let extFun : (D₁ ≃o D₂) → ℝ → ℝ := fun f x ↦
    sSup ((fun d : D₁ ↦ (f d).val) '' {d : D₁ | d.val < x})
  have hext_ne : ∀ (f : D₁ ≃o D₂) (x : ℝ),
      ((fun d : D₁ ↦ (f d).val) '' {d : D₁ | d.val < x}).Nonempty := fun f x ↦ by
    obtain ⟨d, _, hdx⟩ := hdense_btwn hD₁d (x - 1) x (by linarith)
    exact ⟨(f d).val, d, hdx, rfl⟩
  have hext_bdd : ∀ (f : D₁ ≃o D₂) (x : ℝ),
      BddAbove ((fun d : D₁ ↦ (f d).val) '' {d : D₁ | d.val < x}) := fun f x ↦ by
    obtain ⟨d₀, hxd₀, _⟩ := hdense_btwn hD₁d x (x + 1) (by linarith)
    refine ⟨(f d₀).val, ?_⟩
    rintro _ ⟨d, hdx, rfl⟩
    exact (f.monotone (show d ≤ d₀ from (hdx.trans hxd₀).le))
  have hext_eq : ∀ d : D₁, extFun e d.val = (e d).val := fun d ↦ by
    apply le_antisymm
    · refine csSup_le (hext_ne e d.val) ?_
      rintro _ ⟨a, ha, rfl⟩
      exact (e.strictMono (show a < d from ha)).le
    · by_contra hlt
      push Not at hlt
      obtain ⟨b, h1, h2⟩ := hdense_btwn hD₂d (extFun e d.val) (e d).val hlt
      let a : D₁ := e.symm b
      have had : a < d := by
        have : e a < e d := by simpa [a] using h2
        exact e.strictMono.lt_iff_lt.1 this
      have hle : (e a).val ≤ extFun e d.val := le_csSup (hext_bdd e d.val) ⟨a, had, rfl⟩
      have hea : (e a).val = b.val := by simp [a]
      linarith
  have hext_mono : StrictMono (extFun e) := by
    intro x y hxy
    obtain ⟨d₁, hx1, h1y⟩ := hdense_btwn hD₁d x y hxy
    obtain ⟨d₂, h12, h2y⟩ := hdense_btwn hD₁d d₁.val y h1y
    have h1 : extFun e x ≤ (e d₁).val := by
      refine csSup_le (hext_ne e x) ?_
      rintro _ ⟨a, ha, rfl⟩
      exact (e.monotone (show a ≤ d₁ from (ha.trans hx1).le))
    have h2 : (e d₂).val ≤ extFun e y := le_csSup (hext_bdd e y) ⟨d₂, h2y, rfl⟩
    exact lt_of_le_of_lt h1 (lt_of_lt_of_le (e.strictMono (show d₁ < d₂ from h12)) h2)
  let g : ℝ → ℝ := fun y ↦ sSup ((fun d : D₂ ↦ (e.symm d).val) '' {d : D₂ | d.val < y})
  have hg_ne : ∀ y : ℝ, ((fun d : D₂ ↦ (e.symm d).val) '' {d : D₂ | d.val < y}).Nonempty := by
    intro y
    obtain ⟨d, _, hdy⟩ := hdense_btwn hD₂d (y - 1) y (by linarith)
    exact ⟨(e.symm d).val, d, hdy, rfl⟩
  have hg_bdd : ∀ y : ℝ, BddAbove ((fun d : D₂ ↦ (e.symm d).val) '' {d : D₂ | d.val < y}) := by
    intro y
    obtain ⟨d₀, hyd₀, _⟩ := hdense_btwn hD₂d y (y + 1) (by linarith)
    refine ⟨(e.symm d₀).val, ?_⟩
    rintro _ ⟨d, hdy, rfl⟩
    exact (e.symm.monotone (show d ≤ d₀ from (hdy.trans hyd₀).le))
  have hfg : ∀ x : ℝ, g (extFun e x) = x := fun x ↦ by
    apply le_antisymm
    · refine csSup_le (hg_ne _) ?_
      rintro _ ⟨b, hb, rfl⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨a, hxa, hab⟩ := hdense_btwn hD₁d x (e.symm b).val hlt
      have hea : extFun e x < (e a).val := hext_eq a ▸ hext_mono hxa
      have heab : (e a).val < b.val := by
        have : e a < e (e.symm b) := e.strictMono hab
        simpa using this
      linarith [show b.val < extFun e x from hb]
    · by_contra hlt
      push Not at hlt
      obtain ⟨a, h1, h2⟩ := hdense_btwn hD₁d (g (extFun e x)) x hlt
      have hba : (e a).val < extFun e x := hext_eq a ▸ hext_mono h2
      have hle : (e.symm (e a)).val ≤ g (extFun e x) :=
        le_csSup (hg_bdd (extFun e x)) ⟨e a, hba, rfl⟩
      simp only [OrderIso.symm_apply_apply] at hle
      linarith
  have hgf : ∀ y : ℝ, extFun e (g y) = y := fun y ↦ by
    apply le_antisymm
    · refine csSup_le (hext_ne e _) ?_
      rintro _ ⟨a, ha, rfl⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨b, hyb, hba⟩ := hdense_btwn hD₂d y (e a).val hlt
      have hb_le : (e.symm b).val < a.val := by
        have : e.symm b < e.symm (e a) := e.symm.strictMono hba
        simpa using this
      have hgy : g y ≤ (e.symm b).val := by
        refine csSup_le (hg_ne y) ?_
        rintro _ ⟨c, hcy, rfl⟩
        exact e.symm.monotone (show c ≤ b from (hcy.trans hyb).le)
      linarith [show a.val < g y from ha]
    · by_contra hlt
      push Not at hlt
      obtain ⟨b, h1, h2⟩ := hdense_btwn hD₂d (extFun e (g y)) y hlt
      have hle : (e.symm b).val ≤ g y := le_csSup (hg_bdd y) ⟨b, h2, rfl⟩
      have : b.val ≤ extFun e (g y) := by
        have hm := hext_mono.monotone hle
        rw [hext_eq (e.symm b), OrderIso.apply_symm_apply] at hm
        exact hm
      linarith
  let eℝ : ℝ ≃o ℝ :=
    { toFun := extFun e
      invFun := g
      left_inv := hfg
      right_inv := hgf
      map_rel_iff' := fun {a b} ↦ hext_mono.le_iff_le }
  refine ⟨eℝ.toHomeomorph, ?_⟩
  ext y
  simp only [mem_image]
  constructor
  · rintro ⟨x, hx, rfl⟩
    change extFun e x ∈ D₂
    rw [hext_eq ⟨x, hx⟩]
    exact (e ⟨x, hx⟩).property
  · intro hy
    refine ⟨(e.symm ⟨y, hy⟩).val, (e.symm ⟨y, hy⟩).property, ?_⟩
    change extFun e (e.symm ⟨y, hy⟩).val = y
    rw [hext_eq (e.symm ⟨y, hy⟩), OrderIso.apply_symm_apply]

/-! ### Half-open interval (`Set.Ico (0 : ℝ) 1`) -/

/-- The half-open interval `[0, 1)` is linearly orderable. -/
theorem halfOpenInterval_linearlyOrderable :
    ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder :=
  ⟨inferInstance, orderTopology_of_ordConnected⟩

/-- The half-open interval `[0, 1)` embeds into `ℝ`. -/
theorem halfOpenInterval_embeddableInRealLine : EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) :=
  ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩

/-- The half-open interval `[0, 1)` does not have the fixed-point property (`x ↦ (x + 1) / 2`). -/
theorem halfOpenInterval_not_fixedPointProperty : ¬FixedPointProperty (Set.Ico (0 : ℝ) 1) := by
  intro ⟨h⟩
  let f : Set.Ico (0 : ℝ) 1 → Set.Ico (0 : ℝ) 1 := fun x ↦
    ⟨(x.val + 1) / 2, by linarith [x.property.1], by linarith [x.property.2]⟩
  have hf : Continuous f :=
    ((continuous_subtypeVal.add continuous_const).div_const 2).subtype_mk _
  obtain ⟨x, hx⟩ := h f hf
  have hval : (x.val + 1) / 2 = x.val := congrArg Subtype.val hx
  linarith [x.property.2]

/-- The half-open interval `[0, 1)` is not homogeneous (`0` is the unique non-cut point). -/
theorem halfOpenInterval_not_homogeneous : ¬HomogeneousSpace (Set.Ico (0 : ℝ) 1) := by
  intro ⟨h⟩
  let zero : Set.Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
  let half : Set.Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  obtain ⟨e, he⟩ := h zero half
  have hconn0 : IsPreconnected ({zero}ᶜ : Set (Set.Ico (0 : ℝ) 1)) := by
    have heq : ({zero}ᶜ : Set (Set.Ico (0 : ℝ) 1)) = Subtype.val ⁻¹' Ioo (0 : ℝ) 1 := by
      ext x
      simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, mem_Ioo, Subtype.ext_iff]
      change x.val ≠ 0 ↔ 0 < x.val ∧ x.val < 1
      exact ⟨fun hx ↦ ⟨lt_of_le_of_ne x.property.1 (Ne.symm hx), x.property.2⟩,
        fun hx ↦ ne_of_gt hx.1⟩
    rw [heq]
    have himg : (Subtype.val : Set.Ico (0 : ℝ) 1 → ℝ) '' (Subtype.val ⁻¹' Ioo (0 : ℝ) 1) =
        Ioo (0 : ℝ) 1 := by
      rw [image_preimage_eq_iff]
      intro t ht
      exact ⟨⟨t, ht.1.le, ht.2⟩, rfl⟩
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    rw [himg]
    exact isPreconnected_Ioo
  have hconn_half : IsPreconnected ({half}ᶜ : Set (Set.Ico (0 : ℝ) 1)) := by
    have himg : e '' ({zero}ᶜ : Set (Set.Ico (0 : ℝ) 1)) = ({half}ᶜ : Set (Set.Ico (0 : ℝ) 1)) := by
      ext y
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨x, hx0, rfl⟩ hy
        exact hx0 (e.injective (hy.trans he.symm))
      · intro hy
        exact ⟨e.symm y, fun hx ↦ hy (by rw [← he, ← hx, e.apply_symm_apply]), e.apply_symm_apply y⟩
    rw [← himg]
    exact hconn0.image e e.continuous.continuousOn
  let U : Set (Set.Ico (0 : ℝ) 1) := Iio half
  let V : Set (Set.Ico (0 : ℝ) 1) := Ioi half
  have hcov : ({half}ᶜ : Set (Set.Ico (0 : ℝ) 1)) ⊆ U ∪ V := fun x hx ↦
    lt_or_gt_of_ne (Subtype.coe_ne_coe.2 hx)
  have hUne : (({half}ᶜ : Set (Set.Ico (0 : ℝ) 1)) ∩ U).Nonempty :=
    ⟨zero, fun h0 ↦ by have := congrArg Subtype.val h0; norm_num [zero, half] at this,
      by change (0 : ℝ) < 1 / 2; norm_num⟩
  have hVne : (({half}ᶜ : Set (Set.Ico (0 : ℝ) 1)) ∩ V).Nonempty :=
    ⟨⟨3 / 4, by norm_num, by norm_num⟩,
      fun h0 ↦ by have := congrArg Subtype.val h0; norm_num [half] at this,
      by change (1 / 2 : ℝ) < 3 / 4; norm_num⟩
  have _ : OrderTopology (Set.Ico (0 : ℝ) 1) := orderTopology_of_ordConnected
  obtain ⟨z, _, hzU, hzV⟩ := hconn_half U V isOpen_Iio isOpen_Ioi hcov hUne hVne
  exact lt_asymm hzU hzV

/-- The circle admits a topological group structure. -/
theorem circle_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Circle :=
  ⟨inferInstance, inferInstance⟩

/-- The circle does not embed into `ℝ`. -/
theorem circle_not_embeddableInRealLine : ¬EmbeddableInRealLine Circle := fun ⟨f, hf⟩ ↦
  Circle.not_injective_of_continuous f hf.continuous hf.injective

/-- The circle is not punctiform. -/
theorem circle_not_punctiform : ¬PunctiformSpace Circle := fun ⟨h⟩ ↦ by
  have hsub := h univ isCompact_univ isPreconnected_univ
  have h1m1 : (1 : Circle) = -1 := hsub trivial trivial
  have h1m1C : (1 : ℂ) = -1 := congrArg Subtype.val h1m1
  norm_num at h1m1C

/-- The circle is not nowhere locally compact. -/
theorem circle_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace Circle := fun _ ↦
  (locallyCompact_nowhereLocallyCompact_isEmpty (X := Circle)).false 1

end TopologyByExample.PolishSpaces

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PolishSpacesClassic2
section _Consolidated_007

/-!
# Polish-study evaluations for classic continua and Erdős spaces

This file evaluates Polish-study properties on classic pathological Polish spaces:

* **Pseudo-arc** (`TopologyByExample.PseudoArcConstruction.Space`): Hamilton's fixed-point theorem
  for chainable continua, covering dimension at most `1`, and non-embeddability in `ℝ`.
* **Topologist's sine curves and the Warsaw circle** (`ClosedTopologistsSineCurve`,
  `TopologistsSineCurve`, `ExtendedTopologistsSineCurve`, `WarsawCircle`): countable dispersion
  sets, the fixed-point property for the open and closed sine curves, non-homogeneity,
  non-rigidity, and non-embeddability in `ℝ`.
* **Comb space and infinite brooms** (`CombSpace`, `ClosedInfiniteBroom`, `InfiniteBroom`):
  contractibility, the fixed-point property for the comb space and closed infinite broom,
  countable dispersion sets, non-homogeneity, non-rigidity, and non-embeddability in `ℝ`.
* **Complete Erdős space and its dispersion-point extension** (`CompleteErdos`,
  `CompleteErdosInfinity`): nowhere local compactness, absence of isolated points, non-rigidity,
  and non-embeddability in `ℝ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Real
open scoped ENNReal lp

namespace TopologyByExample.PolishSpaces

/-! ### General topological helpers -/

/-- A connected subspace of `ℝ` is locally connected (since its intersections with open intervals
are order-connected, hence preconnected). -/
private theorem locallyConnectedSpace_of_isPreconnected_real {S : Set ℝ} (hS : IsPreconnected S) :
    LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, hVo, hVpre⟩ := isOpen_induced_iff.1 hWo
  have hxV : x.val ∈ V := by
    have : x ∈ Subtype.val ⁻¹' V := hVpre.symm ▸ hxW
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVo x.val hxV
  let I : Set S := Subtype.val ⁻¹' Metric.ball x.val ε
  refine ⟨I, (Metric.isOpen_ball.preimage continuous_subtypeVal).mem_nhds
    (Metric.mem_ball_self hε), ?_, fun y hy ↦ hWU (hVpre ▸ hball hy)⟩
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image (s := I)]
  have himg : Subtype.val '' I = S ∩ Metric.ball x.val ε := by
    ext t
    simp only [I, mem_image, mem_preimage, mem_inter_iff]
    exact ⟨fun ⟨y, hy, hyt⟩ ↦ hyt ▸ ⟨y.property, hy⟩, fun ⟨htS, htB⟩ ↦ ⟨⟨t, htS⟩, htB, rfl⟩⟩
  rw [himg, Real.ball_eq_Ioo]
  exact (hS.ordConnected.inter ordConnected_Ioo).isPreconnected

/-- No connected non-locally-connected space embeds into `ℝ`. -/
private theorem not_embeddableInRealLine_of_preconnected_not_locallyConnected {X : Type*}
    [TopologicalSpace X] [PreconnectedSpace X] (hnlc : ¬LocallyConnectedSpace X) :
    ¬EmbeddableInRealLine X := by
  intro ⟨f, hf⟩
  apply hnlc
  have hS : IsPreconnected (range f) := isPreconnected_range hf.continuous
  have _ : LocallyConnectedSpace (range f) := locallyConnectedSpace_of_isPreconnected_real hS
  exact (Homeomorph.locallyConnectedSpace_iff hf.toHomeomorph).2 inferInstance

/-- If a non-locally-connected space has a nonempty open subset homeomorphic to an open interval
`Ioo a b`, then it is not homogeneous. -/
private theorem not_homogeneous_of_open_Ioo {X : Type*} [TopologicalSpace X]
    (hnlc : ¬LocallyConnectedSpace X) {U : Set X} (hUo : IsOpen U) {a b : ℝ} (hab : a < b)
    (e : U ≃ₜ Ioo a b) : ¬HomogeneousSpace X := by
  intro ⟨hhom⟩
  apply hnlc
  let mid : Ioo a b := ⟨(a + b) / 2, by linarith, by linarith⟩
  let x₀ : X := (e.symm mid).val
  have hbasis_x₀ : ∀ W ∈ 𝓝 x₀, ∃ V ∈ 𝓝 x₀, IsPreconnected V ∧ V ⊆ W := by
    intro W hW
    have hWpre : (Subtype.val ∘ e.symm) ⁻¹' W ∈ 𝓝 mid :=
      (continuous_subtypeVal.comp e.symm.continuous).continuousAt.preimage_mem_nhds hW
    obtain ⟨V₀, hV₀sub, hV₀o, hmidV₀⟩ := mem_nhds_iff.1 hWpre
    obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hV₀o
    have hmidO : mid.val ∈ O := by
      have : mid ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hmidV₀
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hOo mid.val hmidO
    let δ : ℝ := min ε ((b - a) / 4)
    have hδpos : 0 < δ := lt_min hε (by linarith)
    let J : Set (Ioo a b) := Subtype.val ⁻¹' Ioo (mid.val - δ) (mid.val + δ)
    have hJo : IsOpen J := isOpen_Ioo.preimage continuous_subtypeVal
    have hJimg : Subtype.val '' J = Ioo (mid.val - δ) (mid.val + δ) := by
      rw [image_preimage_eq_iff]
      intro t ht
      have hδle : δ ≤ (b - a) / 4 := min_le_right _ _
      exact ⟨⟨t, by dsimp [mid] at ht; linarith [ht.1], by dsimp [mid] at ht; linarith [ht.2]⟩, rfl⟩
    have hJconn : IsPreconnected J :=
      (Topology.IsInducing.subtypeVal.isPreconnected_image (s := J)).1
        (hJimg ▸ isPreconnected_Ioo)
    have hJsub : J ⊆ (Subtype.val ∘ e.symm) ⁻¹' W := by
      intro y hy
      apply hV₀sub
      rw [← hOpre]
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have hδle : δ ≤ ε := min_le_left _ _
      constructor <;> linarith [hy.1, hy.2]
    let V : Set X := Subtype.val '' (e.symm '' J)
    refine ⟨V, (hUo.isOpenMap_subtypeVal _ (e.symm.isOpenMap _ hJo)).mem_nhds
      ⟨e.symm mid, ⟨mid, ⟨by linarith, by linarith⟩, rfl⟩, rfl⟩,
      (hJconn.image e.symm e.symm.continuous.continuousOn).image Subtype.val
        continuous_subtypeVal.continuousOn, ?_⟩
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    exact hJsub hy
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y W hW
  obtain ⟨h, hh⟩ := hhom x₀ y
  have hpre : h ⁻¹' W ∈ 𝓝 x₀ := h.continuous.continuousAt.preimage_mem_nhds (hh.symm ▸ hW)
  obtain ⟨V, hVnhds, hVconn, hVsub⟩ := hbasis_x₀ (h ⁻¹' W) hpre
  refine ⟨h '' V, ?_, hVconn.image h h.continuous.continuousOn, image_subset_iff.2 hVsub⟩
  have heq : h '' V = h.symm ⁻¹' V := h.image_eq_preimage_symm V
  rw [heq]
  exact h.symm.continuous.continuousAt.preimage_mem_nhds (by simpa [← hh] using hVnhds)

/-- Piecewise-linear bump homeomorphism of `ℝ` supported on `[c, d]`, moving `(c + d) / 2` to
`(c + 3 * d) / 4`. -/
private def bumpHomeo {c d : ℝ} (hcd : c < d) : ℝ ≃ₜ ℝ :=
  let m : ℝ := (c + d) / 2
  let m' : ℝ := (c + 3 * d) / 4
  let φ : ℝ → ℝ := fun t ↦
    if t ≤ c then t
    else if t ≤ m then c + (3 / 2 : ℝ) * (t - c)
    else if t ≤ d then m' + (1 / 2 : ℝ) * (t - m)
    else t
  let ψ : ℝ → ℝ := fun t ↦
    if t ≤ c then t
    else if t ≤ m' then c + (2 / 3 : ℝ) * (t - c)
    else if t ≤ d then m + 2 * (t - m')
    else t
  { toFun := φ
    invFun := ψ
    left_inv := fun t ↦ by
      by_cases h1 : t ≤ c
      · simp [φ, ψ, h1]
      · by_cases h2 : t ≤ m
        · have hφ1 : ¬(c + (3 / 2 : ℝ) * (t - c) ≤ c) := by linarith
          have hφ2 : c + (3 / 2 : ℝ) * (t - c) ≤ m' := by dsimp [m, m'] at *; linarith
          simp only [φ, ψ, h1, h2, hφ1, hφ2, ↓reduceIte]
          ring
        · by_cases h3 : t ≤ d
          · have hφ1 : ¬(m' + (1 / 2 : ℝ) * (t - m) ≤ c) := by dsimp [m, m'] at *; linarith
            have hφ2 : ¬(m' + (1 / 2 : ℝ) * (t - m) ≤ m') := by dsimp [m, m'] at *; linarith
            have hφ3 : m' + (1 / 2 : ℝ) * (t - m) ≤ d := by dsimp [m, m'] at *; linarith
            simp only [φ, ψ, h1, h2, h3, hφ1, hφ2, hφ3, ↓reduceIte]
            dsimp [m, m']
            linarith
          · have h4 : ¬t ≤ m' := by dsimp [m, m'] at *; linarith
            simp [φ, ψ, h1, h2, h3, h4]
    right_inv := fun t ↦ by
      by_cases h1 : t ≤ c
      · simp [φ, ψ, h1]
      · by_cases h2 : t ≤ m'
        · have hψ1 : ¬(c + (2 / 3 : ℝ) * (t - c) ≤ c) := by linarith
          have hψ2 : c + (2 / 3 : ℝ) * (t - c) ≤ m := by dsimp [m, m'] at *; linarith
          simp only [φ, ψ, h1, h2, hψ1, hψ2, ↓reduceIte]
          ring
        · by_cases h3 : t ≤ d
          · have hψ1 : ¬(m + 2 * (t - m') ≤ c) := by dsimp [m, m'] at *; linarith
            have hψ2 : ¬(m + 2 * (t - m') ≤ m) := by dsimp [m, m'] at *; linarith
            have hψ3 : m + 2 * (t - m') ≤ d := by dsimp [m, m'] at *; linarith
            simp only [φ, ψ, h1, h2, h3, hψ1, hψ2, hψ3, ↓reduceIte]
            dsimp [m, m']
            linarith
          · have h4 : ¬t ≤ m := by dsimp [m, m'] at *; linarith
            simp [φ, ψ, h1, h2, h3, h4]
    continuous_toFun := by
      have hc1 : Continuous (fun t : ℝ ↦ if t ≤ d then m' + (1 / 2 : ℝ) * (t - m) else t) :=
        Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const
          (fun t ht ↦ by dsimp [m, m']; linarith)
      have hc2 : Continuous (fun t : ℝ ↦ if t ≤ m then c + (3 / 2 : ℝ) * (t - c)
          else if t ≤ d then m' + (1 / 2 : ℝ) * (t - m) else t) :=
        Continuous.if_le (by fun_prop) hc1 continuous_id continuous_const (fun t ht ↦ by
          have htd : t ≤ d := by dsimp [m] at *; linarith
          simp only [htd, ↓reduceIte]
          dsimp [m, m'] at *
          linarith)
      exact Continuous.if_le continuous_id hc2 continuous_id continuous_const (fun t ht ↦ by
        have htm : t ≤ m := by dsimp [m] at *; linarith
        simp only [htm, ↓reduceIte]; linarith)
    continuous_invFun := by
      have hc1 : Continuous (fun t : ℝ ↦ if t ≤ d then m + 2 * (t - m') else t) :=
        Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const
          (fun t ht ↦ by dsimp [m, m']; linarith)
      have hc2 : Continuous (fun t : ℝ ↦ if t ≤ m' then c + (2 / 3 : ℝ) * (t - c)
          else if t ≤ d then m + 2 * (t - m') else t) :=
        Continuous.if_le (by fun_prop) hc1 continuous_id continuous_const (fun t ht ↦ by
          have htd : t ≤ d := by dsimp [m'] at *; linarith
          simp only [htd, ↓reduceIte]
          dsimp [m, m'] at *
          linarith)
      exact Continuous.if_le continuous_id hc2 continuous_id continuous_const (fun t ht ↦ by
        have htm' : t ≤ m' := by dsimp [m'] at *; linarith
        simp only [htm', ↓reduceIte]; linarith) }

private theorem bumpHomeo_eq_id_of_not_mem {c d : ℝ} (hcd : c < d) {t : ℝ}
    (ht : t ∉ Icc c d) : bumpHomeo hcd t = t := by
  simp only [mem_Icc, not_and_or, not_le] at ht
  rcases ht with h1 | h2
  · simp [bumpHomeo, h1.le]
  · have hc : ¬t ≤ c := by linarith
    have hm : ¬t ≤ (c + d) / 2 := by linarith
    have hd : ¬t ≤ d := by linarith
    simp [bumpHomeo, hc, hm, hd]

private theorem bumpHomeo_symm_eq_id_of_not_mem {c d : ℝ} (hcd : c < d) {t : ℝ}
    (ht : t ∉ Icc c d) : (bumpHomeo hcd).symm t = t := by
  have := bumpHomeo_eq_id_of_not_mem hcd ht
  simpa [this] using (bumpHomeo hcd).symm_apply_apply t

private theorem bumpHomeo_mem_Ioo {a b c d : ℝ} (hac : a < c) (hcd : c < d) (hdb : d < b)
    {t : ℝ} (ht : t ∈ Ioo a b) : bumpHomeo hcd t ∈ Ioo a b := by
  dsimp [bumpHomeo]
  by_cases h1 : t ≤ c
  · simpa [h1] using ht
  · by_cases h2 : t ≤ (c + d) / 2
    · simp only [h1, h2, ↓reduceIte, mem_Ioo]
      constructor <;> linarith
    · by_cases h3 : t ≤ d
      · simp only [h1, h2, h3, ↓reduceIte, mem_Ioo]
        constructor <;> linarith
      · simpa [h1, h2, h3] using ht

private theorem bumpHomeo_symm_mem_Ioo {a b c d : ℝ} (hac : a < c) (hcd : c < d) (hdb : d < b)
    {t : ℝ} (ht : t ∈ Ioo a b) : (bumpHomeo hcd).symm t ∈ Ioo a b := by
  dsimp [bumpHomeo]
  by_cases h1 : t ≤ c
  · simpa [h1] using ht
  · by_cases h2 : t ≤ (c + 3 * d) / 4
    · simp only [h1, h2, ↓reduceIte, mem_Ioo]
      constructor <;> linarith
    · by_cases h3 : t ≤ d
      · simp only [h1, h2, h3, ↓reduceIte, mem_Ioo]
        constructor <;> linarith
      · simpa [h1, h2, h3] using ht

/-- Every Hausdorff space containing a nonempty open subset homeomorphic to an open interval
`Ioo a b` is not rigid (a compactly supported bump homeomorphism extends by the identity). -/
private theorem not_rigid_of_open_Ioo {X : Type*} [TopologicalSpace X] [T2Space X]
    {U : Set X} (hUo : IsOpen U) {a b : ℝ} (hab : a < b) (e : U ≃ₜ Ioo a b) :
    ¬RigidSpace X := by
  classical
  intro hrig
  let c : ℝ := (3 * a + b) / 4
  let d : ℝ := (a + 3 * b) / 4
  have hac : a < c := by dsimp [c]; linarith
  have hcd : c < d := by dsimp [c, d]; linarith
  have hdb : d < b := by dsimp [d]; linarith
  let g : Ioo a b ≃ₜ Ioo a b :=
    { toFun := fun t ↦ ⟨bumpHomeo hcd t.val, bumpHomeo_mem_Ioo hac hcd hdb t.property⟩
      invFun := fun t ↦ ⟨(bumpHomeo hcd).symm t.val, bumpHomeo_symm_mem_Ioo hac hcd hdb t.property⟩
      left_inv := fun t ↦ Subtype.ext ((bumpHomeo hcd).symm_apply_apply t.val)
      right_inv := fun t ↦ Subtype.ext ((bumpHomeo hcd).apply_symm_apply t.val)
      continuous_toFun := ((bumpHomeo hcd).continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun :=
        ((bumpHomeo hcd).symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  let K₀ : Set (Ioo a b) := Subtype.val ⁻¹' Icc c d
  have hK₀img : Subtype.val '' K₀ = Icc c d := by
    rw [image_preimage_eq_iff]
    intro t ht
    exact ⟨⟨t, hac.trans_le ht.1, ht.2.trans_lt hdb⟩, rfl⟩
  have hK₀cmp : IsCompact K₀ := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, hK₀img]
    exact isCompact_Icc
  let K : Set X := Subtype.val '' (e.symm '' K₀)
  have hKclosed : IsClosed K :=
    ((hK₀cmp.image e.symm.continuous).image continuous_subtypeVal).isClosed
  let f : X → X := fun x ↦ if hx : x ∈ U then (e.symm (g (e ⟨x, hx⟩))).val else x
  let finv : X → X := fun x ↦ if hx : x ∈ U then (e.symm (g.symm (e ⟨x, hx⟩))).val else x
  have hf_id_K : ∀ x ∈ Kᶜ, f x = x := by
    intro x hx
    by_cases hxU : x ∈ U
    · simp only [f, hxU, ↓reduceDIte]
      have hnot : (e ⟨x, hxU⟩).val ∉ Icc c d := fun hmem ↦
        hx ⟨e.symm (e ⟨x, hxU⟩), ⟨e ⟨x, hxU⟩, hmem, rfl⟩, by simp⟩
      have hgeq : g (e ⟨x, hxU⟩) = e ⟨x, hxU⟩ := Subtype.ext (bumpHomeo_eq_id_of_not_mem hcd hnot)
      simp [hgeq]
    · simp [f, hxU]
  have hfinv_id_K : ∀ x ∈ Kᶜ, finv x = x := by
    intro x hx
    by_cases hxU : x ∈ U
    · simp only [finv, hxU, ↓reduceDIte]
      have hnot : (e ⟨x, hxU⟩).val ∉ Icc c d := fun hmem ↦
        hx ⟨e.symm (e ⟨x, hxU⟩), ⟨e ⟨x, hxU⟩, hmem, rfl⟩, by simp⟩
      have hgeq : g.symm (e ⟨x, hxU⟩) = e ⟨x, hxU⟩ :=
        Subtype.ext (bumpHomeo_symm_eq_id_of_not_mem hcd hnot)
      simp [hgeq]
    · simp [finv, hxU]
  have hKU : U ∪ Kᶜ = univ := by
    ext x
    simp only [mem_union, mem_compl_iff, mem_univ, iff_true]
    by_cases hxU : x ∈ U
    · exact Or.inl hxU
    · exact Or.inr (fun ⟨u, _, hux⟩ ↦ hxU (hux ▸ u.property))
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro W hWo
    have heq : f ⁻¹' W =
        (Subtype.val '' ((fun u : U ↦ (e.symm (g (e u))).val) ⁻¹' W)) ∪ (W ∩ Kᶜ) := by
      ext x
      simp only [mem_preimage, mem_union, mem_image, mem_inter_iff]
      constructor
      · intro hxW
        by_cases hxU : x ∈ U
        · exact Or.inl ⟨⟨x, hxU⟩, by simpa [f, hxU] using hxW, rfl⟩
        · have hxKc : x ∈ Kᶜ := (hKU ▸ mem_univ x : x ∈ U ∪ Kᶜ).resolve_left hxU
          rw [hf_id_K x hxKc] at hxW
          exact Or.inr ⟨hxW, hxKc⟩
      · rintro (⟨u, hu, rfl⟩ | ⟨hxW, hxKc⟩)
        · simpa [f, u.property] using hu
        · rwa [hf_id_K x hxKc]
    rw [heq]
    have h1 : IsOpen (Subtype.val '' ((fun u : U ↦ (e.symm (g (e u))).val) ⁻¹' W)) :=
      hUo.isOpenMap_subtypeVal _ (hWo.preimage (continuous_subtypeVal.comp
        (e.symm.continuous.comp (g.continuous.comp e.continuous))))
    exact h1.union (hWo.inter hKclosed.isOpen_compl)
  have hfinv_cont : Continuous finv := by
    rw [continuous_def]
    intro W hWo
    have heq : finv ⁻¹' W =
        (Subtype.val '' ((fun u : U ↦ (e.symm (g.symm (e u))).val) ⁻¹' W)) ∪ (W ∩ Kᶜ) := by
      ext x
      simp only [mem_preimage, mem_union, mem_image, mem_inter_iff]
      constructor
      · intro hxW
        by_cases hxU : x ∈ U
        · exact Or.inl ⟨⟨x, hxU⟩, by simpa [finv, hxU] using hxW, rfl⟩
        · have hxKc : x ∈ Kᶜ := (hKU ▸ mem_univ x : x ∈ U ∪ Kᶜ).resolve_left hxU
          rw [hfinv_id_K x hxKc] at hxW
          exact Or.inr ⟨hxW, hxKc⟩
      · rintro (⟨u, hu, rfl⟩ | ⟨hxW, hxKc⟩)
        · simpa [finv, u.property] using hu
        · rwa [hfinv_id_K x hxKc]
    rw [heq]
    have h1 : IsOpen (Subtype.val '' ((fun u : U ↦ (e.symm (g.symm (e u))).val) ⁻¹' W)) :=
      hUo.isOpenMap_subtypeVal _ (hWo.preimage (continuous_subtypeVal.comp
        (e.symm.continuous.comp (g.symm.continuous.comp e.continuous))))
    exact h1.union (hWo.inter hKclosed.isOpen_compl)
  let h : X ≃ₜ X :=
    { toFun := f
      invFun := finv
      left_inv := fun x ↦ by
        by_cases hxU : x ∈ U
        · simp [f, finv, hxU, (e.symm _).property]
        · simp [f, finv, hxU]
      right_inv := fun x ↦ by
        by_cases hxU : x ∈ U
        · simp [f, finv, hxU, (e.symm _).property]
        · simp [f, finv, hxU]
      continuous_toFun := hf_cont
      continuous_invFun := hfinv_cont }
  let mid : Ioo a b := ⟨(c + d) / 2, by linarith, by linarith⟩
  let x₀ : X := (e.symm mid).val
  have hfix : h x₀ = x₀ := by rw [RigidSpace.out h]; rfl
  have hx₀U : x₀ ∈ U := (e.symm mid).property
  have hf_x₀ : (e.symm (g mid)).val = (e.symm mid).val := by
    simpa [h, f, hx₀U, x₀] using hfix
  have hg_mid : g mid = mid := e.symm.injective (Subtype.ext hf_x₀)
  have hval : bumpHomeo hcd ((c + d) / 2) = (c + d) / 2 := congrArg Subtype.val hg_mid
  dsimp [bumpHomeo] at hval
  have h1 : ¬((c + d) / 2 ≤ c) := by linarith
  have h2 : (c + d) / 2 ≤ (c + d) / 2 := le_rfl
  simp only [h1, h2, ↓reduceIte] at hval
  linarith

/-- Having a countable dispersion set passes to subspaces of `ℝ × ℝ`. -/
private theorem hasCountableDispersionSet_of_subset {S T : Set (ℝ × ℝ)} (hST : S ⊆ T)
    (hT : HasCountableDispersionSet T) : HasCountableDispersionSet S := by
  obtain ⟨D, hDc, hDtd⟩ := hT.exists_set
  let incl : S → T := fun x ↦ ⟨x.val, hST x.property⟩
  have hincl_inj : Injective incl := fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : T → ℝ × ℝ) h)
  have hincl_cont : Continuous incl := continuous_subtypeVal.subtype_mk _
  refine ⟨incl ⁻¹' D, hDc.preimage hincl_inj, fun s hs hsc x hx y hy ↦ ?_⟩
  have himg_sub : incl '' s ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  exact hincl_inj (hDtd _ himg_sub (hsc.image incl hincl_cont.continuousOn) ⟨x, hx, rfl⟩
    ⟨y, hy, rfl⟩)

/-- Helper: a countable plane set whose complement in `S` is totally disconnected witnesses
`HasCountableDispersionSet S`. -/
private theorem hasCountableDispersionSet_of_plane_set {S D : Set (ℝ × ℝ)} (hDc : D.Countable)
    (hDtd : IsTotallyDisconnected (S \ D)) : HasCountableDispersionSet S := by
  refine ⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun s hs hsc x hx y hy ↦ ?_⟩
  have himg_sub : Subtype.val '' s ⊆ S \ D := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.property, hs hz⟩
  exact Subtype.ext (hDtd _ himg_sub (hsc.image Subtype.val continuous_subtypeVal.continuousOn)
    ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- Helper: a preconnected set of reals avoiding `ℚ` is a subsingleton. -/
private theorem subsingleton_of_isPreconnected_disjoint_rat {s : Set ℝ} (hs : IsPreconnected s)
    (hdisj : ∀ x ∈ s, x ∉ range ((↑) : ℚ → ℝ)) : s.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with hlt | hgt
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
    exact hdisj (q : ℝ) (hs.ordConnected.out hx hy ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
    exact hdisj (q : ℝ) (hs.ordConnected.out hy hx ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩

/-! ### 1. Pseudo-arc (`TopologyByExample.PseudoArcConstruction.Space`) -/

/-- **Hamilton's Fixed-Point Theorem (1951)** for the pseudo-arc: every continuous self-map of a
chainable continuum has a fixed point. -/
theorem pseudoArc_fixedPointProperty :
    FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := by
  classical
  let P := TopologyByExample.PseudoArcConstruction.Space
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hno
  push Not at hno
  have hdist_cont : Continuous (fun x : P ↦ dist x (f x)) := continuous_id.dist hf
  obtain ⟨x₀, -, hx₀min⟩ :=
    isCompact_univ.exists_isMinOn Set.univ_nonempty hdist_cont.continuousOn
  let δ : ℝ := dist x₀ (f x₀)
  have hδpos : 0 < δ := dist_pos.2 (Ne.symm (hno x₀))
  have hδle : ∀ x : P, δ ≤ dist x (f x) := fun x ↦ hx₀min (mem_univ x)
  obtain ⟨C, hCcov, hCmesh⟩ :=
    TopologyByExample.PseudoArcConstruction.chainable (δ / 3) (by positivity)
  have hnot_adj : ∀ (x : P) (i j : Fin C.length),
      x.val ∈ C.link i → (f x).val ∈ C.link j → ¬(i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) := by
    intro x i j hxi hfxj hadj
    obtain ⟨z, hzi, hzj⟩ := (C.inter_nonempty i j).2 hadj
    have h1 : dist x.val z < δ / 3 := hCmesh i x.val hxi z hzi
    have h2 : dist z (f x).val < δ / 3 := hCmesh j z hzj (f x).val hfxj
    have h3 : dist x (f x) ≤ dist x.val z + dist z (f x).val := dist_triangle x.val z (f x).val
    linarith [hδle x]
  let A : Set P :=
    ⋃ (i : Fin C.length) (j : Fin C.length) (_ : j < i),
      (Subtype.val ⁻¹' C.link i) ∩ (f ⁻¹' (Subtype.val ⁻¹' C.link j))
  let B : Set P :=
    ⋃ (i : Fin C.length) (j : Fin C.length) (_ : i < j),
      (Subtype.val ⁻¹' C.link i) ∩ (f ⁻¹' (Subtype.val ⁻¹' C.link j))
  have hAo : IsOpen A := isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
    ((C.isOpen_link i).preimage continuous_subtypeVal).inter
      (((C.isOpen_link j).preimage continuous_subtypeVal).preimage hf)
  have hBo : IsOpen B := isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
    ((C.isOpen_link i).preimage continuous_subtypeVal).inter
      (((C.isOpen_link j).preimage continuous_subtypeVal).preimage hf)
  have hcov : univ ⊆ A ∪ B := by
    intro x _
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hCcov x.property)
    obtain ⟨j, hfxj⟩ := mem_iUnion.1 (hCcov (f x).property)
    rcases lt_trichotomy j i with hji | rfl | hij
    · exact Or.inl (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hji, hxi, hfxj⟩⟩⟩)
    · exact (hnot_adj x j j hxi hfxj ⟨by omega, by omega⟩).elim
    · exact Or.inr (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hij, hxi, hfxj⟩⟩⟩)
  let hit : Set (Fin C.length) := {i : Fin C.length | ∃ x : P, x.val ∈ C.link i}
  have hhit_ne : hit.Nonempty := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hCcov (⟨(0, 0),
      TopologyByExample.PseudoArcConstruction.zero_mem_carrier⟩ : P).property)
    exact ⟨i, ⟨(0, 0), TopologyByExample.PseudoArcConstruction.zero_mem_carrier⟩, hi⟩
  let S : Finset (Fin C.length) := (toFinite hit).toFinset
  have hSne : S.Nonempty := (toFinite hit).toFinset_nonempty.2 hhit_ne
  let imin : Fin C.length := S.min' hSne
  let imax : Fin C.length := S.max' hSne
  have hBne : (univ ∩ B).Nonempty := by
    obtain ⟨x, hx⟩ := (toFinite hit).mem_toFinset.1 (S.min'_mem hSne)
    obtain ⟨j, hfxj⟩ := mem_iUnion.1 (hCcov (f x).property)
    have hjS : j ∈ S := (toFinite hit).mem_toFinset.2 ⟨f x, hfxj⟩
    have hle : imin ≤ j := S.min'_le j hjS
    have hne : imin ≠ j := fun h ↦
      hnot_adj x imin j hx hfxj (by subst h; exact ⟨by omega, by omega⟩)
    exact ⟨x, trivial,
      mem_iUnion.2 ⟨imin, mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨lt_of_le_of_ne hle hne, hx, hfxj⟩⟩⟩⟩
  have hAne : (univ ∩ A).Nonempty := by
    obtain ⟨x, hx⟩ := (toFinite hit).mem_toFinset.1 (S.max'_mem hSne)
    obtain ⟨j, hfxj⟩ := mem_iUnion.1 (hCcov (f x).property)
    have hjS : j ∈ S := (toFinite hit).mem_toFinset.2 ⟨f x, hfxj⟩
    have hle : j ≤ imax := S.le_max' j hjS
    have hne : j ≠ imax := fun h ↦
      hnot_adj x imax j hx hfxj (by subst h; exact ⟨by omega, by omega⟩)
    exact ⟨x, trivial,
      mem_iUnion.2 ⟨imax, mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨lt_of_le_of_ne hle hne, hx, hfxj⟩⟩⟩⟩
  obtain ⟨x, -, hxA, hxB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hAo hBo hcov hAne hBne
  obtain ⟨i₁, j₁, hji₁, hxi₁, hfxj₁⟩ := by simpa only [A, mem_iUnion, exists_prop] using hxA
  obtain ⟨i₂, j₂, hij₂, hxi₂, hfxj₂⟩ := by simpa only [B, mem_iUnion, exists_prop] using hxB
  have hi_adj := (C.inter_nonempty i₁ i₂).1 ⟨x.val, hxi₁, hxi₂⟩
  have hj_adj := (C.inter_nonempty j₁ j₂).1 ⟨(f x).val, hfxj₁, hfxj₂⟩
  have h1 := hnot_adj x i₁ j₁ hxi₁ hfxj₁
  have h2 := hnot_adj x i₂ j₂ hxi₂ hfxj₂
  have hlt1 : j₁.val < i₁.val := hji₁
  have hlt2 : i₂.val < j₂.val := hij₂
  omega

/-- The pseudo-arc has covering dimension at most `1` (directly from arbitrary-mesh open chains of
order `≤ 2`). -/
theorem pseudoArc_dimAtMostOne :
    DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := by
  classical
  let P := TopologyByExample.PseudoArcConstruction.Space
  refine ⟨fun m U hUo hUcov ↦ ?_⟩
  obtain ⟨δ, hδpos, hLeb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hUo
    (hUcov ▸ Subset.rfl)
  obtain ⟨C, hCcov, hCmesh⟩ := TopologyByExample.PseudoArcConstruction.chainable δ hδpos
  let L : Fin C.length → Set P := fun k ↦ Subtype.val ⁻¹' C.link k
  have hLsub : ∀ k : Fin C.length, ∃ i : Fin m, L k ⊆ U i := by
    intro k
    by_cases hne : (L k).Nonempty
    · obtain ⟨x₀, hx₀⟩ := hne
      obtain ⟨i, hi⟩ := hLeb x₀ trivial
      refine ⟨i, fun y hy ↦ hi ?_⟩
      rw [Metric.mem_ball]
      exact hCmesh k y.val hy x₀.val hx₀
    · let p₀ : P := ⟨(0, 0), TopologyByExample.PseudoArcConstruction.zero_mem_carrier⟩
      have hp₀ : p₀ ∈ ⋃ i, U i := hUcov ▸ trivial
      obtain ⟨i, -⟩ := mem_iUnion.1 hp₀
      exact ⟨i, (not_nonempty_iff_eq_empty.1 hne) ▸ empty_subset _⟩
  choose idx hidx using hLsub
  let V : Fin m → Set P := fun i ↦ ⋃ (k : Fin C.length) (_ : idx k = i), L k
  refine ⟨V, fun i ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (C.isOpen_link k).preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨k, rfl, hxk⟩ := mem_iUnion₂.1 hx
    exact hidx k hxk
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨k, hxk⟩ := mem_iUnion.1 (hCcov x.property)
    exact ⟨idx k, mem_iUnion₂.2 ⟨k, rfl, hxk⟩⟩
  · intro x
    have hcardL : {k : Fin C.length | x ∈ L k}.ncard ≤ 2 := by
      by_cases hne : ({k : Fin C.length | x ∈ L k}).Nonempty
      · have hfin : ({k : Fin C.length | x ∈ L k}).Finite := toFinite _
        let S : Finset (Fin C.length) := hfin.toFinset
        have hSne : S.Nonempty := hfin.toFinset_nonempty.2 hne
        let kmin : Fin C.length := S.min' hSne
        have hkmin : x ∈ L kmin := hfin.mem_toFinset.1 (S.min'_mem hSne)
        let ksucc : Fin C.length := ⟨min (C.length - 1) (kmin.val + 1), by
          have hpos := C.length_pos
          omega⟩
        have hsub : {k : Fin C.length | x ∈ L k} ⊆ {kmin, ksucc} := by
          intro k hk
          have hge : kmin.val ≤ k.val := S.min'_le k (hfin.mem_toFinset.2 hk)
          have hadj := (C.inter_nonempty k kmin).1 ⟨x.val, hk, hkmin⟩
          have hcases : k.val = kmin.val ∨ k.val = kmin.val + 1 := by omega
          rcases hcases with heq | heq
          · exact Or.inl (Fin.ext heq)
          · refine Or.inr (Fin.ext ?_)
            change k.val = min (C.length - 1) (kmin.val + 1)
            have hklt := k.isLt
            omega
        exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_insert_le _ _).trans (by simp))
      · rw [not_nonempty_iff_eq_empty.1 hne, ncard_empty]
        exact Nat.zero_le 2
    have hsubV : {i : Fin m | x ∈ V i} ⊆ idx '' {k : Fin C.length | x ∈ L k} := by
      intro i hi
      obtain ⟨k, hki, hxk⟩ := mem_iUnion₂.1 hi
      exact ⟨k, hxk, hki⟩
    exact (ncard_le_ncard hsubV (toFinite _)).trans
      ((ncard_image_le (toFinite _)).trans hcardL)

/-- The pseudo-arc does not embed into `ℝ` (connected and not locally connected). -/
theorem pseudoArc_not_embeddableInRealLine :
    ¬EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace

/-! ### 2. Topologist's sine curves and the Warsaw circle -/

/-- Common countable dispersion set for the union of the extended sine curve and the Warsaw
circle. -/
private theorem hasCountableDispersionSet_extendedSineCurve_union_warsawCircle :
    HasCountableDispersionSet
      (SineCurves.extendedSineCurve ∪ SineCurves.warsawCircle : Set (ℝ × ℝ)) := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  have hQc : Q.Countable := countable_range _
  let D : Set (ℝ × ℝ) :=
    (({0, 1} : Set ℝ) ×ˢ Q) ∪ (Q ×ˢ ({1, -2} : Set ℝ)) ∪
      range (fun q : ℚ ↦ ((q : ℝ), sin (q : ℝ)⁻¹))
  have hDc : D.Countable :=
    (((countable_singleton (0 : ℝ)).union (countable_singleton 1)).prod hQc |>.union
      (hQc.prod ((countable_singleton (1 : ℝ)).union (countable_singleton (-2))))).union
      (countable_range _)
  refine hasCountableDispersionSet_of_plane_set hDc ?_
  intro s hs hsc p hp q hq
  have hmem_cases : ∀ z ∈ s,
      z.1 = 0 ∨ z.1 = 1 ∨ z.2 = 1 ∨ z.2 = -2 ∨ (z.1 ∈ Ioc 0 1 ∧ z.2 = sin z.1⁻¹) := by
    intro z hz
    rcases (hs hz).1 with
        ((hg | ⟨h0, -⟩) | ⟨-, h1⟩) | ((hg | ⟨h0, -⟩) | ((⟨h0, -⟩ | ⟨-, h2⟩) | ⟨h1, -⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (SineCurves.of_mem_graph hg))))
    · exact Or.inl (mem_singleton_iff.1 h0)
    · exact Or.inr (Or.inr (Or.inl (mem_singleton_iff.1 h1)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (SineCurves.of_mem_graph hg))))
    · exact Or.inl (mem_singleton_iff.1 h0)
    · exact Or.inl (mem_singleton_iff.1 h0)
    · exact Or.inr (Or.inr (Or.inr (Or.inl (mem_singleton_iff.1 h2))))
    · exact Or.inr (Or.inl (mem_singleton_iff.1 h1))
  have hfst_bounds : ∀ z ∈ s, 0 ≤ z.1 ∧ z.1 ≤ 1 := by
    intro z hz
    rcases (hs hz).1 with
        ((hg | ⟨h0, -⟩) | ⟨hI, -⟩) | ((hg | ⟨h0, -⟩) | ((⟨h0, -⟩ | ⟨hI, -⟩) | ⟨h1, -⟩))
    · have h := (SineCurves.of_mem_graph hg).1; exact ⟨h.1.le, h.2⟩
    · rw [mem_singleton_iff.1 h0]; exact ⟨le_rfl, zero_le_one⟩
    · exact hI
    · have h := (SineCurves.of_mem_graph hg).1; exact ⟨h.1.le, h.2⟩
    · rw [mem_singleton_iff.1 h0]; exact ⟨le_rfl, zero_le_one⟩
    · rw [mem_singleton_iff.1 h0]; exact ⟨le_rfl, zero_le_one⟩
    · exact hI
    · rw [mem_singleton_iff.1 h1]; exact ⟨zero_le_one, le_rfl⟩
  have hfst_eq : ∀ u ∈ s, ∀ v ∈ s, u.1 = v.1 := by
    intro u hu v hv
    by_contra huv
    have hbtwn : ∀ a b : ℝ × ℝ, a ∈ s → b ∈ s → a.1 < b.1 → False := by
      intro a b ha hb hab
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hab
      have hconn1 : IsPreconnected (Prod.fst '' s) := hsc.image _ continuous_fst.continuousOn
      obtain ⟨z, hz, hzr⟩ := hconn1.ordConnected.out ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨hr1.le, hr2.le⟩
      have ha0 : 0 ≤ a.1 := (hfst_bounds a ha).1
      have hb1 : b.1 ≤ 1 := (hfst_bounds b hb).2
      have hz_ne0 : z.1 ≠ 0 := by linarith
      have hz_ne1 : z.1 ≠ 1 := by linarith
      have hnotD : z ∉ D := (hs hz).2
      rcases hmem_cases z hz with h0 | h1 | h2 | h3 | ⟨-, hsin⟩
      · exact hz_ne0 h0
      · exact hz_ne1 h1
      · exact hnotD (Or.inl (Or.inr ⟨⟨r, hzr.symm⟩, Or.inl h2⟩))
      · exact hnotD (Or.inl (Or.inr ⟨⟨r, hzr.symm⟩, Or.inr h3⟩))
      · exact hnotD (Or.inr ⟨r, Prod.ext hzr.symm (by rw [hsin, hzr])⟩)
    rcases lt_or_gt_of_ne huv with hlt | hgt
    · exact hbtwn u v hu hv hlt
    · exact hbtwn v u hv hu hgt
  have hpq1 : p.1 = q.1 := hfst_eq p hp q hq
  have hpq2 : p.2 = q.2 := by
    have hconn2 : IsPreconnected (Prod.snd '' s) := hsc.image _ continuous_snd.continuousOn
    by_cases hp01 : p.1 = 0 ∨ p.1 = 1
    · refine subsingleton_of_isPreconnected_disjoint_rat hconn2 ?_ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
      rintro _ ⟨z, hz, rfl⟩ ⟨r, hr⟩
      have hz01 : z.1 = 0 ∨ z.1 = 1 := (hfst_eq z hz p hp) ▸ hp01
      exact (hs hz).2 (Or.inl (Or.inl ⟨hz01, ⟨r, hr⟩⟩))
    · push Not at hp01
      let F : Set ℝ := {1, -2, sin p.1⁻¹}
      have hFc : F.Countable := ((countable_singleton _).insert _).insert _
      have hsubF : Prod.snd '' s ⊆ F := by
        rintro _ ⟨z, hz, rfl⟩
        have hzp : z.1 = p.1 := hfst_eq z hz p hp
        rcases hmem_cases z hz with h0 | h1 | h2 | h3 | ⟨-, hsin⟩
        · exact (hp01.1 (hzp.symm.trans h0)).elim
        · exact (hp01.2 (hzp.symm.trans h1)).elim
        · exact Or.inl h2
        · exact Or.inr (Or.inl h3)
        · exact Or.inr (Or.inr (mem_singleton_iff.2 (by rw [hsin, hzp])))
      exact hFc.isTotallyDisconnected _ hsubF hconn2 ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
  exact Prod.ext hpq1 hpq2

/-- The closed topologist's sine curve has a countable dispersion set. -/
theorem closedSineCurve_hasCountableDispersionSet :
    HasCountableDispersionSet ClosedTopologistsSineCurve :=
  hasCountableDispersionSet_of_subset
    (subset_union_left.trans subset_union_left)
    hasCountableDispersionSet_extendedSineCurve_union_warsawCircle

/-- The open topologist's sine curve has a countable dispersion set. -/
theorem sineCurve_hasCountableDispersionSet :
    HasCountableDispersionSet TopologistsSineCurve :=
  hasCountableDispersionSet_of_subset
    (insert_subset (Or.inr SineCurves.zero_mem_limitSegment) subset_union_left)
    closedSineCurve_hasCountableDispersionSet

/-- The extended topologist's sine curve has a countable dispersion set. -/
theorem extendedSineCurve_hasCountableDispersionSet :
    HasCountableDispersionSet ExtendedTopologistsSineCurve :=
  hasCountableDispersionSet_of_subset subset_union_left
    hasCountableDispersionSet_extendedSineCurve_union_warsawCircle

/-- The Warsaw circle has a countable dispersion set. -/
theorem warsawCircle_hasCountableDispersionSet :
    HasCountableDispersionSet WarsawCircle :=
  hasCountableDispersionSet_of_subset subset_union_right
    hasCountableDispersionSet_extendedSineCurve_union_warsawCircle

/-- Shared IVT fixed-point step on the oscillating graph for any subspace between `sineCurve` and
`closedSineCurve` when `f (0, 0)` has positive first coordinate. -/
private theorem exists_fixedPt_on_graph {S : Set (ℝ × ℝ)}
    (h0 : ((0 : ℝ), (0 : ℝ)) ∈ S) (hgraph : SineCurves.graph ⊆ S)
    (hS : S ⊆ SineCurves.closedSineCurve)
    {f : S → S} (hf : Continuous f) (hpos : 0 < (f ⟨(0, 0), h0⟩).val.1) :
    ∃ x : S, f x = x := by
  let orig : S := ⟨(0, 0), h0⟩
  let c : ℝ := (f orig).val.1
  have hnhds : {p : S | c / 2 < (f p).val.1} ∈ 𝓝 orig :=
    (isOpen_lt continuous_const (continuous_fst.comp (continuous_subtypeVal.comp hf))).mem_nhds
      (by dsimp [c]; linarith)
  obtain ⟨δ, hδpos, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  let a : ℝ := min (c / 3) (min (δ / 2) 1)
  have hapos : 0 < a := lt_min (by positivity) (lt_min (by positivity) one_pos)
  obtain ⟨x₀, hx₀, hsin₀⟩ :=
    SineCurves.exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num) hapos
  have hx₀le1 : x₀ ≤ 1 := hx₀.2.trans ((min_le_right _ _).trans (min_le_right _ _))
  have hx₀lt_c : x₀ < c / 2 := by
    have hle : x₀ ≤ c / 3 := hx₀.2.trans (min_le_left _ _)
    linarith
  have hx₀lt_δ : x₀ < δ := by
    have hle : x₀ ≤ δ / 2 := hx₀.2.trans ((min_le_right _ _).trans (min_le_left _ _))
    linarith
  let γ : ℝ → S := fun t ↦
    let u : ℝ := (projIcc x₀ 1 hx₀le1 t : ℝ)
    ⟨(u, sin u⁻¹), hgraph (SineCurves.mk_mem_graph
      ⟨hx₀.1.trans_le (projIcc x₀ 1 hx₀le1 t).property.1,
       (projIcc x₀ 1 hx₀le1 t).property.2⟩)⟩
  have hγ_cont : Continuous γ := by
    have hu_cont : Continuous (fun t : ℝ ↦ (projIcc x₀ 1 hx₀le1 t : ℝ)) :=
      continuous_subtypeVal.comp (LipschitzWith.projIcc hx₀le1).continuous
    have hu_ne : ∀ t : ℝ, (projIcc x₀ 1 hx₀le1 t : ℝ) ≠ 0 := fun t ↦
      (hx₀.1.trans_le (projIcc x₀ 1 hx₀le1 t).property.1).ne'
    exact (hu_cont.prodMk (continuous_sin.comp (hu_cont.inv₀ hu_ne))).subtype_mk _
  let φ : ℝ → ℝ := fun t ↦ (f (γ t)).val.1 - t
  have hφ_cont : Continuous φ :=
    (continuous_fst.comp (continuous_subtypeVal.comp (hf.comp hγ_cont))).sub continuous_id
  have hγx₀_ball : γ x₀ ∈ Metric.ball orig δ := by
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    have hproj : (projIcc x₀ 1 hx₀le1 x₀ : ℝ) = x₀ := by
      simp [projIcc_left]
    change max (dist ((projIcc x₀ 1 hx₀le1 x₀ : ℝ)) 0)
      (dist (sin ((projIcc x₀ 1 hx₀le1 x₀ : ℝ))⁻¹) 0) < δ
    rw [hproj, hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1,
      max_eq_left hx₀.1.le]
    exact hx₀lt_δ
  have hφ0 : 0 ≤ φ x₀ := by
    have hfx₀ : c / 2 < (f (γ x₀)).val.1 := hball hγx₀_ball
    dsimp [φ]
    linarith
  have hφ1 : φ 1 ≤ 0 := by
    have hmem := hS (f (γ 1)).property
    have hle1 : (f (γ 1)).val.1 ≤ 1 := by
      rcases hmem with hg | ⟨h0', -⟩
      · exact (SineCurves.of_mem_graph hg).1.2
      · rw [mem_singleton_iff.1 h0']; exact zero_le_one
    dsimp [φ]
    linarith
  obtain ⟨t, htI, hφt⟩ := intermediate_value_Icc' hx₀le1 hφ_cont.continuousOn ⟨hφ1, hφ0⟩
  have ht_proj : (projIcc x₀ 1 hx₀le1 t : ℝ) = t := by
    simpa using congrArg Subtype.val (projIcc_of_mem hx₀le1 htI)
  have hfst_eq : (f (γ t)).val.1 = t := sub_eq_zero.1 hφt
  have htpos : 0 < t := hx₀.1.trans_le htI.1
  have hfst_pos : 0 < (f (γ t)).val.1 := by linarith
  have hfg : (f (γ t)).val ∈ SineCurves.graph :=
    ClosedTopologistsSineCurve.mem_graph_of_pos (hS (f (γ t)).property) hfst_pos
  have hsnd_eq : (f (γ t)).val.2 = sin t⁻¹ := by
    rw [(SineCurves.of_mem_graph hfg).2, hfst_eq]
  refine ⟨γ t, Subtype.ext (Prod.ext ?_ ?_)⟩
  · change (f (γ t)).val.1 = (projIcc x₀ 1 hx₀le1 t : ℝ)
    rw [hfst_eq, ht_proj]
  · change (f (γ t)).val.2 = sin (projIcc x₀ 1 hx₀le1 t : ℝ)⁻¹
    rw [hsnd_eq, ht_proj]

/-- The closed topologist's sine curve has the fixed-point property. -/
theorem closedSineCurve_fixedPointProperty : FixedPointProperty ClosedTopologistsSineCurve := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases (ClosedTopologistsSineCurve.fst_nonneg
    (f ClosedTopologistsSineCurve.origin).property).eq_or_lt with h0 | hpos
  · have hseg_map : ∀ p : ClosedTopologistsSineCurve, p.val.1 = 0 → (f p).val.1 = 0 := by
      intro p hp
      have hj : Joined ClosedTopologistsSineCurve.origin p :=
        (ClosedTopologistsSineCurve.joined_iff _ _).2
          (by simp [ClosedTopologistsSineCurve.origin, hp])
      have hfj : Joined (f ClosedTopologistsSineCurve.origin) (f p) := hj.map hf
      exact ((ClosedTopologistsSineCurve.joined_iff _ _).1 hfj).1 h0.symm
    let seg : ℝ → ClosedTopologistsSineCurve := fun y ↦
      ⟨(0, (projIcc (-1 : ℝ) 1 (by norm_num) y : ℝ)),
        Or.inr ⟨rfl, (projIcc (-1 : ℝ) 1 (by norm_num) y).property⟩⟩
    have hseg_cont : Continuous seg :=
      (continuous_const.prodMk (continuous_subtypeVal.comp
        (LipschitzWith.projIcc (by norm_num : (-1 : ℝ) ≤ 1)).continuous)).subtype_mk _
    let φ : ℝ → ℝ := fun y ↦ (f (seg y)).val.2 - y
    have hφ_cont : Continuous φ :=
      (continuous_snd.comp (continuous_subtypeVal.comp (hf.comp hseg_cont))).sub continuous_id
    have hbounds : ∀ p : ClosedTopologistsSineCurve, -1 ≤ p.val.2 ∧ p.val.2 ≤ 1 := fun p ↦ by
      rcases p.property with hg | ⟨-, hy⟩
      · rw [(SineCurves.of_mem_graph hg).2]
        exact ⟨neg_one_le_sin _, sin_le_one _⟩
      · exact hy
    have hφ_neg1 : 0 ≤ φ (-1) := by linarith [(hbounds (f (seg (-1)))).1]
    have hφ_1 : φ 1 ≤ 0 := by linarith [(hbounds (f (seg 1))).2]
    obtain ⟨y, hyI, hφy⟩ :=
      intermediate_value_Icc' (by norm_num : (-1 : ℝ) ≤ 1) hφ_cont.continuousOn ⟨hφ_1, hφ_neg1⟩
    have hy_proj : (projIcc (-1 : ℝ) 1 (by norm_num) y : ℝ) = y := by
      simpa using congrArg Subtype.val (projIcc_of_mem (by norm_num : (-1 : ℝ) ≤ 1) hyI)
    refine ⟨seg y, Subtype.ext (Prod.ext (hseg_map (seg y) rfl) ?_)⟩
    change (f (seg y)).val.2 = (projIcc (-1 : ℝ) 1 (by norm_num) y : ℝ)
    rw [hy_proj]
    exact sub_eq_zero.1 hφy
  · exact exists_fixedPt_on_graph (Or.inr SineCurves.zero_mem_limitSegment) subset_union_left
      Subset.rfl hf hpos

/-- The open topologist's sine curve has the fixed-point property. -/
theorem sineCurve_fixedPointProperty : FixedPointProperty TopologistsSineCurve := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases (TopologistsSineCurve.fst_nonneg
    (f TopologistsSineCurve.origin).property).eq_or_lt with h0 | hpos
  · refine ⟨TopologistsSineCurve.origin, Subtype.ext ?_⟩
    rcases (f TopologistsSineCurve.origin).property with heq | hg
    · exact heq
    · exact absurd h0.symm (SineCurves.of_mem_graph hg).1.1.ne'
  · exact exists_fixedPt_on_graph (mem_insert _ _) (subset_insert _ _)
      (insert_subset (Or.inr SineCurves.zero_mem_limitSegment) subset_union_left) hf hpos

/-- Open arc homeomorphic to `Ioo (1 / 2) 1` inside a subset of `closedSineCurve` containing
`graph`. -/
private def openGraphArc {S : Set (ℝ × ℝ)} (hgraph : SineCurves.graph ⊆ S)
    (hS : S ⊆ SineCurves.closedSineCurve) :
    {p : S | (1 / 2 : ℝ) < p.val.1 ∧ p.val.1 < 1} ≃ₜ Ioo (1 / 2 : ℝ) 1 :=
  { toFun := fun p ↦ ⟨p.val.val.1, p.property⟩
    invFun := fun t ↦
      ⟨⟨(t.val, sin t.val⁻¹), hgraph (SineCurves.mk_mem_graph ⟨by linarith [t.property.1],
        t.property.2.le⟩)⟩, t.property⟩
    left_inv := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      dsimp only
      refine Prod.ext rfl ?_
      have hg := ClosedTopologistsSineCurve.mem_graph_of_pos (hS p.val.property)
        (by linarith [p.property.1])
      exact (SineCurves.of_mem_graph hg).2.symm
    right_inv := fun _ ↦ Subtype.ext rfl
    continuous_toFun :=
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    continuous_invFun := by
      have hne : ∀ t : Ioo (1 / 2 : ℝ) 1, t.val ≠ 0 := fun t ↦ by linarith [t.property.1]
      exact ((continuous_subtypeVal.prodMk
        (continuous_sin.comp (continuous_subtypeVal.inv₀ hne))).subtype_mk _).subtype_mk _ }

/-- The closed topologist's sine curve is not homogeneous. -/
theorem closedSineCurve_not_homogeneous : ¬HomogeneousSpace ClosedTopologistsSineCurve :=
  not_homogeneous_of_open_Ioo ClosedTopologistsSineCurve.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const))
    (by norm_num) (openGraphArc subset_union_left Subset.rfl)

/-- The closed topologist's sine curve is not rigid. -/
theorem closedSineCurve_not_rigid : ¬RigidSpace ClosedTopologistsSineCurve :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const))
    (by norm_num) (openGraphArc subset_union_left Subset.rfl)

/-- The closed topologist's sine curve does not embed into `ℝ`. -/
theorem closedSineCurve_not_embeddableInRealLine :
    ¬EmbeddableInRealLine ClosedTopologistsSineCurve :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    ClosedTopologistsSineCurve.not_locallyConnectedSpace

/-- The open topologist's sine curve is not homogeneous. -/
theorem sineCurve_not_homogeneous : ¬HomogeneousSpace TopologistsSineCurve :=
  not_homogeneous_of_open_Ioo TopologistsSineCurve.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const))
    (by norm_num)
    (openGraphArc (subset_insert _ _)
      (insert_subset (Or.inr SineCurves.zero_mem_limitSegment) subset_union_left))

/-- The open topologist's sine curve is not rigid. -/
theorem sineCurve_not_rigid : ¬RigidSpace TopologistsSineCurve :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const))
    (by norm_num)
    (openGraphArc (subset_insert _ _)
      (insert_subset (Or.inr SineCurves.zero_mem_limitSegment) subset_union_left))

/-- The open topologist's sine curve does not embed into `ℝ`. -/
theorem sineCurve_not_embeddableInRealLine : ¬EmbeddableInRealLine TopologistsSineCurve :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    TopologistsSineCurve.not_locallyConnectedSpace

/-- Open arc homeomorphic to `Ioo (2 / π) 1` inside the extended topologist's sine curve. -/
private def openExtendedArc :
    {p : ExtendedTopologistsSineCurve | 2 / π < p.val.1 ∧ p.val.1 < 1 ∧ p.val.2 < 1} ≃ₜ
      Ioo (2 / π) 1 :=
  { toFun := fun p ↦ ⟨p.val.val.1, p.property.1, p.property.2.1⟩
    invFun := fun t ↦
      have ht0 : 0 < t.val := lt_trans (by positivity) t.property.1
      have hinv_lt : t.val⁻¹ < π / 2 := by
        have h1 : (2 / π)⁻¹ = π / 2 := by rw [inv_div]
        rw [← h1]
        exact (inv_lt_inv₀ ht0 (by positivity)).2 t.property.1
      have hsin_lt : sin t.val⁻¹ < 1 :=
        (strictMonoOn_sin ⟨by linarith [pi_pos, inv_pos.2 ht0], hinv_lt.le⟩
          ⟨by linarith [pi_pos], le_rfl⟩ hinv_lt).trans_eq sin_pi_div_two
      ⟨⟨(t.val, sin t.val⁻¹), Or.inl (Or.inl (SineCurves.mk_mem_graph ⟨ht0, t.property.2.le⟩))⟩,
        t.property.1, t.property.2, hsin_lt⟩
    left_inv := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      dsimp only
      refine Prod.ext rfl ?_
      rcases p.val.property with (hg | ⟨h0, -⟩) | ⟨-, h1⟩
      · exact (SineCurves.of_mem_graph hg).2.symm
      · exfalso
        have : (0 : ℝ) < 2 / π := by positivity
        linarith [mem_singleton_iff.1 h0, p.property.1]
      · exfalso
        linarith [mem_singleton_iff.1 h1, p.property.2.2]
    right_inv := fun _ ↦ Subtype.ext rfl
    continuous_toFun :=
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    continuous_invFun := by
      have hne : ∀ t : Ioo (2 / π) 1, t.val ≠ 0 := fun t ↦
        (lt_trans (by positivity) t.property.1).ne'
      exact ((continuous_subtypeVal.prodMk
        (continuous_sin.comp (continuous_subtypeVal.inv₀ hne))).subtype_mk _).subtype_mk _ }

/-- The extended topologist's sine curve is not homogeneous. -/
theorem extendedSineCurve_not_homogeneous : ¬HomogeneousSpace ExtendedTopologistsSineCurve :=
  not_homogeneous_of_open_Ioo ExtendedTopologistsSineCurve.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    ((div_lt_one pi_pos).2 (by linarith [pi_gt_three])) openExtendedArc

/-- The extended topologist's sine curve is not rigid. -/
theorem extendedSineCurve_not_rigid : ¬RigidSpace ExtendedTopologistsSineCurve :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    ((div_lt_one pi_pos).2 (by linarith [pi_gt_three])) openExtendedArc

/-- The extended topologist's sine curve does not embed into `ℝ`. -/
theorem extendedSineCurve_not_embeddableInRealLine :
    ¬EmbeddableInRealLine ExtendedTopologistsSineCurve :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    ExtendedTopologistsSineCurve.not_locallyConnectedSpace

/-- Open bottom-arc segment homeomorphic to `Ioo (1 / 4) (3 / 4)` inside the Warsaw circle. -/
private def openWarsawArc :
    {p : WarsawCircle | (1 / 4 : ℝ) < p.val.1 ∧ p.val.1 < 3 / 4 ∧ p.val.2 < -3 / 2} ≃ₜ
      Ioo (1 / 4 : ℝ) (3 / 4) :=
  { toFun := fun p ↦ ⟨p.val.val.1, p.property.1, p.property.2.1⟩
    invFun := fun t ↦
      ⟨⟨(t.val, -2), Or.inr (Or.inl (Or.inr ⟨⟨by linarith [t.property.1],
        by linarith [t.property.2]⟩, rfl⟩))⟩, t.property.1, t.property.2, by norm_num⟩
    left_inv := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      dsimp only
      refine Prod.ext rfl ?_
      rcases p.val.property with (hg | ⟨h0, -⟩) | ((⟨h0, -⟩ | ⟨-, h2⟩) | ⟨h1, -⟩)
      · exfalso
        have hsin := neg_one_le_sin p.val.val.1⁻¹
        rw [← (SineCurves.of_mem_graph hg).2] at hsin
        linarith [p.property.2.2]
      · exfalso; linarith [mem_singleton_iff.1 h0, p.property.1]
      · exfalso; linarith [mem_singleton_iff.1 h0, p.property.1]
      · exact (mem_singleton_iff.1 h2).symm
      · exfalso; linarith [mem_singleton_iff.1 h1, p.property.2.1]
    right_inv := fun _ ↦ Subtype.ext rfl
    continuous_toFun :=
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    continuous_invFun :=
      ((continuous_subtypeVal.prodMk continuous_const).subtype_mk _).subtype_mk _ }

/-- The Warsaw circle is not homogeneous. -/
theorem warsawCircle_not_homogeneous : ¬HomogeneousSpace WarsawCircle :=
  not_homogeneous_of_open_Ioo WarsawCircle.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    (by norm_num) openWarsawArc

/-- The Warsaw circle is not rigid. -/
theorem warsawCircle_not_rigid : ¬RigidSpace WarsawCircle :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    (by norm_num) openWarsawArc

/-- The Warsaw circle does not embed into `ℝ`. -/
theorem warsawCircle_not_embeddableInRealLine : ¬EmbeddableInRealLine WarsawCircle :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    WarsawCircle.not_locallyConnectedSpace

/-! ### 3. Comb space and infinite brooms -/

/-- The comb space is contractible. -/
theorem combSpace_contractible : ContractibleSpace CombSpace := inferInstance

/-- The comb space has a countable dispersion set. -/
theorem combSpace_hasCountableDispersionSet : HasCountableDispersionSet CombSpace := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  have hQc : Q.Countable := countable_range _
  let D : Set (ℝ × ℝ) := (Q ×ˢ ({0} : Set ℝ)) ∪ (CombSpace.teeth ×ˢ Q)
  have hDc : D.Countable :=
    (hQc.prod (countable_singleton (0 : ℝ))).union (CombSpace.countable_teeth.prod hQc)
  refine hasCountableDispersionSet_of_plane_set hDc ?_
  intro s hs hsc p hp q hq
  have hsnd_nonneg : ∀ z ∈ s, 0 ≤ z.2 := fun z hz ↦ by
    rcases (hs hz).1 with ⟨-, h0⟩ | ⟨-, hy⟩
    · rw [mem_singleton_iff.1 h0]
    · exact hy.1
  have hsnd_eq : ∀ u ∈ s, ∀ v ∈ s, u.2 = v.2 := by
    intro u hu v hv
    by_contra huv
    have hbtwn : ∀ a b : ℝ × ℝ, a ∈ s → b ∈ s → a.2 < b.2 → False := by
      intro a b ha hb hab
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hab
      have hconn2 : IsPreconnected (Prod.snd '' s) := hsc.image _ continuous_snd.continuousOn
      obtain ⟨z, hz, hzr⟩ := hconn2.ordConnected.out ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨hr1.le, hr2.le⟩
      have hzpos : 0 < z.2 := by linarith [hsnd_nonneg a ha]
      rcases (hs hz).1 with ⟨-, h0⟩ | ⟨ht, -⟩
      · exact hzpos.ne' (mem_singleton_iff.1 h0)
      · exact (hs hz).2 (Or.inr ⟨ht, ⟨r, hzr.symm⟩⟩)
    rcases lt_or_gt_of_ne huv with hlt | hgt
    · exact hbtwn u v hu hv hlt
    · exact hbtwn v u hv hu hgt
  have hpq2 : p.2 = q.2 := hsnd_eq p hp q hq
  have hpq1 : p.1 = q.1 := by
    rcases (hsnd_nonneg p hp).eq_or_lt with hp0 | hppos
    · have hconn1 : IsPreconnected (Prod.fst '' s) := hsc.image _ continuous_fst.continuousOn
      refine subsingleton_of_isPreconnected_disjoint_rat hconn1 ?_ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
      rintro _ ⟨z, hz, rfl⟩ ⟨r, hr⟩
      have hz0 : z.2 = 0 := (hsnd_eq z hz p hp).trans hp0.symm
      exact (hs hz).2 (Or.inl ⟨⟨r, hr⟩, hz0⟩)
    · exact CombSpace.fst_eq_of_isPreconnected hsc (fun z hz ↦ (hs hz).1)
        (fun z hz ↦ (hsnd_eq z hz p hp).symm ▸ hppos) hp hq
  exact Prod.ext hpq1 hpq2

/-- The comb space has the fixed-point property. -/
theorem combSpace_fixedPointProperty : FixedPointProperty CombSpace := by
  refine ⟨fun f hf ↦ ?_⟩
  let base : ℝ → CombSpace := fun x ↦
    ⟨((projIcc 0 1 zero_le_one x : ℝ), 0), Or.inl ⟨(projIcc 0 1 zero_le_one x).property, rfl⟩⟩
  have hbase_cont : Continuous base :=
    ((continuous_subtypeVal.comp (LipschitzWith.projIcc zero_le_one).continuous).prodMk
      continuous_const).subtype_mk _
  let g : ℝ → ℝ := fun x ↦ (f (base x)).val.1 - x
  have hg_cont : Continuous g :=
    (continuous_fst.comp (continuous_subtypeVal.comp (hf.comp hbase_cont))).sub continuous_id
  have hcomb_fst : ∀ p : CombSpace, 0 ≤ p.val.1 ∧ p.val.1 ≤ 1 := fun p ↦ by
    rcases p.property with ⟨hI, -⟩ | ⟨ht, -⟩
    · exact hI
    · exact CombSpace.teeth_subset_Icc ht
  have hcomb_snd : ∀ p : CombSpace, 0 ≤ p.val.2 ∧ p.val.2 ≤ 1 := fun p ↦ by
    rcases p.property with ⟨-, h0⟩ | ⟨-, hI⟩
    · rw [mem_singleton_iff.1 h0]; exact ⟨le_rfl, zero_le_one⟩
    · exact hI
  have hg0 : 0 ≤ g 0 := by dsimp [g]; linarith [(hcomb_fst (f (base 0))).1]
  have hg1 : g 1 ≤ 0 := by dsimp [g]; linarith [(hcomb_fst (f (base 1))).2]
  obtain ⟨x₀, hx₀I, hgx₀⟩ :=
    intermediate_value_Icc' zero_le_one hg_cont.continuousOn ⟨hg1, hg0⟩
  have hx₀_proj : (projIcc 0 1 zero_le_one x₀ : ℝ) = x₀ := by
    simpa using congrArg Subtype.val (projIcc_of_mem zero_le_one hx₀I)
  have hfx₀_fst : (f (base x₀)).val.1 = x₀ := sub_eq_zero.1 hgx₀
  rcases (hcomb_snd (f (base x₀))).1.eq_or_lt with hy0 | hypos
  · refine ⟨base x₀, Subtype.ext (Prod.ext ?_ hy0.symm)⟩
    change (f (base x₀)).val.1 = (projIcc 0 1 zero_le_one x₀ : ℝ)
    rw [hfx₀_fst, hx₀_proj]
  · have hx₀_tooth : x₀ ∈ CombSpace.teeth := by
      rcases (f (base x₀)).property with ⟨-, h0⟩ | ⟨ht, -⟩
      · exact absurd (mem_singleton_iff.1 h0) hypos.ne'
      · exact hfx₀_fst ▸ ht
    let tooth : ℝ → CombSpace := fun y ↦
      ⟨(x₀, (projIcc 0 1 zero_le_one y : ℝ)),
        Or.inr ⟨hx₀_tooth, (projIcc 0 1 zero_le_one y).property⟩⟩
    have htooth_cont : Continuous tooth :=
      (continuous_const.prodMk
        (continuous_subtypeVal.comp (LipschitzWith.projIcc zero_le_one).continuous)).subtype_mk _
    have htooth0 : tooth 0 = base x₀ := by
      apply Subtype.ext
      dsimp only [tooth, base]
      refine Prod.ext hx₀_proj.symm ?_
      simp [projIcc_left]
    let Z : Set ℝ := {y ∈ Icc (0 : ℝ) 1 | (f (tooth y)).val.2 = 0}
    have hZclosed : IsClosed Z :=
      isClosed_Icc.inter
        (isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp (hf.comp htooth_cont)))
          continuous_const)
    let φ : ℝ → ℝ := fun y ↦ (f (tooth y)).val.2 - y
    have hφ_cont : Continuous φ :=
      (continuous_snd.comp (continuous_subtypeVal.comp (hf.comp htooth_cont))).sub continuous_id
    by_cases hZne : Z.Nonempty
    · let b : ℝ := sInf Z
      have hZbdd : BddBelow Z := ⟨0, fun y hy ↦ hy.1.1⟩
      have hbZ : b ∈ Z := hZclosed.csInf_mem hZne hZbdd
      have hb_pos : 0 < b := lt_of_le_of_ne hbZ.1.1 fun h ↦ by
        have h0Z : (0 : ℝ) ∈ Z := h ▸ hbZ
        have := h0Z.2
        rw [htooth0] at this
        exact hypos.ne' this
      have hφ0 : 0 ≤ φ 0 := by dsimp [φ]; rw [htooth0]; linarith
      have hφb : φ b ≤ 0 := by dsimp [φ]; rw [hbZ.2]; linarith
      obtain ⟨y, hyI, hφy⟩ :=
        intermediate_value_Icc' hb_pos.le hφ_cont.continuousOn ⟨hφb, hφ0⟩
      have hy_lt_b : y < b := lt_of_le_of_ne hyI.2 fun h ↦ by
        rw [h] at hφy
        dsimp [φ] at hφy
        rw [hbZ.2] at hφy
        linarith
      have hpos_Ico : ∀ r ∈ Ico (0 : ℝ) b, 0 < (f (tooth r)).val.2 := fun r hr ↦ by
        have hrI : r ∈ Icc (0 : ℝ) 1 := ⟨hr.1, hr.2.le.trans hbZ.1.2⟩
        have hrnotZ : r ∉ Z := fun hrZ ↦ not_le_of_gt hr.2 (csInf_le hZbdd hrZ)
        exact (hcomb_snd (f (tooth r))).1.lt_of_ne' fun h0 ↦ hrnotZ ⟨hrI, h0⟩
      have hfst_y : (f (tooth y)).val.1 = x₀ := by
        have h := CombSpace.fst_eq_of_isPreconnected
          (isPreconnected_Ico.image (Subtype.val ∘ f ∘ tooth)
            (continuous_subtypeVal.comp (hf.comp htooth_cont)).continuousOn)
          (by rintro _ ⟨r, -, rfl⟩; exact (f (tooth r)).property)
          (by rintro _ ⟨r, hr, rfl⟩; exact hpos_Ico r hr)
          (mem_image_of_mem _ ⟨hyI.1, hy_lt_b⟩)
          (mem_image_of_mem _ ⟨le_rfl, hb_pos⟩)
        simpa [htooth0, hfx₀_fst] using h
      have hy_proj : (projIcc 0 1 zero_le_one y : ℝ) = y := by
        simpa using congrArg Subtype.val
          (projIcc_of_mem zero_le_one ⟨hyI.1, hyI.2.trans hbZ.1.2⟩)
      refine ⟨tooth y, Subtype.ext (Prod.ext hfst_y ?_)⟩
      change (f (tooth y)).val.2 = (projIcc 0 1 zero_le_one y : ℝ)
      rw [hy_proj]
      exact sub_eq_zero.1 hφy
    · have hpos_Icc : ∀ r ∈ Icc (0 : ℝ) 1, 0 < (f (tooth r)).val.2 := fun r hr ↦
        (hcomb_snd (f (tooth r))).1.lt_of_ne' fun h0 ↦ hZne ⟨r, hr, h0⟩
      have hφ0 : 0 ≤ φ 0 := by dsimp [φ]; rw [htooth0]; linarith
      have hφ1 : φ 1 ≤ 0 := by dsimp [φ]; linarith [(hcomb_snd (f (tooth 1))).2]
      obtain ⟨y, hyI, hφy⟩ :=
        intermediate_value_Icc' zero_le_one hφ_cont.continuousOn ⟨hφ1, hφ0⟩
      have hfst_y : (f (tooth y)).val.1 = x₀ := by
        have h := CombSpace.fst_eq_of_isPreconnected
          (isPreconnected_Icc.image (Subtype.val ∘ f ∘ tooth)
            (continuous_subtypeVal.comp (hf.comp htooth_cont)).continuousOn)
          (by rintro _ ⟨r, -, rfl⟩; exact (f (tooth r)).property)
          (by rintro _ ⟨r, hr, rfl⟩; exact hpos_Icc r hr)
          (mem_image_of_mem _ hyI)
          (mem_image_of_mem _ ⟨le_rfl, zero_le_one⟩)
        simpa [htooth0, hfx₀_fst] using h
      have hy_proj : (projIcc 0 1 zero_le_one y : ℝ) = y := by
        simpa using congrArg Subtype.val (projIcc_of_mem zero_le_one hyI)
      refine ⟨tooth y, Subtype.ext (Prod.ext hfst_y ?_)⟩
      change (f (tooth y)).val.2 = (projIcc 0 1 zero_le_one y : ℝ)
      rw [hy_proj]
      exact sub_eq_zero.1 hφy

/-- Open segment on the rightmost tooth `{1} × (1 / 4, 3 / 4)` of the comb space. -/
private def openCombTooth :
    {p : CombSpace | (3 / 4 : ℝ) < p.val.1 ∧ 1 / 4 < p.val.2 ∧ p.val.2 < 3 / 4} ≃ₜ
      Ioo (1 / 4 : ℝ) (3 / 4) :=
  { toFun := fun p ↦ ⟨p.val.val.2, p.property.2.1, p.property.2.2⟩
    invFun := fun t ↦
      ⟨⟨(1, t.val), Or.inr ⟨by simpa using CombSpace.one_div_succ_mem_teeth 0,
        by linarith [t.property.1], by linarith [t.property.2]⟩⟩,
        by norm_num, t.property.1, t.property.2⟩
    left_inv := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      dsimp only
      refine Prod.ext ?_ rfl
      rcases p.val.property with ⟨-, h0⟩ | ⟨ht, -⟩
      · exfalso; linarith [mem_singleton_iff.1 h0, p.property.2.1]
      · rcases ht with h0 | ⟨n, hn⟩
        · exfalso; linarith [mem_singleton_iff.1 h0, p.property.1]
        · rcases n with _ | k
          · simpa using hn
          · exfalso
            have hle : (1 : ℝ) / (((k + 1 : ℕ) : ℝ) + 1) ≤ 1 / 2 :=
              one_div_le_one_div_of_le (by norm_num)
                (by push_cast; linarith [k.cast_nonneg' (α := ℝ)])
            linarith [hn, p.property.1]
    right_inv := fun _ ↦ Subtype.ext rfl
    continuous_toFun :=
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    continuous_invFun :=
      ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).subtype_mk _ }

/-- The comb space is not homogeneous. -/
theorem combSpace_not_homogeneous : ¬HomogeneousSpace CombSpace :=
  not_homogeneous_of_open_Ioo CombSpace.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    (by norm_num) openCombTooth

/-- The comb space is not rigid. -/
theorem combSpace_not_rigid : ¬RigidSpace CombSpace :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)).inter
        (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const)))
    (by norm_num) openCombTooth

/-- The comb space does not embed into `ℝ`. -/
theorem combSpace_not_embeddableInRealLine : ¬EmbeddableInRealLine CombSpace :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected CombSpace.not_locallyConnectedSpace

/-- The closed infinite broom is contractible (straight-line contraction to the origin along its
rays). -/
theorem closedInfiniteBroom_contractible : ContractibleSpace ClosedInfiniteBroom := by
  rw [contractible_iff_id_nullhomotopic]
  let orig : ClosedInfiniteBroom := ⟨(0, 0), Or.inl Broom.zero_mem_bristles⟩
  have hmem : ∀ (r : unitInterval) (p : ClosedInfiniteBroom),
      ((1 - (r : ℝ)) * p.val.1, (1 - (r : ℝ)) * p.val.2) ∈ Broom.closedInfiniteBroom := by
    intro r p
    have hp : p.val ∈ Broom.spread '' (Icc 0 1 ×ˢ CombSpace.teeth) :=
      Broom.closedInfiniteBroom_eq.subset p.property
    obtain ⟨⟨t, s⟩, ⟨ht, hs⟩, hts⟩ := hp
    refine Broom.closedInfiniteBroom_eq.symm.subset ⟨((1 - (r : ℝ)) * t, s),
      ⟨unitInterval.mul_mem ⟨by linarith [r.property.2],
        by linarith [r.property.1]⟩ ht, hs⟩, ?_⟩
    rw [← hts]
    dsimp [Broom.spread]
    exact Prod.ext rfl (by ring)
  refine ⟨orig, ⟨{
    toFun := fun x ↦ ⟨((1 - (x.1 : ℝ)) * x.2.val.1, (1 - (x.1 : ℝ)) * x.2.val.2), hmem x.1 x.2⟩
    continuous_toFun := by
      have h1 : Continuous (fun x : unitInterval × ClosedInfiniteBroom ↦ 1 - (x.1 : ℝ)) :=
        continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
      have h2 : Continuous (fun x : unitInterval × ClosedInfiniteBroom ↦ x.2.val.1) :=
        continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)
      have h3 : Continuous (fun x : unitInterval × ClosedInfiniteBroom ↦ x.2.val.2) :=
        continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)
      exact ((h1.mul h2).prodMk (h1.mul h3)).subtype_mk _
    map_zero_left := fun p ↦ Subtype.ext (Prod.ext (by simp) (by simp))
    map_one_left := fun p ↦ Subtype.ext (Prod.ext (by simp [orig]) (by simp [orig])) }⟩⟩

/-- The closed infinite broom has the fixed-point property. -/
theorem closedInfiniteBroom_fixedPointProperty : FixedPointProperty ClosedInfiniteBroom := by
  refine ⟨fun f hf ↦ ?_⟩
  let orig : ClosedInfiniteBroom := ⟨(0, 0), Or.inl Broom.zero_mem_bristles⟩
  have hfst_Icc : ∀ p : ClosedInfiniteBroom, 0 ≤ p.val.1 ∧ p.val.1 ≤ 1 := fun p ↦ by
    have hp : p.val ∈ Broom.spread '' (Icc 0 1 ×ˢ CombSpace.teeth) :=
      Broom.closedInfiniteBroom_eq ▸ p.property
    obtain ⟨⟨t, s⟩, ⟨ht, -⟩, hts⟩ := hp
    rw [← hts]
    exact ht
  have hzero_eq : ∀ p : ClosedInfiniteBroom, p.val.1 = 0 → p = orig := fun p hp0 ↦ by
    have hp : p.val ∈ Broom.spread '' (Icc 0 1 ×ˢ CombSpace.teeth) :=
      Broom.closedInfiniteBroom_eq ▸ p.property
    obtain ⟨⟨t, s⟩, ⟨-, -⟩, hts⟩ := hp
    have ht0 : t = 0 := by rw [← hts] at hp0; exact hp0
    apply Subtype.ext
    rw [← hts, ht0]
    simp [Broom.spread, orig]
  rcases (hfst_Icc (f orig)).1.eq_or_lt with h0 | hpos
  · exact ⟨orig, hzero_eq (f orig) h0.symm⟩
  · have hf0_mem : (f orig).val ∈ Broom.spread '' (Icc 0 1 ×ˢ CombSpace.teeth) :=
      Broom.closedInfiniteBroom_eq ▸ (f orig).property
    obtain ⟨⟨t₀, s₀⟩, ⟨-, hs₀⟩, hts₀⟩ := hf0_mem
    have ht₀_eq : t₀ = (f orig).val.1 := by rw [← hts₀]; rfl
    have hsnd₀ : (f orig).val.2 = (f orig).val.1 * s₀ := by rw [← hts₀]; rfl
    let ray : ℝ → ClosedInfiniteBroom := fun t ↦
      ⟨Broom.spread ((projIcc 0 1 zero_le_one t : ℝ), s₀), by
        rw [Broom.closedInfiniteBroom_eq]
        exact ⟨((projIcc 0 1 zero_le_one t : ℝ), s₀),
          ⟨(projIcc 0 1 zero_le_one t).property, hs₀⟩, rfl⟩⟩
    have hray_cont : Continuous ray :=
      (Broom.continuous_spread.comp
        ((continuous_subtypeVal.comp (LipschitzWith.projIcc zero_le_one).continuous).prodMk
          continuous_const)).subtype_mk _
    have hray0 : ray 0 = orig := by
      apply Subtype.ext
      simp [ray, orig, Broom.spread, projIcc_left]
    let Z : Set ℝ := {t ∈ Icc (0 : ℝ) 1 | (f (ray t)).val.1 = 0}
    have hZclosed : IsClosed Z :=
      isClosed_Icc.inter
        (isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp (hf.comp hray_cont)))
          continuous_const)
    let φ : ℝ → ℝ := fun t ↦ (f (ray t)).val.1 - t
    have hφ_cont : Continuous φ :=
      (continuous_fst.comp (continuous_subtypeVal.comp (hf.comp hray_cont))).sub continuous_id
    by_cases hZne : Z.Nonempty
    · let b : ℝ := sInf Z
      have hZbdd : BddBelow Z := ⟨0, fun t ht ↦ ht.1.1⟩
      have hbZ : b ∈ Z := hZclosed.csInf_mem hZne hZbdd
      have hb_pos : 0 < b := lt_of_le_of_ne hbZ.1.1 fun h ↦ by
        have h0Z : (0 : ℝ) ∈ Z := h ▸ hbZ
        have := h0Z.2
        rw [hray0] at this
        exact hpos.ne' this
      have hφ0 : 0 ≤ φ 0 := by dsimp [φ]; rw [hray0]; linarith
      have hφb : φ b ≤ 0 := by dsimp [φ]; rw [hbZ.2]; linarith
      obtain ⟨t, htI, hφt⟩ :=
        intermediate_value_Icc' hb_pos.le hφ_cont.continuousOn ⟨hφb, hφ0⟩
      have ht_lt_b : t < b := lt_of_le_of_ne htI.2 fun h ↦ by
        rw [h] at hφt
        dsimp [φ] at hφt
        rw [hbZ.2] at hφt
        linarith
      have hpos_Ico : ∀ r ∈ Ico (0 : ℝ) b, 0 < (f (ray r)).val.1 := fun r hr ↦ by
        have hrI : r ∈ Icc (0 : ℝ) 1 := ⟨hr.1, hr.2.le.trans hbZ.1.2⟩
        have hrnotZ : r ∉ Z := fun hrZ ↦ not_le_of_gt hr.2 (csInf_le hZbdd hrZ)
        exact (hfst_Icc (f (ray r))).1.lt_of_ne' fun h0 ↦ hrnotZ ⟨hrI, h0⟩
      have hsl := Broom.slope_eq_of_isPreconnected
        (isPreconnected_Ico.image (Subtype.val ∘ f ∘ ray)
          (continuous_subtypeVal.comp (hf.comp hray_cont)).continuousOn)
        (by rintro _ ⟨r, -, rfl⟩; exact (f (ray r)).property)
        (by rintro _ ⟨r, hr, rfl⟩; exact hpos_Ico r hr)
        (mem_image_of_mem _ ⟨htI.1, ht_lt_b⟩)
        (mem_image_of_mem _ ⟨le_rfl, hb_pos⟩)
      have hfst_t : (f (ray t)).val.1 = t := sub_eq_zero.1 hφt
      have ht_pos : 0 < t := hfst_t ▸ hpos_Ico t ⟨htI.1, ht_lt_b⟩
      have hsnd_t : (f (ray t)).val.2 = t * s₀ := by
        have h0s : (f (ray 0)).val.2 / (f (ray 0)).val.1 = s₀ := by
          rw [hray0, hsnd₀, mul_div_cancel_left₀ _ hpos.ne']
        have ht_div : (f (ray t)).val.2 / t = s₀ := by
          simpa [hfst_t, h0s] using hsl
        exact ((div_eq_iff ht_pos.ne').1 ht_div).trans (mul_comm _ _)
      have ht_proj : (projIcc 0 1 zero_le_one t : ℝ) = t := by
        simpa using congrArg Subtype.val
          (projIcc_of_mem zero_le_one ⟨htI.1, htI.2.trans hbZ.1.2⟩)
      refine ⟨ray t, Subtype.ext (Prod.ext ?_ ?_)⟩
      · change (f (ray t)).val.1 = (projIcc 0 1 zero_le_one t : ℝ)
        rw [hfst_t, ht_proj]
      · change (f (ray t)).val.2 = (projIcc 0 1 zero_le_one t : ℝ) * s₀
        rw [hsnd_t, ht_proj]
    · have hpos_Icc : ∀ r ∈ Icc (0 : ℝ) 1, 0 < (f (ray r)).val.1 := fun r hr ↦
        (hfst_Icc (f (ray r))).1.lt_of_ne' fun h0 ↦ hZne ⟨r, hr, h0⟩
      have hφ0 : 0 ≤ φ 0 := by dsimp [φ]; rw [hray0]; linarith
      have hφ1 : φ 1 ≤ 0 := by dsimp [φ]; linarith [(hfst_Icc (f (ray 1))).2]
      obtain ⟨t, htI, hφt⟩ :=
        intermediate_value_Icc' zero_le_one hφ_cont.continuousOn ⟨hφ1, hφ0⟩
      have hsl := Broom.slope_eq_of_isPreconnected
        (isPreconnected_Icc.image (Subtype.val ∘ f ∘ ray)
          (continuous_subtypeVal.comp (hf.comp hray_cont)).continuousOn)
        (by rintro _ ⟨r, -, rfl⟩; exact (f (ray r)).property)
        (by rintro _ ⟨r, hr, rfl⟩; exact hpos_Icc r hr)
        (mem_image_of_mem _ htI)
        (mem_image_of_mem _ ⟨le_rfl, zero_le_one⟩)
      have hfst_t : (f (ray t)).val.1 = t := sub_eq_zero.1 hφt
      have ht_pos : 0 < t := hfst_t ▸ hpos_Icc t htI
      have hsnd_t : (f (ray t)).val.2 = t * s₀ := by
        have h0s : (f (ray 0)).val.2 / (f (ray 0)).val.1 = s₀ := by
          rw [hray0, hsnd₀, mul_div_cancel_left₀ _ hpos.ne']
        have ht_div : (f (ray t)).val.2 / t = s₀ := by
          simpa [hfst_t, h0s] using hsl
        exact ((div_eq_iff ht_pos.ne').1 ht_div).trans (mul_comm _ _)
      have ht_proj : (projIcc 0 1 zero_le_one t : ℝ) = t := by
        simpa using congrArg Subtype.val (projIcc_of_mem zero_le_one htI)
      refine ⟨ray t, Subtype.ext (Prod.ext ?_ ?_)⟩
      · change (f (ray t)).val.1 = (projIcc 0 1 zero_le_one t : ℝ)
        rw [hfst_t, ht_proj]
      · change (f (ray t)).val.2 = (projIcc 0 1 zero_le_one t : ℝ) * s₀
        rw [hsnd_t, ht_proj]

/-- The closed infinite broom has a countable dispersion set. -/
theorem closedInfiniteBroom_hasCountableDispersionSet :
    HasCountableDispersionSet ClosedInfiniteBroom := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let D : Set (ℝ × ℝ) := Broom.spread '' (Q ×ˢ CombSpace.teeth)
  have hDc : D.Countable := ((countable_range _).prod CombSpace.countable_teeth).image _
  refine hasCountableDispersionSet_of_plane_set hDc ?_
  intro s hs hsc p hp q hq
  have hfst_eq : ∀ u ∈ s, ∀ v ∈ s, u.1 = v.1 := by
    intro u hu v hv
    by_contra huv
    have hbtwn : ∀ a b : ℝ × ℝ, a ∈ s → b ∈ s → a.1 < b.1 → False := by
      intro a b ha hb hab
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hab
      have hconn1 : IsPreconnected (Prod.fst '' s) := hsc.image _ continuous_fst.continuousOn
      obtain ⟨z, hz, hzr⟩ := hconn1.ordConnected.out ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨hr1.le, hr2.le⟩
      have hzm := (hs hz).1
      rw [Broom.closedInfiniteBroom_eq] at hzm
      obtain ⟨⟨t, c⟩, ⟨-, hc⟩, htc⟩ := hzm
      have htr : t = (r : ℝ) := by rw [← htc] at hzr; exact hzr
      exact (hs hz).2 ⟨(t, c), ⟨⟨r, htr.symm⟩, hc⟩, htc⟩
    rcases lt_or_gt_of_ne huv with hlt | hgt
    · exact hbtwn u v hu hv hlt
    · exact hbtwn v u hv hu hgt
  have hpq1 : p.1 = q.1 := hfst_eq p hp q hq
  have hp_mem := (hs hp).1
  rw [Broom.closedInfiniteBroom_eq] at hp_mem
  obtain ⟨⟨tp, sp⟩, ⟨htp, -⟩, htp_eq⟩ := hp_mem
  have hp1_nonneg : 0 ≤ p.1 := by rw [← htp_eq]; exact htp.1
  rcases hp1_nonneg.eq_or_lt with hp0 | hppos
  · have hq_mem := (hs hq).1
    rw [Broom.closedInfiniteBroom_eq] at hq_mem
    obtain ⟨⟨tq, sq⟩, ⟨-, -⟩, htq_eq⟩ := hq_mem
    have htp0 : tp = 0 := by rw [← htp_eq] at hp0; exact hp0.symm
    have htq0 : tq = 0 := by rw [hpq1, ← htq_eq] at hp0; exact hp0.symm
    rw [← htp_eq, ← htq_eq, htp0, htq0]
    simp [Broom.spread]
  · have hsl := Broom.slope_eq_of_isPreconnected hsc (fun z hz ↦ (hs hz).1)
      (fun z hz ↦ (hfst_eq z hz p hp).symm ▸ hppos) hp hq
    rw [← hpq1] at hsl
    have hpq2 : p.2 = q.2 := by
      have := congrArg (fun v : ℝ ↦ v * p.1) hsl
      simpa [div_mul_cancel₀ _ hppos.ne'] using this
    exact Prod.ext hpq1 hpq2

/-- The infinite broom has a countable dispersion set. -/
theorem infiniteBroom_hasCountableDispersionSet : HasCountableDispersionSet InfiniteBroom :=
  hasCountableDispersionSet_of_subset Broom.infiniteBroom_subset
    closedInfiniteBroom_hasCountableDispersionSet

/-- Open segment on the topmost bristle `{(t, t) | 1 / 4 < t < 3 / 4}` inside a broom space. -/
private def openBroomBristle {S : Set (ℝ × ℝ)} (hb : Broom.bristles ⊆ S)
    (hS : S ⊆ Broom.closedInfiniteBroom) :
    {p : S | (1 / 4 : ℝ) < p.val.1 ∧ p.val.1 < 3 / 4 ∧ (2 / 3 : ℝ) * p.val.1 < p.val.2} ≃ₜ
      Ioo (1 / 4 : ℝ) (3 / 4) :=
  { toFun := fun p ↦ ⟨p.val.val.1, p.property.1, p.property.2.1⟩
    invFun := fun t ↦
      ⟨⟨(t.val, t.val), hb (Broom.mem_bristles.2 ⟨0, ⟨by linarith [t.property.1],
        by linarith [t.property.2]⟩, by simp⟩)⟩,
        t.property.1, t.property.2, by linarith [t.property.1]⟩
    left_inv := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      dsimp only
      refine Prod.ext rfl ?_
      have hp := hS p.val.property
      rcases hp with hbr | ⟨-, h0⟩
      · obtain ⟨n, -, hn⟩ := Broom.mem_bristles.1 hbr
        rcases n with _ | k
        · simp at hn; exact hn.symm
        · exfalso
          have hle : (1 : ℝ) / (((k + 1 : ℕ) : ℝ) + 1) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num)
              (by push_cast; linarith [k.cast_nonneg' (α := ℝ)])
          have hp1 : 0 < p.val.val.1 := by linarith [p.property.1]
          have hmul : p.val.val.1 * (1 / (((k + 1 : ℕ) : ℝ) + 1)) ≤ p.val.val.1 * (1 / 2) :=
            mul_le_mul_of_nonneg_left hle hp1.le
          linarith [hn, p.property.2.2]
      · exfalso
        have h0' : p.val.val.2 = 0 := mem_singleton_iff.1 h0
        linarith [p.property.1, p.property.2.2]
    right_inv := fun _ ↦ Subtype.ext rfl
    continuous_toFun :=
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    continuous_invFun :=
      ((continuous_subtypeVal.prodMk continuous_subtypeVal).subtype_mk _).subtype_mk _ }

/-- The closed infinite broom is not homogeneous. -/
theorem closedInfiniteBroom_not_homogeneous : ¬HomogeneousSpace ClosedInfiniteBroom :=
  not_homogeneous_of_open_Ioo ClosedInfiniteBroom.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
          (continuous_snd.comp continuous_subtypeVal))))
    (by norm_num) (openBroomBristle subset_union_left Subset.rfl)

/-- The closed infinite broom is not rigid. -/
theorem closedInfiniteBroom_not_rigid : ¬RigidSpace ClosedInfiniteBroom :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
          (continuous_snd.comp continuous_subtypeVal))))
    (by norm_num) (openBroomBristle subset_union_left Subset.rfl)

/-- The closed infinite broom does not embed into `ℝ`. -/
theorem closedInfiniteBroom_not_embeddableInRealLine :
    ¬EmbeddableInRealLine ClosedInfiniteBroom :=
  not_embeddableInRealLine_of_preconnected_not_locallyConnected
    ClosedInfiniteBroom.not_locallyConnectedSpace

/-- The infinite broom is not homogeneous. -/
theorem infiniteBroom_not_homogeneous : ¬HomogeneousSpace InfiniteBroom :=
  not_homogeneous_of_open_Ioo InfiniteBroom.not_locallyConnectedSpace
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
          (continuous_snd.comp continuous_subtypeVal))))
    (by norm_num) (openBroomBristle subset_union_left Broom.infiniteBroom_subset)

/-- The infinite broom is not rigid. -/
theorem infiniteBroom_not_rigid : ¬RigidSpace InfiniteBroom :=
  not_rigid_of_open_Ioo
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
          (continuous_snd.comp continuous_subtypeVal))))
    (by norm_num) (openBroomBristle subset_union_left Broom.infiniteBroom_subset)

/-- The infinite broom does not embed into `ℝ`. -/
theorem infiniteBroom_not_embeddableInRealLine : ¬EmbeddableInRealLine InfiniteBroom := by
  have _ : PreconnectedSpace InfiniteBroom := InfiniteBroom.preconnectedSpace
  exact not_embeddableInRealLine_of_preconnected_not_locallyConnected
    InfiniteBroom.not_locallyConnectedSpace

/-! ### 4. Complete Erdős space and its dispersion-point extension -/

/-- Swap coordinates `0` and `1` in real `ℓ²(ℕ, ℝ)`. -/
private def swap01 (x : CompleteErdos.Ambient) : CompleteErdos.Ambient :=
  x + lp.single 2 0 (x 1 - x 0) + lp.single 2 1 (x 0 - x 1)

private theorem swap01_apply (x : CompleteErdos.Ambient) (n : ℕ) :
    swap01 x n = x (Equiv.swap 0 1 n) := by
  change (x + lp.single 2 0 (x 1 - x 0) + lp.single 2 1 (x 0 - x 1) : CompleteErdos.Ambient) n = _
  rw [lp.coeFn_add, lp.coeFn_add, Pi.add_apply, Pi.add_apply, lp.coeFn_single, lp.coeFn_single]
  rcases n with _ | _ | k
  · simp
  · simp
  · have h0 : k + 2 ≠ 0 := by omega
    have h1 : k + 2 ≠ 1 := by omega
    simp [Equiv.swap_apply_of_ne_of_ne h0 h1]

private theorem swap01_invol (x : CompleteErdos.Ambient) : swap01 (swap01 x) = x := by
  apply lp.ext
  funext n
  rw [swap01_apply, swap01_apply, Equiv.swap_apply_self]

private theorem continuous_swap01 : Continuous swap01 := by
  have hc : ∀ n : ℕ, Continuous (fun x : CompleteErdos.Ambient ↦ x n) := fun n ↦
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous
  exact (continuous_id.add ((lp.isometry_single (p := 2) 0).continuous.comp
    ((hc 1).sub (hc 0)))).add
    ((lp.isometry_single (p := 2) 1).continuous.comp ((hc 0).sub (hc 1)))

private theorem swap01_smul (c : ℝ) (x : CompleteErdos.Ambient) :
    swap01 (c • x) = c • swap01 x := by
  apply lp.ext
  funext n
  simp [swap01_apply]

private theorem norm_swap01 (x : CompleteErdos.Ambient) : ‖swap01 x‖ = ‖x‖ := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  rw [lp.norm_eq_tsum_rpow hp (swap01 x), lp.norm_eq_tsum_rpow hp x]
  congr 1
  simpa only [swap01_apply] using
    (Equiv.swap (0 : ℕ) 1).tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)

/-- Complete Erdős space is nowhere locally compact. -/
theorem completeErdos_nowhereLocallyCompact : NowhereLocallyCompactSpace CompleteErdos :=
  ⟨fun _ ↦ CompleteErdos.interior_eq_empty_of_isCompact⟩

/-- Complete Erdős space has no isolated points. -/
theorem completeErdos_not_hasIsolatedPoint : ¬HasIsolatedPoint CompleteErdos :=
  CompleteErdos.not_hasIsolatedPoint

/-- Complete Erdős space is not rigid (swapping coordinates `0` and `1` is a nontrivial
autohomeomorphism). -/
theorem completeErdos_not_rigid : ¬RigidSpace CompleteErdos := by
  intro hrig
  have hmem : ∀ x : CompleteErdos, swap01 x.val ∈ CompleteErdos.carrier := fun x n ↦ by
    rw [swap01_apply]
    exact x.property (Equiv.swap 0 1 n)
  let h : CompleteErdos ≃ₜ CompleteErdos :=
    { toFun := fun x ↦ ⟨swap01 x.val, hmem x⟩
      invFun := fun x ↦ ⟨swap01 x.val, hmem x⟩
      left_inv := fun x ↦ Subtype.ext (swap01_invol x.val)
      right_inv := fun x ↦ Subtype.ext (swap01_invol x.val)
      continuous_toFun := (continuous_swap01.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_swap01.comp continuous_subtypeVal).subtype_mk _ }
  let e₀ : CompleteErdos := ⟨lp.single 2 0 1, fun n ↦ by
    rw [lp.coeFn_single]
    by_cases hn : n = 0
    · subst hn
      simp only [Pi.single_eq_same]
      exact Or.inr ⟨0, by norm_num⟩
    · simp only [Pi.single_eq_of_ne hn]
      exact Or.inl rfl⟩
  have hfix : h e₀ = e₀ := by rw [RigidSpace.out h]; rfl
  have h0 := congrArg (fun x : CompleteErdos ↦ x.val 0) hfix
  change (swap01 e₀.val) 0 = e₀.val 0 at h0
  rw [swap01_apply] at h0
  simp [e₀] at h0

/-- Complete Erdős space does not embed into `ℝ` (it is punctiform and not zero-dimensional). -/
theorem completeErdos_not_embeddableInRealLine : ¬EmbeddableInRealLine CompleteErdos := by
  intro _
  have _ : PunctiformSpace CompleteErdos := totallyDisconnected_punctiform
  exact CompleteErdos.not_zeroDimensionalSpace embeddableInRealLine_punctiform_zeroDimensional

/-- The complete Erdős dispersion-point space is not rigid (swapping coordinates `0` and `1` in
`ℓ²(ℕ, ℝ)` preserves norms and lifts to a nontrivial autohomeomorphism fixing `point`). -/
theorem completeErdosDispersion_not_rigid : ¬RigidSpace CompleteErdosInfinity := by
  intro hrig
  let F : ℓ²(ℕ, ℝ) × ℝ → ℓ²(ℕ, ℝ) × ℝ := fun z ↦ (swap01 z.1, z.2)
  have hF_cont : Continuous F := (continuous_swap01.comp continuous_fst).prodMk continuous_snd
  have hF_invol : ∀ z, F (F z) = z := fun z ↦ Prod.ext (swap01_invol z.1) rfl
  have hF_mem : ∀ z : CompleteErdosInfinity,
      F z.val ∈ NormInfinity.extension {x | ∀ n, x n ∈ dyadicValues} := by
    intro z
    rcases z.property with hz0 | ⟨x, hx, hxz⟩
    · left
      rw [hz0]
      dsimp only [F]
      refine Prod.ext ?_ rfl
      apply lp.ext
      funext n
      rw [swap01_apply]
      rfl
    · right
      refine ⟨swap01 x, fun n ↦ by rw [swap01_apply]; exact hx (Equiv.swap 0 1 n), ?_⟩
      rw [← hxz]
      have hh : NormInfinity.height (swap01 x) = NormInfinity.height x := by
        simp [NormInfinity.height, norm_swap01]
      apply Prod.ext
      · change NormInfinity.height (swap01 x) ^ 2 • swap01 x =
          swap01 (NormInfinity.height x ^ 2 • x)
        rw [hh, swap01_smul]
      · exact hh
  let h : CompleteErdosInfinity ≃ₜ CompleteErdosInfinity :=
    { toFun := fun z ↦ ⟨F z.val, hF_mem z⟩
      invFun := fun z ↦ ⟨F z.val, hF_mem z⟩
      left_inv := fun z ↦ Subtype.ext (hF_invol z.val)
      right_inv := fun z ↦ Subtype.ext (hF_invol z.val)
      continuous_toFun := (hF_cont.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (hF_cont.comp continuous_subtypeVal).subtype_mk _ }
  let x₀ : CompleteErdosSpace := ⟨lp.single 2 0 1, fun n ↦ by
    rw [lp.coeFn_single]
    by_cases hn : n = 0
    · subst hn
      simp only [Pi.single_eq_same]
      exact Or.inr ⟨0, by norm_num⟩
    · simp only [Pi.single_eq_of_ne hn]
      exact Or.inl rfl⟩
  let z₀ : CompleteErdosInfinity := CompleteErdosInfinity.ofErdos x₀
  have hfix : h z₀ = z₀ := by rw [RigidSpace.out h]; rfl
  have h0 := congrArg (fun z : CompleteErdosInfinity ↦ z.val.1 0) hfix
  change (swap01 (NormInfinity.height x₀.val ^ 2 • x₀.val)) 0 =
    (NormInfinity.height x₀.val ^ 2 • x₀.val) 0 at h0
  rw [swap01_apply] at h0
  have hhpos : 0 < NormInfinity.height x₀.val ^ 2 := sq_pos_of_pos (NormInfinity.height_pos x₀.val)
  simp [x₀, lp.coeFn_single] at h0
  exact hhpos.ne' h0.symm

/-- The complete Erdős dispersion-point space does not embed into `ℝ` (it is connected,
nontrivial, and punctiform). -/
theorem completeErdosDispersion_not_embeddableInRealLine :
    ¬EmbeddableInRealLine CompleteErdosInfinity := by
  intro _
  have _ : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  have _ : ZeroDimensionalSpace CompleteErdosInfinity :=
    embeddableInRealLine_punctiform_zeroDimensional
  have _ : TotallySeparatedSpace CompleteErdosInfinity := inferInstance
  have hsub : Subsingleton CompleteErdosInfinity := subsingleton_of_preconnected_totallyDisconnected
  exact CompleteErdosInfinity.ofErdos_ne_point 0 (hsub.elim _ _)

end TopologyByExample.PolishSpaces

end

end _Consolidated_007
