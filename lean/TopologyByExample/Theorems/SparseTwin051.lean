/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# `TopologyByExample.Theorems.SparseTwin051`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactMinimalTrace
section _Consolidated_001

/-!
# Minimal points and limiting basic-open traces in a compact subspace

A minimal point has finite witnesses to each basic open containing it. Such
witnesses also ensure that a stabilising pattern of membership in basic opens
is realised by a cluster point of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] {K : Set X} {b : ℕ → Set X}

/-- Each point of a compact T₀ subspace has a minimal point below it. -/
theorem exists_minimal_below [T0Space X] (hK : IsCompact K) {x : X} (hx : x ∈ K) :
    ∃ y ∈ K, SpecLE y x ∧ ∀ z ∈ K, SpecLE z y → z = y := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let a : K := ⟨x, hx⟩
  obtain ⟨y, hy, hc⟩ := (isClosed_closure (s := ({a} : Set K))).exists_closed_singleton
    ⟨a, subset_closure (mem_singleton a)⟩
  refine ⟨y, y.property, specLE_iff_specializes.mpr
    (IsInducing.subtypeVal.specializes_iff.mpr (specializes_iff_mem_closure.mpr hy)), ?_⟩
  intro z hz hzy
  have h : y ⤳ (⟨z, hz⟩ : K) :=
    IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hzy)
  exact congrArg Subtype.val (show (⟨z, hz⟩ : K) = y from
    closure_minimal Subset.rfl hc (specializes_iff_mem_closure.mp h))

/-- A cluster point realises the stabilised membership pattern if each eventual
membership has a finite cover of its complement by eventually avoided opens. -/
theorem exists_limit_trace (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : ℕ → X} (hy : ∀ n, y n ∈ K)
    (hst : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) ∨ (∀ᶠ n in atTop, y n ∉ b i))
    (hc : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) →
      ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, ∀ᶠ n in atTop, y n ∉ b j) :
    ∃ z ∈ K, ∀ i, z ∈ b i ↔ ∀ᶠ n in atTop, y n ∈ b i := by
  obtain ⟨z, hz, hcl⟩ := hK.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, y n ∈ K from (Eventually.of_forall hy).frequently)
  have hf (i : ℕ) (hi : z ∈ b i) : ∃ᶠ n in atTop, y n ∈ b i :=
    mapClusterPt_iff_frequently.mp hcl _ ((hb.isOpen (mem_range_self i)).mem_nhds hi)
  refine ⟨z, hz, fun i ↦ ⟨fun hi ↦ (hst i).resolve_right (hf i hi), fun hi ↦ ?_⟩⟩
  by_contra hzi
  obtain ⟨s, hcov, hav⟩ := hc i hi
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov ⟨hz, hzi⟩)
  exact hf j hzj (hav j hj)

/-- The complement of a basic open containing a minimal point of a compact set
has a finite basic cover relative to the compact set avoiding that point. -/
theorem minimal_finite_cover (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : X} (hmin : ∀ z ∈ K, SpecLE z y → z = y) {i : ℕ} (hi : y ∈ b i) :
    ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, y ∉ b j := by
  have hcov : K \ b i ⊆ ⋃ j ∈ {j | y ∉ b j}, b j := by
    rintro z ⟨hz, hzi⟩
    have hn : ¬SpecLE z y := fun h ↦ hzi ((hmin z hz h).symm ▸ hi)
    rw [specLE_iff_forall_isOpen] at hn
    push Not at hn
    obtain ⟨U, ho, hzu, hyu⟩ := hn
    obtain ⟨_, ⟨j, rfl⟩, hzj, hju⟩ := hb.exists_subset_of_mem_open hzu ho
    exact mem_iUnion₂.mpr ⟨j, fun hyj ↦ hyu (hju hyj), hzj⟩
  obtain ⟨s, hs, hfin, hsub⟩ := (hK.diff (hb.isOpen (mem_range_self i))).elim_finite_subcover_image
    (fun j _ ↦ hb.isOpen (mem_range_self j)) hcov
  exact ⟨hfin.toFinset, by simpa using hsub, fun _ hj ↦ hs (hfin.mem_toFinset.mp hj)⟩

end TopologyByExample.SecondScott

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompletelyNormalCoherent
section _Consolidated_002

/-!
# Completely normal spaces are coherent

A space is *coherent* if the intersection of two compact saturated sets is compact. This holds
whenever any two points that cannot be separated by disjoint open sets are comparable in the
specialisation preorder: an ultrafilter on the intersection `K₁ ∩ K₂` converges to a point `a` of
`K₁` and to a point `b` of `K₂`, so `a` and `b` have no disjoint neighbourhoods; they are then
comparable, and the larger of the two lies in both sets because each is saturated.

The hypothesis holds in a completely normal space (two incomparable points form a pair of
separated singletons) and in an R₁ space. No separation axiom is assumed: a completely normal space
here need not be T₁.

## Main statements

* `TopologyByExample.CoherentSpace.of_specLE_or_specLE`: a space in which points without disjoint
  neighbourhoods are comparable in the specialisation preorder is coherent.
* `TopologyByExample.CompletelyNormalSpace.coherentSpace`: a completely normal space is coherent.
* `TopologyByExample.R1Space.coherentSpace`: an R₁ space is coherent.

## Tags

coherent, completely normal, compact saturated, specialisation preorder

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If any two points without disjoint neighbourhoods are comparable in the specialisation
preorder, then the intersection of two compact saturated sets is compact. -/
theorem CoherentSpace.of_specLE_or_specLE
    (h : ∀ a b : X, ¬Disjoint (𝓝 a) (𝓝 b) → SpecLE a b ∨ SpecLE b a) : CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ?_⟩
  obtain ⟨a, ha, hfa⟩ :=
    hK₁.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_left))
  obtain ⟨b, hb, hfb⟩ :=
    hK₂.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_right))
  have hab : ¬Disjoint (𝓝 a) (𝓝 b) := fun hd ↦ f.neBot.ne (le_bot_iff.1 (hd hfa hfb))
  rcases h a b hab with h' | h'
  · exact ⟨b, ⟨isSaturated_iff_forall_specLE.1 hS₁ a ha b h', hb⟩, hfb⟩
  · exact ⟨a, ⟨ha, isSaturated_iff_forall_specLE.1 hS₂ b hb a h'⟩, hfa⟩

