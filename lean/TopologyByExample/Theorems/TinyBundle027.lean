/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle021
public import TopologyByExample.Theorems.TinyBundle026

/-!
# `TopologyByExample.Theorems.TinyBundle027`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountablyMetacompactProducts
section _Consolidated_001

/-!
# Compact factors and countable metacompactness

The decreasing-closed-set criterion has a converse obtained by finite
intersections of open envelopes. Projection over a compact factor preserves
closedness and decreasing null intersections, so countable metacompactness
passes to products with compact spaces. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Open envelopes of decreasing closed null sequences imply countable metacompactness. -/
theorem countablyMetacompactSpace_of_open_envelopes
    {X : Type*} [TopologicalSpace X]
    (henv : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → (⋂ n, F n) = ∅ →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ (⋂ n, G n) = ∅) :
    CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, by simp, hU, fun _ ↦ Set.toFinite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hn
  have hu i := hUo (u i) (mem_range_self i)
  have hex (x : X) : ∃ i, x ∈ u i := by
    simpa only [sUnion_range, mem_iUnion] using (hU ▸ mem_univ x : x ∈ ⋃₀ range u)
  let F (n : ℕ) := (⋃ i ≤ n, u i)ᶜ
  have hFc n : IsClosed (F n) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i).isClosed_compl
  have hFm : Antitone F := by
    intro n m hnm
    apply compl_subset_compl.mpr
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, hi.trans hnm, hxi⟩
  have hF : (⋂ n, F n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨i, hi⟩ := hex x
    exact (mem_iInter.mp hx i) (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)
  obtain ⟨G, hGo, hFG, hG⟩ := henv F hFc hFm hF
  let W (n : ℕ) := u n ∩ ⋂ i ∈ Finset.range n, G i
  refine ⟨range W, forall_mem_range.mpr (fun n ↦
    (hu n).inter (isOpen_biInter_finset fun i _ ↦ hGo i)), ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    let n := Nat.find (hex x)
    apply mem_sUnion_of_mem (t := W n) ?_ (mem_range_self n)
    refine ⟨Nat.find_spec (hex x), mem_iInter₂.mpr fun i hi ↦ hFG i ?_⟩
    intro hxi
    obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.mp hxi
    exact (Nat.find_min' (hex x) hxj).not_gt (hji.trans_lt (Finset.mem_range.mp hi))
  · intro x
    have hnot : ¬∀ i, x ∈ G i := fun h ↦ by
      have hx : x ∈ ⋂ i, G i := mem_iInter.mpr h
      simp only [hG, notMem_empty] at hx
    obtain ⟨i, hi⟩ := not_forall.mp hnot
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic i).image W).subset
    rintro _ ⟨⟨_, n, rfl⟩, hxn, rfl⟩
    refine ⟨n, mem_Iic.mpr (le_of_not_gt fun hin ↦ ?_), rfl⟩
    exact hi (mem_iInter₂.mp hxn.2 i (Finset.mem_range.mpr hin))
  · rintro _ ⟨n, rfl⟩
    exact ⟨u n, mem_range_self _, inter_subset_left⟩

/-- Products with compact spaces preserve countable metacompactness. -/
theorem countablyMetacompactSpace_prod_compact
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyMetacompactSpace X] [CompactSpace Y] : CountablyMetacompactSpace (X × Y) := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hFc hFm hF
  let P (n : ℕ) : Set X := Prod.fst '' F n
  have hPc n : IsClosed (P n) := isClosedMap_fst_of_compactSpace _ (hFc n)
  have hPm : Antitone P := fun _ _ h ↦ image_mono (hFm h)
  have hP : (⋂ n, P n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    let K (n : ℕ) : Set Y := (fun y ↦ (x, y)) ⁻¹' F n
    have hKc n : IsClosed (K n) := (hFc n).preimage (continuous_const.prodMk continuous_id)
    have hKn n : (K n).Nonempty := by
      obtain ⟨p, hp, hpx⟩ := mem_iInter.mp hx n
      refine ⟨p.2, ?_⟩
      change (x, p.2) ∈ F n
      simpa only [← hpx, Prod.eta] using hp
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ preimage_mono (hFm (Nat.le_succ n))) hKn (hKc 0).isCompact hKc
    have hxy : (x,y) ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ mem_iInter.mp hy n
    simp only [hF, notMem_empty] at hxy
  obtain ⟨G, hGo, hPG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace P hPc hPm hP
  refine ⟨fun n ↦ Prod.fst ⁻¹' G n, fun n ↦ (hGo n).preimage continuous_fst,
    fun n p hp ↦ hPG n (mem_image_of_mem Prod.fst hp), ?_⟩
  rw [← preimage_iInter, hG, preimage_empty]

/-- A compact first factor also preserves countable metacompactness. -/
theorem countablyMetacompactSpace_compact_prod
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CountablyMetacompactSpace Y] : CountablyMetacompactSpace (X × Y) :=
  (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
    (Homeomorph.prodComm Y X)).mp countablyMetacompactSpace_prod_compact

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.UltrafilterAttachmentTransfers
section _Consolidated_002

/-!
# Connectedness and coverings of ultrafilter attachments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCap

variable {D : Type*} [TopologicalSpace D] {K : Set D}

