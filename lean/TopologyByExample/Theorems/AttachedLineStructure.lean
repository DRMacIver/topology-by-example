/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineParacompact
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CutPointExamples
import TopologyByExample.Theorems.CompactMultiplierD
import TopologyByExample.Theorems.ArcPathTools
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Open lines and convergence to the zero section

Punctured lines form a dense open sum of Baire spaces. At a nonisolated
attachment point the other punctured lines approach the point, but no
single sequence from them can converge to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem off_zero {U : Set ℝ} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ t ∈ U, t ≠ 0 := by
  by_contra! h
  obtain ⟨x, hx⟩ := hn
  have he : U = {0} := eq_singleton_iff_unique_mem.mpr ⟨h x hx ▸ hx, h⟩
  rw [he] at hu
  exact not_isOpen_singleton _ hu

/-- Dense subsets have dense trace on each line, including at its attachment. -/
theorem dense_trace {S : Set (AttachedLines X)} (hs : Dense S) (x : X) :
    Dense (line x ⁻¹' S) := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨t, ht, hne⟩ := off_zero hu hn
  have ho := (open_punctured x).inter (hu.preimage continuous_height)
  obtain ⟨⟨y, s⟩, ⟨⟨he, _⟩, hsu⟩, hss⟩ :=
    (dense_iff_inter_open.mp hs) _ ho ⟨line x t, ⟨rfl, hne⟩, ht⟩
  change y = x at he
  subst y
  exact ⟨s, hsu, hss⟩

/-- The attached space is Baire for every base. -/
theorem baireSpace : BaireSpace (AttachedLines X) := by
  constructor
  intro U ho hd
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨⟨x, t⟩, ht⟩
  have h := dense_iInter_of_isOpen (fun n ↦ (ho n).preimage (continuous_line x))
    (fun n ↦ dense_trace (hd n) x)
  obtain ⟨s, hs, hsu⟩ := (dense_iff_inter_open.mp h) _ (hv.preimage (continuous_line x)) ⟨t, ht⟩
  exact ⟨line x s, hs, mem_iInter.mpr (fun n ↦ mem_iInter.mp hsu n)⟩

/-- Increase the height by one and put the result on a fixed line. -/
theorem not_fixedPointProperty [Nonempty X] : ¬FixedPointProperty (AttachedLines X) := by
  intro h
  let x := Classical.arbitrary X
  obtain ⟨p, he⟩ := h.out (fun p ↦ line x (p.height + 1))
    ((continuous_line x).comp (continuous_height.add continuous_const))
  have hne : p.height + 1 = p.height := congrArg height he
  linarith

/-- A countable dispersion set must meet each line. -/
theorem not_dispersion [Uncountable X] : ¬HasCountableDispersionSet (AttachedLines X) := by
  intro h
  obtain ⟨D, hd, he⟩ := h.exists_set
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ ((hd.image base).mono h))
  have hsub : range (line x) ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ ht
    exact hx ⟨line x t, ht, rfl⟩
  have hu := he _ hsub (isPreconnected_range (continuous_line x))
  exact zero_ne_one (show (0 : ℝ) = 1 from congrArg height
    (hu (mem_range_self 0) (mem_range_self 1)))

