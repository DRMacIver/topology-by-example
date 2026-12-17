/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle021

/-!
# `TopologyByExample.Theorems.TinyBundle030`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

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

-- Source: TopologyByExample.Theorems.CompactAbelianFinite
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.CompactAbelianFinite`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactAbelianAction
section _Consolidated_001

/-!
# Compact semitopological groups and abelian homeomorphism groups

A double cluster point argument gives an open set of small uniform oscillation
for separately continuous real functions on compact products. Applied to translates
of a function separating the identity from a closed set, this proves the compact
case of Ellis's theorem. An abelian transitive homeomorphism group consequently
supplies a compatible group structure on any nonempty compact Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

section Oscillation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
  (f : X → Y → ℝ) (hx : ∀ y, Continuous (fun x ↦ f x y)) (hy : ∀ x, Continuous (f x))

private def small : Prop :=
  ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ a ∈ U, ∀ b ∈ U, ∀ y, dist (f a y) (f b y) < 1

include hx hy in
private theorem find_pair (bad : ¬small f) (U : Set X) (hU : IsOpen U) (hne : U.Nonempty)
    (F : Finset X) :
    ∃ p : Y × Y, (∀ x ∈ F, dist (f x p.1) (f x p.2) < 1 / 8) ∧
      ∃ a ∈ U, 1 / 4 < dist (f a p.1) (f a p.2) := by
  by_contra! h
  let V (y : Y) := ⋂ x ∈ F, {z | dist (f x z) (f x y) < 1 / 8}
  have ho (y : Y) : IsOpen (V y) := isOpen_biInter_finset fun x _ ↦
    isOpen_lt ((hy x).dist continuous_const) continuous_const
  have cover : univ ⊆ ⋃ y, V y := by
    intro y _
    exact mem_iUnion.mpr ⟨y, mem_iInter₂.mpr fun x _ ↦ by simp⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover V ho cover
  obtain ⟨c, hc⟩ := hne
  let W := U ∩ ⋂ y ∈ T, {x | dist (f x y) (f c y) < 1 / 8}
  have hW : IsOpen W := hU.inter (isOpen_biInter_finset fun y _ ↦
    isOpen_lt ((hx y).dist continuous_const) continuous_const)
  apply bad
  refine ⟨W, hW, ⟨c, hc, mem_iInter₂.mpr fun y _ ↦ by simp⟩, ?_⟩
  intro a ha b hb z
  obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (hT (mem_univ z))
  have h' := h (z, y) (mem_iInter₂.mp hzy)
  have ha' : dist (f a y) (f c y) < 1 / 8 := mem_iInter₂.mp ha.2 y hyt
  have hb' : dist (f b y) (f c y) < 1 / 8 := mem_iInter₂.mp hb.2 y hyt
  have haz : dist (f a z) (f a y) ≤ 1 / 4 := h' a ha.1
  have hbz : dist (f b z) (f b y) ≤ 1 / 4 := h' b hb.1
  linarith [dist_triangle_right (f a z) (f b z) (f c y),
    dist_triangle (f a z) (f a y) (f c y), dist_triangle (f b z) (f b y) (f c y)]

private theorem closed_cluster {Z : Type*} [TopologicalSpace Z] {s : Set Z}
    {u : ℕ → Z} {z : Z} (hc : MapClusterPt z atTop u) (hs : IsClosed s)
    (n : ℕ) (h : ∀ m ≥ n, u m ∈ s) : z ∈ s :=
  closure_minimal (image_subset_iff.mpr fun _ hm ↦ h _ hm) hs
    (mapClusterPt_atTop_iff_forall_mem_closure.mp hc n)

include hx hy in
private theorem small_of_compact [CompactSpace X] [Nonempty X] : small f := by
  classical
  by_contra bad
  let S := {U : Set X // IsOpen U ∧ U.Nonempty} × Finset X
  have step (s : S) : ∃ (t : S) (x : X) (p : Y × Y),
      x ∈ s.1.val ∧ t.1.val ⊆ s.1.val ∧ x ∈ t.2 ∧ s.2 ⊆ t.2 ∧
      (∀ a ∈ s.2, dist (f a p.1) (f a p.2) < 1 / 8) ∧
      ∀ a ∈ t.1.val, 1 / 4 < dist (f a p.1) (f a p.2) := by
    obtain ⟨p, hp, a, ha, h⟩ := find_pair f hx hy bad _ s.1.property.1 s.1.property.2 s.2
    let V := s.1.val ∩ {z | 1 / 4 < dist (f z p.1) (f z p.2)}
    have ho : IsOpen V := s.1.property.1.inter
      (isOpen_lt continuous_const ((hx p.1).dist (hx p.2)))
    exact ⟨(⟨V, ho, a, ha, h⟩, insert a s.2), a, p, ha, inter_subset_left,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, hp, fun _ hz ↦ hz.2⟩
  choose next a p h using step
  let s : ℕ → S := Nat.rec (⟨univ, isOpen_univ, univ_nonempty⟩, ∅) (fun _ ↦ next)
  have hU : Antitone (fun n ↦ (s n).1.val) := antitone_nat_of_succ_le fun n ↦ (h (s n)).2.1
  have hF : Monotone (fun n ↦ (s n).2) := monotone_nat_of_le_succ fun n ↦ (h (s n)).2.2.2.1
  obtain ⟨x, hx'⟩ : ∃ x, MapClusterPt x atTop (a ∘ s) := exists_clusterPt_of_compactSpace _
  obtain ⟨q, hq⟩ : ∃ q, MapClusterPt q atTop (p ∘ s) := exists_clusterPt_of_compactSpace _
  have hd (z : X) : Continuous (fun r : Y × Y ↦ dist (f z r.1) (f z r.2)) :=
    ((hy z).comp continuous_fst).dist ((hy z).comp continuous_snd)
  have low : dist (f x q.1) (f x q.2) ≤ 1 / 8 := by
    refine closed_cluster hx' (isClosed_le ((hx q.1).dist (hx q.2)) continuous_const) 0 ?_
    intro n _
    change dist (f (a (s n)) q.1) (f (a (s n)) q.2) ≤ 1 / 8
    refine closed_cluster hq (isClosed_le (hd (a (s n))) continuous_const) (n + 1) ?_
    intro m hm
    exact ((h (s m)).2.2.2.2.1 _ (hF hm (h (s n)).2.2.1)).le
  have high : 1 / 4 ≤ dist (f x q.1) (f x q.2) := by
    refine closed_cluster hq (isClosed_le continuous_const (hd x)) 0 ?_
    intro n _
    change 1 / 4 ≤ dist (f x (p (s n)).1) (f x (p (s n)).2)
    refine closed_cluster hx' (isClosed_le continuous_const
      ((hx (p (s n)).1).dist (hx (p (s n)).2))) (n + 1) ?_
    intro m hm
    exact ((h (s n)).2.2.2.2.2 _ (hU hm (h (s m)).1)).le
  linarith

end Oscillation

section Ellis

variable {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G] [T2Space G]
  [SeparatelyContinuousMul G]

private theorem small_division {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ U := by
  obtain ⟨W, hw, ho, h1⟩ := mem_nhds_iff.mp hU
  obtain ⟨f, h0, hf, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := (1 : G))) ho.isClosed_compl
    (disjoint_singleton_left.mpr (by simpa))
  obtain ⟨A, hA, ⟨c, hc⟩, hsmall⟩ := small_of_compact (fun a b : G ↦ f (a * b))
    (fun b ↦ f.continuous.comp (continuous_mul_const b))
    (fun a ↦ f.continuous.comp (continuous_const_mul a))
  refine ⟨(· * c) ⁻¹' A, (hA.preimage (continuous_mul_const c)).mem_nhds (by simpa), ?_⟩
  intro a ha b hb
  apply hw
  by_contra hn
  have h := hsmall (a * c) ha (b * c) hb (b * c)⁻¹
  have hf' : f (a * b⁻¹) = 1 := hf hn
  have h0' : f 1 = 0 := h0 rfl
  simp only [mul_inv_cancel] at h
  rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, hf', h0'] at h
  norm_num at h

/-- The compact case of Ellis's theorem: separate continuity of multiplication on a
compact Hausdorff group suffices for the operations to be continuous. -/
theorem isTopologicalGroup_of_compact_separatelyContinuousMul : IsTopologicalGroup G := by
  have hinv : Tendsto (fun a : G ↦ a⁻¹) (𝓝 1) (𝓝 1) := by
    intro U hU
    obtain ⟨V, hv, h⟩ := small_division hU
    rw [mem_map]
    exact mem_of_superset hv fun a ha ↦ show a⁻¹ ∈ U by
      simpa using h 1 (mem_of_mem_nhds hv) a ha
  refine IsTopologicalGroup.of_nhds_one' ?_ hinv
    (fun x ↦ by simpa using ((Homeomorph.mulLeft x).map_nhds_eq 1).symm)
    (fun x ↦ by simpa using ((Homeomorph.mulRight x).map_nhds_eq 1).symm)
  intro U hU
  obtain ⟨V, hv, h⟩ := small_division hU
  rw [mem_map]
  have hv' : (fun a : G ↦ a⁻¹) ⁻¹' V ∈ 𝓝 1 := hinv hv
  refine mem_of_superset (prod_mem_prod hv hv') ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  change a * b ∈ U
  simpa using h a ha b⁻¹ hb

end Ellis

/-- A nonempty compact Hausdorff homogeneous space with abelian homeomorphism group
admits a compatible topological group structure. -/
theorem compact_t2_homogeneous_abelian_admitsGroup {X : Type*} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [T2Space X] [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : AdmitsTopologicalGroupStructure X := by
  classical
  let x := Classical.arbitrary X
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  let e : (X ≃ₜ X) ≃ X := Equiv.ofBijective (fun h ↦ h x)
    ⟨fun h k hk ↦ (UniquelyHomogeneousSpace.out x (k x)).unique hk rfl,
      HomogeneousSpace.out x⟩
  let : Group X := e.symm.group
  have he (a b : X) : a * b = e.symm a b := by
    change e.symm a (e (e.symm b)) = e.symm a b
    rw [e.apply_symm_apply]
  have hc (a b : X) : a * b = b * a := by
    change ((e.symm b).trans (e.symm a)) x = ((e.symm a).trans (e.symm b)) x
    rw [AbelianHomeomorphismGroup.out]
  have : SeparatelyContinuousMul X := by
    constructor
    · intro a
      simpa only [he] using (show Continuous (fun b ↦ e.symm a b) from (e.symm a).continuous)
    · intro b
      simp_rw [fun a ↦ hc a b, he]
      exact (e.symm b).continuous
  exact ⟨inferInstance, isTopologicalGroup_of_compact_separatelyContinuousMul⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelianFinite
section _Consolidated_002

/-!
# Finiteness of compact homogeneous spaces with abelian homeomorphism group

In a compatible group structure, sharp transitivity forces inversion to be the
identity. Characters then take only the values 1 and −1, so a nontrivial character
disconnects the space. Sharp transitivity now gives discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem disconnected_of_exponent_two [CommGroup X] [IsTopologicalGroup X]
    [Nontrivial X] (h : ∀ x : X, x⁻¹ = x) : ¬PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_ne (1 : X)
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact X x hx
  let f (z : X) := (χ z : ℂ)
  have hf : Continuous f := continuous_subtypeVal.comp χ.continuous
  have hf1 : f 1 = 1 := by simp [f]
  have hx1 : f x ≠ 1 := fun e ↦ hχ (Circle.coe_eq_one.mp e)
  have dichotomy (z : X) : f z = 1 ∨ f z = -1 := by
    apply sq_eq_one_iff.mp
    have hz : z ^ 2 = 1 := by simpa only [sq, h z] using inv_mul_cancel z
    exact congrArg (fun w : Circle ↦ (w : ℂ))
      ((map_pow χ z 2).symm.trans ((congrArg χ hz).trans (map_one χ)))
  have hc : IsClopen {z | f z = 1} := by
    refine ⟨isClosed_eq hf continuous_const, ?_⟩
    have he : {z | f z = 1} = {z | f z ≠ -1} := by
      ext z
      exact ⟨fun hz ↦ by change f z = 1 at hz; change f z ≠ -1; rw [hz]; norm_num,
        fun hz ↦ (dichotomy z).resolve_right hz⟩
    rw [he]
    exact isOpen_ne_fun hf continuous_const
  intro hconn
  rcases preconnectedSpace_iff_clopen.mp hconn _ hc with hempty | huniv
  · exact Set.ne_empty_iff_nonempty.mpr ⟨1, hf1⟩ hempty
  · exact hx1 (show x ∈ {z | f z = 1} from huniv.symm ▸ Set.mem_univ x)

/-- A compact Hausdorff uniquely homogeneous space admitting a compatible group
structure is discrete. -/
theorem compact_t2_uniquelyHomogeneous_admitsGroup_discrete [UniquelyHomogeneousSpace X]
    [AdmitsTopologicalGroupStructure X] : DiscreteTopology X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hi : Homeomorph.inv X = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have h (x : X) : x⁻¹ = x := DFunLike.congr_fun hi x
  rcases subsingleton_or_nontrivial X with _ | _
  · infer_instance
  have hc (x y : X) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
  let : CommGroup X := { g with mul_comm := hc }
  exact uniquelyHomogeneous_disconnected_discrete (disconnected_of_exponent_two h)

/-- A compact Hausdorff homogeneous space whose homeomorphism group is abelian
is finite. -/
theorem compact_t2_homogeneous_abelian_finite [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : Finite X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  have : AdmitsTopologicalGroupStructure X := compact_t2_homogeneous_abelian_admitsGroup
  have : DiscreteTopology X := compact_t2_uniquelyHomogeneous_admitsGroup_discrete
  exact discrete_uniquelyHomogeneous_finite

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OpenOrbitDomain
section _Consolidated_003

/-!
# Open orbits in d-spaces and countable Baire spaces

Maximality in the specialisation order propagates along an orbit. In a
countable Baire space, each open orbit contains a point whose closure
has nonempty interior, which gives a least open neighbourhood at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A d-space with open homeomorphism orbits is T₁. -/
theorem t1Space_of_dSpace_openOrbits [DSpace X] [OpenOrbitsSpace X] : T1Space X where
  t1 x := by
    have : T0Space X := DSpace.t0
    let := specializationPreorder X
    apply closure_subset_iff_isClosed.mp
    intro y hy
    have bound (c : Set X) (_ : c ⊆ Ici y) (hc : IsChain (· ≤ ·) c)
        (z : X) (hz : z ∈ c) : ∃ u, ∀ p ∈ c, p ≤ u := by
      have hd : DirectedOn SpecLE c := fun a ha b hb ↦ by
        obtain ⟨d, hd, had, hbd⟩ := hc.directedOn a ha b hb
        exact ⟨d, hd, specLE_iff_specializes.mpr had, specLE_iff_specializes.mpr hbd⟩
      obtain ⟨u, hu, -⟩ := DSpace.exists_lub_and_mem_closure c ⟨z, hz⟩ hd
      exact ⟨u, fun p hp ↦ specLE_iff_specializes.mp (hu.1 p hp)⟩
    obtain ⟨m, hym, hmax⟩ := zorn_le_nonempty_Ici₀ y bound y le_rfl
    obtain ⟨e, he⟩ := specializes_iff_forall_open.mp (show m ⤳ y from hym)
      _ (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
    have hexy := (specializes_iff_mem_closure.mpr hy).map e.continuous
    rw [he] at hexy
    have hrev : e y ⤳ e x := he.symm ▸ (show m ⤳ e x from hmax hexy)
    exact SpecLE.antisymm hy (specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp hrev))

section Baire

variable [Countable X] [BaireSpace X] [OpenOrbitsSpace X]

private theorem interior_closure_contains (x : X) : x ∈ interior (closure {x}) := by
  let O := {y : X | ∃ e : X ≃ₜ X, e x = y}
  have hO : ¬IsMeagre O := not_isMeagre_of_isOpen (OpenOrbitsSpace.out x)
    ⟨x, Homeomorph.refl X, rfl⟩
  by_contra hn
  apply hO
  have hd (y : O) : IsNowhereDense ({y.val} : Set X) := by
    change interior (closure {y.val}) = ∅
    apply eq_empty_of_forall_notMem
    intro z hz
    have hy : y.val ∈ interior (closure {y.val}) :=
      specLE_iff_forall_isOpen.mp (interior_subset hz) _ isOpen_interior hz
    obtain ⟨e, he⟩ := y.property
    apply hn
    rw [← he] at hy
    exact interior_maximal (fun a ha ↦ specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp (interior_subset ha))))
      (isOpen_interior.preimage e.continuous) hy
  exact (isMeagre_iUnion fun y : O ↦ (hd y).isMeagre).mono
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- A countable Baire space with open orbits has symmetric specialisation. -/
theorem r0Space_of_countable_baire_openOrbits : R0Space X := by
  refine ⟨⟨fun x y h ↦ specializes_iff_mem_closure.mpr (interior_subset ?_)⟩⟩
  exact specializes_iff_forall_open.mp h _ isOpen_interior (interior_closure_contains y)

/-- A countable Baire space with open orbits is Alexandrov. -/
theorem alexandrov_of_countable_baire_openOrbits : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have : R0Space X := r0Space_of_countable_baire_openOrbits
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    apply Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp (interior_closure_contains x))
    intro y hy
    exact mem_sInter.mpr fun U hu ↦ specializes_iff_forall_open.mp
      (specializes_iff_mem_closure.mpr hy).symm U (hS U hu) (mem_sInter.mp hx U hu)

end Baire

/-- In an Alexandrov R₀ space the least neighbourhoods are clopen. -/
theorem zeroDimensional_of_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx ho ↦ ?_
  have he : nhdsKer {x} = closure {x} := by
    ext
    rw [mem_nhdsKer_singleton, ← specializes_iff_mem_closure]
    exact ⟨fun h ↦ h.symm, fun h ↦ h.symm⟩
  exact ⟨_, ⟨he.symm ▸ isClosed_closure, isOpen_nhdsKer⟩, mem_nhdsKer_singleton.mpr specializes_rfl,
    fun _ h ↦ specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp h) _ ho hx⟩

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DenseOpenRefinement
section _Consolidated_004

/-!
# Adjoining a dense open set preserves clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
variable {X : Type*} [t : TopologicalSpace X] {D U : Set X}

/-- A neighbourhood in the refined topology contains the trace on the dense set of
an original open neighbourhood. -/
theorem exists_open_trace_of_open_refinement
    (hU : @IsOpen X (t ⊓ generateFrom {D}) U) {x : X} (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ D ⊆ U := by
  have hn : U ∈ @nhds X (t ⊓ generateFrom {D}) x :=
    @IsOpen.mem_nhds X (t ⊓ generateFrom {D}) x U hU hx
  have hle : 𝓝 x ⊓ 𝓟 D ≤ @nhds X (t ⊓ generateFrom {D}) x := by
    rw [nhds_inf, nhds_generateFrom]
    by_cases hxD : x ∈ D <;> simp [hxD, Filter.mem_inf_principal]
  have hh := Filter.mem_inf_principal.mp (hle hn)
  obtain ⟨V, hVsub, hVo, hxV⟩ := mem_nhds_iff.mp hh
  exact ⟨V, hVo, hxV, fun z hz => hVsub hz.1 hz.2⟩

/-- Outside the adjoined open set, neighbourhoods are unchanged. -/
theorem nhds_open_refinement_of_notMem {x : X} (hx : x ∉ D) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x := by
  rw [nhds_inf, nhds_generateFrom]
  simp [hx]

/-- Inside the adjoined open set, neighbourhoods are restricted to that set. -/
theorem nhds_open_refinement_of_mem {x : X} (hx : x ∈ D) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x ⊓ 𝓟 D := by
  rw [nhds_inf, nhds_generateFrom]
  simp only [mem_ofPred_eq, mem_singleton_iff, and_comm (a := x ∈ _), iInf_and, iInf_iInf_eq_left]
  exact congrArg _ (iInf_pos hx)

/-- The refinement does not change neighbourhoods where the set was already a neighbourhood. -/
theorem nhds_open_refinement_of_mem_nhds {x : X} (hx : D ∈ 𝓝 x) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x := by
  rw [nhds_open_refinement_of_mem (mem_of_mem_nhds hx)]
  exact inf_eq_left.mpr (Filter.le_principal_iff.mpr hx)

/-- The added set is open in the refinement. -/
theorem isOpen_open_refinement : @IsOpen X (t ⊓ generateFrom {D}) D :=
  TopologicalSpace.le_def.mp inf_le_right D (isOpen_generateFrom_of_mem rfl)

/-- The refined closure of the dense trace of an original open set contains that open set. -/
theorem subset_closure_trace_open_refinement (hD : Dense D) {V : Set X} (hV : IsOpen V) :
    V ⊆ @closure X (t ⊓ generateFrom {D}) (V ∩ D) := by
  have hmeet := hD.inter_open_nonempty
  intro x hx
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  apply mem_closure_iff.mpr
  intro U hU hxU
  obtain ⟨W, hWo, hxW, hWU⟩ := exists_open_trace_of_open_refinement (t := t) hU hxU
  obtain ⟨z, ⟨hzW, hzV⟩, hzD⟩ := hmeet (W ∩ V)
    (@IsOpen.inter X t W V hWo hV) ⟨x, hxW, hx⟩
  exact ⟨z, hWU ⟨hzW, hzD⟩, hzV, hzD⟩

/-- Making a dense subset open creates no new clopen sets. -/
theorem isOpen_of_isClopen_dense_refinement (hD : Dense D)
    (hU : @IsClopen X (t ⊓ generateFrom {D}) U) : IsOpen U := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨V, hVo, hxV, hVU⟩ := exists_open_trace_of_open_refinement hU.2 hx
  refine ⟨V, ?_, hVo, hxV⟩
  intro y hy
  by_contra hyU
  obtain ⟨W, hWo, hyW, hWU⟩ :=
    exists_open_trace_of_open_refinement
      (@IsClosed.isOpen_compl X (t ⊓ generateFrom {D}) U hU.1) hyU
  obtain ⟨z, ⟨hzV, hzW⟩, hzD⟩ := hD.inter_open_nonempty (V ∩ W)
    (hVo.inter hWo) ⟨y, hy, hyW⟩
  exact hWU ⟨hzW, hzD⟩ (hVU ⟨hzV, hzD⟩)

/-- The clopen subsets are unchanged when a dense set is declared open. -/
theorem isClopen_dense_refinement_iff (hD : Dense D) :
    @IsClopen X (t ⊓ generateFrom {D}) U ↔ IsClopen U := by
  constructor
  · intro hU
    exact ⟨isOpen_compl_iff.mp (isOpen_of_isClopen_dense_refinement hD
      (@IsClopen.compl X (t ⊓ generateFrom {D}) U hU)),
      isOpen_of_isClopen_dense_refinement hD hU⟩
  · intro hU
    have ho : @IsOpen X (t ⊓ generateFrom {D}) U :=
      TopologicalSpace.le_def.mp inf_le_left U hU.isOpen
    have hc : @IsOpen X (t ⊓ generateFrom {D}) Uᶜ :=
      TopologicalSpace.le_def.mp inf_le_left Uᶜ hU.isClosed.isOpen_compl
    let : TopologicalSpace X := t ⊓ generateFrom {D}
    exact ⟨⟨hc⟩, ho⟩

/-- Every regular open set of the dense-open refinement was already open. -/
theorem isOpen_of_isRegularOpen_dense_refinement (hD : Dense D)
    (hU : @IsRegularOpen X (t ⊓ generateFrom {D}) U) : IsOpen U := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨V, hVo, hxV, hVU⟩ := exists_open_trace_of_open_refinement
    (@IsRegularOpen.isOpen X (t ⊓ generateFrom {D}) U hU) hx
  refine ⟨V, ?_, hVo, hxV⟩
  have hVc : V ⊆ @closure X (t ⊓ generateFrom {D}) U :=
    (subset_closure_trace_open_refinement hD hVo).trans
      (@closure_mono X (t ⊓ generateFrom {D}) _ _ hVU)
  rw [← hU]
  exact @interior_maximal X (t ⊓ generateFrom {D}) _ _ hVc
    (TopologicalSpace.le_def.mp inf_le_left V hVo)

/-- A dense-open refinement is not semiregular at an old boundary point of its added set. -/
theorem not_semiregularSpace_open_refinement (hD : Dense D) {p : X}
    (hpD : p ∈ D) (hp : p ∈ closure Dᶜ) :
    ¬ @SemiregularSpace X (t ⊓ generateFrom {D}) := by
  have hpmeet := mem_closure_iff.mp hp
  intro hsem
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  obtain ⟨U, hU, hpU, hUD⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp hsem).exists_subset_of_mem_open hpD
      (isOpen_open_refinement (t := t))
  obtain ⟨x, hxU, hxD⟩ := hpmeet U
    (isOpen_of_isRegularOpen_dense_refinement (t := t) hD hU) hpU
  exact hxD (hUD hxU)

/-- Declaring a dense subset open preserves connectedness. -/
theorem preconnectedSpace_dense_refinement [PreconnectedSpace X] (hD : Dense D) :
    @PreconnectedSpace X (t ⊓ generateFrom {D}) := by
  apply (@preconnectedSpace_iff_clopen X (t ⊓ generateFrom {D})).mpr
  intro U hU
  exact (preconnectedSpace_iff_clopen.mp inferInstance) U
    ((isClopen_dense_refinement_iff hD).mp hU)

/-- Declaring a dense set open destroys regularity at each of its old boundary points. -/
theorem not_regularSpace_open_refinement (hD : Dense D) {p : X}
    (hpD : p ∈ D) (hp : p ∈ closure Dᶜ) :
    ¬ @RegularSpace X (t ⊓ generateFrom {D}) := by
  have hpmeet := mem_closure_iff.mp hp
  intro hreg
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  let : RegularSpace X := hreg
  have hDo : IsOpen D := isOpen_open_refinement (t := t)
  obtain ⟨F, hpF, hFc, hFD⟩ := exists_mem_nhds_isClosed_subset (hDo.mem_nhds hpD)
  obtain ⟨U, hUF, hUo, hpU⟩ := mem_nhds_iff.mp hpF
  obtain ⟨V, hVo, hpV, hVU⟩ := exists_open_trace_of_open_refinement (t := t) hUo hpU
  have hVF : V ⊆ F :=
    (subset_closure_trace_open_refinement (t := t) hD hVo).trans
      (closure_minimal (hVU.trans hUF) hFc)
  obtain ⟨x, hxV, hxD⟩ := hpmeet V hVo hpV
  exact hxD (hFD (hVF hxV))

/-- The induced topology on the newly open set is unchanged. -/
theorem induced_open_refinement_self :
    induced (Subtype.val : D → X) (t ⊓ generateFrom {D}) =
      induced (Subtype.val : D → X) t := by
  rw [induced_inf]
  apply inf_eq_left.mpr
  apply le_induced_generateFrom
  rintro S (rfl : S = D)
  simp

/-- A dense set remains dense when it is declared open. -/
theorem dense_open_refinement (hD : Dense D) : @Dense X (t ⊓ generateFrom {D}) D := by
  intro x
  simpa only [univ_inter] using
    subset_closure_trace_open_refinement hD isOpen_univ (mem_univ x)

/-- Declaring a dense Baire subspace open preserves the Baire property. -/
theorem baireSpace_dense_refinement (hD : Dense D) [BaireSpace D] :
    @BaireSpace X (t ⊓ generateFrom {D}) := by
  have hB : @BaireSpace D (induced (Subtype.val : D → X) (t ⊓ generateFrom {D})) := by
    rw [induced_open_refinement_self]
    infer_instance
  exact @baireSpace_of_dense X (t ⊓ generateFrom {D}) D (dense_open_refinement hD) hB

/-- Making a set open preserves metacompactness when all original subspaces are metacompact. -/
theorem metacompactSpace_open_refinement (h : ∀ S : Set X, MetacompactSpace S) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_of_refinement_on_open_part h _ inf_le_left D
    isOpen_open_refinement
  · rw [induced_open_refinement_self]
    exact h D
  · exact fun x hx => nhds_open_refinement_of_notMem hx

end TopologyByExample
end

end _Consolidated_004