/-- A completely normal space is coherent. No separation axiom is assumed. -/
instance (priority := 100) CompletelyNormalSpace.coherentSpace [CompletelyNormalSpace X] :
    CoherentSpace X := by
  refine CoherentSpace.of_specLE_or_specLE fun a b hab ↦ ?_
  by_contra hcon
  rw [not_or] at hcon
  refine hab ?_
  have hd : Disjoint (𝓝ˢ ({a} : Set X)) (𝓝ˢ ({b} : Set X)) :=
    CompletelyNormalSpace.completely_normal (disjoint_singleton_right.2 hcon.2)
      (disjoint_singleton_left.2 hcon.1)
  simpa only [nhdsSet_singleton] using hd

/-- An R₁ space is coherent. -/
theorem R1Space.coherentSpace [R1Space X] : CoherentSpace X :=
  CoherentSpace.of_specLE_or_specLE fun a b hab ↦
    (specializes_or_disjoint_nhds a b).elim (fun h ↦ Or.inr (specLE_iff_specializes.2 h))
      fun h ↦ (hab h).elim

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompletelyNormalDSpaceSober
section _Consolidated_003

/-!
# Completely normal $d$-spaces are sober

In a completely normal space two points incomparable in the specialisation order have disjoint
neighbourhoods, since their singletons are separated. So every irreducible closed set is a chain
for the specialisation order, in particular directed. In a $d$-space it then has a least upper
bound lying in its closure, that is, in the set itself, and this point is a generic point of the
set. Hence a completely normal $d$-space is sober, and sober spaces are well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalDSpaceSober

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal space, any two points of a preirreducible set are comparable in the
specialisation order. -/
theorem specLE_total_of_isPreirreducible [CompletelyNormalSpace X] {S : Set X}
    (hS : IsPreirreducible S) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    SpecLE x y ∨ SpecLE y x := by
  by_contra! h
  obtain ⟨hxy, hyx⟩ := h
  have h1 : Disjoint (closure ({y} : Set X)) {x} := disjoint_singleton_right.2 hxy
  have h2 : Disjoint ({y} : Set X) (closure {x}) := disjoint_singleton_left.2 hyx
  have hd := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at hd
  obtain ⟨U, hU, V, hV, hUV⟩ := (Filter.disjoint_iff).1 hd
  obtain ⟨U', hU'U, hU'o, hyU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV'V, hV'o, hxV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨z, hzS, hzU, hzV⟩ := hS U' V' hU'o hV'o ⟨y, hy, hyU'⟩ ⟨x, hx, hxV'⟩
  exact hUV.le_bot ⟨hU'U hzU, hV'V hzV⟩

/-- A completely normal $d$-space is sober. -/
theorem soberSpace_of_completelyNormal_dSpace [CompletelyNormalSpace X] [h : DSpace X] :
    SoberSpace X := by
  have := h.t0
  refine { sober := fun {S} hS hSc => ?_ }
  have hdir : DirectedOn SpecLE S := fun x hx y hy => by
    rcases specLE_total_of_isPreirreducible hS.2 hx hy with hxy | hyx
    · exact ⟨y, hy, hxy, specLE_refl y⟩
    · exact ⟨x, hx, specLE_refl x, hyx⟩
  obtain ⟨s, hs, hsc⟩ := h.exists_lub_and_mem_closure S hS.1 hdir
  rw [hSc.closure_eq] at hsc
  refine ⟨s, ?_⟩
  refine (hSc.closure_subset_iff.2 (singleton_subset_iff.2 hsc)).antisymm fun x hx => ?_
  exact hs.1 x hx

end TopologyByExample.CompletelyNormalDSpaceSober

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableScottBasis
section _Consolidated_004

/-!
# Countable bases for core-compact Scott spaces

Finite subsets of a countable space yield a countable family of interiors
of saturations. In a core-compact Scott space this family is a basis.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5139

open TopologyByExample

private theorem exists_upper_bound_finset {X : Type*} {r : X → X → Prop}
    (hr : ∀ {a b c}, r a b → r b c → r a c)
    {D : Set X} (hDne : D.Nonempty) (hDdir : DirectedOn r D)
    {ι : Type*} (s : Finset ι) (f : ι → X) (hf : ∀ i ∈ s, f i ∈ D) :
    ∃ d ∈ D, ∀ i ∈ s, r (f i) d := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨d₀, hd₀⟩ := hDne
    exact ⟨d₀, hd₀, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert a s _ ih =>
    obtain ⟨d₁, hd₁, h1⟩ := ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    obtain ⟨d₂, hd₂, h12, ha2⟩ := hDdir d₁ hd₁ (f a) (hf a (Finset.mem_insert_self a s))
    refine ⟨d₂, hd₂, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | his
    · exact ha2
    · exact hr (h1 i his) h12