/-- The punctured lines form a pairwise disjoint open family. -/
theorem not_ccc [Uncountable X] :
    ¬∀ S : Set (Set (AttachedLines X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let U (x : X) := {p : AttachedLines X | p.base = x ∧ p.height ≠ 0}
  have hm (x : X) : line x 1 ∈ U x := ⟨rfl, one_ne_zero⟩
  have hi : Function.Injective U := fun x y he ↦ (show line x 1 ∈ U y from he ▸ hm x).1
  apply not_countable_univ (α := X)
  apply countable_of_injective_of_countable_image hi.injOn
  rw [image_univ]
  refine h _ (by rintro _ ⟨x, rfl⟩; exact ⟨open_punctured _, _, hm x⟩) ?_
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
  exact disjoint_left.mpr fun _ ha hb ↦ hxy (congrArg U (ha.1.symm.trans hb.1))

/-- A set off the zero section with closed trace on each line is closed. -/
theorem closed_off {S : Set (AttachedLines X)} (h : ∀ x, zeroSection x ∉ S)
    (hc : ∀ x, IsClosed (line x ⁻¹' S)) : IsClosed S := by
  apply isOpen_compl_iff.mp
  refine open_iff.mpr ⟨?_, fun x ↦ (hc x).isOpen_compl⟩
  rw [eq_univ_of_forall (show ∀ x, x ∈ zeroSection ⁻¹' Sᶜ from h)]
  exact isOpen_univ

/-- Height one gives a closed discrete copy of the underlying set of the base. -/
theorem largeClosedDiscrete (X : Type*) [TopologicalSpace X] :
    ∃ S : Set (AttachedLines X), IsClosed S ∧ IsDiscrete S ∧ #S = #X := by
  let f (x : X) := line x 1
  have hi : Function.Injective f := fun _ _ h ↦ congrArg base h
  have hd (p) (hp : p ∈ range f) : p.height = 1 := by
    obtain ⟨x, rfl⟩ := hp
    rfl
  have h : IsClosed (range f) ∧ IsDiscrete (range f) := by
    apply VanDouwenDSpace.closedDiscrete_of_subsets
    intro T ht
    have hsub (x : X) : line x ⁻¹' T ⊆ {1} := fun t he ↦ hd (line x t) (ht he)
    exact closed_off (fun _ hy ↦ zero_ne_one (hd _ (ht hy))) fun x ↦
      ((finite_singleton _).subset (hsub x)).isClosed
  exact ⟨_, h.1, h.2, mk_range_eq _ hi⟩

/-- A compact interval away from a root has nonempty interior in the whole space. -/
theorem not_nowhereLocallyCompact [Nonempty X] : ¬NowhereLocallyCompactSpace (AttachedLines X) := by
  intro h
  let x := Classical.arbitrary X
  have ho := (open_punctured x).inter
    ((isOpen_Ioo (a := (1 : ℝ)) (b := 3)).preimage continuous_height)
  apply nowhereLocallyCompactSpace_iff_no_compact_nhds.mp h (line x 2)
  refine ⟨line x '' Icc 1 3, Filter.mem_of_superset (ho.mem_nhds ?_) ?_,
    isCompact_Icc.image (continuous_line x)⟩
  · exact ⟨⟨rfl, by change (2 : ℝ) ≠ 0; norm_num⟩,
      by change (2 : ℝ) ∈ Ioo 1 3; norm_num⟩
  rintro ⟨y, t⟩ ⟨⟨he, _⟩, ht⟩
  change y = x at he
  subst y
  exact ⟨t, Ioo_subset_Icc_self ht, rfl⟩

/-- A compact neighbourhood meets the zero section in a neighbourhood with finitely many roots. -/
theorem discrete_of_weaklyLocallyCompact [T1Space X]
    [WeaklyLocallyCompactSpace (AttachedLines X)] : DiscreteTopology X := by
  classical
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨K, hk, hkn⟩ := exists_compact_mem_nhds (zeroSection x)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hkn
  let V := zeroSection ⁻¹' U
  have hw (y : X) (hy : y ∈ V) : ∃ t ∈ line y ⁻¹' U, t ≠ 0 :=
    off_zero (ho.preimage (continuous_line y)) ⟨0, hy⟩
  choose! f hf hne using hw
  let S := {p : AttachedLines X | p.base ∈ V ∧ p.height = f p.base}
  have hs : IsClosed S ∧ IsDiscrete S := by
    refine VanDouwenDSpace.closedDiscrete_of_subsets fun T ht ↦ closed_off ?_ ?_
    · exact fun y h ↦ hne y (ht h).1 (ht h).2.symm
    intro y
    have hsub : line y ⁻¹' T ⊆ {f y} := fun t h ↦ (ht h).2
    exact ((finite_singleton _).subset hsub).isClosed
  have hsub : S ⊆ K := by
    rintro ⟨y, t⟩ ⟨hy, he⟩
    change t = f y at he
    subst t
    exact hu (hf y hy)
  have hfin := (hk.of_isClosed_subset hs.1 hsub).finite hs.2
  apply isOpen_singleton_of_finite_mem_nhds x
    ((ho.preimage continuous_zeroSection).mem_nhds hx)
  exact (hfin.image base).subset fun y hy ↦ ⟨line y (f y), ⟨hy, rfl⟩, rfl⟩

/-- Test components on all the pieces. In the reverse direction use the retraction. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (AttachedLines X) ↔ LocallyConnectedSpace X := by
  constructor
  · intro h
    exact (IsQuotientMap.of_inverse continuous_zeroSection continuous_base
      (fun _ ↦ rfl)).isCoinducing.locallyConnectedSpace
  intro h
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U hu p _ ↦ ?_
  apply open_iff.mpr
  constructor
  · rw [continuous_zeroSection.continuousOn.preimage_connectedComponentIn]
    exact isOpen_biUnion fun x _ ↦ (hu.preimage continuous_zeroSection).connectedComponentIn
  intro y
  rw [(continuous_line y).continuousOn.preimage_connectedComponentIn]
  exact isOpen_biUnion fun t _ ↦ (hu.preimage (continuous_line y)).connectedComponentIn

/-- Travel along the two end lines and between their roots on the zero section. -/
theorem injectivelyPathConnected [InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (AttachedLines X) := by
  apply injectivelyPathConnectedSpace_of_section base zeroSection continuous_zeroSection
    (fun _ ↦ rfl)
  rintro ⟨x, s⟩ ⟨y, t⟩ he hne
  change x = y at he
  subst y
  have hst : s ≠ t := fun h ↦ hne (congrArg (line x) h)
  exact ⟨(Path.segment s t).map (continuous_line x),
    fun _ _ h ↦ Path.segment_injective_of_ne hst (congrArg height h), fun _ ↦ rfl⟩

/-- The off-section points on all other lines accumulate at a nonisolated point. -/
theorem discrete_of_frechet [T1Space X] [FrechetUrysohnSpace (AttachedLines X)] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  let S := {p : AttachedLines X | p.base ≠ x ∧ p.height ≠ 0}
  have hcl : zeroSection x ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U hu hxu
    obtain ⟨y, hy, hne⟩ : ∃ y, zeroSection y ∈ U ∧ y ≠ x := by
      by_contra! hh
      have he : zeroSection ⁻¹' U = {x} := eq_singleton_iff_unique_mem.mpr ⟨hxu, hh⟩
      exact hx (he ▸ hu.preimage continuous_zeroSection)
    obtain ⟨t, ht, hzero⟩ := off_zero (hu.preimage (continuous_line y)) ⟨0, hy⟩
    exact ⟨line y t, ht, hne, hzero⟩
  obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hcl
  have hc : IsClosed (range s) := by
    refine closed_off (fun y ↦ ?_) (fun y ↦ ?_)
    · rintro ⟨n, hn⟩
      exact (hs n).2 (congrArg height hn)
    have hev : ∀ᶠ n in atTop, (s n).base ≠ y := by
      by_cases hy : x = y
      · exact Eventually.of_forall fun n h ↦ (hs n).1 (h.trans hy.symm)
      exact ((continuous_base.tendsto _).comp ht).eventually
        (isClosed_singleton.isOpen_compl.eventually_mem hy)
    obtain ⟨N, hn⟩ := eventually_atTop.1 hev
    apply Set.Finite.isClosed
    apply ((finite_Iio N).image (height ∘ s)).subset
    rintro t ⟨n, he⟩
    exact ⟨n, lt_of_not_ge (fun h ↦ hn n h (congrArg base he)), congrArg height he⟩
  obtain ⟨n, hn⟩ := hc.mem_of_tendsto ht (Eventually.of_forall (fun n ↦ mem_range_self n))
  exact (hs n).2 (congrArg height hn)

end TopologyByExample.AttachedLines