/-- Any two distinguished points have intersecting open neighbourhoods. -/
theorem meets_of_attached {x y : UltrafilterCap K} (hx : attached x) (hy : attached y)
    {U V : Set (UltrafilterCap K)} (hu : IsOpen U) (hv : IsOpen V) (hxu : x ∈ U)
    (hyv : y ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem ((isOpen_iff.mp hu).2 x hxu hx) ((isOpen_iff.mp hv).2 y hyv hy))
  exact ⟨natPt n, hn, hn'⟩

/-- Distinct natural-number points cannot have disjoint neighbourhoods. -/
theorem not_t2 : ¬ T2Space (UltrafilterCap K) := by
  intro h
  have hn : (natPt 0 : UltrafilterCap K) ≠ natPt 1 := fun he ↦ Nat.zero_ne_one (Sum.inl.inj he)
  obtain ⟨U,V,hu,hv,h0,h1,hd⟩ := t2_separation hn
  obtain ⟨x, hx, hy⟩ := meets_of_attached (x := natPt 0) (y := natPt 1) trivial trivial hu hv h0 h1
  exact disjoint_left.mp hd hx hy

/-- Connectedness holds if every nonempty clopen part of the base meets the attachment set. -/
theorem preconnected_of_hits (hits : ∀ s : Set D, IsClopen s → s.Nonempty → (s ∩ K).Nonempty) :
    PreconnectedSpace (UltrafilterCap K) := by
  have emptySide (s : Set (UltrafilterCap K)) (hs : IsClopen s) (h0 : natPt 0 ∉ s) : s = ∅ := by
    have avoid (x : UltrafilterCap K) (hx : attached x) : x ∉ s := by
      intro hxs
      obtain ⟨z,hz,hz'⟩ := meets_of_attached hx (x := x) (y := natPt 0) trivial
        hs.isOpen hs.compl.isOpen hxs h0
      exact hz' hz
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    cases x with
    | inl n => exact avoid (natPt n) trivial hx
    | inr d =>
      obtain ⟨k,hks,hk⟩ := hits _ (hs.preimage isClosedEmbedding_basePt.continuous) ⟨d,hx⟩
      exact avoid (basePt k) hk hks
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  by_cases h : natPt 0 ∈ s
  · exact Or.inr (compl_empty_iff.mp (emptySide _ hs.compl (by simpa using h)))
  · exact Or.inl (emptySide _ hs h)

/-- Extend a function by zero on the natural-number part. -/
def extendZero (f : D → ℝ) (x : UltrafilterCap K) : ℝ := Sum.elim (fun _ ↦ 0) f x

/-- A continuous real function on the base vanishing on the attachment set extends by zero. -/
theorem continuous_zeroExtension {f : D → ℝ} (hf : Continuous f) (hK : ∀ d ∈ K, f d = 0) :
    Continuous (extendZero (K := K) f) := by
  apply continuous_def.mpr
  intro U hU
  refine ⟨hU.preimage hf, ?_⟩
  intro x hx ha
  have hzero : (0 : ℝ) ∈ U := by
    cases x with
    | inl n => exact hx
    | inr d =>
      change f d ∈ U at hx
      rwa [hK d ha] at hx
  apply mem_of_superset (univ_mem : (univ : Set ℕ) ∈ hyperfilter ℕ)
  exact fun _ _ ↦ hzero

/-- A countable closed cover consists of the base and the remaining singleton points. -/
theorem countablyMetacompact [T1Space D] [CountablyMetacompactSpace D] :
    CountablyMetacompactSpace (UltrafilterCap K) := by
  let C : ℕ → Set (UltrafilterCap K)
    | 0 => range basePt
    | n+1 => {natPt n}
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · rintro (_ | n)
    · exact isClosedEmbedding_basePt.isClosed_range
    · exact isClosed_singleton
  · apply eq_univ_of_forall
    rintro (n | d)
    · exact mem_iUnion.mpr ⟨n+1, rfl⟩
    · exact mem_iUnion.mpr ⟨0,d,rfl⟩
  · rintro (_ | n)
    · exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_basePt (K := K)).toIsEmbedding.toHomeomorph).mp inferInstance
    · change CountablyMetacompactSpace ({natPt n} : Set (UltrafilterCap K))
      infer_instance

end TopologyByExample.UltrafilterCap
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Developments
section _Consolidated_003

/-!
# Developments and discrete closed refinements

A development is a sequence of open covers whose point stars refine every
neighbourhood. A well ordering of any open cover assigns each point to its
first member. The closed points whose development stars lie in that member
form a discrete closed family at each stage; all stages together cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- A sequence of open covers whose point stars refine every neighbourhood. -/
structure Development (X : Type*) [TopologicalSpace X] where
  /-- The open cover at each stage. -/
  cover : ℕ → Set (Set X)
  /-- Every cover member is open. -/
  isOpen : ∀ n U, U ∈ cover n → IsOpen U
  /-- Every stage covers the whole space. -/
  sUnion_eq : ∀ n, ⋃₀ cover n = univ
  /-- At some stage, every cover member containing a point lies in its chosen neighbourhood. -/
  refines : ∀ x U, IsOpen U → x ∈ U → ∃ n, ∀ V ∈ cover n, x ∈ V → V ⊆ U

