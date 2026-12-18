/-
Copyright (c) 2026 The Formal Conjectures Authors, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Formal Conjectures Authors, David R. MacIver
-/
module

import all TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.MengerTree
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SparseTwin091

/-!
# `TopologyByExample.Theorems.LeafBundle005`

Sparse DAG bundle of 17 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ChartedParacompact
section _Consolidated_001

/-!
# Hereditary paracompactness of charted spaces

Adapted from OpenAI's OAI.Topology.Foundations.ChartedSpaceParacompact
(see LICENSING.md). We weaken compactness to σ-compactness and use the
open-subspace criterion to cover arbitrary subspaces.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- A σ-compact Hausdorff space charted over a locally compact second-countable
model is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_chartedSpace (H M : Type*)
    [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    [SecondCountableTopology H] [LocallyCompactSpace H] [SigmaCompactSpace M] [T2Space M] :
    HereditarilyParacompactSpace M := by
  apply hereditarilyParacompactSpace_iff_open_paracompact.mpr
  intro U hU
  let : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact H M
  let : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace H M
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  let : SigmaCompactSpace U := inferInstance
  infer_instance

end TopologyByExample.CompactHausdorff

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactStrongTransitivity
section _Consolidated_002

/-!
# Strong two-homogeneity in compact connected spaces

Order points by separation from a fixed point. Compactness bounds each chain, and a
maximal point has preconnected complement. In a strongly locally homogeneous Hausdorff
space this lets us move the second point of a pair while keeping the first fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

/-- In a nontrivial compact preconnected space there is a point other than any prescribed
point whose removal leaves a preconnected space. -/
theorem exists_ne_preconnected_compl [CompactSpace X] [Nontrivial X] (a : X) :
    ∃ x : X, x ≠ a ∧ IsPreconnected ({x}ᶜ : Set X) := by
  let C (x : X) := connectedComponentIn ({x}ᶜ : Set X) a
  let R (x y : X) := y ∉ C x
  have refl (x : X) : R x x := fun h ↦ connectedComponentIn_subset _ _ h rfl
  have bot (x : X) : R a x := by
    simp [R, C, connectedComponentIn_eq_empty (show a ∉ ({a}ᶜ : Set X) by simp)]
  -- Beyond y, even the closure of the upper cone avoids the component of a at x.
  have step {x y : X} (hxy : R x y) (hne : x ≠ y) :
      closure (C y)ᶜ ⊆ (C x)ᶜ ∧ ¬ R y x := by
    let D := connectedComponentIn ({x}ᶜ : Set X) y
    have hy : y ∈ D := mem_connectedComponentIn hne.symm
    have ha : a ∈ Dᶜ := by
      intro h
      have he : D = C x := connectedComponentIn_eq h
      exact hxy (he ▸ hy)
    have hD : Dᶜ ⊆ C y :=
      (isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
        (show y ∉ ({x} : Set X) from hne.symm)).subset_connectedComponentIn ha
          (fun z hz h ↦ hz ((show z = y from h).symm ▸ hy))
    refine ⟨?_, fun h ↦ h (hD (fun hx ↦ connectedComponentIn_subset _ _ hx rfl))⟩
    have hs : (C y)ᶜ ⊆ D := compl_subset_comm.mp hD
    intro z hz hza
    have hzx := connectedComponentIn_subset _ _ hza
    have hconn : IsPreconnected (insert z D) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset (closure_mono hs hz) subset_closure)
    have hzD : z ∈ D :=
      hconn.subset_connectedComponentIn (mem_insert_of_mem _ hy)
        (insert_subset hzx (connectedComponentIn_subset _ _)) (mem_insert _ _)
    have he : D = C x := (connectedComponentIn_eq hzD).trans (connectedComponentIn_eq hza).symm
    exact hxy (he ▸ hy)
  have trans : ∀ {x y z : X}, R x y → R y z → R x z := by
    intro x y z hxy hyz
    by_cases he : x = y
    · exact he.symm ▸ hyz
    exact (step hxy he).1 (subset_closure hyz)
  have bound (c : Set X) (hc : IsChain R c) (hne : c.Nonempty) :
      ∃ b, ∀ x ∈ c, R x b := by
    by_cases h : ∃ b ∈ c, ∀ x ∈ c, R x b
    · obtain ⟨b, _, hb⟩ := h
      exact ⟨b, hb⟩
    push Not at h
    let F (x : c) := closure (C x.val)ᶜ
    have hd : Directed (· ⊇ ·) F := by
      intro x y
      by_cases he : x.val = y.val
      · exact ⟨x, subset_rfl, (Subtype.ext he : x = y) ▸ subset_rfl⟩
      rcases hc x.property y.property he with hxy | hyx
      · exact ⟨y, (step hxy he).1.trans subset_closure, subset_rfl⟩
      · exact ⟨x, subset_rfl, (step hyx (Ne.symm he)).1.trans subset_closure⟩
    have : Nonempty c := hne.to_subtype
    obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd
      (fun x ↦ ⟨x.val, subset_closure (refl x.val)⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    refine ⟨b, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hn⟩ := h x hx
    have hne' : x ≠ y := fun he ↦ hn (he ▸ refl x)
    exact (step ((hc hx hy hne').resolve_right hn) hne').1 (mem_iInter.mp hb ⟨y, hy⟩)
  obtain ⟨m, hm⟩ := exists_maximal_of_nonempty_chains_bounded bound trans
  have hma : m ≠ a := by
    rintro rfl
    obtain ⟨x, hx⟩ := exists_ne m
    exact (step (bot x) hx.symm).2 (hm x (bot x))
  have he : C m = ({m}ᶜ : Set X) := by
    refine (connectedComponentIn_subset _ _).antisymm fun x hx ↦ ?_
    by_contra hn
    exact (step hn (show x ≠ m from hx).symm).2 (hm x hn)
  exact ⟨m, hma, he ▸ (show IsPreconnected (C m) from isPreconnected_connectedComponentIn)⟩

/-- A compact connected Hausdorff strongly locally homogeneous space is strongly
two-homogeneous. -/
theorem stronglyTwoHomogeneous_of_compact [CompactSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  cases subsingleton_or_nontrivial X with
  | inl h => exact ⟨fun _ _ _ _ hn _ ↦ (hn (h.elim _ _)).elim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := exists_ne_preconnected_compl (Classical.arbitrary X)
    exact stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hx

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactBihomogeneity
section _Consolidated_003

/-!
# Bihomogeneity of compact homogeneous strongly locally homogeneous spaces

Separate distinct components by a clopen set. Within one component, remove the
target point and move the second point by a homeomorphism supported in the
punctured component, which is open and preconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
open TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem maps_component (f : X ≃ₜ X) {x y z : X} (h : f x = y)
    (hz : z ∈ connectedComponent x) : f z ∈ connectedComponent y := by
  rw [← h]
  exact f.continuous.image_connectedComponent_subset x (mem_image_of_mem f hz)

/-- In a locally bumpable T₁ space each punctured component is open. -/
theorem isOpen_punctured_component [T1Space X] (hb : LocalBump X) (y : X) :
    IsOpen (connectedComponent y \ {y}) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, hxV, hV, hm⟩ := hb x {y}ᶜ isOpen_compl_singleton hx.2
  refine ⟨V, fun z hz ↦ ⟨?_, hV hz⟩, ho, hxV⟩
  obtain ⟨f, rfl, hf⟩ := hm z hz
  exact maps_component f (hf y (by simp)) hx.1

/-- Puncturing a nontrivial component of a compact homogeneous space at any point
leaves it preconnected. -/
theorem isPreconnected_punctured_component [CompactSpace X] [HomogeneousSpace X]
    {x y : X} (hx : x ∈ connectedComponent y) (hne : x ≠ y) :
    IsPreconnected (connectedComponent y \ {y}) := by
  let C := connectedComponent y
  let a : C := ⟨y, mem_connectedComponent⟩
  have : Nontrivial C := ⟨⟨⟨x, hx⟩, a, fun h ↦ hne (congrArg Subtype.val h)⟩⟩
  have : PreconnectedSpace C := Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  obtain ⟨p, _, hp⟩ := exists_ne_preconnected_compl a
  obtain ⟨g, hg⟩ := HomogeneousSpace.out p.val y
  have him : (g ∘ Subtype.val) '' ({p}ᶜ : Set C) = connectedComponent y \ {y} := by
    ext z
    constructor
    · rintro ⟨v, hv, rfl⟩
      have hvC : v.val ∈ connectedComponent p.val := by
        rw [← connectedComponent_eq p.property]
        exact v.property
      exact ⟨maps_component g hg hvC, fun he ↦ hv (Subtype.ext
        (g.injective ((show g v.val = y from he).trans hg.symm)))⟩
    · rintro ⟨hz, hne'⟩
      have hzC : g.symm z ∈ C := by
        change g.symm z ∈ connectedComponent y
        rw [connectedComponent_eq p.property]
        exact maps_component g.symm (g.symm_apply_eq.mpr hg.symm) hz
      refine ⟨⟨g.symm z, hzC⟩, fun he ↦ hne' ?_, g.apply_symm_apply z⟩
      exact (g.symm_apply_eq.mp (congrArg Subtype.val he)).trans hg
  rw [← him]
  exact hp.image _ (g.continuous.comp continuous_subtypeVal).continuousOn

/-- A compact Hausdorff homogeneous strongly locally homogeneous space is bihomogeneous. -/
theorem bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
    [CompactSpace X] [T2Space X] [HomogeneousSpace X] [StronglyLocallyHomogeneousSpace X] :
    BihomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hne : x = y
  · exact ⟨Homeomorph.refl X, hne, hne.symm⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
  by_cases hx : x ∈ connectedComponent y
  · have hb : LocalBump X := localBump_of_stronglyLocallyHomogeneous
    have hy : y ∈ connectedComponent x := by
      rw [← connectedComponent_eq hx]
      exact mem_connectedComponent
    have hfy : f y ≠ y := fun h ↦ hne (f.injective (hf.trans h.symm))
    obtain ⟨g, hg, hfix⟩ := exists_supported_of_isPreconnected hb
      (isOpen_punctured_component hb y) (isPreconnected_punctured_component hx hne)
      ⟨maps_component f hf hy, hfy⟩ ⟨hx, hne⟩
    exact ⟨f.trans g, by simpa [hf] using hfix y (by simp), hg⟩
  · rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at hx
    push Not at hx
    obtain ⟨⟨U, hU, hy⟩, hxU⟩ := hx
    let A := Uᶜ ∩ f ⁻¹' U
    have hA : IsClopen A := hU.compl.inter (hU.preimage f.continuous)
    have hxA : x ∈ A := ⟨hxU, by simpa only [mem_preimage, hf] using hy⟩
    have hd : ∀ z ∈ A, f z ∉ A := fun _ hz he ↦ he.1 hz.2
    let k := clopenSwap f A hA hd
    have hk : k x = y := (clopenSwap_apply_of_mem _ _ _ _ hxA).trans hf
    exact ⟨k, hk, by rw [← hk]; exact k.symm_apply_apply x⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactInterior
section _Consolidated_004

/-!
# Compact subsets with nonempty interior

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A single point suffices to witness the existence of a compact neighbourhood. -/
theorem not_nowhere_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  intro h
  exact (show (interior K).Nonempty from ⟨x, mem_interior_iff_mem_nhds.mpr hk⟩).ne_empty
    (h.out K hc)

/-- Only the empty space can satisfy both conditions. -/
theorem subsingleton_of_weaklyLocallyCompact_nowhere [WeaklyLocallyCompactSpace X]
    [NowhereLocallyCompactSpace X] : Subsingleton X :=
  ⟨fun x _ ↦ by
    have : Nonempty X := ⟨x⟩
    exact (not_nowhere_of_weaklyLocallyCompact (X := X) inferInstance).elim⟩

/-- A countable compact cover by closed sets must have a member with nonempty
interior if the space is of second category. -/
theorem meagre_of_sigmaCompact_kc_nowhere [SigmaCompactSpace X] [KCSpace X]
    [NowhereLocallyCompactSpace X] : IsMeagre (univ : Set X) := by
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc := isCompact_compactCovering X n
  rw [IsNowhereDense, (KCSpace.isClosed_of_isCompact _ hc).closure_eq]
  exact NowhereLocallyCompactSpace.out _ hc

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactUniqueEffros
section _Consolidated_005

/-!
# Compact metrizable uniquely homogeneous spaces

In the compact case of the Barit–Renaud theorem, the Effros open mapping
theorem identifies the space with its homeomorphism group via an orbit map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.UniformlyPathConnected

private theorem admitsGroup_of_sharp_action {X : Type*} [MetricSpace X] [CompactSpace X]
    [UniquelyHomogeneousSpace X] (x : X) : AdmitsTopologicalGroupStructure X := by
  let act (g : HomeoPairs X) (z : X) := g.val.1 z
  have trans (z w : X) : ∃ g, act g z = w := by
    obtain ⟨f, hf, -⟩ := UniquelyHomogeneousSpace.out z w
    exact ⟨HomeoPairs.ofHomeomorph f, hf⟩
  have inj : Function.Injective (fun g ↦ act g x) := by
    intro g h he
    have heq : g.toHomeomorph = h.toHomeomorph :=
      (UniquelyHomogeneousSpace.out x (act h x)).unique he rfl
    exact Subtype.ext (Prod.ext (ContinuousMap.ext fun z ↦ DFunLike.congr_fun heq z)
      (ContinuousMap.ext fun z ↦ DFunLike.congr_fun (congrArg Homeomorph.symm heq) z))
  have ho : IsOpenMap (fun g ↦ act g x) := by
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨g, hg, rfl⟩
    have hv := hu.preimage (continuous_mul_const g)
    have hn := effros_nhds_of_transitive act continuous_homeoPairs_act
      (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) trans (act g x) hv (by simpa only [Set.mem_preimage, one_mul])
    apply Filter.mem_of_superset hn
    rintro _ ⟨f, hf, rfl⟩
    exact ⟨f * g, hf, rfl⟩
  let e := Equiv.ofBijective (fun g ↦ act g x) ⟨inj, trans x⟩
  have hc : Continuous (fun g ↦ act g x) :=
    continuous_homeoPairs_act.comp (continuous_id.prodMk continuous_const)
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (e.toHomeomorphOfContinuousOpen hc ho)).mp ⟨inferInstance, inferInstance⟩

/-- Every compact metrizable uniquely homogeneous space is discrete. -/
theorem compact_metrizable_uniquelyHomogeneous_discrete {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [UniquelyHomogeneousSpace X] : DiscreteTopology X := by
  rcases isEmpty_or_nonempty X with h | h
  · infer_instance
  obtain ⟨x⟩ := h
  let : MetricSpace X := metrizableSpaceMetric X
  have : AdmitsTopologicalGroupStructure X := admitsGroup_of_sharp_action x
  exact compact_t2_uniquelyHomogeneous_admitsGroup_discrete

end TopologyByExample.HomeoGroups

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CoreCompactPower
section _Consolidated_006

/-!
# Core-compactness of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem compact_iff_wayBelowOpen_self {S : Set X} : IsCompact S ↔ WayBelowOpen S S := by
  classical
  constructor
  · intro hs
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨F, hF, hf, h⟩ := hs.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using hc)
    exact ⟨F, hF, hf, by simpa only [sUnion_eq_biUnion] using h⟩
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨F, hF, hf, hsub⟩ := h.2 (range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
    choose f hfe using fun A : F ↦ hF A.property
    have : Finite F := hf.to_subtype
    refine ⟨(finite_range f).toFinset, fun x hx ↦ ?_⟩
    obtain ⟨B, hb, hxb⟩ := hsub hx
    exact mem_iUnion₂.mpr ⟨f ⟨B, hb⟩, by simp, by rwa [hfe]⟩

private theorem wayBelowOpen_cylinder [CompactSpace X] {U V : ℕ → Set X}
    (s : Finset ℕ) (h : ∀ i ∈ s, WayBelowOpen (V i) (U i)) :
    WayBelowOpen ((s : Set ℕ).pi V) ((s : Set ℕ).pi U) := by
  induction s using Finset.induction_on with
  | empty =>
    simpa using (compact_iff_wayBelowOpen_self.mp
      (show IsCompact (univ : Set (ℕ → X)) from isCompact_univ))
  | @insert i s hi ih =>
    let f : (ℕ → X) × X → (ℕ → X) := fun p ↦ Function.update p.1 i p.2
    have hprod := (ih fun j hj ↦ h j (Finset.mem_insert_of_mem hj)).prod
      (h i (Finset.mem_insert_self i s))
    refine WayBelowOpen.mono ?_ (hprod.image (show Continuous f from continuous_update i)) ?_
    · intro x hx
      exact ⟨(x, x i), ⟨fun j hj ↦ hx j (Finset.mem_insert_of_mem hj),
        hx i (Finset.mem_insert_self i s)⟩, Function.update_eq_self i x⟩
    · rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩ j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · simpa [f] using hy
      · simpa [f, Function.update_of_ne (ne_of_mem_of_not_mem hj hi)] using hx j hj

/-- A countable power is core-compact exactly for compact core-compact factors. -/
theorem coreCompactSpace_pi_nat_iff :
    CoreCompactSpace (ℕ → X) ↔ CoreCompactSpace X ∧ CompactSpace X := by
  constructor
  · intro h
    refine ⟨coreCompactSpace_of_retract (fun x _ ↦ x) (Function.eval 0)
      (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl), ?_⟩
    rcases isEmpty_or_nonempty X with _ | hX
    · infer_instance
    obtain ⟨x⟩ := hX
    obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen _ isOpen_univ (fun _ ↦ x) trivial
    obtain ⟨_, ⟨U, s, _, rfl⟩, hu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
    refine isCompact_univ_iff.mp (compact_iff_wayBelowOpen_self.mpr
      (WayBelowOpen.mono ?_ (hw.image (continuous_apply i)) (subset_univ _)))
    intro y _
    refine ⟨Function.update (fun _ ↦ x) i y, hsub (fun j hj ↦ ?_), by simp⟩
    rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hi)]
    exact hu j hj
  · rintro ⟨h, _⟩
    refine ⟨fun W ho x hx ↦ ?_⟩
    obtain ⟨_, ⟨U, s, hu, rfl⟩, hxu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    choose! V hv hxv hw using fun i (hi : i ∈ s) ↦
      h.exists_wayBelowOpen (U i) (hu i hi) (x i) (hxu i hi)
    exact ⟨_, isOpen_set_pi s.finite_toSet hv, hxv,
      WayBelowOpen.mono subset_rfl (wayBelowOpen_cylinder s hw) hsub⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.DeletedDiameterMetacompact
section _Consolidated_007

/-!
# Countable metacompactness of the deleted diameter plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.DeletedDiameter
open DeletedDiscPlane

/-- Punctured basic neighbourhoods are Euclidean open. -/
theorem isOpen_nbhd_diff (p : ℝ × ℝ) (r : ℝ) :
    IsOpen (nbhd {a : ℝ | a ≠ 0} p r \ {p}) := by
  have he : nbhd {a : ℝ | a ≠ 0} p r \ {p} =
      disc p r ∩ {z | z.2 ≠ p.2} := by
    ext z
    constructor
    · rintro ⟨⟨hd, hz⟩, hne⟩
      refine ⟨hd, fun h2 ↦ ?_⟩
      have h1 : z.1 = p.1 := by
        by_contra h1
        exact hz ⟨h2, sub_ne_zero.mpr h1⟩
      exact hne (Prod.ext h1 h2)
    · rintro ⟨hd, h2⟩
      exact ⟨⟨hd, fun hz ↦ h2 hz.1⟩, fun he ↦ h2 (congrArg Prod.snd he)⟩
  rw [he]
  exact (isOpen_disc p r).inter (isClosed_eq continuous_snd continuous_const).isOpen_compl

/-- The points missing all Euclidean interiors of an open cover form a closed
discrete set. -/
theorem closed_discrete_compl_interiors {ι : Type*} (U : ι → Set DeletedDiameter)
    (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    let R := {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉
      ⋃ i, interior (DeletedDiscPlane.ofPlane ⁻¹' U i)}
    IsClosed R ∧ IsDiscrete R := by
  let E (i : ι) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' U i)
  let R := {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉ ⋃ i, E i}
  refine ⟨(isOpen_iUnion fun i ↦ isOpen_interior).isClosed_compl.preimage
    continuous_toPlane, ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro z hz
  obtain ⟨i, hzi⟩ := iUnion_eq_univ_iff.mp hcover z
  obtain ⟨r, hr, hrU⟩ := hU i z hzi
  refine ⟨_, DeletedDiscPlane.isOpen_nbhd add_notMem (DeletedDiscPlane.toPlane z) r, ?_⟩
  ext y
  constructor
  · rintro ⟨⟨q, hq, rfl⟩, hy⟩
    by_contra hne
    apply hy
    refine mem_iUnion.mpr ⟨i, interior_maximal ?_ (isOpen_nbhd_diff _ _) ⟨hq, ?_⟩⟩
    · intro w hw
      exact hrU ⟨w, hw.1, rfl⟩
    · intro he
      exact hne (congrArg DeletedDiscPlane.ofPlane he)
  · intro he
    rw [mem_singleton_iff] at he
    subst y
    exact ⟨⟨_, mem_nbhd_self zero_notMem _ hr, rfl⟩, hz⟩

/-- The deleted diameter plane is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedDiameter := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let C := U
  let : Countable C := hUc.to_subtype
  let V : C → Set DeletedDiameter := fun c ↦ c.val
  have hVo (c : C) : IsOpen (V c) := hUo c c.property
  have hV : ⋃ c, V c = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩
  let E (c : C) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' V c)
  have hex (c : C) : ∃ F : ℕ → Set (ℝ × ℝ),
      (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = E c := by
    obtain ⟨G, hGo, hG⟩ := isOpen_interior.isClosed_compl.isGδ.eq_iInter_nat
      (s := (E c)ᶜ)
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFE using hex
  let H (c : C) (n : ℕ) : Set DeletedDiameter := DeletedDiscPlane.toPlane ⁻¹' F c n
  have hHc (c : C) (n : ℕ) : IsClosed (H c n) :=
    (hFc c n).preimage continuous_toPlane
  have hHV (c : C) (n : ℕ) : H c n ⊆ V c := by
    intro x hx
    have hx' : DeletedDiscPlane.toPlane x ∈ E c := by
      rw [← hFE c]
      exact mem_iUnion.mpr ⟨n, hx⟩
    exact @interior_subset (ℝ × ℝ) _ (DeletedDiscPlane.ofPlane ⁻¹' V c)
      (DeletedDiscPlane.toPlane x) hx'
  have he : (⋃ c, ⋃ n, H c n)ᶜ =
      {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉ ⋃ c, E c} := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, H, mem_ofPred_eq]
    simp only [← hFE, mem_iUnion]
    rfl
  have hR := closed_discrete_compl_interiors V hVo hV
  rw [← he] at hR
  obtain ⟨W, hWo, hW, hWf, hWV⟩ :=
    pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
      V hVo hV H hHc hHV hR.1 hR.2
  refine ⟨W, hWo, hW, hWf, fun w hw ↦ ?_⟩
  obtain ⟨c, hc⟩ := hWV w hw
  exact ⟨c, c.property, hc⟩

end TopologyByExample.DeletedDiameter

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.DeletedRadiusMetacompact
section _Consolidated_008

/-!
# Metacompactness of the deleted radius plane

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.DeletedRadius
open DeletedDiscPlane

/-- Only countably many points of an open cover miss all Euclidean interiors. -/
theorem countable_compl_interiors {ι : Type*} (U : ι → Set DeletedRadius)
    (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    {z : DeletedRadius | DeletedDiscPlane.toPlane z ∉
      ⋃ i, interior (DeletedDiscPlane.ofPlane ⁻¹' U i)}.Countable := by
  let S := Ioi (0 : ℝ)
  let s : Set DeletedRadius := univ
  have hsU : s ⊆ ⋃ i, U i := by rw [hcover]
  set E : ι → Set (ℝ × ℝ) := fun i ↦ interior (DeletedDiscPlane.ofPlane ⁻¹' U i)
  have hcov : ∀ z ∈ s, ∃ i, ∃ r > 0,
      (DeletedDiscPlane.ofPlane '' nbhd S (DeletedDiscPlane.toPlane z) r : Set DeletedRadius) ⊆
        U i := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hz)
    obtain ⟨r, hr, hrU⟩ := hU i z hi
    exact ⟨i, r, hr, hrU⟩
  let z₀ : DeletedRadius := DeletedDiscPlane.ofPlane (0, 0)
  have hz₀ : z₀ ∈ s := mem_univ _
  have : Nonempty ι := ⟨(hcov z₀ hz₀).choose⟩
  choose! f r hr hsub using hcov
  set R := {z ∈ s | DeletedDiscPlane.toPlane z ∉ ⋃ i, E i}
  -- the points of `R` lie in no deleted punctured neighbourhood of another one
  have key : ∀ z ∈ R, ∀ w ∈ R, w ≠ z →
      DeletedDiscPlane.toPlane w ∉ nbhd S (DeletedDiscPlane.toPlane z) (r z) := by
    intro z hz w hw hne hwz
    refine hw.2 (mem_iUnion.2 ⟨f z, interior_maximal ?_ (isOpen_nbhd_diff _ _) ⟨hwz, ?_⟩⟩)
    · intro q hq
      exact hsub z hz.1 ⟨q, hq.1, rfl⟩
    · exact fun h ↦ hne (DeletedDiscPlane.toPlane_injective h)
  have hR : R.Countable := by
    have hRU : R = ⋃ n : ℕ, {z ∈ R | 1 / ((n : ℝ) + 1) < r z} := by
      ext z
      simp only [mem_iUnion, mem_sep_iff]
      refine ⟨fun hz ↦ ?_, fun ⟨_, hz, _⟩ ↦ hz⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hr z hz.1)
      exact ⟨n, hz, hn⟩
    rw [hRU]
    refine countable_iUnion fun n ↦ ?_
    set ρ : ℝ := 1 / ((n : ℝ) + 1)
    refine Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun z : DeletedRadius ↦ Metric.ball (DeletedDiscPlane.toPlane z) (ρ / 4)) ?_
      (fun _ _ ↦ Metric.isOpen_ball)
      (fun _ _ ↦ ⟨_, Metric.mem_ball_self (by positivity)⟩)
    intro z hz w hw hne
    refine Set.disjoint_left.2 fun q hqz hqw ↦ ?_
    have hd : dist (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) < ρ / 2 := by
      rw [Metric.mem_ball] at hqz hqw
      linarith [dist_triangle_left (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) q]
    have hwz := key z hz.1 w hw.1 (Ne.symm hne)
    have hzw := key w hw.1 z hz.1 hne
    have h1 : DeletedDiscPlane.toPlane w ∈ deleted S (DeletedDiscPlane.toPlane z) := by
      by_contra h
      exact hwz ⟨mem_disc_of_dist_lt hz.2.le hd, h⟩
    have h2 : DeletedDiscPlane.toPlane z ∈ deleted S (DeletedDiscPlane.toPlane w) := by
      by_contra h
      exact hzw ⟨mem_disc_of_dist_lt hw.2.le (by rwa [dist_comm]), h⟩
    have a := h1.2
    have b := h2.2
    simp only [S, mem_Ioi, sub_pos] at a b
    exact lt_asymm a b
  simpa only [R, s, mem_univ, true_and] using hR

/-- The deleted radius plane is metacompact. -/
theorem metacompactSpace : MetacompactSpace DeletedRadius := by
  classical
  let : HereditarilyLindelofSpace DeletedRadius := hereditarilyLindelofSpace
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCc, hCcov⟩ := isLindelof_univ.elim_countable_subcover_image
    (c := id) hUo (by
      simpa only [id, ← sUnion_eq_biUnion, hU] using
        (subset_univ (univ : Set DeletedRadius)))
  let : Countable C := hCc.to_subtype
  let V : C → Set DeletedRadius := fun c ↦ c.val
  have hVo (c : C) : IsOpen (V c) := hUo c (hCU c.property)
  have hV : ⋃ c, V c = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hCcov (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩
  let E (c : C) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' V c)
  have hex (c : C) : ∃ F : ℕ → Set (ℝ × ℝ),
      (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = E c := by
    obtain ⟨G, hGo, hG⟩ := isOpen_interior.isClosed_compl.isGδ.eq_iInter_nat
      (s := (E c)ᶜ)
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFE using hex
  let H (c : C) (n : ℕ) : Set DeletedRadius := DeletedDiscPlane.toPlane ⁻¹' F c n
  have hHc (c : C) (n : ℕ) : IsClosed (H c n) :=
    (hFc c n).preimage continuous_toPlane
  have hHV (c : C) (n : ℕ) : H c n ⊆ V c := by
    intro x hx
    have hx' : DeletedDiscPlane.toPlane x ∈ E c := by
      rw [← hFE c]
      exact mem_iUnion.mpr ⟨n, hx⟩
    exact @interior_subset (ℝ × ℝ) _ (DeletedDiscPlane.ofPlane ⁻¹' V c)
      (DeletedDiscPlane.toPlane x) hx'
  have hR : (⋃ c, ⋃ n, H c n)ᶜ.Countable := by
    have he : (⋃ c, ⋃ n, H c n)ᶜ =
        {z : DeletedRadius | DeletedDiscPlane.toPlane z ∉ ⋃ c, E c} := by
      ext z
      simp only [mem_compl_iff, mem_iUnion, H, mem_ofPred_eq]
      simp only [← hFE, mem_iUnion]
      rfl
    rw [he]
    exact countable_compl_interiors V hVo hV
  obtain ⟨W, hWo, hW, hWf, hWV⟩ :=
    pointFinite_refinement_of_countable_closed_refinement_countable_remainder
      V hVo hV H hHc hHV hR
  refine ⟨W, hWo, hW, hWf, fun w hw ↦ ?_⟩
  obtain ⟨c, hc⟩ := hWV w hw
  exact ⟨c, hCU c.property, hc⟩

end TopologyByExample.DeletedRadius

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.EverywhereDoubledMetacompact
section _Consolidated_009

/-!
# Countable metacompactness fails for the everywhere doubled line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.EverywhereDoubledLine

/-- Rational tails in the upper line. -/
def upperRationalTail (n : ℕ) : Set EverywhereDoubledLine :=
  (fun q : ℚ ↦ pt (q : ℝ) true) '' {q | n ≤ Encodable.encode q}

/-- The upper rational tails are closed. -/
theorem isClosed_upperRationalTail (n : ℕ) : IsClosed (upperRationalTail n) :=
  isClosed_of_subset_discrete_closed
    (by rintro _ ⟨q, _, rfl⟩; exact ⟨q, rfl⟩) isDiscrete_upper isClosed_upper

/-- The upper rational tails decrease. -/
theorem antitone_upperRationalTail : Antitone upperRationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The upper rational tails have empty intersection. -/
theorem iInter_upperRationalTail : ⋂ n, upperRationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (pt_injective.mp (hrx.trans hqx.symm)).1
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- The coordinates of an upper rational tail are dense in the real line. -/
theorem dense_coord_upperRationalTail (n : ℕ) : Dense (coord '' upperRationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨pt (q : ℝ) true, ⟨q, ?_, rfl⟩, rfl⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The everywhere doubled line is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace EverywhereDoubledLine := by
  apply not_countablyMetacompactSpace_of_dense_traces lower continuous_lower upperRationalTail
    isClosed_upperRationalTail antitone_upperRationalTail iInter_upperRationalTail
  intro n U hU hFU
  apply dense_iff_closure_eq.mpr
  have hsub : coord '' upperRationalTail n ⊆ closure (lower ⁻¹' U) := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨u, hpu, hu⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds (hFU hp))
    apply closure_mono (show Ioo (coord p) u ⊆ lower ⁻¹' U from fun t ht ↦ hu t ht)
    rw [closure_Ioo hpu.ne]
    exact ⟨le_rfl, hpu.le⟩
  simpa only [closure_closure] using ((dense_coord_upperRationalTail n).mono hsub).closure_eq

end TopologyByExample.EverywhereDoubledLine

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.LiphamCompactAndT2Harvest
section _Consolidated_010

/-!
# Lipham-space profile harvest: compact and `T₂ ∧ ¬Regular` ZFC families

Completes the remaining 19-property Lipham coordinates in ZFC for:

1. `CompactUltrafilterDoubledCantor` (`compact ∧ ¬locally-connected`):
   separable, not first-countable, not Baire, has a countable dispersion set, not homogeneous,
   and not countable dense homogeneous.
2. `UltrafilterCorkscrewTree B` (instantiated at `UltrafilterCorkscrewTreeNonUrysohn`,
   `t2 ∧ ¬regular`):
   has a countable dispersion set, not first-countable, not separable, not Lindelöf, not Baire,
   and (for `B = NonUrysohn`) not homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample

/-! ### Part 1: `CompactUltrafilterDoubledCantor` -/

namespace CompactUltrafilterDoubledCantor

private theorem isOpen_range_nat : IsOpen (range nat) := by
  rw [isOpen_iff]
  refine ⟨fun _ ↦ ?_, (fun ⟨_, h⟩ ↦ by cases h), ?_, (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  · have : {n : ℕ | nat n ∈ range nat} = univ := by ext n; simp only [mem_range, nat.injEq,
      exists_eq, ofPred_true, mem_univ]
    rw [this]; exact Filter.univ_mem
  · have : base ⁻¹' range nat = ∅ := by ext c; simp only [mem_preimage, mem_range, reduceCtorEq,
      exists_const, mem_empty_iff_false]
    rw [this]; exact isOpen_empty

private theorem isOpen_range_base : IsOpen (range base) := by
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, h⟩ ↦ by cases h), (fun ⟨_, h⟩ ↦ by cases h), ?_,
    (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  have : base ⁻¹' range base = univ := by ext c; simp only [preimage_range, mem_univ]
  rw [this]; exact isOpen_univ

private theorem isOpenEmbedding_base : IsOpenEmbedding base := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_base
    (fun _ _ h ↦ base.inj h) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), ?_,
    (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
  rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]

/-- `CompactUltrafilterDoubledCantor` is separable. -/
theorem separableSpace : SeparableSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  refine ⟨⟨range nat ∪ base '' D, (countable_range nat).union (hDcnt.image base), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | nat n => exact ⟨nat n, hxU, Or.inl ⟨n, rfl⟩⟩
  | infty =>
    have hcof : ({n : ℕ | nat n ∈ U}ᶜ : Set ℕ).Finite := hUo.2.1 hxU
    obtain ⟨n, hn⟩ := hcof.infinite_compl.nonempty
    exact ⟨nat n, by simpa only [compl_compl, mem_ofPred_eq] using hn, Or.inl ⟨n, rfl⟩⟩
  | base c =>
    obtain ⟨d, hdD, hdb⟩ := hDdense.exists_mem_open hUo.2.2.1 ⟨c, hxU⟩
    exact ⟨base d, hdb, Or.inr ⟨d, hdD, rfl⟩⟩
  | dup c =>
    obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hu
    exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩

/-- `CompactUltrafilterDoubledCantor` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology CompactUltrafilterDoubledCantor := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (nat 0))
  have hmem (k : ℕ) : {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (hVo.1 ⟨0, h0V⟩) fun n hn ↦ hVU hn
  have hinf (k : ℕ) : {n : ℕ | nat n ∈ U k}.Infinite := by
    intro hfin
    have hcompl : ({n : ℕ | nat n ∈ U k}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa only [compl_compl] using hfin))
    obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hmem k) hcompl)
    exact hn2 hn1
  have hchoose : ∃ a : ℕ → ℕ, (∀ k, nat (a k) ∈ U k) ∧ (∀ k, a k ≠ 0) ∧ StrictMono a := by
    have h0 : ({n : ℕ | nat n ∈ U 0} \ {0}).Nonempty :=
      ((hinf 0).sdiff (finite_singleton 0)).nonempty
    let seq : (k : ℕ) → {n : ℕ // nat n ∈ U k ∧ n ≠ 0} := fun k ↦
      Nat.recOn (motive := fun m ↦ {n : ℕ // nat n ∈ U m ∧ n ≠ 0}) k
        ⟨h0.choose, h0.choose_spec.1, h0.choose_spec.2⟩
        (fun m prev ↦
          let h := ((hinf (m + 1)).sdiff (finite_Iic prev.val)).nonempty
          ⟨h.choose, h.choose_spec.1, by
            have : ¬ h.choose ≤ prev.val := h.choose_spec.2
            omega⟩)
    have hgt : ∀ k, (seq k).val < (seq (k + 1)).val := fun k ↦ by
      have hnot := (((hinf (k + 1)).sdiff (finite_Iic (seq k).val)).nonempty).choose_spec.2
      simp only [mem_Iic, not_le] at hnot
      exact hnot
    exact ⟨fun k ↦ (seq k).val, fun k ↦ (seq k).property.1, fun k ↦ (seq k).property.2,
      strictMono_nat_of_lt_succ hgt⟩
  obtain ⟨a, haU, ha0, haMono⟩ := hchoose
  let A₀ : Set ℕ := range (fun k ↦ a (2 * k))
  let A₁ : Set ℕ := range (fun k ↦ a (2 * k + 1))
  have hdisj : Disjoint A₀ A₁ := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have := haMono.injective hj
    omega
  have hT : ∃ T : Set ℕ, T ∈ (hyperfilter ℕ : Filter ℕ) ∧
      (∀ k, a (2 * k) ∉ T ∨ a (2 * k + 1) ∉ T) := by
    rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
    · refine ⟨A₁ᶜ, Filter.mem_of_superset hA₀ (disjoint_left.mp hdisj),
        fun k ↦ Or.inr fun hk ↦ hk ⟨k, rfl⟩⟩
    · exact ⟨A₀ᶜ, hA₀c, fun k ↦ Or.inl fun hk ↦ hk ⟨k, rfl⟩⟩
  obtain ⟨T, hTmem, hTmiss⟩ := hT
  let W : Set CompactUltrafilterDoubledCantor := nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨fun _ ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), ?_, (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    · have : {n : ℕ | nat n ∈ W} = T ∪ {0} := by ext n; simp only [union_singleton,
        image_insert_eq, mem_insert_iff, nat.injEq, mem_image, exists_eq_right, mem_ofPred_eq, W]
      rw [this]
      exact Filter.mem_of_superset hTmem subset_union_left
    · have : base ⁻¹' W = ∅ := by ext c; simp only [union_singleton, image_insert_eq, mem_preimage,
        mem_insert_iff, reduceCtorEq, mem_image, and_false, exists_const, or_self,
        mem_empty_iff_false, W]
      rw [this]; exact isOpen_empty
  have hWnhds : W ∈ 𝓝 (nat 0) := hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp hWnhds
  rcases hTmiss k with hmiss | hmiss
  · have hmemW : nat (a (2 * k)) ∈ W :=
      hksub (hUbasis.antitone (by omega : k ≤ 2 * k) (haU (2 * k)))
    rcases hmemW with ⟨n, hnT | hn0, hneq⟩
    · exact hmiss (nat.inj hneq ▸ hnT)
    · exact ha0 (2 * k) (nat.inj hneq ▸ hn0)
  · have hmemW : nat (a (2 * k + 1)) ∈ W :=
      hksub (hUbasis.antitone (by omega : k ≤ 2 * k + 1) (haU (2 * k + 1)))
    rcases hmemW with ⟨n, hnT | hn0, hneq⟩
    · exact hmiss (nat.inj hneq ▸ hnT)
    · exact ha0 (2 * k + 1) (nat.inj hneq ▸ hn0)

/-- `CompactUltrafilterDoubledCantor` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace CompactUltrafilterDoubledCantor := by
  intro hb
  have hopen (m : ℕ) : IsOpen ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = nat m
    · subst hx
      have hUmem := hUo.1 ⟨m, hxU⟩
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp only [compl_compl, finite_singleton]))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨nat k, hkU, fun h ↦ hkm (nat.inj h)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property (fun m : ℕ ↦ ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor))
    hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open isOpen_range_nat ⟨nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `CompactUltrafilterDoubledCantor` has a countable dispersion set (`{infty} ∪ range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet CompactUltrafilterDoubledCantor := by
  let D : Set CompactUltrafilterDoubledCantor := {infty} ∪ range nat
  refine ⟨D, (countable_singleton infty).union (countable_range nat), ?_⟩
  intro S hSD hSconn
  let proj : (Dᶜ : Set CompactUltrafilterDoubledCantor) → (ℕ → Bool) := fun x ↦
    match hx : x.val with
    | .base c => c
    | .dup c => c
    | .infty => absurd (Or.inl hx) x.property
    | .nat n => absurd (Or.inr ⟨n, hx.symm⟩) x.property
  have hproj : Continuous proj := by
    rw [continuous_def]
    intro W hWo
    let U : Set CompactUltrafilterDoubledCantor := base '' W ∪ dup '' W ∪ range nat
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, ?_, fun c hc ↦ ?_⟩
      · have : {n : ℕ | nat n ∈ U} = univ := by ext n; simp only [mem_union, mem_image,
          reduceCtorEq, and_false, exists_const, or_self, mem_range, nat.injEq, exists_eq, or_true,
          ofPred_true, mem_univ, U]
        rw [this]; exact Filter.univ_mem
      · rcases hinf with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> cases h
      · have : base ⁻¹' U = W := by
          ext c
          simp only [mem_preimage, U, mem_union, mem_image, mem_range]
          constructor
          · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
            · exact base.inj h ▸ hc'
            · cases h
            · cases h
          · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        rwa [this]
      · have hcW : c ∈ W := by
          rcases hc with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
          · cases h
          · exact dup.inj h ▸ hc'
          · cases h
        refine ⟨W, hWo, hcW, fun c' hc' ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩),
          fun c' hc' _ ↦ Or.inl (Or.inl ⟨c', hc', rfl⟩), ?_⟩
        have : {n : ℕ | nat n ∈ U} = univ := by ext n; simp only [mem_union, mem_image,
            reduceCtorEq, and_false, exists_const, or_self, mem_range, nat.injEq, exists_eq,
            or_true, ofPred_true, mem_univ, U]
        rw [this]; exact Filter.univ_mem
    have hpre : proj ⁻¹' W = Subtype.val ⁻¹' U := by
      ext ⟨x, hx⟩
      cases x with
      | infty => exact (hx (Or.inl rfl)).elim
      | nat n => exact (hx (Or.inr ⟨n, rfl⟩)).elim
      | base c =>
        simp only [mem_preimage, proj, U, mem_union, mem_image, mem_range]
        constructor
        · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
          · exact base.inj h ▸ hc'
          · cases h
          · cases h
      | dup c =>
        simp only [mem_preimage, proj, U, mem_union, mem_image, mem_range]
        constructor
        · intro hc; exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
        · rintro ((⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩)
          · cases h
          · exact dup.inj h ▸ hc'
          · cases h
    rw [hpre]
    exact hUo.preimage continuous_subtypeVal
  have hSsub :
      IsPreconnected (Subtype.val ⁻¹' S : Set (Dᶜ : Set CompactUltrafilterDoubledCantor)) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image,
      Subtype.image_preimage_coe, inter_eq_right.mpr hSD]
    exact hSconn
  intro x hx y hy
  have hpeq : ∀ z (hz : z ∈ S), proj ⟨z, hSD hz⟩ = proj ⟨x, hSD hx⟩ := fun z hz ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hSsub.image proj hproj.continuousOn) ⟨⟨z, hSD hz⟩, hz, rfl⟩ ⟨⟨x, hSD hx⟩, hx, rfl⟩
  let c₀ : ℕ → Bool := proj ⟨x, hSD hx⟩
  let U : Set CompactUltrafilterDoubledCantor := range base
  let V : Set CompactUltrafilterDoubledCantor := {base c₀}ᶜ
  have hUo : IsOpen U := isOpen_range_base
  have hVo : IsOpen V := isClosed_singleton.isOpen_compl
  have hScov : S ⊆ U ∪ V := fun z _ ↦ by
    by_cases hz : z = base c₀
    · exact Or.inl ⟨c₀, hz.symm⟩
    · exact Or.inr hz
  have hdisj : ¬(S ∩ (U ∩ V)).Nonempty := by
    rintro ⟨z, hzS, ⟨c, hc⟩, hne⟩
    have hpc : proj ⟨z, hSD hzS⟩ = c := by subst hc; rfl
    have hceq : c = c₀ := hpc.symm.trans (hpeq z hzS)
    exact hne (hc.symm.trans (congrArg base hceq))
  have hcases : (∀ z ∈ S, z = base c₀) ∨ (∀ z ∈ S, z = dup c₀) := by
    by_cases hU : (S ∩ U).Nonempty
    · left
      intro z hzS
      by_contra hne
      exact hdisj (hSconn U V hUo hVo hScov hU ⟨z, hzS, hne⟩)
    · right
      intro z hzS
      have hznotU : z ∉ U := fun hzU ↦ hU ⟨z, hzS, hzU⟩
      have hpc : proj ⟨z, hSD hzS⟩ = c₀ := hpeq z hzS
      cases hzv : z with
      | infty => exact (hSD hzS (Or.inl hzv)).elim
      | nat n => exact (hSD hzS (Or.inr ⟨n, hzv.symm⟩)).elim
      | base c => exact (hznotU ⟨c, hzv.symm⟩).elim
      | dup c =>
        have hceq : c = c₀ := by
          rw [← hpc]
          have : proj ⟨dup c, hzv ▸ hSD hzS⟩ = c := rfl
          simpa only [hzv] using this.symm
        exact congrArg dup hceq
  rcases hcases with hbase | hdup
  · exact (hbase x hx).trans (hbase y hy).symm
  · exact (hdup x hx).trans (hdup y hy).symm

private theorem not_t2_of_nat_pair {U : Set CompactUltrafilterDoubledCantor} (hUo : IsOpen U)
    {n m : ℕ} (hnU : nat n ∈ U) (hmU : nat m ∈ U) (hnm : n ≠ m) : ¬T2Space U := by
  intro hT2
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hnV₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2 ⟨nat n, hnU⟩ ⟨nat m, hmU⟩
      (fun h ↦ hnm (nat.inj (congrArg Subtype.val h)))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 : {k : ℕ | nat k ∈ U ∩ W₁} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hUo.inter hW₁o).1 ⟨n, hnU, hnV₁⟩
  have h2 : {k : ℕ | nat k ∈ U ∩ W₂} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hUo.inter hW₂o).1 ⟨m, hmU, hmV₂⟩
  obtain ⟨k, ⟨hkU, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj (show (⟨nat k, hkU⟩ : U) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

private theorem hasT2Nbhd_iff (x : CompactUltrafilterDoubledCantor) :
    (∃ U : Set CompactUltrafilterDoubledCantor, IsOpen U ∧ x ∈ U ∧ T2Space U) ↔
      x ∈ range base := by
  constructor
  · rintro ⟨U, hUo, hxU, hT2⟩
    cases x with
    | base c => exact ⟨c, rfl⟩
    | nat n =>
      have hUmem := hUo.1 ⟨n, hxU⟩
      have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp only [compl_compl, finite_singleton]))
      obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact (not_t2_of_nat_pair hUo hxU hmU (Ne.symm hmn) hT2).elim
    | infty =>
      have hinf : ({n : ℕ | nat n ∉ U}ᶜ : Set ℕ).Infinite := (hUo.2.1 hxU).infinite_compl
      obtain ⟨n, hnU⟩ := hinf.nonempty
      obtain ⟨m, hmU, hmn⟩ := (hinf.sdiff (finite_singleton n)).nonempty
      exact (not_t2_of_nat_pair hUo (by simpa using hnU) (by simpa using hmU)
        (Ne.symm hmn) hT2).elim
    | dup c =>
      obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
      obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hu
      have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp only [compl_compl, finite_singleton]))
      obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hu hne)
      exact (not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2).elim
  · rintro ⟨c, rfl⟩
    refine ⟨range base, isOpen_range_base, ⟨c, rfl⟩, ?_⟩
    exact T2Space.of_injective_continuous
      isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.injective
      isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.continuous

/-- `CompactUltrafilterDoubledCantor` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace CompactUltrafilterDoubledCantor := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (base (fun _ ↦ false)) (nat 0)
  obtain ⟨U, hUo, hmem, hT2⟩ := (hasT2Nbhd_iff (base (fun _ ↦ false))).mpr ⟨fun _ ↦ false, rfl⟩
  have h2 : ∃ V, IsOpen V ∧ nat 0 ∈ V ∧ T2Space V := by
    refine ⟨e '' U, e.isOpenMap U hUo, he ▸ ⟨_, hmem, rfl⟩, ?_⟩
    let : T2Space U := hT2
    let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
      obtain ⟨x, hxU, hxe⟩ := y.property
      simpa only [← hxe, Homeomorph.symm_apply_apply] using hxU⟩
    exact T2Space.of_injective_continuous (f := f)
      (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
      ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
  obtain ⟨_, h⟩ := (hasT2Nbhd_iff (nat 0)).mp h2
  cases h

private theorem closure_range_base :
    closure (range base) = range base ∪ range dup := by
  ext x
  rw [mem_closure_iff]
  cases x with
  | base c =>
    simp only [mem_union, mem_range, exists_apply_eq_apply, true_or, iff_true]
    exact fun o _ ho ↦ ⟨base c, ho, c, rfl⟩
  | dup c =>
    simp only [mem_union, mem_range, exists_apply_eq_apply, or_true, iff_true]
    intro o ho hco
    obtain ⟨W, hWo, hcW, _, hbase, _⟩ := ho.2.2.2 c hco
    obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
      simp only [N] at hle
      omega
    let c' : ℕ → Bool := Function.update c N (!c N)
    have hc'W : c' ∈ W := hsub fun i hi ↦ by
      have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
      simpa only [ne_eq, hiN, not_false_eq_true, Function.update_of_ne, c'] using (hVo i hi).2
    have hne : c' ≠ c := fun h ↦ by have := congrFun h N; simp only [Function.update_self,
        Bool.not_eq_eq_eq_not, Bool.eq_not_self, c'] at this
    exact ⟨base c', hbase c' hc'W hne, c', rfl⟩
  | infty =>
    simp only [mem_union, mem_range, reduceCtorEq, exists_false, or_self, iff_false, not_forall]
    refine ⟨{infty} ∪ range nat, ?_, Or.inl rfl, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun _ ↦ ?_, ?_, fun _ h ↦ ?_⟩
      · have : {n : ℕ | nat n ∈ ({infty} ∪ range nat : Set _)} = univ := by ext n; simp only [
          singleton_union, mem_insert_iff, reduceCtorEq, mem_range, nat.injEq, exists_eq, or_true,
          ofPred_true, mem_univ]
        rw [this]; exact Filter.univ_mem
      · have : {n : ℕ | nat n ∉ ({infty} ∪ range nat : Set _)} = ∅ := by ext n; simp only [
          singleton_union, mem_insert_iff, reduceCtorEq, mem_range, nat.injEq, exists_eq, or_true,
          not_true_eq_false, ofPred_false, mem_empty_iff_false]
        rw [this]; exact finite_empty
      · have : base ⁻¹' ({infty} ∪ range nat : Set _) = ∅ := by ext c; simp only [singleton_union,
          mem_preimage, mem_insert_iff, reduceCtorEq, mem_range, exists_const, or_self,
          mem_empty_iff_false]
        rw [this]; exact isOpen_empty
      · rcases h with h | ⟨_, h⟩ <;> cases h
    · rintro ⟨_, (h1 | ⟨_, h1⟩), ⟨_, h2⟩⟩ <;> rw [← h2] at h1 <;> cases h1
  | nat n =>
    simp only [mem_union, mem_range, reduceCtorEq, exists_false, or_self, iff_false, not_forall]
    refine ⟨range nat, isOpen_range_nat, ⟨n, rfl⟩, ?_⟩
    rintro ⟨_, ⟨_, h1⟩, ⟨_, h2⟩⟩
    rw [← h2] at h1; cases h1

/-- `CompactUltrafilterDoubledCantor` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace CompactUltrafilterDoubledCantor := by
  intro hcdh
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D₁ : Set CompactUltrafilterDoubledCantor := range nat ∪ base '' Q
  let D₂ : Set CompactUltrafilterDoubledCantor := D₁ ∪ {dup (fun _ ↦ false)}
  have hD₁cnt : D₁.Countable := (countable_range nat).union (hQcnt.image base)
  have hD₂cnt : D₂.Countable := hD₁cnt.union (countable_singleton _)
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | nat n => exact ⟨nat n, hxU, Or.inl ⟨n, rfl⟩⟩
    | infty =>
      have hcof : ({n : ℕ | nat n ∈ U}ᶜ : Set ℕ).Finite := hUo.2.1 hxU
      obtain ⟨n, hn⟩ := hcof.infinite_compl.nonempty
      exact ⟨nat n, by simpa only [compl_compl, mem_ofPred_eq] using hn, Or.inl ⟨n, rfl⟩⟩
    | base c =>
      obtain ⟨q, hqQ, hqb⟩ := hQdense.exists_mem_open hUo.2.2.1 ⟨c, hxU⟩
      exact ⟨base q, hqb, Or.inr ⟨q, hqQ, rfl⟩⟩
    | dup c =>
      obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
      obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hu
      exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono subset_union_left
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  have he_base : e '' range base = range base := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨U, hUo, hxU, hT2⟩ := (hasT2Nbhd_iff x).mpr hx
      refine (hasT2Nbhd_iff (e x)).mp ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e '' U : Set _) → U := fun z ↦ ⟨e.symm z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
        ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      obtain ⟨U, hUo, hyU, hT2⟩ := (hasT2Nbhd_iff y).mpr hy
      refine (hasT2Nbhd_iff (e.symm y)).mp ⟨e.symm '' U, e.symm.isOpenMap U hUo, ⟨y, hyU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e.symm '' U : Set _) → U := fun z ↦ ⟨e z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.injective (congrArg Subtype.val hab)))
        ((e.continuous.comp continuous_subtypeVal).subtype_mk _)
  have he_dup : e '' range dup = range dup := by
    have hcl : e '' closure (range base) = closure (range base) := by
      rw [Homeomorph.image_closure, he_base]
    have hdiff : e '' (closure (range base) \ range base) =
        closure (range base) \ range base := by
      rw [image_sdiff e.injective, hcl, he_base]
    have hset : closure (range base) \ range base = range dup := by
      rw [closure_range_base]
      ext x
      simp only [Set.mem_sdiff, mem_range]
      constructor
      · rintro ⟨⟨c, rfl⟩ | ⟨c, rfl⟩, hnot⟩
        · exact (hnot ⟨c, rfl⟩).elim
        · exact ⟨c, rfl⟩
      · rintro ⟨c, rfl⟩
        exact ⟨Or.inr ⟨c, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
    rwa [hset] at hdiff
  have hmem : dup (fun _ ↦ false) ∈ e '' D₁ := he.symm ▸ Or.inr rfl
  obtain ⟨x, hxD₁, hxe⟩ := hmem
  have hxdup : x ∈ range dup := by
    have : e x ∈ e '' range dup := by rw [he_dup, hxe]; exact ⟨fun _ ↦ false, rfl⟩
    exact (e.injective.mem_set_image).mp this
  obtain ⟨c, rfl⟩ := hxdup
  rcases hxD₁ with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h

end CompactUltrafilterDoubledCantor

/-! ### Part 2: `UltrafilterCorkscrewTree` and `UltrafilterCorkscrewTreeNonUrysohn` -/

namespace UltrafilterCorkscrewTree

section Generic

variable {B : Type} [TopologicalSpace B]

/-- An injection from `OmegaOne` into `HalfCorkscrew.Ord`, sending `α` to
`chart 0 (mkNat (↑α) 0)`. -/
private def omegaOrd (α : OmegaOne) : HalfCorkscrew.Ord :=
  ⟨chart 0 (UltrafilterPlank.mkNat (↑α) 0),
    (by intro h; cases h),
    fun m hm ↦ by
      have h := chart_injective 0 hm
      have h1 := congrArg (fun p : UltrafilterPlank ↦ p.val.1) h
      simp only [UltrafilterPlank.mkNat] at h1
      exact OnePoint.coe_ne_infty α h1⟩

private theorem omegaOrd_injective : Function.Injective omegaOrd := by
  intro α β h
  have h1 := chart_injective 0 (congrArg Subtype.val h)
  have h2 := congrArg (fun p : UltrafilterPlank ↦ p.val.1) h1
  simp only [UltrafilterPlank.mkNat, OnePoint.coe_eq_coe] at h2
  exact h2

/-- `HalfCorkscrew.Ord` is uncountable. -/
theorem not_countable_ord : ¬Countable HalfCorkscrew.Ord := by
  intro hcnt
  have : Countable OmegaOne := Function.Injective.countable omegaOrd_injective
  obtain ⟨f, hf⟩ := exists_surjective_nat OmegaOne
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ f
  obtain ⟨n, hn⟩ := hf a
  exact lt_irrefl a (hn ▸ ha n)

/-- `UltrafilterCorkscrewTree B` has a countable dispersion set (`range apex`) whenever `B` is
totally disconnected. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (UltrafilterCorkscrewTree B) := by
  refine ⟨range apex, countable_range apex, ?_⟩
  have heq : (range (apex (B := B)))ᶜ = (apex '' (univ : Set ℕ))ᶜ := by simp only [image_univ]
  rw [heq]
  exact isTotallyDisconnected_compl_apex (B := B) (B₀ := univ) Filter.univ_mem

/-- `UltrafilterCorkscrewTree B` is not first-countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology (UltrafilterCorkscrewTree B) := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (.apex 0 : UltrafilterCorkscrewTree B))
  have hslice (m : ℕ) : ∃ b : OmegaOne,
      slice 0 (Option.some b) ⊆ copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' U m := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem m)
    have hpre : IsOpen (copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' V) :=
      hVo.preimage (continuous_copy _)
    have htop : topPt 0 ∈ copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' V := by
      simpa only [mem_preimage, copy_topPt] using h0V
    obtain ⟨b, hb⟩ := exists_slice_subset_of_isOpen hpre htop
    exact ⟨b, hb.trans (preimage_mono hVU)⟩
  choose b hb using hslice
  obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  let p : HalfCorkscrew.Ord := omegaOrd c
  let x : UltrafilterCorkscrewTree B := .child (.apex 0) p
  have hx_ne : x ≠ .apex 0 := by intro h; dsimp only [x] at h; cases h
  have hclosed : IsClosed ({x} : Set (UltrafilterCorkscrewTree B)) := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ isClosed_copy_preimage_singleton w x⟩
    have : base ⁻¹' ({x} : Set (UltrafilterCorkscrewTree B)) = ∅ := by
      ext b'; simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false, x]
    rw [this]; exact isClosed_empty
  have hWnhds : ({x}ᶜ : Set (UltrafilterCorkscrewTree B)) ∈ 𝓝 (.apex 0) :=
    hclosed.isOpen_compl.mem_nhds hx_ne.symm
  obtain ⟨m, hmsub⟩ := hUbasis.mem_iff.mp hWnhds
  have hp_mem : p.val ∈ slice 0 (Option.some (b m)) := by
    refine ⟨UltrafilterPlank.mkNat (↑c) 0, ⟨rfl, ?_⟩, rfl⟩
    simp only [UltrafilterPlank.mkNat, onePointHomeomorphWithTop_coe]
    exact WithTop.coe_lt_coe.mpr (hc m)
  have hx_mem : x ∈ U m := by
    have := hb m hp_mem
    simpa only [ne_eq, mem_preimage, copy_ord] using this
  exact hmsub hx_mem rfl

/-- `UltrafilterCorkscrewTree B` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (UltrafilterCorkscrewTree B) := by
  intro ⟨⟨D, hDcnt, hDdense⟩⟩
  let p₀ : HalfCorkscrew.Ord := omegaOrd ⊥
  have hne (p : HalfCorkscrew.Ord) :
      (openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B)).Nonempty :=
    ⟨.child (.child (.apex 0) p) p₀,
      (child_mem_openDesc_iff_of_depth rfl p₀).mpr rfl⟩
  have hhit (p : HalfCorkscrew.Ord) :
      ∃ d ∈ D, d ∈ openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B) :=
    hDdense.exists_mem_open (isOpen_openDesc _) (hne p)
  choose f hfD hfmem using hhit
  have hdisj {p q : HalfCorkscrew.Ord} (hpq : p ≠ q) :
      Disjoint (openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B))
        (openDesc (.child (.apex 0) q : UltrafilterCorkscrewTree B)) := by
    rw [disjoint_left]
    intro z hzp hzq
    have hanc : ∀ {z : UltrafilterCorkscrewTree B} {w : UltrafilterCorkscrewTree B},
        w.depth = 1 → z ∈ openDesc w →
          (∀ {w' : UltrafilterCorkscrewTree B}, w'.depth = 1 → z ∈ openDesc w' → w = w') := by
      intro z
      induction z with
      | apex n => intro w _ h; have := depth_ge_of_mem_openDesc h; simp only [depth,
          nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero, and_false] at this
      | base b => intro w _ h; have := depth_ge_of_mem_openDesc h; simp only [depth,
          nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero, and_false] at this
      | child u r ih =>
        intro w hw hu w' hw' hu'
        by_cases hdu : u.depth = 1
        · have h1 := (child_mem_openDesc_iff_of_depth (hdu.trans hw.symm) r).mp hu
          have h2 := (child_mem_openDesc_iff_of_depth (hdu.trans hw'.symm) r).mp hu'
          exact h1.symm.trans h2
        · have hu_in : u ∈ openDesc w := by
            rw [openDesc, child_mem_descHull_iff] at hu
            rcases hu with ⟨_, hEq⟩ | ⟨hmem, _⟩
            · cases hEq; exact (hdu hw).elim
            · exact hmem
          have hu_in' : u ∈ openDesc w' := by
            rw [openDesc, child_mem_descHull_iff] at hu'
            rcases hu' with ⟨_, hEq⟩ | ⟨hmem, _⟩
            · cases hEq; exact (hdu hw').elim
            · exact hmem
          exact ih hw hu_in hw' hu_in'
    have heq := hanc (w := .child (.apex 0) p) rfl hzp (w' := .child (.apex 0) q) rfl hzq
    cases heq
    exact hpq rfl
  have hfinj : Function.Injective f := by
    intro p q hpq
    by_contra hne'
    exact disjoint_left.mp (hdisj hne') (hfmem p) (hpq ▸ hfmem q)
  have : Countable D := hDcnt.to_subtype
  have hcnt : Countable HalfCorkscrew.Ord :=
    Function.Injective.countable (f := fun p ↦ (⟨f p, hfD p⟩ : D))
      fun p q h ↦ hfinj (congrArg Subtype.val h)
  exact not_countable_ord hcnt

/-- `UltrafilterCorkscrewTree B` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace (UltrafilterCorkscrewTree B) := by
  intro hlind
  let p₀ : HalfCorkscrew.Ord := omegaOrd ⊥
  let c (p : HalfCorkscrew.Ord) : UltrafilterCorkscrewTree B := .child (.child (.apex 0) p) p₀
  let A : Set (UltrafilterCorkscrewTree B) := range c
  have hAclosed : IsClosed A := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' A = ∅ := by
        ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        rintro ⟨p, hp⟩; cases hp
      rw [this]; exact isClosed_empty
    · cases w with
      | apex n =>
        have : copy (.apex n) ⁻¹' A = ∅ := by
          ext z; rw [mem_copy_preimage]
          simp only [mem_empty_iff_false, iff_false]
          rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
        rw [this]; exact isClosed_empty
      | base b =>
        have : copy (.base b) ⁻¹' A = ∅ := by
          ext z; rw [mem_copy_preimage]
          simp only [mem_empty_iff_false, iff_false]
          rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
        rw [this]; exact isClosed_empty
      | child u q =>
        cases u with
        | apex n =>
          by_cases hn : n = 0
          · subst hn
            have : copy (.child (.apex 0) q) ⁻¹' A = {p₀.val} := by
              ext z; rw [mem_copy_preimage, mem_singleton_iff]
              constructor
              · rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨r, rfl, p, hp⟩)
                · cases hp
                · cases hp
                · cases hp; rfl
              · rintro rfl
                exact Or.inr (Or.inr ⟨p₀, rfl, q, rfl⟩)
            rw [this]; exact isClosed_singleton
          · have : copy (.child (.apex n) q) ⁻¹' A = ∅ := by
              ext z; rw [mem_copy_preimage]
              simp only [mem_empty_iff_false, iff_false]
              rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩)
              · cases hp
              · cases hp
              · cases hp; exact hn rfl
            rw [this]; exact isClosed_empty
        | base b =>
          have : copy (.child (.base b) q) ⁻¹' A = ∅ := by
            ext z; rw [mem_copy_preimage]
            simp only [mem_empty_iff_false, iff_false]
            rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
          rw [this]; exact isClosed_empty
        | child parent r =>
          have hfin : (copy (.child (.child parent r) q) ⁻¹' A).Finite := by
            refine (finite_singleton HalfCorkscrew.neg).subset fun z hz ↦ ?_
            rw [mem_copy_preimage] at hz
            rcases hz with ⟨rfl, _⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩
            · exact rfl
            · cases hp
            · cases hp
          exact hfin.isClosed
  have hAlind : IsLindelof A := hAclosed.isLindelof
  let U : HalfCorkscrew.Ord → Set (UltrafilterCorkscrewTree B) :=
    fun p ↦ openDesc (.child (.apex 0) p)
  have hcov : A ⊆ ⋃ p, U p := by
    rintro _ ⟨p, rfl⟩
    exact mem_iUnion.mpr ⟨p, (child_mem_openDesc_iff_of_depth rfl p₀).mpr rfl⟩
  obtain ⟨t, htcnt, htcov⟩ := hAlind.elim_countable_subcover U (fun p ↦ isOpen_openDesc _) hcov
  have hsurj : ∀ p : HalfCorkscrew.Ord, p ∈ t := by
    intro p
    obtain ⟨q, hqt, hmem⟩ := mem_iUnion₂.mp (htcov ⟨p, rfl⟩)
    have hEq := (child_mem_openDesc_iff_of_depth
      (w := .child (.apex 0) p) (w₀ := .child (.apex 0) q) rfl p₀).mp hmem
    cases hEq
    exact hqt
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable HalfCorkscrew.Ord :=
    Function.Injective.countable (f := fun p ↦ (⟨p, hsurj p⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  exact not_countable_ord hcnt

/-- `UltrafilterCorkscrewTree B` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace (UltrafilterCorkscrewTree B) := by
  intro hb
  let U (n : ℕ) : Set (UltrafilterCorkscrewTree B) := {x | n ≤ x.depth}
  have hUopen (n : ℕ) : IsOpen (U n) := by
    cases n with
    | zero =>
      have : U 0 = univ := by ext x; simp only [zero_le, ofPred_true, mem_univ, U]
      rw [this]; exact isOpen_univ
    | succ m =>
      rw [isOpen_iff]
      refine ⟨?_, fun w ↦ ?_⟩
      · have : base ⁻¹' U (m + 1) = ∅ := by ext b; simp only [Order.add_one_le_iff,
          preimage_ofPred_eq, depth, not_lt_zero, ofPred_false, mem_empty_iff_false, U]
        rw [this]; exact isOpen_empty
      · by_cases hw : m + 1 ≤ w.depth
        · have heq : copy w ⁻¹' U (m + 1) = (topPts univ)ᶜ := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨k, _, hk⟩ | ⟨p, rfl, _⟩)
              · rintro ⟨k, -, h⟩; exact topPt_ne_neg k h
              · simp only [Order.add_one_le_iff, mem_ofPred_eq, depth, not_lt_zero, U] at hk
              · rintro ⟨k, -, h⟩; exact p.property.2 k h.symm
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨k, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hw⟩
              · exact (hz ⟨k, trivial, rfl⟩).elim
              · exact Or.inr (Or.inr ⟨p, rfl, by simp [U, depth]; omega⟩)
          rw [heq]; exact (isClosed_topPts univ).isOpen_compl
        · by_cases hw' : w.depth = m
          · have heq : copy w ⁻¹' U (m + 1) = ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ := by
              ext z; rw [mem_copy_preimage]
              constructor
              · rintro (⟨_, h⟩ | ⟨k, _, h⟩ | ⟨p, rfl, _⟩)
                · exact (hw h).elim
                · simp only [Order.add_one_le_iff, mem_ofPred_eq, depth, not_lt_zero, U] at h
                · rintro (h | ⟨k, -, hk⟩)
                  · exact p.property.1 h
                  · exact p.property.2 k hk.symm
              · intro hz
                rcases halfCorkscrew_cases z with rfl | ⟨k, rfl⟩ | ⟨p, rfl⟩
                · exact (hz (Or.inl rfl)).elim
                · exact (hz (Or.inr ⟨k, trivial, rfl⟩)).elim
                · exact Or.inr (Or.inr ⟨p, rfl, by simp [U, depth, hw']⟩)
            rw [heq]; exact (isClosed_singleton.union (isClosed_topPts univ)).isOpen_compl
          · have heq : copy w ⁻¹' U (m + 1) = ∅ := by
              ext z; rw [mem_copy_preimage]
              simp only [mem_empty_iff_false, iff_false]
              rintro (⟨_, h⟩ | ⟨k, _, h⟩ | ⟨p, _, h⟩)
              · exact hw h
              · simp only [Order.add_one_le_iff, mem_ofPred_eq, depth, not_lt_zero, U] at h
              · simp [U, depth] at h; omega
            rw [heq]; exact isOpen_empty
  have hUdense (n : ℕ) : Dense (U n) := by
    rw [dense_iff_inter_open]
    intro V hVo ⟨w, hwV⟩
    have hstep : ∀ k, ∃ x ∈ V, k ≤ x.depth := by
      intro k
      induction k with
      | zero => exact ⟨w, hwV, Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨x, hxV, hxk⟩ := ih
        have hpre : IsOpen (copy x ⁻¹' V) := hVo.preimage (continuous_copy x)
        have hneg : HalfCorkscrew.neg ∈ copy x ⁻¹' V := by simpa only [mem_preimage,
            copy_neg] using hxV
        obtain ⟨N, -, hNsub⟩ := exists_tail_subset_of_isOpen hpre hneg
        let z : HalfCorkscrew := chart (N + 2) (UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0)
        have hz_tail : z ∈ tail N :=
          Or.inr ⟨N + 2, by omega, UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0, rfl⟩
        have hz_ne_neg : z ≠ .neg := by intro h; dsimp only [z] at h; cases h
        have hz_ne_top : ∀ m, z ≠ topPt m := fun m h ↦ by
          have hpH : UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0 ∉ UltrafilterPlank.H := fun hH ↦
            UltrafilterNat.ofNat_ne_infty 0 hH
          have hpK : UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0 ∉ UltrafilterPlank.K := fun hK ↦
            OnePoint.coe_ne_infty ⊥ hK
          obtain ⟨hs, _⟩ := HalfCorkscrew.point.inj h
          simp only [slot, hpH, ↓reduceIte, hpK, Nat.zero_div, zero_add, Nat.reduceDiv, ite_self,
              Nat.add_eq_zero_iff, OfNat.ofNat_ne_zero, and_false] at hs
        let p : HalfCorkscrew.Ord := ⟨z, hz_ne_neg, hz_ne_top⟩
        have hxmem : .child x p ∈ V := by
          rw [← copy_ord x p]
          exact hNsub hz_tail
        exact ⟨.child x p, hxmem, by simp only [depth, add_le_add_iff_right]; omega⟩
    obtain ⟨x, hxV, hxn⟩ := hstep n
    exact ⟨x, hxV, hxn⟩
  have hbd := hb.baire_property U hUopen hUdense
  obtain ⟨x, hx⟩ := hbd.nonempty
  have : x.depth + 1 ≤ x.depth := mem_iInter.mp hx (x.depth + 1)
  omega

/-- Collapse the base space `B` to `PUnit` inside `UltrafilterCorkscrewTree`. -/
private def collapse : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree PUnit
  | .apex n => .apex n
  | .base _ => .base ()
  | .child w p => .child (collapse w) p

omit [TopologicalSpace B] in
private theorem collapse_copy (w : UltrafilterCorkscrewTree B) (x : HalfCorkscrew) :
    collapse (copy w x) = copy (collapse w) x := by
  rcases halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp only [copy_neg]
  · simp only [copy_topPt, collapse]
  · simp only [ne_eq, copy_ord, collapse]

private theorem continuous_collapse : Continuous (collapse (B := B)) := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' (collapse ⁻¹' U) =
        if (.base () : UltrafilterCorkscrewTree PUnit) ∈ U then univ else ∅ := by
      ext b; by_cases h : (.base () : UltrafilterCorkscrewTree PUnit) ∈ U <;> simp [collapse, h]
    rw [this]; split_ifs <;> [exact isOpen_univ; exact isOpen_empty]
  · have : copy w ⁻¹' (collapse ⁻¹' U) = copy (collapse w) ⁻¹' U := by
      ext x; simp only [mem_preimage, collapse_copy]
    rw [this]; exact hUo.2 (collapse w)

/-- If `B` is not Urysohn (`¬T25Space B`), then `UltrafilterCorkscrewTree B` is not homogeneous. -/
theorem not_homogeneousSpace_of_not_t25Space (hB : ¬T25Space B) :
    ¬HomogeneousSpace (UltrafilterCorkscrewTree B) := by
  intro hhom
  have hnot : ¬T25Space (UltrafilterCorkscrewTree B) := not_t25Space_of_not hB
  have hex : ∃ x y : UltrafilterCorkscrewTree B, x ≠ y ∧
      ∀ U ∈ 𝓝 x, ∀ V ∈ 𝓝 y, ¬Disjoint (closure U) (closure V) := by
    by_contra hall
    push Not at hall
    apply hnot
    exact ⟨fun x y hxy ↦ by
      obtain ⟨U, hU, V, hV, hdisj⟩ := hall x y hxy
      exact ((𝓝 x).basis_sets.lift'_closure.disjoint_iff
        (𝓝 y).basis_sets.lift'_closure).2 ⟨U, hU, V, hV, hdisj⟩⟩
  obtain ⟨x, y, hxy, hnosep⟩ := hex
  obtain ⟨e, he⟩ := hhom.out x (.apex 0)
  have hene : e y ≠ .apex 0 := by rw [← he]; exact e.injective.ne hxy.symm
  have hcol_ne : collapse (e y) ≠ collapse (.apex 0 : UltrafilterCorkscrewTree B) := by
    cases h : e y with
    | apex n =>
      intro hc
      have : n = 0 := apex_injective hc
      exact hene (by rw [h, this])
    | base _ => intro hc; cases hc
    | child _ _ => intro hc; cases hc
  let : T25Space (UltrafilterCorkscrewTree PUnit) := UltrafilterCorkscrewTree.t25Space
  obtain ⟨U, hU, V, hV, hdisj⟩ := exists_nhds_disjoint_closure hcol_ne
  let f : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree PUnit := collapse ∘ e
  have hf : Continuous f := continuous_collapse.comp e.continuous
  have hV' : f ⁻¹' V ∈ 𝓝 x := by
    have : f x = collapse (.apex 0 : UltrafilterCorkscrewTree B) := by simp only [
        Function.comp_apply, he, f]
    exact hf.continuousAt.preimage_mem_nhds (this ▸ hV)
  have hU' : f ⁻¹' U ∈ 𝓝 y := hf.continuousAt.preimage_mem_nhds hU
  apply hnosep (f ⁻¹' V) hV' (f ⁻¹' U) hU'
  exact (hdisj.symm.preimage f).mono (hf.closure_preimage_subset V) (hf.closure_preimage_subset U)

end Generic

end UltrafilterCorkscrewTree

namespace UltrafilterCorkscrewTreeNonUrysohn

/-- `UltrafilterCorkscrewTreeNonUrysohn` has a countable dispersion set. -/
theorem hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.hasCountableDispersionSet

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not first-countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_firstCountableTopology

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_separableSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_lindelofSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_baireSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_homogeneousSpace_of_not_t25Space NonUrysohn.not_t25Space

end UltrafilterCorkscrewTreeNonUrysohn

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.MengerErdos
section _Consolidated_011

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
end _Consolidated_011

-- Source: TopologyByExample.Theorems.MengerIntervals
section _Consolidated_012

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
    simpa only [one_div, gt_iff_lt, Rat.cast_inv, Rat.cast_ofNat] using hh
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
    simp only [h, not_true_eq_false, le_iff_lt_or_eq, hn, or_false, false_or]
  simp only [h, not_false_eq_true, true_or]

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
end _Consolidated_012

-- Source: TopologyByExample.Theorems.MichaelProductMetacompact
section _Consolidated_013

/-!
# Metacompactness of the Michael line times the Baire space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample.MichaelLineTimesIrrationals

/-- The Michael line times the Baire space is metacompact. -/
theorem metacompactSpace : MetacompactSpace (MichaelLine × (ℕ → ℕ)) := by
  let I : Set MichaelLine := {x | Irrational (MichaelLine.toReal x)}
  have hIo : IsOpen I := MichaelLine.isOpen_of_forall_irrational fun _ hx ↦ hx
  let : DiscreteTopology I := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have he : ({x} : Set I) = Subtype.val ⁻¹' ({(x : MichaelLine)} : Set MichaelLine) := by
      ext y
      simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
    rw [he]
    exact (MichaelLine.isOpen_singleton x.property).preimage continuous_subtypeVal
  let D : Set (MichaelLine × (ℕ → ℕ)) := I ×ˢ univ
  have hDo : IsOpen D := hIo.prod isOpen_univ
  have hDm : MetacompactSpace D := by
    let : ParacompactSpace (I × (univ : Set (ℕ → ℕ))) :=
      paracompactSpace_of_pseudoMetrizableSpace
    exact (TopologyByExample.Homeomorph.metacompactSpace_iff (Homeomorph.Set.prod I univ)).mpr
      inferInstance
  let f : (MichaelLine × (ℕ → ℕ)) ≃ (ℝ × (ℕ → ℕ)) :=
    MichaelLine.toReal.prodCongr (Equiv.refl _)
  have hf : Continuous f := MichaelLine.continuous_toReal.prodMap continuous_id
  let t' : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := inferInstance
  let t : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := induced f inferInstance
  have hsource : ∀ S : Set (MichaelLine × (ℕ → ℕ)),
      @MetacompactSpace S (induced Subtype.val t) := by
    let : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := t
    let : MetrizableSpace (MichaelLine × (ℕ → ℕ)) :=
      (IsEmbedding.mk ⟨rfl⟩ f.injective).metrizableSpace
    intro S
    let : ParacompactSpace S := paracompactSpace_of_pseudoMetrizableSpace
    infer_instance
  apply @metacompactSpace_of_refinement_on_open_part _ t hsource t'
    (continuous_iff_le_induced.mp hf) D hDo hDm
  intro x hx
  have hxI : ¬ Irrational (MichaelLine.toReal x.1) := fun h ↦ hx ⟨h, mem_univ _⟩
  change @nhds (MichaelLine × (ℕ → ℕ)) t' x =
    @nhds _ (induced f inferInstance) x
  rw [nhds_induced]
  rw [nhds_prod_eq, MichaelLine.nhds_of_not_irrational hxI, nhds_prod_eq]
  simpa [f, Filter.comap_id] using
    (Filter.comap_prodMap_prod MichaelLine.toReal id
      (𝓝 (MichaelLine.toReal x.1)) (𝓝 x.2)).symm

end TopologyByExample.MichaelLineTimesIrrationals

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.OrderRefinement
section _Consolidated_014

/-!
# Refining a topology by principal initial sets

A reflexive transitive relation gives a refinement whose local bases are the
old local bases intersected with the principal initial set of the point.
Closed relations preserve regularity and zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrderRefinement

universe u
variable {X : Type u} [t : TopologicalSpace X] (R : X → X → Prop)

/-- The principal initial set of a point for a reflexive relation. -/
def initial (x : X) : Set X := {y | R y x}

/-- The topology obtained by adjoining all principal initial sets. -/
@[instance_reducible] def topology : TopologicalSpace X := t ⊓ generateFrom (range (initial R))

/-- The refinement is finer than the original topology. -/
theorem topology_le : topology R ≤ t := inf_le_left

/-- Every original open set remains open. -/
theorem isOpen_of_isOpen {U : Set X} (hU : IsOpen U) :
    @IsOpen X (topology R) U :=
  TopologicalSpace.le_def.mp (topology_le R) U hU

/-- Every original closed set remains closed. -/
theorem isClosed_of_isClosed {U : Set X} (hU : IsClosed U) :
    @IsClosed X (topology R) U := by
  exact (@isOpen_compl_iff X U (topology R)).mp
    (isOpen_of_isOpen R hU.isOpen_compl)

/-- Principal initial sets are open in the refined topology. -/
theorem isOpen_initial (x : X) : @IsOpen X (topology R) (initial R x) :=
  TopologicalSpace.le_def.mp inf_le_right _
    (isOpen_generateFrom_of_mem (mem_range_self x))

/-- For a preorder, the refined neighbourhood filter is the trace on the initial set. -/
theorem nhds_eq (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @nhds X (topology R) x = 𝓝 x ⊓ 𝓟 (initial R x) := by
  rw [topology, nhds_inf, nhds_generateFrom]
  congr 1
  apply le_antisymm
  · exact iInf₂_le _ ⟨hrefl x, mem_range_self x⟩
  · refine le_iInf₂ fun U hU => ?_
    obtain ⟨y, rfl⟩ := hU.2
    exact principal_mono.mpr fun z hz => htrans hz hU.1

/-- Every refined neighbourhood contains the initial trace of an old neighbourhood. -/
theorem exists_nhds_trace (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {U : Set X} (hU : U ∈ @nhds X (topology R) x) :
    ∃ V ∈ 𝓝 x, V ∩ initial R x ⊆ U := by
  rw [nhds_eq R hrefl htrans, mem_inf_principal] at hU
  exact ⟨_, hU, fun _ hz => hz.1 hz.2⟩

/-- Intersecting an original local base with the initial set gives a refined local base. -/
theorem isLocalBase_image (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {B : Set (Set X)} (hB : CardinalFunctions.IsLocalBase x B) :
    @CardinalFunctions.IsLocalBase X (topology R) x
      ((fun U => U ∩ initial R x) '' B) := by
  refine @CardinalFunctions.IsLocalBase.mk X (topology R) x _ ?_ ?_
  · rintro U ⟨V, hV, rfl⟩
    rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter (hB.mem_nhds V hV) (mem_principal_self _) Subset.rfl
  · intro U hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨W, hW, hWV⟩ := hB.cofinal V hV
    exact ⟨W ∩ initial R x, mem_image_of_mem _ hW,
      (inter_subset_inter_left _ hWV).trans hVU⟩

/-- Adjoining the initial sets of a preorder does not increase any local character. -/
theorem localCharacter_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @CardinalFunctions.localCharacter X (topology R) x ≤
      CardinalFunctions.localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := CardinalFunctions.exists_localBase_cardinal_eq x
  exact ((@CardinalFunctions.IsLocalBase.localCharacter_le X (topology R) x _
    (isLocalBase_image R hrefl htrans hB)).trans mk_image_le).trans_eq hcard

/-- Adjoining the initial sets of a preorder does not increase the character of the space. -/
theorem character_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @CardinalFunctions.character X (topology R) ≤ CardinalFunctions.character X := by
  apply ciSup_le'
  intro x
  exact (localCharacter_le R hrefl htrans x).trans
    (CardinalFunctions.localCharacter_le_character x)

/-- Refining a Hausdorff topology preserves the Hausdorff property. -/
theorem t2Space [T2Space X] : @T2Space X (topology R) :=
  t2Space_antitone (topology_le R) inferInstance

variable (hclosed : IsClosed {p : X × X | R p.1 p.2})
include hclosed

/-- A closed relation has closed principal initial sets in the original topology. -/
theorem isClosed_initial (x : X) : IsClosed (initial R x) :=
  hclosed.preimage (continuous_id.prodMk continuous_const)

/-- For a closed relation every adjoined initial set is clopen. -/
theorem isClopen_initial (x : X) : @IsClopen X (topology R) (initial R x) :=
  ⟨isClosed_of_isClosed R (isClosed_initial R hclosed x), isOpen_initial R x⟩

/-- The refined closure of an initial trace lies in the old closure intersected with that trace. -/
theorem closure_inter_subset (U : Set X) (x : X) :
    @closure X (topology R) (U ∩ initial R x) ⊆ closure U ∩ initial R x := by
  apply @closure_minimal X (topology R)
  · exact inter_subset_inter_left _ subset_closure
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R isClosed_closure) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves regularity. -/
theorem regularSpace [RegularSpace X] (hrefl : ∀ x, R x x)
    (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @RegularSpace X (topology R) := by
  apply @RegularSpace.of_exists_mem_nhds_isClosed_subset X (topology R)
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
  obtain ⟨K, hK, hKc, hKV⟩ := exists_mem_nhds_isClosed_subset hV
  refine ⟨K ∩ initial R x, ?_, ?_, (inter_subset_inter_left _ hKV).trans hVU⟩
  · rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter hK (mem_principal_self _) Subset.rfl
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R hKc) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves zero-dimensionality. -/
theorem zeroDimensionalSpace [ZeroDimensionalSpace X]
    (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @ZeroDimensionalSpace X (topology R) := by
  rw [@zeroDimensionalSpace_iff_nhds_hasBasis_isClopen X (topology R)]
  intro x
  constructor
  intro U
  constructor
  · intro hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨K, ⟨hK, hxK⟩, hKV⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp hV
    refine ⟨K ∩ initial R x, ⟨?_, ⟨hxK, hrefl x⟩⟩,
      (inter_subset_inter_left _ hKV).trans hVU⟩
    exact @IsClopen.inter X (topology R) _ _
      ⟨isClosed_of_isClosed R hK.isClosed, isOpen_of_isOpen R hK.isOpen⟩
      (isClopen_initial R hclosed x)
  · rintro ⟨V, ⟨hV, hxV⟩, hVU⟩
    exact mem_of_superset (@IsOpen.mem_nhds X (topology R) x V hV.2 hxV) hVU

end TopologyByExample.OrderRefinement

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.RefinementSequences
section _Consolidated_015

/-!
# Convergence under cofinite refinement

A closure point in the refinement either receives an injective sequence of
points specializing to it, or remains in the original closure after all
points specializing to it have been removed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteRefinement

variable {X : Type*} [TopologicalSpace X]

private def touches (x y : X) := ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U

private theorem lift_limit {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    (ht : Tendsto f l (𝓝 x)) (hf : ∀ a, ∀ᶠ i in l, f i ≠ a) :
    Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨U,F,hu,hF,hx,hsub⟩ := mem_nhds_iff.mp hw
  have hev : ∀ᶠ i in l, ∀ y ∈ F, f i ≠ y := (eventually_all_finite hF).mpr fun y _ ↦ hf y
  filter_upwards [ht.eventually (hu.eventually_mem hx.1), hev] with i hi h
  exact hsub ⟨hi, fun ha ↦ h _ ha rfl⟩

private theorem lift_closure {A : Set X} {x : X} (hx : x ∈ closure A)
    (ha : ∀ y ∈ A, ¬ touches x y) : mk x ∈ closure (mk '' A) := by
  apply mem_closure_iff.mpr
  intro W hw h
  obtain ⟨U,F,hu,hF,hx',hsub⟩ := isOpen_iff.mp hw _ h
  obtain ⟨V,hv,ho,hxv,he⟩ := avoid hu hF hx'.1
  obtain ⟨y,hy,hy'⟩ := mem_closure_iff.mp hx V ho hxv
  exact ⟨mk y, hsub ⟨hv hy, fun hf ↦ ha y hy' fun T ht hxt ↦ he T ht hxt ⟨hy,hf⟩⟩,
    mem_image_of_mem _ hy'⟩

private theorem split_closure {A : Set (CofiniteRefinement X)} {x : CofiniteRefinement X}
    (hx : x ∈ closure A) : x ∈ seqClosure A ∨
      ∃ B : Set X, (∀ y ∈ B, mk y ∈ A) ∧ x.val ∈ closure B ∧ ∀ y ∈ B, ¬ touches x.val y := by
  let S := {y : X | mk y ∈ A ∧ touches x.val y}
  by_cases hs : S.Finite
  · by_cases h : x ∈ A
    · exact .inl ⟨fun _ ↦ x, fun _ ↦ h, tendsto_const_nhds⟩
    right
    refine ⟨(mk ⁻¹' A) \ S,fun _ hy ↦ hy.1,mem_closure_iff.mpr ?_,
      fun _ hy ht ↦ hy.2 ⟨hy.1,ht⟩⟩
    intro U hu hxu
    obtain ⟨y,hy,ha⟩ := mem_closure_iff.mp hx _ (isOpen_basic hu hs)
      ⟨hxu,fun he ↦ h he.1⟩
    exact ⟨y.val,hy.1,ha,hy.2⟩
  · left
    let e := Set.Infinite.natEmbedding S hs
    let f : ℕ → X := fun n ↦ (e n).val
    have hi : Function.Injective f := Subtype.val_injective.comp e.injective
    refine ⟨fun n ↦ mk (f n), fun n ↦ (e n).property.1, lift_limit ?_ ?_⟩
    · apply tendsto_nhds.mpr
      intro U hu hx
      exact Eventually.of_forall fun n ↦ (e n).property.2 U hu hx
    · intro a
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

private theorem avoid_value {ι : Type*} {l : Filter ι} {f : ι → X} {x a : X}
    (ht : Tendsto f l (𝓝 x)) (ha : ¬ touches x a) : ∀ᶠ i in l, f i ≠ a := by
  unfold touches at ha
  push Not at ha
  obtain ⟨U,hu,hx,ha⟩ := ha
  filter_upwards [ht.eventually (hu.eventually_mem hx)] with i hi
  exact fun h ↦ ha (h ▸ hi)

private theorem lift_subset {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    {B : Set X} (hb : ∀ y ∈ B, ¬ touches x y) (hf : ∀ i, f i ∈ B)
    (ht : Tendsto f l (𝓝 x)) : Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  apply lift_limit ht
  intro a
  by_cases h : a ∈ B
  · exact avoid_value ht (hb a h)
  exact Eventually.of_forall fun i he ↦ h (he ▸ hf i)

private theorem touch_limit {x y : X} (h : touches x y) :
    Tendsto (fun _ : ℕ ↦ y) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun U hu hx ↦ Eventually.of_forall fun _ ↦ h U hu hx

omit [TopologicalSpace X] in
private theorem val_mem {y : CofiniteRefinement X} {A : Set X} (h : y ∈ mk '' A) :
    y.val ∈ A := by
  obtain ⟨a, ha, rfl⟩ := h
  exact ha

/-- Cofinite refinement preserves and reflects countable tightness. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (CofiniteRefinement X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton _,
        mem_closure_iff.mpr fun U hu hx ↦ ⟨a,h U hu hx,rfl⟩⟩
    push Not at he
    obtain ⟨C,hc,hcc,hx'⟩ := h.out _ _ (lift_closure hx he)
    refine ⟨val '' C, ?_, hcc.image _, image_closure_subset_closure_image continuous_val
      (mem_image_of_mem _ hx')⟩
    rintro _ ⟨y,hy,rfl⟩
    exact val_mem (hc hy)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact ⟨range f, range_subset_iff.mpr hf, countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C,hc,hcc,hx''⟩ := h.out _ _ hx'
  exact ⟨mk '' C, image_subset_iff.mpr (fun y hy ↦ hb y (hc hy)), hcc.image _,
    lift_closure hx'' fun y hy ↦ ha y (hc hy)⟩

/-- Cofinite refinement preserves and reflects the Fréchet–Urysohn property. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (CofiniteRefinement X) ↔ FrechetUrysohnSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨fun _ ↦ a, fun _ ↦ ha, touch_limit h⟩
    push Not at he
    obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ (lift_closure hx he)
    exact ⟨val ∘ f, fun i ↦ val_mem (hf i), continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with h' | ⟨B,hb,hx',ha⟩
  · exact h'
  obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ hx'
  exact ⟨_, fun n ↦ hb _ (hf n), lift_subset ha hf ht⟩

/-- Cofinite refinement preserves and reflects radiality. -/
theorem radialSpace_iff : RadialSpace (CofiniteRefinement X) ↔ RadialSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact exists_wellOrdered_subset_of_net (fun _ ↦ ha) (touch_limit h)
    push Not at he
    obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ (lift_closure hx he)
    exact exists_wellOrdered_subset_of_net (fun i : S ↦ val_mem (hs i.property))
      (continuous_val.continuousAt.tendsto.comp ht)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact exists_wellOrdered_subset_of_net hf ht
  obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ hx'
  exact exists_wellOrdered_subset_of_net (fun i : S ↦ hb _ (hs i.property))
    (lift_subset ha (fun i : S ↦ hs i.property) ht)

/-- Cofinite refinement preserves and reflects sequentiality. -/
theorem sequentialSpace_iff : SequentialSpace (CofiniteRefinement X) ↔ SequentialSpace X := by
  constructor
  · intro h
    refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha',ht⟩ := he
      exact ha (fun _ ↦ ha') (touch_limit ht)
    push Not at he
    have hc : IsClosed (mk '' A) := by
      apply h.isClosed_of_seq
      intro f p hf ht
      exact mem_image_of_mem mk (ha (fun i ↦ val_mem (hf i))
        (continuous_val.continuousAt.tendsto.comp ht))
    exact val_mem (hc.closure_subset (lift_closure hx he))
  intro h
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',hn⟩
  · exact ha hf ht
  by_contra hxa
  let D := {a : X | mk a ∈ A ∧ ¬ touches x.val a}
  let C := {z : X | ∃ a ∈ D, touches z a}
  have hc : IsClosed C := by
    apply h.isClosed_of_seq
    intro f z hf ht
    choose a had hfa using hf
    have ht' : Tendsto a atTop (𝓝 z) := by
      apply tendsto_nhds.mpr
      intro U hu hz
      filter_upwards [ht.eventually (hu.eventually_mem hz)] with i hi
      exact hfa i U hu hi
    have hnz : ¬ touches x.val z := by
      intro hz
      have htx : Tendsto a atTop (𝓝 x.val) :=
        tendsto_nhds.mpr fun U hu hx ↦ ht'.eventually (hu.eventually_mem (hz U hu hx))
      exact hxa (ha (fun i ↦ (had i).1) (lift_subset (B := D) (fun _ h ↦ h.2) had htx))
    by_cases he : ∃ y ∈ D, touches z y
    · exact he
    push Not at he
    exact ⟨z, ⟨ha (fun i ↦ (had i).1) (lift_subset he had ht'), hnz⟩, fun _ _ h ↦ h⟩
  have hbc : B ⊆ C := fun y hy ↦ ⟨y,⟨hb y hy,hn y hy⟩,fun _ _ h ↦ h⟩
  obtain ⟨a,had,hta⟩ := closure_minimal hbc hc hx'
  exact had.2 hta

/-- Compactness of countable closures passes to the refinement. -/
theorem omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (CofiniteRefinement X), s.Countable → IsCompact (closure s) := by
  intro s hs
  have hc : IsCompact (val ⁻¹' closure (val '' s)) := by
    rw [isCompact_iff, image_preimage_eq _ val_surjective]
    exact h _ (hs.image _)
  exact hc.of_isClosed_subset isClosed_closure
    (closure_minimal (fun y hy ↦ subset_closure (mem_image_of_mem _ hy))
      (isClosed_closure.preimage continuous_val))

/-! ## Consequences of the continuous bijection to the original space -/

theorem reflectConnected (h : PreconnectedSpace (CofiniteRefinement X)) : PreconnectedSpace X :=
  preconnectedSpace_of_surjective val_surjective continuous_val

theorem reflectHyperconnected (h : PreirreducibleSpace (CofiniteRefinement X)) :
    PreirreducibleSpace X :=
  val_surjective.preirreducibleSpace continuous_val

theorem reflectSeparable (h : SeparableSpace (CofiniteRefinement X)) : SeparableSpace X :=
  val_surjective.denseRange.separableSpace continuous_val

theorem reflectHereditarilySeparable (h : HereditarilySeparableSpace (CofiniteRefinement X)) :
    HereditarilySeparableSpace X := by
  refine ⟨fun A ↦ ?_⟩
  let f : (val ⁻¹' A) → A := fun a ↦ ⟨a.val.val,a.property⟩
  have hs : Function.Surjective f := fun a ↦ ⟨⟨mk a.val,a.property⟩,rfl⟩
  have := h.out (val ⁻¹' A)
  exact hs.denseRange.separableSpace ((continuous_val.comp continuous_subtypeVal).subtype_mk _)

theorem reflectPseudocompact (h : PseudocompactSpace (CofiniteRefinement X)) :
    PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := h.bddAbove_and_bddBelow_range
    ⟨f ∘ val, f.continuous.comp continuous_val⟩
  exact ⟨⟨a,forall_mem_range.mpr fun x ↦ ha ⟨mk x,rfl⟩⟩,
    ⟨b,forall_mem_range.mpr fun x ↦ hb ⟨mk x,rfl⟩⟩⟩

theorem reflectStronglyConnected (h : StronglyConnectedSpace (CofiniteRefinement X)) :
    StronglyConnectedSpace X :=
  ⟨fun f x y ↦ h.apply_eq_apply ⟨f ∘ val,f.continuous.comp continuous_val⟩ (mk x) (mk y)⟩

theorem reflectCcc (h : ∀ S : Set (Set (CofiniteRefinement X)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_continuous_surjective continuous_val val_surjective h

private theorem lift_disconnected {A : Set X} (ha : IsTotallyDisconnected A) :
    IsTotallyDisconnected (val ⁻¹' A) := by
  intro B hb hc x hx y hy
  have hs := ha (val '' B) (image_subset_iff.mpr hb) (hc.image _ continuous_val.continuousOn)
  exact val_injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem countableDispersion (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet (CofiniteRefinement X) := by
  obtain ⟨D,hd,ht⟩ := h.exists_set
  exact ⟨val ⁻¹' D,hd.preimage val_injective,lift_disconnected ht⟩

theorem isolated (h : HasIsolatedPoint X) : HasIsolatedPoint (CofiniteRefinement X) := by
  obtain ⟨p,hp⟩ := h.exists_isOpen_singleton
  have he : ({mk p} : Set (CofiniteRefinement X)) = val ⁻¹' {p} := by
    ext x
    exact ⟨fun h ↦ congrArg val (show x = mk p from h), fun h ↦ val_injective h⟩
  exact ⟨mk p,he.symm ▸ hp.preimage continuous_val⟩

theorem scattered (h : ScatteredSpace X) : ScatteredSpace (CofiniteRefinement X) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro A ha
  obtain ⟨_,⟨x,hx,rfl⟩,U,hu,hs⟩ := scatteredSpace_iff_exists_isolated.mp h _ (ha.image val)
  exact ⟨x,hx,val ⁻¹' U,continuous_val.continuousAt hu,fun y hy ↦
    val_injective (hs ⟨hy.1,mem_image_of_mem _ hy.2⟩)⟩

theorem finiteRank (h : FiniteCantorBendixsonRankSpace X) :
    FiniteCantorBendixsonRankSpace (CofiniteRefinement X) := by
  have aux (n : ℕ) : cbDerivedSetIter n (univ : Set (CofiniteRefinement X)) ⊆
      val ⁻¹' cbDerivedSetIter n univ := by
    induction n with
    | zero => exact subset_univ _
    | succ n ih =>
      rw [cbDerivedSetIter, cbDerivedSetIter]
      intro x hx
      refine ⟨ih hx.1, closure_mono ?_
        (image_closure_subset_closure_image continuous_val (mem_image_of_mem _ hx.2))⟩
      rintro _ ⟨y,hy,rfl⟩
      exact ⟨ih hy.1,fun he ↦ hy.2 (val_injective he)⟩
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  exact ⟨n,eq_empty_of_subset_empty (by simpa [hn] using aux n)⟩

omit [TopologicalSpace X] in
theorem subsingleton_iff : Subsingleton (CofiniteRefinement X) ↔ Subsingleton X :=
  equiv.subsingleton_congr

omit [TopologicalSpace X] in
theorem cardinalityC_iff :
    Cardinal.mk (CofiniteRefinement X) = Cardinal.continuum ↔
      Cardinal.mk X = Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLtC_iff :
    Cardinal.mk (CofiniteRefinement X) < Cardinal.continuum ↔
      Cardinal.mk X < Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLeC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ Cardinal.continuum ↔
      Cardinal.mk X ≤ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLePowerC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ 2 ^ Cardinal.continuum ↔
      Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

/-- An injective sequence in the original space converges to exactly the same
points in the refinement. -/
theorem nontrivialConvergentSequence_iff :
    HasNontrivialConvergentSequence (CofiniteRefinement X) ↔ HasNontrivialConvergentSequence X := by
  constructor
  · intro h
    obtain ⟨f,x,hi,ht⟩ := h.out
    exact ⟨val ∘ f,x.val,val_injective.comp hi,continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  obtain ⟨f,x,hi,ht⟩ := h.out
  refine ⟨mk ∘ f,mk x,equiv.symm.injective.comp hi,lift_limit ht ?_⟩
  intro a
  rw [← Nat.cofinite_eq_atTop]
  exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

theorem sequentiallyDiscrete (h : SequentiallyDiscreteSpace X) :
    SequentiallyDiscreteSpace (CofiniteRefinement X) :=
  ⟨fun f x ht ↦ (h.eventually_eq_of_tendsto (val ∘ f) x.val
    (continuous_val.continuousAt.tendsto.comp ht)).mono fun _ h ↦ val_injective h⟩

theorem uniqueSequentialLimits (h : UniqueSequentialLimitsSpace X) :
    UniqueSequentialLimitsSpace (CofiniteRefinement X) :=
  ⟨fun h₁ h₂ ↦ val_injective (h.eq_of_tendsto (continuous_val.continuousAt.tendsto.comp h₁)
    (continuous_val.continuousAt.tendsto.comp h₂))⟩

end TopologyByExample.CofiniteRefinement

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.SigmaVectors
section _Consolidated_016

/-!
# Countably supported vectors in a product of real lines

The Σ-product is a real topological vector space. With uncountably many coordinates
its closed unit cube is countably compact but noncompact, obstructing Dieudonné completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PointGames

variable {Γ : Type*}

/-- Countably supported functions form a real linear subspace. -/
theorem sigma_vector : RealVectorTopologySpace (sigmaGroup Γ) := by
  let M : Submodule ℝ (Γ → ℝ) :=
    ⟨(sigmaGroup Γ).toAddSubmonoid, fun c x hx ↦ by
      have hs : {i | x i ≠ 0}.Countable := hx
      change {i | (c • x) i ≠ 0}.Countable
      apply hs.mono
      intro i hi
      exact fun hx ↦ hi (by simp only [Pi.smul_apply, hx, smul_eq_mul, mul_zero])⟩
  change RealVectorTopologySpace M
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- Vectors with coordinates in the closed unit interval. -/
def sigmaCube (Γ : Type*) : Set (sigmaGroup Γ) :=
  {x | ∀ i, x.val i ∈ Icc (0 : ℝ) 1}

private theorem compact_limit : IsCountablyCompact (sigmaCube Γ) := by
  classical
  apply isCountablyCompact_iff_seq_clusterPt.mpr
  intro x hx
  let J := ⋃ n : ℕ, {i | (x n).val i ≠ 0}
  have hJ : J.Countable := countable_iUnion fun n ↦ (x n).property
  let A (i : Γ) := if i ∈ J then Icc (0 : ℝ) 1 else {0}
  let K := {y : Γ → ℝ | ∀ i, y i ∈ A i}
  have hc : IsCompact K := isCompact_pi_infinite (s := A) fun i ↦ by
    unfold A
    split
    · exact isCompact_Icc
    exact isCompact_singleton
  have hr : K ⊆ range (Subtype.val : sigmaGroup Γ → Γ → ℝ) := by
    intro y hy
    refine ⟨⟨y, ?_⟩, rfl⟩
    change {i | y i ≠ 0}.Countable
    refine hJ.mono fun i hi ↦ by_contra fun hn ↦ hi ?_
    simpa [A, hn] using hy i
  have hv := IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hc hr
  have hseq : ∀ᶠ n in atTop, (x n).val ∈ K := by
    filter_upwards [hx] with n hn i
    by_cases h : i ∈ J
    · simpa [A, h] using hn i
    have he : (x n).val i = 0 :=
      by_contra fun he ↦ h (mem_iUnion.mpr ⟨n, he⟩)
    simp only [h, ↓reduceIte, he, mem_singleton_iff, A]
  obtain ⟨y, hy, hcl⟩ := isCountablyCompact_iff_seq_clusterPt.mp hv.isCountablyCompact x hseq
  refine ⟨y, fun i ↦ ?_, hcl⟩
  have hm : y.val i ∈ A i := hy i
  by_cases h : i ∈ J
  · simpa [A, h] using hm
  have he : y.val i = 0 := by simpa [A, h] using hm
  simp [he]

/-- With uncountably many indices, the closed cube is countably compact but noncompact. -/
theorem sigma_cube_properties [Uncountable Γ] :
    IsClosed (sigmaCube Γ) ∧ IsCountablyCompact (sigmaCube Γ) ∧ ¬ IsCompact (sigmaCube Γ) := by
  classical
  have hev (i : Γ) : Continuous (fun x : sigmaGroup Γ ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  refine ⟨?_, compact_limit, ?_⟩
  · rw [sigmaCube, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage (hev i)
  intro hc
  let U (i : Γ) := {x : sigmaGroup Γ | x.val i < 1}
  have hcov : sigmaCube Γ ⊆ ⋃ i, U i := by
    intro x _
    apply mem_iUnion.mpr
    by_contra! hn
    have hs : {i | x.val i ≠ 0}.Countable := x.property
    apply Set.not_countable_univ (α := Γ)
    apply hs.mono
    intro i _
    exact fun e ↦ hn i (show x.val i < 1 by simp only [e, zero_lt_one])
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover U (fun i ↦ isOpen_lt (hev i) continuous_const) hcov
  let x : sigmaGroup Γ :=
    ⟨fun i ↦ if i ∈ s then 1 else 0, show {i | (if i ∈ s then (1 : ℝ) else 0) ≠ 0}.Countable from
      s.finite_toSet.countable.mono fun i hi ↦
        by_contra fun hn ↦ hi (ite_eq_right hn)⟩
  have hx : x ∈ sigmaCube Γ := by
    intro i
    by_cases h : i ∈ s <;> simp [x, h]
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs hx)
  simp only [mem_ofPred_eq, hi, ↓reduceIte, lt_self_iff_false, U, x] at he

/-- An uncountable Σ-product of real lines is not Dieudonné complete. -/
theorem sigma_not_dieudonne [Uncountable Γ] : ¬ DieudonneCompleteSpace (sigmaGroup Γ) := by
  intro h
  obtain ⟨hc, hcc, hn⟩ := sigma_cube_properties (Γ := Γ)
  have := DieudonneCompleteSpace.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  exact hn (isCompact_iff_compactSpace.mpr SatV2.compactSpace_of_countablyCompact_dieudonneComplete)

end TopologyByExample.PointGames

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.SmallCountablyCompact
section _Consolidated_017

/-!
# Countably compact spaces smaller than the tower number

Thin the indices of a sequence to avoid one neighbourhood at each point.
Below the tower number a single infinite set almost avoids all of them,
contradicting countable compactness. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample

/-- A countably compact space of cardinality less than the tower number is
sequentially compact, with no separation assumption. -/
theorem seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] (h : #X < towerNumber) :
    SeqCompactSpace X := by
  classical
  refine ⟨fun x _ ↦ ?_⟩
  by_contra! hcon
  let ι : Type := (#X).ord.ToType
  have hi : #ι = #X := Cardinal.mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.1 hi
  let P (i : ι) (B : Set ℕ) := ∃ U ∈ 𝓝 (e i), ∀ n ∈ B, x n ∉ U
  have step : ∀ (i : ι) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧ P i B := by
    intro i A hA
    obtain ⟨U, ho, he, hu⟩ : ∃ U, IsOpen U ∧ e i ∈ U ∧ {n | n ∈ A ∧ x n ∉ U}.Infinite := by
      by_contra! hu
      obtain ⟨φ, hφ, ht⟩ := exists_strictMono_tendsto_of_finite hA hu
      exact hcon (e i) (mem_univ _) φ hφ ht
    obtain ⟨B, hb, hbi, hd⟩ := exists_infinite_subset_infinite_sdiff hu
    have hdiff : (A \ B).Infinite := by
      apply hd.mono
      exact fun _ hn ↦ ⟨hn.1.1, hn.2⟩
    exact ⟨B, fun _ hn ↦ (hb hn).1, hbi, hdiff, U, ho.mem_nhds he,
      fun _ hn ↦ (hb hn).2⟩
  obtain ⟨Y, hy, hY⟩ := CardinalCharacteristics.exists_pseudoIntersection_of_step
    (hi.trans_lt h) P step
  obtain ⟨φ, hφ, hφY⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hy)
  obtain ⟨a, _, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1
    (isCountablyCompact_univ_iff.2 ‹CountablyCompactSpace X›)
    (x ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨i, rfl⟩ := e.surjective a
  obtain ⟨B, ⟨U, hu, hb⟩, hYB⟩ := hY i
  have hf : ∀ᶠ n in atTop, n ∉ Y \ B := by
    rw [← Nat.cofinite_eq_atTop]
    exact (show (Y \ B).Finite from hYB).compl_mem_cofinite
  apply (mapClusterPt_iff_frequently.1 ha U hu)
  filter_upwards [hφ.tendsto_atTop.eventually hf] with n hn
  exact hb _ (Classical.byContradiction fun hnb ↦ hn ⟨hφY n, hnb⟩)

/-- Every infinite countably compact sequentially discrete space has at least
as many points as the tower number. -/
theorem towerNumber_le_mk_of_countablyCompactSpace_of_sequentiallyDiscreteSpace
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] [SequentiallyDiscreteSpace X]
    [Infinite X] : towerNumber ≤ #X := by
  by_contra! h
  have := seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber h
  have : Finite X := SequentiallyDiscreteSpace.finite
  exact _root_.not_finite X

end TopologyByExample

end
end _Consolidated_017