/-- In a countable Scott space, whenever `V ≪ U` are open sets, there exists a finite subset
`F ⊆ U` whose saturation covers `V`. -/
public theorem exists_finset_saturation_of_wayBelowOpen {X : Type*} [TopologicalSpace X]
    [Countable X] [ScottTopologySpace X] {V U : Set X} (hU : IsOpen U)
    (hVU : WayBelowOpen V U) :
    ∃ F : Finset X, (F : Set X) ⊆ U ∧ V ⊆ saturation (F : Set X) := by
  classical
  by_cases hUne : U.Nonempty
  · by_contra hno
    push Not at hno
    have : Nonempty U := hUne.to_subtype
    obtain ⟨u, hu_surj⟩ := exists_surjective_nat U
    let F : ℕ → Finset X := fun n ↦ (Finset.range (n + 1)).image fun i ↦ (u i).val
    have hFU : ∀ n, (F n : Set X) ⊆ U := by
      intro n x hx
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio] at hx
      obtain ⟨i, _, rfl⟩ := hx
      exact (u i).property
    have hpick : ∀ n : ℕ, ∃ y ∈ V, y ∉ saturation (F n : Set X) := fun n ↦
      not_subset.mp (hno (F n) (hFU n))
    choose y hyV hyNot using hpick
    have hnot_le : ∀ {i k : ℕ}, i ≤ k → ¬ SpecLE (u i).val (y k) := by
      intro i k hik hle
      refine hyNot k (mem_saturation_iff.2 ⟨(u i).val, ?_, hle⟩)
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio]
      exact ⟨i, Nat.lt_succ_of_le hik, rfl⟩
    let E : ℕ → Set X := fun n ↦ { z : X | ∃ k : ℕ, n ≤ k ∧ SpecLE z (y k) }
    let W : ℕ → Set X := fun n ↦ U \ E n
    have hWmono : Monotone W := by
      intro m n hmn z hz
      exact ⟨hz.1, fun ⟨k, hnk, hzk⟩ ↦ hz.2 ⟨k, hmn.trans hnk, hzk⟩⟩
    have hWopen : ∀ n : ℕ, IsOpen (W n) := by
      intro n
      rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_, fun D hDne hDdir s hs hsW ↦ ?_⟩
      · exact ⟨isSaturated_iff_forall_specLE.1 hU.isSaturated a ha.1 b hab,
          fun ⟨k, hnk, hbk⟩ ↦ ha.2 ⟨k, hnk, hab.trans hbk⟩⟩
      · by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hUscott : IsScottOpenSpec U :=
          (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
        obtain ⟨d₀, hd₀D, hd₀U⟩ := hUscott.2 D hDne hDdir s hs hsW.1
        obtain ⟨j, hj⟩ := hu_surj ⟨d₀, hd₀U⟩
        have hdj : (u j).val = d₀ := congrArg Subtype.val hj
        have hEx : ∃ k : ℕ, n ≤ k ∧ ∀ d ∈ D, SpecLE d (y k) := by
          by_contra hall
          push Not at hall
          let I : Finset ℕ := (Finset.range j).filter fun k ↦ n ≤ k
          have hbad : ∀ k ∈ I, ∃ d ∈ D, ¬ SpecLE d (y k) := fun k hk ↦
            hall k (Finset.mem_filter.1 hk).2
          choose bad hbadD hbadNot using hbad
          let f : ↥I → X := fun k ↦ bad k.val k.property
          obtain ⟨d₁, hd₁D, hd₁bound⟩ :=
            exists_upper_bound_finset (fun h1 h2 ↦ h1.trans h2) hDne hDdir Finset.univ f
              fun k _ ↦ hbadD k.val k.property
          obtain ⟨d, hdD, hd₀d, hd₁d⟩ := hDdir d₀ hd₀D d₁ hd₁D
          have hdU : d ∈ U := isSaturated_iff_forall_specLE.1 hU.isSaturated d₀ hd₀U d hd₀d
          have hdNotW : d ∉ W n := fun hdW ↦ by
            have : d ∈ D ∩ W n := ⟨hdD, hdW⟩
            rw [hempty] at this
            exact this
          have hdE : d ∈ E n := by
            by_contra hdNotE
            exact hdNotW ⟨hdU, hdNotE⟩
          obtain ⟨k, hnk, hdk⟩ := hdE
          have hkj : k < j := by
            by_contra hjk
            have hle : SpecLE (u j).val (y k) := hdj.symm ▸ (hd₀d.trans hdk)
            exact hnot_le (Nat.le_of_not_lt hjk) hle
          have hkI : k ∈ I := Finset.mem_filter.2 ⟨Finset.mem_range.2 hkj, hnk⟩
          have hbad_le_d : SpecLE (bad k hkI) d :=
            (hd₁bound ⟨k, hkI⟩ (Finset.mem_univ _)).trans hd₁d
          exact hbadNot k hkI (hbad_le_d.trans hdk)
        obtain ⟨k₀, hnk₀, hk₀ub⟩ := hEx
        exact hsW.2 ⟨k₀, hnk₀, hs.2 (y k₀) hk₀ub⟩
    have hcov : U ⊆ ⋃₀ (range W) := by
      intro z hzU
      obtain ⟨m, hm⟩ := hu_surj ⟨z, hzU⟩
      refine mem_sUnion.2 ⟨W (m + 1), ⟨m + 1, rfl⟩, hzU, ?_⟩
      rintro ⟨k, hmk, hzk⟩
      have hzm : (u m).val = z := congrArg Subtype.val hm
      exact hnot_le (Nat.le_of_succ_le hmk) (hzm.symm ▸ hzk)
    obtain ⟨ℱ, hℱsub, hℱfin, hVcov⟩ := hVU.2 (range W) (by rintro _ ⟨n, rfl⟩; exact hWopen n) hcov
    have hpickIdx : ∀ A : ℱ, ∃ n : ℕ, W n = A.val := fun A ↦ hℱsub A.property
    choose idx hidx using hpickIdx
    let N : ℕ := (hℱfin.toFinset.attach.image fun A ↦
      idx ⟨A.val, hℱfin.mem_toFinset.1 A.property⟩).sup id
    obtain ⟨A, hAℱ, hyNA⟩ := mem_sUnion.1 (hVcov (hyV N))
    have hidx_le : idx ⟨A, hAℱ⟩ ≤ N := by
      have hmem : idx ⟨A, hAℱ⟩ ∈ hℱfin.toFinset.attach.image fun B ↦
          idx ⟨B.val, hℱfin.mem_toFinset.1 B.property⟩ :=
        Finset.mem_image.2 ⟨⟨A, hℱfin.mem_toFinset.2 hAℱ⟩, Finset.mem_attach _ _, rfl⟩
      exact Finset.le_sup (f := id) hmem
    have hyNW : y N ∈ W N := hWmono hidx_le (by rwa [hidx ⟨A, hAℱ⟩])
    exact hyNW.2 ⟨N, le_rfl, specLE_refl (y N)⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hUne
    refine ⟨∅, by simp, fun x hxV ↦ ?_⟩
    exact (hUne ▸ hVU.1 hxV).elim

/-- Every countable core-compact space carrying the Scott topology of its specialisation preorder
is second countable. -/
public theorem secondCountableTopology_of_countable_of_coreCompact_of_scott {X : Type*}
    [TopologicalSpace X] [Countable X] [CoreCompactSpace X] [ScottTopologySpace X] :
    SecondCountableTopology X := by
  let ℬ : Set (Set X) := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_interior
    · intro x U hxU hU
      obtain ⟨V, hVopen, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
      obtain ⟨F, hFU, hVF⟩ := exists_finset_saturation_of_wayBelowOpen hU hVU
      refine ⟨interior (saturation (F : Set X)), ⟨F, rfl⟩,
        mem_interior.2 ⟨V, hVF, hVopen, hxV⟩, ?_⟩
      refine interior_subset.trans fun z hz ↦ ?_
      obtain ⟨a, haF, haz⟩ := mem_saturation_iff.1 hz
      exact isSaturated_iff_forall_specLE.1 hU.isSaturated a (hFU haF) z haz
  exact ⟨⟨ℬ, countable_range _, hbasis.eq_generateFrom⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5139

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FiniteProducts
section _Consolidated_005

/-!
# Products of finite spaces

Every product of finite spaces, over any index set, is a Baire space
(`TopologyByExample.baireSpace_pi_of_finite`) and is coherent
(`TopologyByExample.coherentSpace_pi_of_finite`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-! ### The Baire property -/

section Baire

/-- A decreasing sequence of nonempty subsets of a finite type has nonempty intersection. -/
theorem nonempty_iInter_of_antitone_of_finite {α : Type*} [Finite α] {s : ℕ → Set α}
    (hs : Antitone s) (hne : ∀ n, (s n).Nonempty) : (⋂ n, s n).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, iInter_eq_empty_iff] at h
  choose N hN using h
  have := Fintype.ofFinite α
  obtain ⟨x, hx⟩ := hne (Finset.univ.sup N)
  exact hN x (hs (Finset.le_sup (Finset.mem_univ x)) hx)

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- Every nonempty open set of a product contains a nonempty open box. -/
theorem exists_univ_pi_subset {U : Set (∀ i, Z i)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : ∀ i, Set (Z i), IsOpen (univ.pi B) ∧ (univ.pi B).Nonempty ∧ univ.pi B ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨fun i ↦ if i ∈ (I : Set ι) then u i else univ, ?_, ⟨x, fun i _ ↦ ?_⟩, ?_⟩
  · rw [univ_pi_ite]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  · by_cases hi : i ∈ (I : Set ι)
    · simpa [hi] using (hu i hi).2
    · simp [hi]
  · rwa [univ_pi_ite]

/-- A product of finite spaces is a Baire space: a decreasing sequence of nonempty open boxes
meeting the dense open sets in turn has, in each coordinate, a decreasing sequence of nonempty
finite sets, and a point chosen in each of their intersections lies in all the boxes. -/
theorem baireSpace_pi_of_finite [∀ i, Finite (Z i)] : BaireSpace (∀ i, Z i) := by
  refine ⟨fun D hDo hDd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro O hO hOne
  let S := {A : ∀ i, Set (Z i) // IsOpen (univ.pi A) ∧ (univ.pi A).Nonempty}
  choose B hBo hBne hBsub using
    fun (U : Set (∀ i, Z i)) (hU : IsOpen U) (hne : U.Nonempty) ↦ exists_univ_pi_subset hU hne
  let next : ℕ → S → S := fun n A ↦
    ⟨B _ (A.property.1.inter (hDo n)) ((hDd n).inter_open_nonempty _ A.property.1 A.property.2),
      hBo _ _ _, hBne _ _ _⟩
  let seq : ℕ → S := fun n ↦ Nat.rec ⟨B O hO hOne, hBo _ _ _, hBne _ _ _⟩ next n
  have hsucc : ∀ n, univ.pi (seq (n + 1)).val ⊆ univ.pi (seq n).val ∩ D n := fun n ↦
    hBsub _ _ _
  have hzero : univ.pi (seq 0).val ⊆ O := hBsub _ _ _
  have hcoord : ∀ n i, (seq (n + 1)).val i ⊆ (seq n).val i := fun n ↦
    ((univ_pi_subset_univ_pi_iff.1 ((hsucc n).trans inter_subset_left)).resolve_right
      fun ⟨i, hi⟩ ↦ by
        have := (seq (n + 1)).property.2
        rw [univ_pi_eq_empty hi] at this
        exact not_nonempty_empty this)
  have hy : ∀ i, (⋂ n, (seq n).val i).Nonempty := fun i ↦
    nonempty_iInter_of_antitone_of_finite (antitone_nat_of_succ_le fun n ↦ hcoord n i)
      fun n ↦ univ_pi_nonempty_iff.1 (seq n).property.2 i
  choose y hy using hy
  have hmem : ∀ n, y ∈ univ.pi (seq n).val := fun n i _ ↦ mem_iInter.1 (hy i) n
  exact ⟨y, hzero (hmem 0), mem_iInter.2 fun n ↦ ((hsucc n) (hmem (n + 1))).2⟩

end Baire

/-! ### Coherence -/

section Coherent

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- In a product, let `z` be the coordinatewise limit of an ultrafilter `F` (each coordinate
image of `F` is principal at `z i`). Then `z` lies in every compact saturated set `K` in `F`: an
open set containing `K` contains finitely many basic neighbourhoods covering `K`, one of which
lies in `F`, and so contains `z`. -/
theorem mem_of_isCompact_of_isSaturated {K : Set (∀ i, Z i)} (hK : IsCompact K)
    (hS : IsSaturated K) (F : Ultrafilter (∀ i, Z i)) (hF : K ∈ F) {z : ∀ i, Z i}
    (hz : ∀ i, F.map (eval i) = pure (z i)) : z ∈ K := by
  rw [← hS]
  rintro U ⟨hU, hKU⟩
  have hcyl : ∀ x ∈ K, ∃ I : Set ι, I.Finite ∧ ∃ t : ∀ i, Set (Z i),
      (∀ i, t i ∈ 𝓝 (x i)) ∧ I.pi t ⊆ U := fun x hx ↦ by
    have := hU.mem_nhds (hKU hx)
    rw [nhds_pi, Filter.mem_pi] at this
    exact this
  choose! I hI t ht hIU using hcyl
  obtain ⟨s, hsK, hKs⟩ := hK.elim_nhds_subcover (fun x ↦ (I x).pi (t x))
    fun x hx ↦ set_pi_mem_nhds (hI x hx) fun i _ ↦ ht x hx i
  have hmem : (⋃ x ∈ (s : Set (∀ i, Z i)), (I x).pi (t x)) ∈ F :=
    Filter.mem_of_superset hF (by simpa using hKs)
  obtain ⟨x, hxs, hxF⟩ := (Ultrafilter.finite_biUnion_mem_iff s.finite_toSet).1 hmem
  refine hIU x (hsK x hxs) fun i hi ↦ ?_
  have : t x i ∈ F.map (eval i) :=
    Ultrafilter.mem_map.2 (Filter.mem_of_superset hxF fun w hw ↦ hw i hi)
  rw [hz i] at this
  exact this

/-- A product of finite spaces is coherent: an ultrafilter containing the intersection of two
compact saturated sets converges to its coordinatewise limit, which lies in both. -/
theorem coherentSpace_pi_of_finite [∀ i, Finite (Z i)] : CoherentSpace (∀ i, Z i) := by
  refine ⟨fun K₁ K₂ h₁ s₁ h₂ s₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_⟩
  have hF' : K₁ ∩ K₂ ∈ F := le_principal_iff.1 hF
  choose z hz using fun i ↦ (F.map (eval i)).eq_pure_of_finite
  refine ⟨z, ⟨mem_of_isCompact_of_isSaturated h₁ s₁ F (Filter.mem_of_superset hF'
    inter_subset_left) hz, mem_of_isCompact_of_isSaturated h₂ s₂ F (Filter.mem_of_superset hF'
    inter_subset_right) hz⟩, ?_⟩
  rw [nhds_pi, Filter.le_pi]
  intro i
  have : (F.map (eval i) : Filter (Z i)) = pure (z i) := congrArg _ (hz i)
  rw [Tendsto, ← Ultrafilter.coe_map, this]
  exact pure_le_nhds _

end Coherent

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.FirstCountableWellFilteredSober
section _Consolidated_006

/-!
# First-countable well-filtered spaces are quasi-sober

We prove that every first-countable well-filtered topological space is quasi-sober: every
irreducible closed set is the closure of a point. Together with the $T_0$ axiom this says that a
first-countable well-filtered $T_0$ space is sober.

The argument uses well-filteredness twice. Let `F` be irreducible and closed.

* `exists_specLE_upper`: any two points `a, b ∈ F` have a common upper bound in `F` for the
  specialisation preorder. Fixing decreasing open neighbourhood bases `B z n`, choose recursively
  `c n ∈ F ∩ B a n ∩ B b n ∩ ⋂_{j < n} B (c j) n` (possible by irreducibility). Each tail
  `{c n | n ≥ m}` converges to `c m`, hence is compact; the saturations of the tails form a
  decreasing family of compact saturated sets, and well-filteredness applied with the open set
  `Fᶜ` gives a point of `F` in all of them, which lies above `a` and `b`.
* `quasiSober_of_firstCountable_of_wellFiltered`: the principal upper sets of the points of `F`
  form a filtered family of compact saturated sets, and well-filteredness again gives a point of
  `F` above every point of `F`, a generic point of `F`.

## References

The result is Theorem 4.2 ((2) ⇒ (1)) of X. Xu, C. Shen, X. Xi and D. Zhao, *First
countability, ω-well-filtered spaces and reflections*, Topology Appl. 279 (2020) 107255
(arXiv:1911.13201); the directedness of irreducible closed sets is its Theorem 4.1. The arXiv
version (v1, 2019, pp. 7–8) was read, and the theorem and page numbers here are from it; the
published version was not read. The construction in `exists_specLE_upper` follows the proof of
Theorem 4.1. The second step, a second application of well-filteredness in place of the paper's
argument through $d$-spaces, is the agents' own variant. The reference and argument outline
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

universe u

namespace TopologyByExample.FirstCountableWellFilteredSober

open Set Filter Topology TopologyByExample

variable {X : Type u} [TopologicalSpace X]

/-- In a nonempty preirreducible set `F`, finitely many open sets (given as a list), each meeting
`F`, have open intersection meeting `F`. -/
theorem preirreducible_inter_list {F : Set X} (hF : IsPreirreducible F) (hne : F.Nonempty)
    (L : List (Set X)) (hL : ∀ u ∈ L, IsOpen u ∧ (F ∩ u).Nonempty) :
    IsOpen {x | ∀ u ∈ L, x ∈ u} ∧ (F ∩ {x | ∀ u ∈ L, x ∈ u}).Nonempty := by
  induction L with
  | nil => simpa using hne
  | cons v L ih =>
    have hv := hL v List.mem_cons_self
    obtain ⟨ho, hn⟩ := ih fun u hu ↦ hL u (List.mem_cons_of_mem _ hu)
    have heq : {x | ∀ u ∈ v :: L, x ∈ u} = v ∩ {x | ∀ u ∈ L, x ∈ u} := by
      ext x
      simp
    rw [heq]
    exact ⟨hv.1.inter ho, hF _ _ hv.1 ho hv.2 hn⟩

/-- In a first-countable space every point has a decreasing sequence of open neighbourhoods
forming a neighbourhood basis. -/
theorem exists_open_antitone_basis [FirstCountableTopology X] :
    ∃ B : X → ℕ → Set X, (∀ x n, IsOpen (B x n)) ∧ (∀ x n, x ∈ B x n) ∧
      (∀ x, Antitone (B x)) ∧ ∀ x W, W ∈ 𝓝 x → ∃ k, B x k ⊆ W := by
  choose u hu using fun x : X ↦ (𝓝 x).exists_antitone_basis
  refine ⟨fun x n ↦ interior (u x n), fun x n ↦ isOpen_interior,
    fun x n ↦ mem_interior_iff_mem_nhds.2 ((hu x).mem n),
    fun x m n hmn ↦ interior_mono ((hu x).antitone hmn), fun x W hW ↦ ?_⟩
  obtain ⟨k, -, hk⟩ := (hu x).toHasBasis.mem_iff.1 hW
  exact ⟨k, interior_subset.trans hk⟩

/-- In a first-countable well-filtered space, any two points of an irreducible closed set `F`
have a common upper bound in `F` for the specialisation preorder. -/
theorem exists_specLE_upper [FirstCountableTopology X] [WellFilteredSpace X] {F : Set X}
    (hF : IsIrreducible F) (hFc : IsClosed F) {a b : X} (ha : a ∈ F) (hb : b ∈ F) :
    ∃ p ∈ F, SpecLE a p ∧ SpecLE b p := by
  obtain ⟨B, hBo, hBm, hBa, hBb⟩ := exists_open_antitone_basis (X := X)
  -- The admissible choices at stage `n`, given the list `l` of earlier choices.
  let S : ℕ → List X → Set X := fun n l ↦ {x | ∀ u ∈ B a n :: B b n :: l.map (B · n), x ∈ u}
  have hS : ∀ n l, (∀ y ∈ l, y ∈ F) → (F ∩ S n l).Nonempty := by
    intro n l hl
    refine (preirreducible_inter_list hF.isPreirreducible hF.nonempty _ ?_).2
    intro u hu
    simp only [List.mem_cons, List.mem_map] at hu
    rcases hu with rfl | rfl | ⟨y, hy, rfl⟩
    · exact ⟨hBo _ _, a, ha, hBm _ _⟩
    · exact ⟨hBo _ _, b, hb, hBm _ _⟩
    · exact ⟨hBo _ _, y, hl y hy, hBm _ _⟩
  have hex : ∀ n l, ∃ x, (∀ y ∈ l, y ∈ F) → x ∈ F ∩ S n l := fun n l ↦ by
    by_cases hl : ∀ y ∈ l, y ∈ F
    · obtain ⟨x, hx⟩ := hS n l hl
      exact ⟨x, fun _ ↦ hx⟩
    · exact ⟨a, fun h ↦ (hl h).elim⟩
  choose next hnext using hex
  obtain ⟨L, hL0, hLs⟩ : ∃ L : ℕ → List X, L 0 = [] ∧ ∀ n, L (n + 1) = next n (L n) :: L n :=
    ⟨fun n ↦ Nat.rec [] (fun n l ↦ next n l :: l) n, rfl, fun _ ↦ rfl⟩
  set c : ℕ → X := fun n ↦ next n (L n)
  have hLF : ∀ n, ∀ y ∈ L n, y ∈ F := by
    intro n
    induction n with
    | zero => simp [hL0]
    | succ n ih =>
      rw [hLs]
      rintro y (_ | ⟨_, hy⟩)
      · exact (hnext n (L n) ih).1
      · exact ih y hy
  have hcS : ∀ n, c n ∈ F ∩ S n (L n) := fun n ↦ hnext n (L n) (hLF n)
  have hLmem : ∀ n, ∀ j < n, c j ∈ L n := by
    intro n
    induction n with
    | zero => intro j hj; omega
    | succ n ih =>
      intro j hj
      rw [hLs]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact List.mem_cons_of_mem _ (ih j hj)
      · exact List.mem_cons_self
  have hcF : ∀ n, c n ∈ F := fun n ↦ (hcS n).1
  have hca : ∀ n, c n ∈ B a n := fun n ↦ (hcS n).2 _ List.mem_cons_self
  have hcb : ∀ n, c n ∈ B b n := fun n ↦ (hcS n).2 _ (by simp)
  have hcc : ∀ j n, j < n → c n ∈ B (c j) n := fun j n hjn ↦
    (hcS n).2 _ (by simp only [List.mem_cons, List.mem_map]; exact Or.inr (Or.inr
      ⟨c j, hLmem n j hjn, rfl⟩))
  -- Each tail of `c` converges to its first term.
  have hlim : ∀ m, Tendsto (fun n ↦ c (m + n)) atTop (𝓝 (c m)) := by
    intro m W hW
    obtain ⟨k, hk⟩ := hBb _ W hW
    have h : ∀ᶠ n in atTop, c (m + n) ∈ W :=
      eventually_atTop.2 ⟨k + 1, fun n hn ↦ hk (hBa _ (by omega) (hcc m (m + n) (by omega)))⟩
    exact h
  set K : ℕ → Set X := fun m ↦ saturation (range fun n ↦ c (m + n))
  have hKc : ∀ m, IsCompact (K m) := by
    intro m
    have h := (hlim m).isCompact_insert_range
    rw [insert_eq_of_mem (mem_range.2 ⟨0, by simp⟩)] at h
    exact h.saturation
  have hKanti : Antitone K := by
    intro m m' hmm' x hx
    obtain ⟨y, ⟨n, rfl⟩, hy⟩ := mem_saturation_iff.1 hx
    exact mem_saturation_iff.2 ⟨c (m' + n), ⟨m' - m + n, by
      simp only [← add_assoc, Nat.add_sub_cancel' hmm']⟩, hy⟩
  have hdir : DirectedOn (· ⊇ ·) (range K) :=
    directedOn_range.2 fun i j ↦ ⟨max i j, hKanti (le_max_left _ _), hKanti (le_max_right _ _)⟩
  have hp : (F ∩ ⋂₀ range K).Nonempty := by
    by_contra h
    have hsub : ⋂₀ range K ⊆ Fᶜ := fun x hx hxF ↦ h ⟨x, hxF, hx⟩
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
      (range_nonempty K) hdir (by rintro _ ⟨m, rfl⟩; exact ⟨hKc m, isSaturated_saturation _⟩)
      Fᶜ hFc.isOpen_compl hsub
    exact hm (subset_saturation _ ⟨0, by simp⟩) (hcF m)
  obtain ⟨p, hpF, hpK⟩ := hp
  have key : ∀ z, (∀ n, c n ∈ B z n) → SpecLE z p := by
    intro z hz
    refine specLE_iff_forall_isOpen.2 fun W hW hzW ↦ ?_
    obtain ⟨k, hk⟩ := hBb z W (hW.mem_nhds hzW)
    obtain ⟨y, ⟨n, rfl⟩, hy⟩ := mem_saturation_iff.1 (hpK (K k) ⟨k, rfl⟩)
    exact specLE_iff_forall_isOpen.1 hy W hW (hk (hBa z (Nat.le_add_right k n) (hz (k + n))))
  exact ⟨p, hpF, key a hca, key b hcb⟩

/-- **A first-countable well-filtered space is quasi-sober**: every irreducible closed set is the
closure of a point. -/
theorem quasiSober_of_firstCountable_of_wellFiltered [FirstCountableTopology X]
    [WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {F} hF hFc ↦ ?_⟩
  let 𝒦 : Set (Set X) := (fun x ↦ saturation ({x} : Set X)) '' F
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨p, hp, hxp, hyp⟩ := exists_specLE_upper hF hFc hx hy
    refine ⟨_, ⟨p, hp, rfl⟩, ?_, ?_⟩ <;> intro z hz <;>
      simp only [saturation_singleton_eq, mem_ofPred_eq] at hz ⊢
    · exact hxp.trans hz
    · exact hyp.trans hz
  have hupper : ∃ z ∈ F, ∀ x ∈ F, SpecLE x z := by
    by_contra h
    push Not at h
    have hsub : ⋂₀ 𝒦 ⊆ Fᶜ := fun z hz hzF ↦ by
      obtain ⟨x, hx, hxz⟩ := h z hzF
      exact hxz (by simpa [saturation_singleton_eq] using hz _ ⟨x, hx, rfl⟩)
    obtain ⟨_, ⟨x, hx, rfl⟩, hKx⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
      (hF.nonempty.image _) hdir
      (by rintro _ ⟨x, -, rfl⟩; exact ⟨isCompact_saturation_singleton x, isSaturated_saturation _⟩)
      Fᶜ hFc.isOpen_compl hsub
    exact hKx (mem_saturation_singleton x) hx
  obtain ⟨z, hz, hzF⟩ := hupper
  exact ⟨z, subset_antisymm (hFc.closure_subset_iff.2 (singleton_subset_iff.2 hz)) hzF⟩

end TopologyByExample.FirstCountableWellFilteredSober

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.NoetherianWellFiltered
section _Consolidated_007

/-!
# Noetherian well-filtered and sober spaces are separable

Every Noetherian well-filtered topological space is quasi-sober, and every Noetherian
quasi-sober (in particular, Noetherian sober) topological space is separable (in fact, admits
a finite dense subset consisting of one generic point per irreducible component).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every Noetherian well-filtered topological space is quasi-sober: for any irreducible closed
set `S`, the family of open sets meeting `S` is a filtered family of compact saturated sets whose
intersection cannot miss `S`, yielding a generic point of `S`. -/
theorem noetherian_wellFiltered_quasiSober {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hWF : WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {S} hSirr hScl ↦ ?_⟩
  let 𝒦 : Set (Set X) := {U : Set X | IsOpen U ∧ (U ∩ S).Nonempty}
  have h𝒦ne : 𝒦.Nonempty := ⟨univ, isOpen_univ, hSirr.nonempty.imp fun x hx ↦ ⟨trivial, hx⟩⟩
  have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
    intro U hU V hV
    have hinter : (S ∩ (U ∩ V)).Nonempty :=
      hSirr.isPreirreducible U V hU.1 hV.1 (by rw [inter_comm]; exact hU.2)
        (by rw [inter_comm]; exact hV.2)
    refine ⟨U ∩ V, ⟨hU.1.inter hV.1, by rwa [inter_comm]⟩, inter_subset_left, inter_subset_right⟩
  have h𝒦cs : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K := fun K hK ↦
    ⟨NoetherianSpace.isCompact K, IsOpen.isSaturated hK.1⟩
  by_contra hno
  have hsInter : ⋂₀ 𝒦 ⊆ Sᶜ := by
    intro x hx hxS
    have hcl_sub : closure ({x} : Set X) ⊆ S :=
      hScl.closure_subset_iff.2 (singleton_subset_iff.2 hxS)
    have hcl_ne : closure ({x} : Set X) ≠ S := fun hEq ↦ hno ⟨x, hEq⟩
    have hne : (S \ closure ({x} : Set X)).Nonempty :=
      sdiff_nonempty.2 fun hsub ↦ hcl_ne (subset_antisymm hcl_sub hsub)
    have hUmem : (closure ({x} : Set X))ᶜ ∈ 𝒦 := by
      refine ⟨isClosed_closure.isOpen_compl, ?_⟩
      obtain ⟨y, hyS, hycl⟩ := hne
      exact ⟨y, hycl, hyS⟩
    exact hx _ hUmem (subset_closure rfl)
  obtain ⟨U, hU𝒦, hUsub⟩ := hWF.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦cs Sᶜ
    hScl.isOpen_compl hsInter
  obtain ⟨y, hyU, hyS⟩ := hU𝒦.2
  exact hUsub hyU hyS

/-- Every Noetherian quasi-sober topological space is separable: it has only finitely many
irreducible components, and choosing a generic point in each yields a finite dense subset. -/
theorem noetherian_quasiSober_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hQS : QuasiSober X] : SeparableSpace X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  have hgen : ∀ C ∈ irreducibleComponents X, ∃ x : X, IsGenericPoint x C := fun C hC ↦
    hQS.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  choose g hg using hgen
  let D : Set X := range fun C : irreducibleComponents X ↦ g C.val C.property
  have hDcnt : D.Countable := by
    have : Finite (irreducibleComponents X) := hfin.to_subtype
    exact (finite_range _).countable
  have hDdense : Dense D := by
    intro x
    obtain ⟨C, hCmem, hxC⟩ : ∃ C ∈ irreducibleComponents X, x ∈ C := by
      have : x ∈ ⋃₀ irreducibleComponents X := by rw [sUnion_irreducibleComponents]; trivial
      exact mem_sUnion.1 this
    have hgx : g C hCmem ∈ D := ⟨⟨C, hCmem⟩, rfl⟩
    have hcl_eq : closure ({g C hCmem} : Set X) = C := hg C hCmem
    exact closure_mono (singleton_subset_iff.2 hgx) (hcl_eq.symm ▸ hxC)
  exact ⟨⟨D, hDcnt, hDdense⟩⟩

/-- Every Noetherian well-filtered topological space is separable. -/
theorem noetherian_wellFiltered_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [WellFilteredSpace X] : SeparableSpace X :=
  have _ : QuasiSober X := noetherian_wellFiltered_quasiSober
  noetherian_quasiSober_separable

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.ScottKOneSpace
section _Consolidated_008

/-!
# Scott topologies are compactly coherent

A space carrying the Scott topology of its specialisation preorder is a `k₁`-space: a set which
meets every compact set in a relatively closed set is a down-set closed under directed suprema,
hence closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A set with a least element for the specialisation preorder is compact. -/
theorem isCompact_of_forall_specLE {K : Set X} {m : X} (hm : m ∈ K) (h : ∀ x ∈ K, SpecLE m x) :
    IsCompact K := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hm)
  exact ⟨{i}, fun x hx ↦ by simpa using specLE_iff_forall_isOpen.1 (h x hx) (U i) (hU i) hi⟩

/-- If `A` meets the set `K` in a relatively closed set, a point of `K` in the closure of
`A ∩ K` lies in `A`. -/
theorem mem_of_mem_closure_inter {A K : Set X} (hA : IsClosed (Subtype.val ⁻¹' A : Set K))
    {z : X} (hzK : z ∈ K) (hz : z ∈ closure (A ∩ K)) : z ∈ A := by
  obtain ⟨C, hC, hCA⟩ := isClosed_induced_iff.1 hA
  have hsub : A ∩ K ⊆ C := fun a ⟨haA, haK⟩ ↦ by
    have : (⟨a, haK⟩ : K) ∈ Subtype.val ⁻¹' C := by rw [hCA]; exact haA
    exact this
  have hzC : z ∈ C := closure_minimal hsub hC hz
  have : (⟨z, hzK⟩ : K) ∈ Subtype.val ⁻¹' C := hzC
  rw [hCA] at this
  exact this

/-- A space with the Scott topology of its specialisation preorder is compactly coherent
(a `k₁`-space). -/
theorem compactlyCoherentSpace_of_scott [ScottTopologySpace X] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  rw [← isOpen_compl_iff, ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, ?_⟩
  · -- the complement is an up-set
    by_contra hy
    have hyA : y ∈ A := not_not.1 hy
    have hxK : x ∈ ({x, y} : Set X) := by simp
    have hcl : x ∈ closure (A ∩ ({x, y} : Set X)) :=
      closure_mono (show ({y} : Set X) ⊆ A ∩ {x, y} from
        singleton_subset_iff.2 ⟨hyA, by simp⟩) hxy
    exact hx (mem_of_mem_closure_inter (hA _ (Set.toFinite _).isCompact) hxK hcl)
  · intro D hD hdir s hs hsc
    by_contra hno
    have hDA : D ⊆ A := fun d hd ↦ by
      by_contra hdA
      exact hno ⟨d, hd, hdA⟩
    obtain ⟨d₀, hd₀⟩ := hD
    set D' : Set X := D ∩ {x | SpecLE d₀ x} with hD'
    have hd₀' : d₀ ∈ D' := ⟨hd₀, specLE_refl d₀⟩
    have hdir' : DirectedOn SpecLE D' := by
      rintro x ⟨hxD, hx₀⟩ y ⟨hyD, hy₀⟩
      obtain ⟨z, hzD, hxz, hyz⟩ := hdir x hxD y hyD
      exact ⟨z, ⟨hzD, hx₀.trans hxz⟩, hxz, hyz⟩
    have hlub : IsSpecLUB D' s := by
      refine ⟨fun d hd ↦ hs.1 d hd.1, fun u hu ↦ hs.2 u fun d hd ↦ ?_⟩
      obtain ⟨z, hzD, hdz, hd₀z⟩ := hdir d hd d₀ hd₀
      exact hdz.trans (hu z ⟨hzD, hd₀z⟩)
    set K : Set X := D' ∪ {s} with hK
    have hKc : IsCompact K := by
      refine isCompact_of_forall_specLE (m := d₀) (Or.inl hd₀') fun x hx ↦ ?_
      rcases hx with hx | hx
      · exact hx.2
      · rw [mem_singleton_iff.1 hx]
        exact hs.1 d₀ hd₀
    have hsK : s ∈ K := Or.inr rfl
    have hcl : s ∈ closure (A ∩ K) := by
      rw [mem_closure_iff]
      intro U hU hsU
      have hUs := (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
      obtain ⟨d, hdD', hdU⟩ := hUs.2 D' ⟨d₀, hd₀'⟩ hdir' s hlub hsU
      exact ⟨d, hdU, hDA hdD'.1, Or.inl hdD'⟩
    exact hsc (mem_of_mem_closure_inter (hA K hKc) hsK hcl)

end TopologyByExample.SatM

end
end _Consolidated_008