namespace Development

variable {X : Type*} [TopologicalSpace X] (D : Development X)

/-- A stage of the development covers each point. -/
theorem exists_mem (n : ℕ) (x : X) : ∃ V ∈ D.cover n, x ∈ V :=
  mem_sUnion.1 (D.sUnion_eq n ▸ mem_univ x)

section OrderedCover

variable {ι : Type*} [LinearOrder ι] (U : ι → Set X)

/-- The points first lying in a cover member and having their entire development star inside it. -/
def closedCell (n : ℕ) (i : ι) : Set X :=
  (⋃ j ∈ Iio i, U j)ᶜ ∩ (⋃₀ {V ∈ D.cover n | ¬V ⊆ U i})ᶜ

/-- Membership records both the first-cover and the star conditions. -/
theorem mem_closedCell_iff {n : ℕ} {i : ι} {x : X} :
    x ∈ D.closedCell U n i ↔
      (∀ j < i, x ∉ U j) ∧ ∀ V ∈ D.cover n, x ∈ V → V ⊆ U i := by
  simp only [closedCell, mem_inter_iff, mem_compl_iff, mem_iUnion, mem_Iio, mem_sUnion,
    mem_sep_iff, not_exists, not_and]
  constructor
  · rintro ⟨hfirst, hstar⟩
    exact ⟨hfirst, fun V hV hxV ↦ by_contra fun hsub ↦ hstar V ⟨hV, hsub⟩ hxV⟩
  · rintro ⟨hfirst, hstar⟩
    exact ⟨hfirst, fun V hV hxV ↦ hV.2 (hstar V hV.1 hxV)⟩

/-- Each cell is closed. -/
theorem isClosed_closedCell (hUo : ∀ i, IsOpen (U i)) (n : ℕ) (i : ι) :
    IsClosed (D.closedCell U n i) :=
  (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hUo j).isClosed_compl.inter
    (isOpen_sUnion (s := {V ∈ D.cover n | ¬V ⊆ U i})
      fun V hV ↦ D.isOpen n V hV.1).isClosed_compl

/-- Each closed cell lies in its assigned cover member. -/
theorem closedCell_subset (n : ℕ) (i : ι) : D.closedCell U n i ⊆ U i := by
  intro x hx
  obtain ⟨V, hV, hxV⟩ := D.exists_mem n x
  exact (D.mem_closedCell_iff U).1 hx |>.2 V hV hxV hxV

/-- Each development stage produces a discrete family of closed cells. -/
theorem isDiscreteFamily_closedCell (n : ℕ) : IsDiscreteFamily (D.closedCell U n) := by
  intro x
  obtain ⟨V, hV, hxV⟩ := D.exists_mem n x
  refine ⟨V, D.isOpen n V hV, hxV, ?_⟩
  rintro i j ⟨y, hyV, hyi⟩ ⟨z, hzV, hzj⟩
  have hi := (D.mem_closedCell_iff U).1 hyi
  have hj := (D.mem_closedCell_iff U).1 hzj
  rcases lt_trichotomy i j with hij | hij | hji
  · exact False.elim (hj.1 i hij (hi.2 V hV hyV hzV))
  · exact hij
  · exact False.elim (hi.1 j hji (hj.2 V hV hzV hyV))

variable [WellFoundedLT ι]

/-- All closed stages together cover the space. -/
theorem iUnion_closedCell (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    (⋃ n, ⋃ i, D.closedCell U n i) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨i, hxi, hfirst⟩ := wellFounded_lt.has_min {i | x ∈ U i} (hcover x)
  obtain ⟨n, hn⟩ := D.refines x (U i) (hUo i) hxi
  refine mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨i, (D.mem_closedCell_iff U).2 ?_⟩⟩
  exact ⟨fun j hji hxj ↦ hfirst j hxj hji, hn⟩

end OrderedCover

include D

/-- Every open cover has a countable union of discrete closed families refining it. -/
theorem exists_discrete_closed_refinement {ι : Type*} (U : ι → Set X)
    (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    ∃ F : ℕ → ι → Set X, (∀ n i, IsClosed (F n i)) ∧
      (∀ n, IsDiscreteFamily (F n)) ∧ (∀ n i, F n i ⊆ U i) ∧
      (⋃ n, ⋃ i, F n i) = univ := by
  obtain ⟨horder, hwf⟩ := exists_wellFoundedLT ι
  let := horder
  let := hwf
  exact ⟨D.closedCell U, D.isClosed_closedCell U hUo,
    D.isDiscreteFamily_closedCell U, D.closedCell_subset U, D.iUnion_closedCell U hUo hcover⟩

/-- In a collectionwise-normal space, development refinements can be chosen open and discrete. -/
theorem exists_discrete_open_refinement [CollectionwiseNormalSpace X]
    {ι : Type*} (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ℕ → ι → Set X, (∀ n i, IsOpen (V n i)) ∧
      (∀ n, IsDiscreteFamily (V n)) ∧ (∀ n i, V n i ⊆ U i) ∧
      (⋃ n, ⋃ i, V n i) = univ := by
  obtain ⟨F, hFc, hFd, hFU, hFcover⟩ := D.exists_discrete_closed_refinement U hUo hcover
  choose V hVo hFV hVU hVd using fun n ↦
    CollectionwiseNormalSpace.discrete_open_expansion (F n) U (hFc n) (hFd n) hUo (hFU n)
  refine ⟨V, hVo, hVd, hVU, ?_⟩
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, i, hx⟩ := mem_iUnion₂.1 (hFcover ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨n, i, hFV n i hx⟩

end Development
end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactOpenRefinement
section _Consolidated_004

/-!
# Discrete compact-open neighbourhood refinements

In a zero-dimensional locally compact space, each neighbourhood contains a
compact clopen neighbourhood. Collectionwise normality permits these choices
simultaneously around a discrete family of points while retaining discreteness.
The prescribed open sets can encode finitely many avoidance conditions at each
point of a ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every neighbourhood in a zero-dimensional locally compact space contains
    a compact clopen neighbourhood. -/
theorem exists_compact_isClopen_mem_nhds [ZeroDimensionalSpace X]
    [WeaklyLocallyCompactSpace X] {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ K, IsCompact K ∧ IsClopen K ∧ x ∈ K ∧ K ⊆ U := by
  obtain ⟨C, hCc, hCx⟩ := exists_compact_mem_nhds x
  obtain ⟨K, hK, hKU⟩ := (nhds_basis_isClopen x).mem_iff.1 (inter_mem hCx hU)
  exact ⟨K, hCc.of_isClosed_subset hK.1.isClosed (hKU.trans inter_subset_left),
    hK.1, hK.2, hKU.trans inter_subset_right⟩

/-- Compact clopen neighbourhoods form a neighbourhood basis. -/
theorem nhds_basis_compact_isClopen [ZeroDimensionalSpace X]
    [WeaklyLocallyCompactSpace X] (x : X) :
    (𝓝 x).HasBasis (fun K : Set X ↦ IsCompact K ∧ IsClopen K ∧ x ∈ K) id := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨K, hKc, hKo, hxK, hKU⟩ := exists_compact_isClopen_mem_nhds hU
    exact ⟨K, ⟨hKc, hKo, hxK⟩, hKU⟩
  · rintro ⟨K, ⟨_, hKo, hxK⟩, hKU⟩
    exact mem_of_superset (hKo.isOpen.mem_nhds hxK) hKU

/-- Discrete points admit a discrete compact clopen expansion inside prescribed open sets. -/
theorem discrete_compact_isClopen_expansion [CollectionwiseNormalSpace X]
    [T1Space X] [ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X]
    {ι : Type*} (p : ι → X) (hp : IsDiscreteFamily (fun i ↦ {p i}))
    (O : ι → Set X) (hOo : ∀ i, IsOpen (O i)) (hpO : ∀ i, p i ∈ O i) :
    ∃ K : ι → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, IsClopen (K i)) ∧
      (∀ i, p i ∈ K i) ∧ (∀ i, K i ⊆ O i) ∧ IsDiscreteFamily K := by
  obtain ⟨W, hWo, hpW, hWO, hW⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    (fun i ↦ {p i}) O (fun _ ↦ isClosed_singleton) hp hOo
    (fun i ↦ singleton_subset_iff.2 (hpO i))
  choose K hKc hKo hpK hKW using fun i ↦
    exists_compact_isClopen_mem_nhds ((hWo i).mem_nhds (hpW i rfl))
  exact ⟨K, hKc, hKo, hpK, fun i ↦ (hKW i).trans (hWO i), hW.mono hKW⟩

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DowkerCompactProduct
section _Consolidated_005

/-!
# Normal products with compact second-countable spaces

Finite unions of a countable basis separate the two closed fibres. Countable
paracompactness supplies a locally finite refinement on the first factor, and
Mathlib's shrinking lemma supplies an open shrinking. Products of those shrunken
sets with the selected fibre neighbourhoods give a separation in the product.

The argument follows Willard, *General Topology*, Theorem 21.4, using a single
chosen finite basis union for each refinement member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable family of fibre neighbourhoods separates closed subsets of a
product when the first factor is normal and countably paracompact, and the second
factor is compact. The closure condition on the fibre neighbourhood is essential. -/
theorem exists_open_closure_subset_prod_of_countable_fibres
    [NormalSpace X] [CountablyParacompactSpace X] [CompactSpace Y]
    {A B : Set (X × Y)} (hA : IsClosed A) (hB : IsClosed B)
    {ι : Type*} [Countable ι] (H : ι → Set Y) (hHo : ∀ i, IsOpen (H i))
    (hcover : ∀ x : X, ∃ i, (∀ y, (x, y) ∈ A → y ∈ H i) ∧
      (∀ y, (x, y) ∈ B → y ∉ closure (H i))) :
    ∃ W : Set (X × Y), IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ := by
  classical
  let U : ι → Set X := fun i ↦
    (Prod.fst '' (A ∩ (univ ×ˢ (H i)ᶜ)))ᶜ ∩
      (Prod.fst '' (B ∩ (univ ×ˢ closure (H i))))ᶜ
  have hUo : ∀ i, IsOpen (U i) := fun i ↦
    (isClosedMap_fst_of_compactSpace _
      (hA.inter (isClosed_univ.prod (hHo i).isClosed_compl))).isOpen_compl.inter
    (isClosedMap_fst_of_compactSpace _
      (hB.inter (isClosed_univ.prod isClosed_closure))).isOpen_compl
  have hUcover : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hiA, hiB⟩ := hcover x
    refine mem_sUnion.2 ⟨U i, mem_range_self i, ?_, ?_⟩
    · rintro ⟨⟨a, b⟩, ⟨hab, -, hb⟩, hax⟩
      dsimp at hax
      subst a
      exact hb (hiA b hab)
    · rintro ⟨⟨a, b⟩, ⟨hab, -, hb⟩, hax⟩
      dsimp at hax
      subst a
      exact hiB b hab hb
  obtain ⟨V, hVo, hVcover, hVlf, hVU⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement (range U) (countable_range U)
      (forall_mem_range.2 hUo) hUcover
  have hselect : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose index hindex using hselect
  have hVcov : ⋃ v : V, (v : Set X) = univ := by
    simpa only [sUnion_eq_iUnion] using hVcover
  obtain ⟨w, hwcover, hwo, hwc⟩ := exists_iUnion_eq_closure_subset
    (fun v : V ↦ hVo v v.property) hVlf.point_finite hVcov
  have hwlf : LocallyFinite w := hVlf.subset fun v ↦ subset_closure.trans (hwc v)
  let W : Set (X × Y) := ⋃ v : V, w v ×ˢ H (index v)
  refine ⟨W, isOpen_iUnion fun v ↦ (hwo v).prod (hHo (index v)), ?_, ?_⟩
  · intro p hp
    obtain ⟨v, hv⟩ := mem_iUnion.1 (hwcover.symm ▸ mem_univ p.1)
    have hxU := hindex v (hwc v (subset_closure hv))
    have hyH : p.2 ∈ H (index v) := by
      by_contra hy
      exact hxU.1 ⟨p, ⟨hp, mem_univ _, hy⟩, rfl⟩
    exact mem_iUnion.2 ⟨v, hv, hyH⟩
  · intro p hp hpB
    rw [show W = ⋃ v : V, w v ×ˢ H (index v) from rfl,
      (hwlf.prod_right (fun v ↦ H (index v))).closure_iUnion] at hp
    obtain ⟨v, hv⟩ := mem_iUnion.1 hp
    rw [closure_prod_eq] at hv
    have hxU := hindex v (hwc v hv.1)
    exact hxU.2 ⟨p, ⟨hpB, mem_univ _, hv.2⟩, rfl⟩

/-- Finite unions from a countable basis separate any two disjoint closed fibres
in a compact regular second-countable space. -/
theorem exists_finite_basis_fibre_separator [CompactSpace Y] [RegularSpace Y]
    [SecondCountableTopology Y] {A B : Set (X × Y)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) (x : X) :
    ∃ s : Finset (countableBasis Y),
      (∀ y, (x, y) ∈ A → y ∈ ⋃ b ∈ s, (b : Set Y)) ∧
      (∀ y, (x, y) ∈ B → y ∉ closure (⋃ b ∈ s, (b : Set Y))) := by
  classical
  let C : Set Y := (fun y : Y ↦ (x, y)) ⁻¹' A
  let D : Set Y := (fun y : Y ↦ (x, y)) ⁻¹' B
  have hC : IsClosed C := hA.preimage (continuous_const.prodMk continuous_id)
  have hD : IsClosed D := hB.preimage (continuous_const.prodMk continuous_id)
  have hbasis : ∀ y : C, ∃ b : countableBasis Y,
      (y : Y) ∈ (b : Set Y) ∧ closure (b : Set Y) ⊆ Dᶜ := by
    intro y
    have hyD : (y : Y) ∉ D := fun h ↦ disjoint_left.1 hAB y.property h
    obtain ⟨b, hb, hyb, hbc⟩ := (isBasis_countableBasis Y).exists_closure_subset
      (hD.isOpen_compl.mem_nhds hyD)
    exact ⟨⟨b, hb⟩, hyb, hbc⟩
  choose b hyb hbc using hbasis
  obtain ⟨t, ht⟩ := hC.isCompact.elim_finite_subcover (fun y : C ↦ (b y : Set Y))
    (fun y ↦ isOpen_of_mem_countableBasis (b y).property)
    (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyb ⟨y, hy⟩⟩)
  refine ⟨t.image b, ?_, ?_⟩
  · intro y hy
    obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨b a, Finset.mem_image.2 ⟨a, ha, rfl⟩, hya⟩
  · intro y hy hycl
    rw [Finset.closure_biUnion] at hycl
    obtain ⟨v, hv, hyv⟩ := mem_iUnion₂.1 hycl
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hv
    exact hbc a hyv hy

/-- The product of a normal countably paracompact space with a compact regular
second-countable space is normal. In particular this applies to compact metric spaces. -/
theorem normalSpace_prod_of_countablyParacompactSpace [NormalSpace X]
    [CountablyParacompactSpace X] [CompactSpace Y] [RegularSpace Y]
    [SecondCountableTopology Y] : NormalSpace (X × Y) := by
  classical
  constructor
  intro A B hA hB hAB
  obtain ⟨W, hWo, hAW, hWB⟩ := exists_open_closure_subset_prod_of_countable_fibres hA hB
    (fun s : Finset (countableBasis Y) ↦ ⋃ b ∈ s, (b : Set Y))
    (fun s ↦ isOpen_biUnion fun b _ ↦ isOpen_of_mem_countableBasis b.property)
    (exists_finite_basis_fibre_separator hA hB hAB)
  refine ⟨W, (closure W)ᶜ, hWo, isClosed_closure.isOpen_compl, hAW, ?_, ?_⟩
  · intro p hp hpW
    exact hWB hpW hp
  · exact disjoint_compl_right.mono_left subset_closure

/-- **Dowker's characterization.** For a normal space, countable paracompactness
is equivalent to normality of its product with the unit interval. -/
theorem countablyParacompactSpace_iff_normalSpace_prod_unitInterval
    [NormalSpace X] : CountablyParacompactSpace X ↔ NormalSpace (X × unitInterval) := by
  constructor
  · intro h
    let := h
    exact normalSpace_prod_of_countablyParacompactSpace
  · intro h
    let := h
    exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExactCardinalityTransfers
section _Consolidated_006

/-!
# Exact continuum cardinality under finite constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.ExactCardinalityTransfers
universe u v
variable {X : Type u} {Y : Type v}

/-- Adding a set of size at most continuum to a continuum-sized set preserves its size. -/
theorem sum_left (hX : CardinalityContinuum X) (hY : #Y ≤ 𝔠) :
    CardinalityContinuum (X ⊕ Y) := by
  unfold CardinalityContinuum at *
  rw [mk_sum, hX, lift_continuum]
  exact add_eq_left aleph0_le_continuum (by simpa only [lift_continuum] using lift_le.2 hY)

/-- Multiplying by a nonempty set of size at most continuum preserves continuum size. -/
theorem prod_left [Nonempty Y] (hX : CardinalityContinuum X) (hY : #Y ≤ 𝔠) :
    CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum at *
  rw [mk_prod, hX, lift_continuum]
  exact mul_eq_left aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_le.2 hY) (by simp [mk_ne_zero Y])

/-- Sums of two continuum-sized sets have continuum size. -/
theorem sum (hX : CardinalityContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := sum_left hX hY.le

/-- Products of two continuum-sized sets have continuum size. -/
theorem prod (hX : CardinalityContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum at *
  rw [mk_prod, hX, hY, lift_continuum, lift_continuum,
    mul_eq_self aleph0_le_continuum]

/-- A smaller summand does not change continuum size. -/
theorem sum_left_less (hX : CardinalityContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := sum_left hX hY.le

/-- A smaller summand does not change continuum size. -/
theorem sum_right_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := by
  unfold CardinalityContinuum
  rw [mk_congr (Equiv.sumComm X Y)]
  exact sum_left_less hY hX

/-- A nonempty smaller factor does not change continuum size. -/
theorem prod_left_less [Nonempty Y] (hX : CardinalityContinuum X)
    (hY : CardinalityLessThanContinuum Y) : CardinalityContinuum (X × Y) := prod_left hX hY.le

/-- A nonempty smaller factor does not change continuum size. -/
theorem prod_right_less [Nonempty X] (hX : CardinalityLessThanContinuum X)
    (hY : CardinalityContinuum Y) : CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum
  rw [mk_congr (Equiv.prodComm X Y)]
  exact prod_left_less hY hX

/-- A finite sum of sets smaller than continuum remains smaller than continuum. -/
theorem sum_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityLessThanContinuum (X ⊕ Y) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_sum]
  exact add_lt_of_lt aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_lt.2 hX)
    (by simpa only [lift_continuum] using lift_lt.2 hY)

/-- A finite product of sets smaller than continuum remains smaller than continuum. -/
theorem prod_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityLessThanContinuum (X × Y) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_prod]
  exact mul_lt_of_lt aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_lt.2 hX)
    (by simpa only [lift_continuum] using lift_lt.2 hY)

/-- Adding one point preserves continuum cardinality. -/
theorem option (hX : CardinalityContinuum X) : CardinalityContinuum (Option X) := by
  unfold CardinalityContinuum at *
  rw [mk_option, hX]
  exact add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

/-- Adding one point preserves cardinality smaller than continuum. -/
theorem option_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (Option X) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_option]
  exact add_lt_of_lt aleph0_le_continuum hX (one_lt_aleph0.trans aleph0_lt_continuum)

/-- An open extension preserves continuum cardinality. -/
theorem openExtension (hX : CardinalityContinuum X) :
    CardinalityContinuum (OpenExtension X) := option hX

/-- A closed extension preserves continuum cardinality. -/
theorem closedExtension (hX : CardinalityContinuum X) :
    CardinalityContinuum (ClosedExtension X) := option hX

/-- A one-point compactification preserves continuum cardinality. -/
theorem onePoint (hX : CardinalityContinuum X) :
    CardinalityContinuum (OnePoint X) := option hX

/-- An open extension preserves cardinality smaller than continuum. -/
theorem openExtension_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (OpenExtension X) := option_less hX

/-- A closed extension preserves cardinality smaller than continuum. -/
theorem closedExtension_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (ClosedExtension X) := option_less hX

/-- A one-point compactification preserves cardinality smaller than continuum. -/
theorem onePoint_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (OnePoint X) := option_less hX

end TopologyByExample.ExactCardinalityTransfers
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.IsolatedPointHomeoGroups
section _Consolidated_007

/-!
# Compact-open inversion and permutations of isolated points

Any permutation of finitely many isolated points of a `T₁` space, extended by the identity, is a
homeomorphism. Such permutations already break continuity of inversion in the compact-open
topology on the homeomorphism group as soon as isolated points can be found arbitrarily close to
two distinct points but outside any prescribed compact set.

Let `x` be a limit of isolated points lying in a compact set `K₀`, and let `x'` be a second point
outside `K₀`, with disjoint neighbourhoods `W₀ ⊇ K₀` and `U' ∋ x'`. The inverse test is
"`h⁻¹` maps `K₀` into `W₀`". Any compact-open neighbourhood of the identity only checks a compact
set `K` and closeness at `x`; the three-cycle `c ↦ d ↦ b ↦ c`, with `c ∈ K₀` an isolated point
near `x`, `d` an isolated point near `x` outside `K ∪ K₀`, and `b ∈ U'` an isolated point outside
`K`, passes those checks, but its inverse sends `c` to `b ∉ W₀`.

* `TopologyByExample.HomeoGroups.isolatedSwap`: the transposition of two isolated points.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape`: the general
  criterion described above.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_of_ne`: a
  first-countable Hausdorff space with a dense set of isolated points and two distinct points
  without compact neighbourhoods.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`:
  a second-countable Hausdorff space with a dense set of isolated points that is not
  `σ`-compact.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

section Swap

variable [T1Space X] [DecidableEq X]

/-- The transposition of two isolated points of a `T₁` space is continuous. -/
theorem continuous_swap_of_isOpen_singleton {p q : X} (hp : IsOpen ({p} : Set X))
    (hq : IsOpen ({q} : Set X)) : Continuous (Equiv.swap p q) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z = p ∨ z = q
  · have hzo : IsOpen ({z} : Set X) := by rcases hz with rfl | rfl <;> assumption
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure z).mp hzo]
    exact tendsto_pure_nhds _ _
  · simp only [not_or] at hz
    have hn : ({p, q} : Set X)ᶜ ∈ 𝓝 z :=
      ((Set.toFinite _).isClosed).isOpen_compl.mem_nhds (by simp [hz.1, hz.2])
    refine continuousAt_id.congr (mem_of_superset hn fun w hw ↦ ?_)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hw
    exact (Equiv.swap_apply_of_ne_of_ne hw.1 hw.2).symm

/-- The transposition of two isolated points of a `T₁` space, as a homeomorphism. -/
noncomputable def isolatedSwap {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X)) :
    X ≃ₜ X where
  toEquiv := Equiv.swap p q
  continuous_toFun := continuous_swap_of_isOpen_singleton hp hq
  continuous_invFun := by
    simpa [Equiv.symm_swap] using continuous_swap_of_isOpen_singleton hp hq

@[simp]
theorem isolatedSwap_apply {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X))
    (z : X) : isolatedSwap hp hq z = Equiv.swap p q z :=
  rfl

end Swap

variable [T2Space X]

/-- Inversion is not continuous for the compact-open topology on the homeomorphism group if
there are a compact set `K₀`, a point `x ∈ K₀` in the closure of the isolated points of `K₀`, and
a point `x' ∉ K₀`, such that near `x` and near `x'` there are isolated points outside any given
compact set. -/
theorem not_compactOpenHomeoGroup_of_isolated_escape {K₀ : Set X} (hK₀ : IsCompact K₀) {x x' : X}
    (hxK : x ∈ closure (K₀ ∩ {z | IsOpen ({z} : Set X)})) (hx'K : x' ∉ K₀)
    (esc : ∀ y ∈ ({x, x'} : Set X), ∀ V L : Set X, IsOpen V → y ∈ V → IsCompact L →
      ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L) :
    ¬ CompactOpenHomeoGroup X := by
  classical
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨W₀, U', hW₀, hU', hKW, hxU, hd⟩ :=
    SeparatedNhds.of_isCompact_isCompact hK₀ isCompact_singleton
      (disjoint_singleton_right.mpr hx'K)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ W₀}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hW₀).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' B := by
    exact fun z hz ↦ hKW hz
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨c, hcV, hcK₀, hc⟩ := mem_closure_iff.mp hxK V hV hxV
  obtain ⟨d, hd₁, hdV, hdL⟩ := esc x (by simp) V (K ∪ K₀) hV hxV (hK.union hK₀)
  obtain ⟨b, hb₁, hbU, hbL⟩ := esc x' (by simp) U' (insert d K) hU' (hxU rfl) (hK.insert d)
  simp only [mem_union, not_or] at hdL
  simp only [mem_insert_iff, not_or] at hbL
  have hbW : b ∉ W₀ := fun hb ↦ disjoint_left.mp hd hb hbU
  have hbc : b ≠ c := fun hbc ↦ hbW (hKW (hbc ▸ hcK₀))
  have hdc : d ≠ c := fun hdc ↦ hdL.2 (hdc ▸ hcK₀)
  let g : X ≃ₜ X := (isolatedSwap hb₁ hd₁).trans (isolatedSwap hc hd₁)
  have hgc : g c = d := by
    simp [g, Equiv.swap_apply_of_ne_of_ne hbc.symm hdc.symm]
  have hgy : ∀ y, y ≠ b → y ≠ d → y ≠ c → g y = y := by
    intro y hyb hyd hyc
    simp [g, Equiv.swap_apply_of_ne_of_ne hyb hyd, Equiv.swap_apply_of_ne_of_ne hyc hyd]
  have hgb : g.symm c = b := by
    rw [Homeomorph.symm_apply_eq]
    simp [g]
  have hp : g ∈ Homeomorph.symm ⁻¹' B := by
    rw [← he]
    apply test
    intro y hy
    by_cases hyc : y = c
    · subst hyc
      exact Or.inr ⟨hcV, hgc ▸ hdV⟩
    · exact Or.inl (hgy y (fun h ↦ hbL.2 (h ▸ hy)) (fun h ↦ hdL.1 (h ▸ hy)) hyc)
  exact hbW (hgb ▸ (show MapsTo g.symm K₀ W₀ from hp) hcK₀)

/-- In a Hausdorff space with a dense set of isolated points, a point without a compact
neighbourhood has isolated points arbitrarily close to it outside any compact set. -/
theorem exists_isolated_mem_not_mem_of_dense_isolated
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {y : X}
    (hy : ∀ K : Set X, IsCompact K → K ∉ 𝓝 y) {V L : Set X} (hV : IsOpen V) (hyV : y ∈ V)
    (hL : IsCompact L) : ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L := by
  have hne : (V \ L).Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
    exact hy L hL (mem_of_superset (hV.mem_nhds hyV) hn)
  obtain ⟨d, ⟨hdV, hdL⟩, hd⟩ := hdense.inter_open_nonempty _ (hV.sdiff hL.isClosed) hne
  exact ⟨d, hd, hdV, hdL⟩

/-- A first-countable Hausdorff space with a dense set of isolated points and two distinct points
without compact neighbourhoods does not have a topological homeomorphism group in the compact-open
topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_of_ne [FirstCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {x x' : X} (hxx' : x ≠ x')
    (hx : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x) (hx' : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x') :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.mp (hdense.closure_eq ▸ mem_univ x)
  have hiso : ∀ y : X, (∀ K : Set X, IsCompact K → K ∉ 𝓝 y) → ¬ IsOpen ({y} : Set X) :=
    fun y hy ho ↦ hy {y} isCompact_singleton (ho.mem_nhds rfl)
  refine not_compactOpenHomeoGroup_of_isolated_escape (K₀ := insert x (range a))
    hlim.isCompact_insert_range (x := x) (x' := x') ?_ ?_ ?_
  · refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ⟨?_, ha n⟩)
    exact mem_insert_of_mem _ (mem_range_self n)
  · rintro (h | ⟨n, hn⟩)
    · exact hxx' h.symm
    · exact hiso x' hx' (hn ▸ ha n)
  · rintro y hy V L hV hyV hL
    rcases hy with rfl | rfl
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx hV hyV hL
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx' hV hyV hL

omit [T2Space X] in
/-- In a second-countable space that is not `σ`-compact, every finite set misses a point
without a compact neighbourhood. -/
theorem exists_not_mem_nhds_compact_of_not_sigmaCompact [SecondCountableTopology X]
    (hσ : ¬ SigmaCompactSpace X) {s : Set X} (hs : s.Finite) :
    ∃ y ∉ s, ∀ K : Set X, IsCompact K → K ∉ 𝓝 y := by
  by_contra! hc
  choose K hK hKy using hc
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable
    (fun y : ↥(sᶜ : Set X) ↦ interior (K y.val y.property)) (fun _ ↦ isOpen_interior)
  apply hσ
  rw [← isSigmaCompact_univ_iff]
  have hcov : univ ⊆ (⋃ y ∈ T, K y.val y.property) ∪ ⋃ z ∈ s, {z} := by
    intro z _
    by_cases hz : z ∈ s
    · exact Or.inr (mem_biUnion hz rfl)
    · have hm : z ∈ ⋃ y : ↥(sᶜ : Set X), interior (K y.val y.property) :=
        mem_iUnion.mpr ⟨⟨z, hz⟩, mem_interior_iff_mem_nhds.mpr (hKy z hz)⟩
      rw [← hTU] at hm
      obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hm
      exact Or.inl (mem_biUnion hy (interior_subset hzy))
  rw [univ_subset_iff.mp hcov |>.symm]
  rw [union_eq_iUnion]
  refine isSigmaCompact_iUnion _ fun i ↦ ?_
  cases i
  · exact isSigmaCompact_biUnion hs.countable fun _ _ ↦ isCompact_singleton.isSigmaCompact
  · exact isSigmaCompact_biUnion hT fun y _ ↦ (hK y.val y.property).isSigmaCompact

/-- A second-countable Hausdorff space with a dense set of isolated points that is not
`σ`-compact does not have a topological homeomorphism group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact [SecondCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) (hσ : ¬ SigmaCompactSpace X) :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨x, -, hx⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ finite_empty
  obtain ⟨x', hx's, hx'⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ (finite_singleton x)
  exact not_compactOpenHomeoGroup_of_dense_isolated_of_ne hdense (Ne.symm hx's) hx hx'

end TopologyByExample.HomeoGroups
end

end _Consolidated_007
