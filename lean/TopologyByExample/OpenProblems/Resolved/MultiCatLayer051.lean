/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Separation.Connected
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin054
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TightP
public import TopologyByExample.Theorems.UltraconnectedFixedPoints

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer051`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BingConeSolutions.lean
section _Consolidated_001

/-!
# The cone over Bing's Example H: contractible, perfectly normal, not metacompact

Bing's Example H is perfectly normal, but neither metacompact nor countably tight. The uniform
cone over a space is contractible, and it is perfectly normal exactly when its base is. The base
sits in the cone as a closed subspace. Metacompactness passes to closed subspaces and countable
tightness to all subspaces, so the cone over Example H is contractible, hence simply connected,
and perfectly normal, but neither metacompact nor countably tight. No set-theoretic hypothesis is
used.

This answers TBE-OP-7342, 7590, 10965 and 11048 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BingCone

open FrontierMined BingExampleHCone

/-- TBE-OP-7342. The cone over Bing's Example H is contractible and perfectly normal but not
metacompact. -/
theorem op7342 : Curated100Frontier7342 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_metacompactSpace⟩

/-- TBE-OP-7590. The cone over Bing's Example H is perfectly normal and simply connected but not
metacompact. -/
theorem op7590 : Curated100Frontier7590 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_metacompactSpace⟩

/-- TBE-OP-10965. The cone over Bing's Example H is contractible and perfectly normal but not
countably tight. -/
theorem op10965 : Curated100Frontier10965 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_countablyTightSpace⟩

/-- TBE-OP-11048. The cone over Bing's Example H is perfectly normal and simply connected but not
countably tight. -/
theorem op11048 : Curated100Frontier11048 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.BingCone

end

end _Consolidated_001

-- Source: CdhSeparation.lean
section _Consolidated_002

/-!
# Separation axioms for countable dense homogeneous spaces

For the T₁ theorem see M. Hevessy, Countable dense homogeneous spaces
(Charles University, 2024), Theorem 2.1, crediting B. Fitzpatrick Jr.,
J. M. S. White and H. X. Zhou. Here we give a different proof.

In a countable dense set, retain the first point of each nonempty open set.
Every singleton closure in the resulting dense subspace is finite. Countable
dense homogeneity makes this true in the ambient space. We can therefore
enlarge a countable dense set by closing all its singletons. Homogeneity
transfers this closure property to every countable dense set.

Under second countability, a dense set meeting each basic frontier only finitely
many times yields metrizability. First shrink neighbourhoods up to finite errors.
Then every point has only countably many inseparable partners. Saturation of
countable dense sets gives Hausdorff separation, which removes the errors.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CdhSeparation

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]
  [CountableDenseHomogeneousSpace X]

private theorem finite_singleton_closure (x : X) : (closure {x}).Finite := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨r, hr⟩ := Set.countable_iff_exists_injOn.mp hc
  let E := {y ∈ D | ∀ z ∈ D, z ⤳ y → r y ≤ r z}
  have hED : E ⊆ D := fun _ hy ↦ hy.1
  have he : Dense E := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    have h : ∃ n, ∃ y ∈ U ∩ D, r y = n := ⟨r a, a, ⟨ha, haD⟩, rfl⟩
    obtain ⟨y, hy, hy'⟩ := Nat.find_spec h
    refine ⟨y, hy.1, hy.2, fun z hz hzy ↦ ?_⟩
    rw [hy']
    exact Nat.find_min' h ⟨z, ⟨hzy.mem_open hU hy.1, hz⟩, rfl⟩
  by_contra hi
  obtain ⟨S, hS, hSc, hSi⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out (insert x (S ∪ D)) E
    ((hSc.union hc).insert x)
    (hd.mono fun _ hz ↦ mem_insert_of_mem _ (Or.inr hz)) (hc.mono hED) he
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (S ∪ D))
  have hfs : MapsTo f S E := by
    intro y hy
    rw [← hf]
    exact mem_image_of_mem f (mem_insert_of_mem _ (Or.inl hy))
  have hinj : InjOn (r ∘ f) S :=
    hr.comp f.injective.injOn (fun _ hy ↦ hED (hfs hy))
  refine infinite_of_injOn_mapsTo hinj (t := Iic (r (f x))) ?_ hSi (finite_Iic _)
  intro y hy
  exact (hfs hy).2 _ hfx.1 ((specializes_iff_mem_closure.mpr (hS hy)).map f.continuous)

/-- Separable countable dense homogeneous spaces have closed singletons. -/
theorem t1_of_separable_cdh : T1Space X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let E := ⋃ z ∈ D, closure ({z} : Set X)
  have he : E.Countable := hc.biUnion fun z _ ↦ (finite_singleton_closure z).countable
  have hed : Dense E :=
    hd.mono fun z hz ↦ mem_biUnion hz (subset_closure (mem_singleton z))
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  let S := insert x (D \ {y})
  have hs : Dense S := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    by_cases h : a = y
    · subst a
      exact ⟨x, hxy.mem_open hU ha, mem_insert _ _⟩
    exact ⟨a, ha, mem_insert_of_mem _ ⟨haD, h⟩⟩
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out S E
    ((hc.mono (show D \ {y} ⊆ D from fun _ h ↦ h.1)).insert x) hs he hed
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (D \ {y}))
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hfx
  have hfy : f y ∈ E :=
    mem_biUnion hz (specializes_iff_closure_subset.mp
      (specializes_iff_mem_closure.mpr hxz) (specializes_iff_mem_closure.mp
        (hxy.map f.continuous)))
  rw [← hf] at hfy
  have hy : y ∈ S := (f.injective.mem_set_image.mp hfy)
  rcases hy with hy | hy
  · exact hy.symm
  · exact (hy.2 rfl).elim

/-- TBE-OP-7476. -/
theorem op7476 : ¬ Curated100Frontier7476 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

/-- TBE-OP-7667. -/
theorem op7667 : ¬ Curated100Frontier7667 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : SeparableSpace X := CompactHausdorff.hereditarilySeparable_separable
  exact h t1_of_separable_cdh

/-- TBE-OP-8228. -/
theorem op8228 : ¬ Curated100Frontier8228 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

section SecondCountable

variable {Y : Type*} [TopologicalSpace Y]

/-- A countable basis admits a dense selector meeting each basic frontier finitely often. -/
private theorem dense_finite_frontiers {B : Set (Set Y)} (hc : B.Countable)
    (he : ∅ ∉ B) (hb : IsTopologicalBasis B) :
    ∃ E : Set Y, E.Countable ∧ Dense E ∧ ∀ U ∈ B, (E ∩ frontier U).Finite := by
  classical
  have avoid (F : Set B) (hf : F.Finite) (U : Set Y) (ho : IsOpen U) (hn : U.Nonempty) :
      ∃ x ∈ U, ∀ V ∈ F, x ∉ frontier V.val := by
    induction F, hf using Set.Finite.induction_on generalizing U with
    | empty =>
      obtain ⟨x, hx⟩ := hn
      exact ⟨x, hx, by simp⟩
    | @insert V F _ _ ih =>
      have hd : Dense (frontier V.val)ᶜ := by
        rw [← interior_eq_empty_iff_dense_compl, ← frontier_compl V.val]
        exact interior_frontier (hb.isOpen V.property).isClosed_compl
      obtain ⟨x, hx, h⟩ := ih _ (ho.inter isClosed_frontier.isOpen_compl)
        (hd.inter_open_nonempty _ ho hn)
      refine ⟨x, hx.1, ?_⟩
      rintro W (rfl | hw)
      · exact hx.2
      exact h W hw
  obtain ⟨r, hr⟩ := Set.countable_iff_exists_injective.mp hc
  choose p hp hp' using fun U : B ↦
    avoid (r ⁻¹' Iic (r U)) ((finite_Iic _).preimage hr.injOn) U.val (hb.isOpen U.property)
      (Set.ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ U.property))
  have := hc.to_subtype
  refine ⟨range p, countable_range _, dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hU ⟨x, hx⟩
    obtain ⟨V, hv, _, hvu⟩ := hb.exists_subset_of_mem_open hx hU
    exact ⟨p ⟨V, hv⟩, hvu (hp ⟨V, hv⟩), mem_range_self _⟩
  intro V hv
  let v : B := ⟨V, hv⟩
  refine (((finite_Iio (r v)).preimage hr.injOn).image p).subset ?_
  rintro _ ⟨⟨u, rfl⟩, hu⟩
  exact ⟨u, show r u < r v from lt_of_not_ge fun h ↦ hp' u v h hu, rfl⟩

variable [SecondCountableTopology Y] [CountableDenseHomogeneousSpace Y]

/-- One can shrink a neighbourhood so that only finitely many points of the closure
lie outside the original neighbourhood. -/
private theorem finite_exceptions {W : Set Y} {x : Y} (ho : IsOpen W) (hx : x ∈ W) :
    ∃ V : Set Y, IsOpen V ∧ x ∈ V ∧ (closure V \ W).Finite := by
  classical
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis Y
  obtain ⟨E, hEc, hEd, hEf⟩ := dense_finite_frontiers hc he hb
  by_contra hn
  let I := {U : B // x ∈ U.val}
  have := hc.to_subtype
  have hbad (U : I) : (closure U.val.val \ W).Infinite :=
    fun hf ↦ hn ⟨_, hb.isOpen U.val.property, U.property, hf⟩
  choose S hS hSc hSi using fun U : I ↦ (hbad U).exists_subset_countable_infinite
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out ((⋃ i, S i) ∪ E) E
    ((countable_iUnion hSc).union hEc) (hEd.mono subset_union_right) hEc hEd
  obtain ⟨A, ha, hxa, haw⟩ :=
    hb.exists_subset_of_mem_open (mem_image_of_mem f hx) (f.isOpenMap W ho)
  obtain ⟨U, hu, hxu, hua⟩ := hb.exists_subset_of_mem_open
    (show x ∈ f ⁻¹' A from hxa) ((hb.isOpen ha).preimage f.continuous)
  let i : I := ⟨⟨U, hu⟩, hxu⟩
  refine infinite_of_injOn_mapsTo f.injective.injOn ?_ (hSi i) (hEf A ha)
  intro y hy
  refine ⟨?_, ?_⟩
  · rw [← hf]
    exact mem_image_of_mem f (Or.inl (mem_iUnion.mpr ⟨i, hy⟩))
  rw [(hb.isOpen ha).frontier_eq]
  refine ⟨?_, fun h ↦ (hS i hy).2 (f.injective.mem_set_image.mp (haw h))⟩
  change y ∈ f ⁻¹' closure A
  rw [f.preimage_closure]
  exact closure_mono hua (hS i hy).1

private def contacts (x : Y) : Set Y :=
  {y | ∀ U : Set Y, IsOpen U → x ∈ U → y ∈ closure U}

private theorem countable_contacts (x : Y) : (contacts x).Countable := by
  have : T1Space Y := t1_of_separable_cdh
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Y
  let I := {U : B // x ∈ U.val}
  have := hc.to_subtype
  have hf (i : I) : (contacts x \ i.val.val).Countable := by
    obtain ⟨V, ho, hx, h⟩ := finite_exceptions (hb.isOpen i.val.property) i.property
    apply h.countable.mono
    intro y hy
    exact ⟨hy.1 V ho hx, hy.2⟩
  refine ((countable_iUnion hf).insert x).mono ?_
  intro y hy
  by_cases h : y = x
  · exact Or.inl h
  obtain ⟨U, hu, hxu, hsub⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y} : Set Y)ᶜ from Ne.symm h) isOpen_compl_singleton
  exact Or.inr (mem_iUnion.mpr ⟨⟨⟨U, hu⟩, hxu⟩, hy, fun h' ↦ hsub h' rfl⟩)

/-- Distinct points in a second-countable CDH space have disjoint neighbourhoods. -/
theorem t2_of_secondCountable_cdh : T2Space Y where
  t2 := by
    intro x y hne
    by_contra hn
    have hxy : y ∈ contacts x := by
      intro U ho hx
      by_contra h
      exact hn ⟨U, (closure U)ᶜ, ho, isClosed_closure.isOpen_compl, hx, h,
        Set.disjoint_left.mpr fun _ hu h' ↦ h' (subset_closure hu)⟩
    obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
    let F (s : Set Y) := ⋃ z ∈ s, contacts z
    let E := ⋃ n : ℕ, F^[n] D
    have hEc : E.Countable := by
      apply countable_iUnion
      intro n
      induction n with
      | zero => exact hc
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact ih.biUnion fun z _ ↦ countable_contacts z
    have hEd : Dense E := hd.mono fun z hz ↦ mem_iUnion.mpr ⟨0, hz⟩
    let S := insert x (D \ {y})
    have hs : Dense S := by
      rw [dense_iff_inter_open]
      intro U hU hu
      have h' : (U \ {y}).Nonempty := by
        by_contra he
        have hsub : U ⊆ {y} := fun z hz ↦ Classical.byContradiction fun h ↦ he ⟨z, hz, h⟩
        obtain ⟨z, hz⟩ := hu
        have hy : z = y := hsub hz
        subst z
        have : T1Space Y := t1_of_separable_cdh
        exact hn ⟨{y}ᶜ, U, isOpen_compl_singleton, hU, hne, hz,
          Set.disjoint_left.mpr fun _ h h' ↦ h (hsub h')⟩
      have : T1Space Y := t1_of_separable_cdh
      obtain ⟨z, hz, hzd⟩ := dense_iff_inter_open.mp hd _ (hU.sdiff isClosed_singleton) h'
      exact ⟨z, hz.1, Or.inr ⟨hzd, hz.2⟩⟩
    obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out S E
      ((hc.mono (show D \ {y} ⊆ D from fun _ h ↦ h.1)).insert x) hs hEc hEd
    have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (D \ {y}))
    obtain ⟨n, hn'⟩ := mem_iUnion.mp hfx
    have hfy : f y ∈ E := by
      refine mem_iUnion.mpr ⟨n + 1, ?_⟩
      rw [Function.iterate_succ_apply']
      refine mem_biUnion hn' ?_
      intro U ho hx
      change y ∈ f ⁻¹' closure U
      rw [f.preimage_closure]
      exact hxy _ (ho.preimage f.continuous) hx
    rw [← hf] at hfy
    have hy : y ∈ S := f.injective.mem_set_image.mp hfy
    exact hy.elim (fun h ↦ hne h.symm) (fun h ↦ h.2 rfl)

/-- Every second-countable CDH space is metrizable. -/
theorem metrizable_of_secondCountable_cdh : MetrizableSpace Y := by
  have : T2Space Y := t2_of_secondCountable_cdh
  have : RegularSpace Y := by
    apply ((regularSpace_tfae Y).out 1 4).mpr
    intro x s hs
    obtain ⟨W, hws, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, hxv, hf⟩ := finite_exceptions ho hx
    obtain ⟨A, B, ha, hb, hfa, hxb, hab⟩ :=
      hf.isCompact.separation_of_notMem (show x ∉ closure V \ W from fun h ↦ h.2 hx)
    refine ⟨closure V ∩ Aᶜ, ?_, isClosed_closure.inter ha.isClosed_compl, ?_⟩
    · exact Filter.mem_of_superset ((hv.inter hb).mem_nhds ⟨hxv, hxb⟩)
        fun _ h ↦ ⟨subset_closure h.1, fun h' ↦ Set.disjoint_left.mp hab h' h.2⟩
    exact fun y hy ↦ hws (Classical.byContradiction fun h ↦ hy.2 (hfa ⟨hy.1, h⟩))
  infer_instance

end SecondCountable

/-- TBE-OP-7092. -/
theorem op7092 : ¬ Curated100Frontier7092 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

/-- TBE-OP-7265. -/
theorem op7265 : ¬ Curated100Frontier7265 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7366. -/
theorem op7366 : ¬ Curated100Frontier7366 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h soberSpace_of_t2Space

/-- TBE-OP-7528. -/
theorem op7528 : ¬ Curated100Frontier7528 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7536. -/
theorem op7536 : ¬ Curated100Frontier7536 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7558. -/
theorem op7558 : ¬ Curated100Frontier7558 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7656. -/
theorem op7656 : ¬ Curated100Frontier7656 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7787. -/
theorem op7787 : ¬ Curated100Frontier7787 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7845. -/
theorem op7845 : ¬ Curated100Frontier7845 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h fullyT4Space_of_normalSpace_of_paracompactSpace

/-- TBE-OP-7846. -/
theorem op7846 : ¬ Curated100Frontier7846 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun S ↦ by infer_instance⟩

/-- TBE-OP-7895. -/
theorem op7895 : ¬ Curated100Frontier7895 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun _ _ h₁ _ h₂ _ ↦ h₁.inter_right h₂.isClosed⟩

/-- TBE-OP-8292. -/
theorem op8292 : ¬ Curated100Frontier8292 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8334. -/
theorem op8334 : ¬ Curated100Frontier8334 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8513. -/
theorem op8513 : ¬ Curated100Frontier8513 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.CdhSeparation

end

end _Consolidated_002

-- Source: CuratedRefutations/CountablePSpaces.lean
section _Consolidated_003

/-!
# Countable P-spaces are Alexandrov-discrete

In a countable P-space every intersection of open sets is a countable intersection, hence open:
the space is Alexandrov-discrete. Every point then has a smallest open neighbourhood, which is
compact and path connected. So a countable P-space is first countable (hence Fréchet–Urysohn,
sequential and second countable), locally compact (hence core compact and, being σ-compact,
weakly locally compact), and locally path connected (hence locally connected). This answers the
following questions of the catalogue negatively, with no set-theoretic hypothesis: TBE-OP-7959
(not Fréchet–Urysohn), 8053 (not second countable), 8135 (not σ-compact and weakly locally
compact), 8200 (not locally compact), 8279 (not sequential), 8302 (not locally connected), 8356
(not locally path connected) and 8537 (not core compact).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces

open FrontierMined

/-- TBE-OP-7959. A countable P-space is Fréchet–Urysohn. -/
theorem disproved7959 : ¬ Curated100Frontier7959 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8053. A countable P-space is second countable. -/
theorem disproved8053 : ¬ Curated100Frontier8053 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8135. A countable P-space is σ-compact and weakly locally compact. -/
theorem disproved8135 : ¬ Curated100Frontier8135 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h ⟨sigmaCompactSpace_of_countable, weaklyLocallyCompactSpace_of_locallyCompactSpace⟩

/-- TBE-OP-8200. A countable P-space is locally compact. -/
theorem disproved8200 : ¬ Curated100Frontier8200 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8279. A countable P-space is sequential. -/
theorem disproved8279 : ¬ Curated100Frontier8279 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8302. A countable P-space is locally connected. -/
theorem disproved8302 : ¬ Curated100Frontier8302 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8356. A countable P-space is locally path connected. -/
theorem disproved8356 : ¬ Curated100Frontier8356 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8537. A countable P-space is core compact. -/
theorem disproved8537 : ¬ Curated100Frontier8537 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h coreCompactSpace_of_locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces

end

end _Consolidated_003

-- Source: TbeOp6655/Obstructions.lean
section _Consolidated_004

/-!
# Restrictions on ultraconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions

open FrontierMined UltraconnectedSpace

/-- TBE-OP-7321 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7321 : ¬ Curated100Frontier7321 := by
  rintro ⟨X, _, _, _, h⟩
  have : ContractibleSpace X := contractibleSpace_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-7881 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7881 : ¬ Curated100Frontier7881 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fullyT4_of_fixedPointProperty

/-- TBE-OP-8571 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op8571 : ¬ Curated100Frontier8571 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9402 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9402 : ¬ Curated100Frontier9402 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

/-- TBE-OP-9403 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9403 : ¬ Curated100Frontier9403 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h ⟨inferInstance, inferInstance⟩

/-- TBE-OP-9618 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9618 : ¬ Curated100Frontier9618 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9742 is ruled out by countable compactness and ultraconnectedness. -/
theorem op9742 : ¬ Curated100Frontier9742 := by
  rintro ⟨X, _, _, _, h⟩
  exact h seqCompact_of_countablyCompact

/-- TBE-OP-9794 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9794 : ¬ Curated100Frontier9794 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9887 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9887 : ¬ Curated100Frontier9887 := by
  rintro ⟨X, _, _, _, h⟩
  exact h contractibleSpace_of_fixedPointProperty

/-- TBE-OP-9976 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9976 : ¬ Curated100Frontier9976 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-10169 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10169 : ¬ Curated100Frontier10169 := by
  rintro ⟨X, _, _, _, h⟩
  have : SigmaCompactSpace X := sigmaCompact_of_countableDispersion
  exact h inferInstance

/-- TBE-OP-10405 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10405 : ¬ Curated100Frontier10405 := by
  rintro ⟨X, _, _, _, h⟩
  exact h sigmaCompact_of_countableDispersion

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions

end

end _Consolidated_004

-- Source: TbeOp6663/PunctureCases.lean
section _Consolidated_005

/-!
# Covering and separation problems settled by the punctured interval quotient

The same puncture of a rigid dyadic continuum supplies these examples. Its distinguished
unit vectors show that it is neither normal nor countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined RigidCubeQuotient.Puncture

private theorem no_countablyCompact : ¬CountablyCompactSpace X :=
  fun _ ↦ not_limitPointCompact limitPointCompact_of_countablyCompactSpace

private theorem no_para : ¬ParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_fully : ¬FullyT4Space X :=
  fun _ ↦ not_normalSpace inferInstance

private theorem no_lindelof : ¬LindelofSpace X :=
  fun _ ↦ no_para paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem no_sigma : ¬SigmaCompactSpace X :=
  fun _ ↦ no_lindelof inferInstance

private theorem no_countablyPara : ¬CountablyParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_meta : ¬MetacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem local_rel : LocallyRelativelyCompactSpace X :=
  have : LocallyCompactSpace X := locallyCompactSpace
  inferInstance

/-- TBE-OP-7859 follows from the punctured interval quotient. -/
theorem op7859 : Curated100Frontier7859 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, not_limitPointCompact⟩

/-- TBE-OP-7872 follows from the punctured interval quotient. -/
theorem op7872 : Curated100Frontier7872 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_countablyCompact⟩

/-- TBE-OP-8026 follows from the punctured interval quotient. -/
theorem op8026 : Curated100Frontier8026 :=
  ⟨X, inferInstance, rigidSpace, no_para, not_separableSpace⟩

/-- TBE-OP-8149 follows from the punctured interval quotient. -/
theorem op8149 : Curated100Frontier8149 :=
  ⟨X, inferInstance, rigidSpace, no_fully, not_separableSpace⟩

/-- TBE-OP-8244 follows from the punctured interval quotient. -/
theorem op8244 : Curated100Frontier8244 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_sigma⟩

/-- TBE-OP-8245 follows from the punctured interval quotient. -/
theorem op8245 : Curated100Frontier8245 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, fun h ↦ no_sigma h.1⟩

/-- TBE-OP-8528 follows from the punctured interval quotient. -/
theorem op8528 : Curated100Frontier8528 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_lindelof⟩

/-- TBE-OP-8828 follows from the punctured interval quotient. -/
theorem op8828 : Curated100Frontier8828 :=
  ⟨X, inferInstance, rigidSpace, not_countablyMetacompactSpace, not_separableSpace⟩

/-- TBE-OP-8933 follows from the punctured interval quotient. -/
theorem op8933 : Curated100Frontier8933 :=
  ⟨X, inferInstance, rigidSpace, no_countablyPara, not_separableSpace⟩

/-- TBE-OP-8938 follows from the punctured interval quotient. -/
theorem op8938 : Curated100Frontier8938 :=
  ⟨X, inferInstance, rigidSpace, no_meta, not_separableSpace⟩

/-- TBE-OP-9667 follows from the punctured interval quotient. -/
theorem op9667 : Curated100Frontier9667 :=
  ⟨X, inferInstance, rigidSpace, not_normalSpace, not_separableSpace⟩

/-- TBE-OP-9968 follows from the punctured interval quotient. -/
theorem op9968 : Curated100Frontier9968 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, not_normalSpace⟩

/-- TBE-OP-10065 follows from the punctured interval quotient. -/
theorem op10065 : Curated100Frontier10065 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_para⟩

/-- TBE-OP-10107 follows from the punctured interval quotient. -/
theorem op10107 : Curated100Frontier10107 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_para⟩

/-- TBE-OP-10197 follows from the punctured interval quotient. -/
theorem op10197 : Curated100Frontier10197 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, not_countablyMetacompactSpace⟩

/-- TBE-OP-10198 follows from the punctured interval quotient. -/
theorem op10198 : Curated100Frontier10198 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_fully⟩

/-- TBE-OP-10253 follows from the punctured interval quotient. -/
theorem op10253 : Curated100Frontier10253 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_countablyMetacompactSpace⟩

/-- TBE-OP-10257 follows from the punctured interval quotient. -/
theorem op10257 : Curated100Frontier10257 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_fully⟩

/-- TBE-OP-10284 follows from the punctured interval quotient. -/
theorem op10284 : Curated100Frontier10284 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_countablyPara⟩

/-- TBE-OP-10285 follows from the punctured interval quotient. -/
theorem op10285 : Curated100Frontier10285 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_meta⟩

/-- TBE-OP-10339 follows from the punctured interval quotient. -/
theorem op10339 : Curated100Frontier10339 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_meta⟩

/-- TBE-OP-10385 follows from the punctured interval quotient. -/
theorem op10385 : Curated100Frontier10385 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_countablyPara⟩

/-- TBE-OP-10762 follows from the punctured interval quotient. -/
theorem op10762 : Curated100Frontier10762 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_normalSpace⟩

/-- TBE-OP-10763 follows from the punctured interval quotient. -/
theorem op10763 : Curated100Frontier10763 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_para⟩

/-- TBE-OP-11006 follows from the punctured interval quotient. -/
theorem op11006 : Curated100Frontier11006 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_meta⟩

/-- TBE-OP-11057 follows from the punctured interval quotient. -/
theorem op11057 : Curated100Frontier11057 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_countablyPara⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663

end

end _Consolidated_005

-- Source: TbeOpBatch49.lean
section _Consolidated_006

/-!
# Batch 49: Hedgehog cones over Sorgenfrey plane and Dowker P-space, plus TwoTopChain

This module proves 22 frontier-mined open problems in ZFC. Ten of them are recorded under
`data/open-problems/solutions` from this module: `TBE-OP-8552`, `8826`, `8829`, `9238`, `9329`,
`9387`, `9450`, `9692`, `9844` and `9855`. The other twelve (`TBE-OP-8625`, `8802`, `9815`,
`10221`, `10381`, `10591`, `10636`, `10705`, `10803`, `10993`, `10994` and `11058`) are already
recorded from other proofs, and the theorems here are alternative proofs of them.

1. **15 problems via `HedgehogCone (ℝₗ × ℝₗ)`** (the hedgehog cone over the Sorgenfrey plane):
   - `TBE-OP-8625` (FPP, submetrizable, not fully normal)
   - `TBE-OP-8802` (FPP, submetrizable, not hereditarily paracompact)
   - `TBE-OP-8829` (FPP, realcompact, not countably paracompact)
   - `TBE-OP-9238` (FPP, realcompact, not normal)
   - `TBE-OP-9329` (FPP, realcompact, not fully normal)
   - `TBE-OP-9387` (completely regular, FPP, not countably paracompact)
   - `TBE-OP-9450` (FPP, regular, not countably paracompact)
   - `TBE-OP-9692` (FPP, regular, not normal)
   - `TBE-OP-9815` (FPP, semiregular, not countably paracompact)
   - `TBE-OP-9844` (completely regular, FPP, not normal)
   - `TBE-OP-9855` (FPP, realcompact, not metacompact)
   - `TBE-OP-10221` (FPP, semiregular, not normal)
   - `TBE-OP-10591` (FPP, not metacompact, not pseudocompact)
   - `TBE-OP-10636` (FPP, not countably paracompact, not pseudocompact)
   - `TBE-OP-10993` (FPP, not normal, not pseudocompact)

2. **4 problems via `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)`**:
   - `TBE-OP-8552` (completely regular, FPP, not countably metacompact)
   - `TBE-OP-8826` (FPP, regular, not countably metacompact)
   - `TBE-OP-10381` (FPP, semiregular, not countably metacompact)
   - `TBE-OP-10705` (FPP, not countably metacompact, not pseudocompact)

3. **2 problems (`TBE-OP-10803` and `TBE-OP-11058`) via `TwoTopChain`**
   (`ℕ ⊕ {a, b, ⊤}` with Alexandrov upper-set topology):
   - `TBE-OP-10803` (FPP, not d-space, not rigid)
   - `TBE-OP-11058` (FPP, has a countable dispersion set, not d-space)

4. **1 problem via `WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex`**:
   - `TBE-OP-10994` (FPP, not pseudocompact, not semiregular)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces.CarvalhoRodriguesDowker

namespace TopologyByExample.OpenProblems.Solutions.Batch49

/-! ### Part 1: `HedgehogCone (ℝₗ × ℝₗ)` -/

private lemma realcompactSpace_sorgenfreyPlane : RealcompactSpace (ℝₗ × ℝₗ) := by
  have : RealcompactSpace ℝₗ := realcompactSpace_of_lindelofSpace
  exact RealcompactSpace.prod

private lemma submetrizableSpace_sorgenfreyPlane : SubmetrizableSpace (ℝₗ × ℝₗ) := by
  let f : ℝₗ × ℝₗ ≃ ℝ × ℝ := SorgenfreyLine.toReal.prodCongr SorgenfreyLine.toReal
  have hf_cont : Continuous f :=
    SorgenfreyLine.continuous_toReal.prodMap SorgenfreyLine.continuous_toReal
  let m : MetricSpace (ℝₗ × ℝₗ) := MetricSpace.induced f f.injective inferInstance
  have hle : (inferInstance : TopologicalSpace (ℝₗ × ℝₗ)) ≤
      m.toUniformSpace.toTopologicalSpace :=
    continuous_iff_le_induced.mp hf_cont
  have hmet : @MetrizableSpace (ℝₗ × ℝₗ) m.toUniformSpace.toTopologicalSpace := by
    let : MetricSpace (ℝₗ × ℝₗ) := m
    infer_instance
  exact ⟨⟨m.toUniformSpace.toTopologicalSpace, hle, hmet⟩⟩

private lemma not_metacompactSpace_sorgenfreyPlane : ¬MetacompactSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_lindelofSpace_prod lindelofSpace_of_separableSpace_of_metacompactSpace

private lemma not_paracompactSpace_sorgenfreyPlane : ¬ParacompactSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_countablyParacompactSpace_prod inferInstance

private lemma not_pseudocompactSpace_coneSorgenfreyPlane :
    ¬PseudocompactSpace (HedgehogCone (ℝₗ × ℝₗ)) := by
  refine HedgehogCone.not_pseudocompactSpace
    ⟨fun p ↦ SorgenfreyLine.toReal p.1, SorgenfreyLine.continuous_toReal.comp continuous_fst⟩ ?_
  rintro ⟨M, hM⟩
  have hmem : M + 1 ∈ Set.range (fun p : ℝₗ × ℝₗ ↦ SorgenfreyLine.toReal p.1) :=
    ⟨(SorgenfreyLine.toReal.symm (M + 1), SorgenfreyLine.toReal.symm 0), by simp⟩
  linarith [hM hmem]

private lemma t35Space_coneSorgenfreyPlane : T35Space (HedgehogCone (ℝₗ × ℝₗ)) :=
  HedgehogCone.t35Space

private lemma fixedPointProperty_coneSorgenfreyPlane :
    FixedPointProperty (HedgehogCone (ℝₗ × ℝₗ)) :=
  HedgehogCone.fixedPointProperty

private lemma realcompactSpace_coneSorgenfreyPlane :
    RealcompactSpace (HedgehogCone (ℝₗ × ℝₗ)) :=
  have : RealcompactSpace (ℝₗ × ℝₗ) := realcompactSpace_sorgenfreyPlane
  HedgehogCone.realcompactSpace

private lemma submetrizableSpace_coneSorgenfreyPlane :
    SubmetrizableSpace (HedgehogCone (ℝₗ × ℝₗ)) :=
  have : SubmetrizableSpace (ℝₗ × ℝₗ) := submetrizableSpace_sorgenfreyPlane
  HedgehogCone.submetrizableSpace

/-- Resolution of TBE-OP-8625: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
submetrizable, and is not fully normal. -/
theorem tbe_op_8625 : Curated100Frontier8625 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    submetrizableSpace_coneSorgenfreyPlane,
    fun h ↦ HedgehogCone.not_fullyT4Space_of_not_normalSpace
      SorgenfreyLine.not_normalSpace_prod h.1⟩

/-- Resolution of TBE-OP-8802: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
submetrizable, and is not hereditarily paracompact. -/
theorem tbe_op_8802 : Curated100Frontier8802 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    submetrizableSpace_coneSorgenfreyPlane,
    HedgehogCone.not_hereditarilyParacompactSpace not_paracompactSpace_sorgenfreyPlane⟩

/-- Resolution of TBE-OP-8829: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not countably paracompact. -/
theorem tbe_op_8829 : Curated100Frontier8829 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9238: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not normal. -/
theorem tbe_op_9238 : Curated100Frontier9238 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9329: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not fully normal. -/
theorem tbe_op_9329 : Curated100Frontier9329 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    fun h ↦ HedgehogCone.not_fullyT4Space_of_not_normalSpace
      SorgenfreyLine.not_normalSpace_prod h.1⟩

/-- Resolution of TBE-OP-9387: `HedgehogCone (ℝₗ × ℝₗ)` is completely regular, has the
fixed-point property, and is not countably paracompact. -/
theorem tbe_op_9387 : Curated100Frontier9387 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9450: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
regular, and is not countably paracompact. -/
theorem tbe_op_9450 : Curated100Frontier9450 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9692: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
regular, and is not normal. -/
theorem tbe_op_9692 : Curated100Frontier9692 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9815: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
semiregular, and is not countably paracompact. -/
theorem tbe_op_9815 : Curated100Frontier9815 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9844: `HedgehogCone (ℝₗ × ℝₗ)` is completely regular, has the
fixed-point property, and is not normal. -/
theorem tbe_op_9844 : Curated100Frontier9844 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9855: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not metacompact. -/
theorem tbe_op_9855 : Curated100Frontier9855 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_metacompactSpace not_metacompactSpace_sorgenfreyPlane⟩

/-- Resolution of TBE-OP-10221: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
semiregular, and is not normal. -/
theorem tbe_op_10221 : Curated100Frontier10221 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-10591: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither metacompact nor pseudocompact. -/
theorem tbe_op_10591 : Curated100Frontier10591 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_metacompactSpace not_metacompactSpace_sorgenfreyPlane,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-- Resolution of TBE-OP-10636: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither countably paracompact nor pseudocompact. -/
theorem tbe_op_10636 : Curated100Frontier10636 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-- Resolution of TBE-OP-10993: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither normal nor pseudocompact. -/
theorem tbe_op_10993 : Curated100Frontier10993 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-! ### Part 2: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` -/

private abbrev DowkerPlusNat : Type := CarvalhoRodriguesDowkerPSpace ⊕ ℕ

private lemma totallyDisconnectedSpace_dowkerPlusNat : TotallyDisconnectedSpace DowkerPlusNat := by
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp zeroDimensionalSpace
  have : NormalSpace CarvalhoRodriguesDowkerPSpace := normalSpace
  have htd : TotallyDisconnectedSpace CarvalhoRodriguesDowkerPSpace := by
    refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
    by_contra hxy
    have hUopen : IsOpen ({y}ᶜ : Set CarvalhoRodriguesDowkerPSpace) :=
      isClosed_singleton.isOpen_compl
    obtain ⟨U, hUclop, hxU, hUsub⟩ := hB.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set CarvalhoRodriguesDowkerPSpace) from hxy) hUopen
    have hyU : y ∉ U := fun h ↦ hUsub h rfl
    have hdisj := hS U Uᶜ hUclop.isOpen hUclop.isClosed.isOpen_compl (fun z _ ↦ by tauto)
    obtain ⟨_, _, hzU, hznU⟩ := hdisj ⟨x, hx, hxU⟩ ⟨y, hy, hyU⟩
    exact hznU hzU
  infer_instance

private lemma t35Space_dowkerPlusNat : T35Space DowkerPlusNat := by
  have : NormalSpace CarvalhoRodriguesDowkerPSpace := normalSpace
  have : T35Space CarvalhoRodriguesDowkerPSpace := inferInstance
  infer_instance

private lemma not_countablyMetacompactSpace_dowkerPlusNat :
    ¬CountablyMetacompactSpace DowkerPlusNat := fun _ ↦
  not_countablyMetacompactSpace
    (IsClosedEmbedding.inl (X := CarvalhoRodriguesDowkerPSpace) (Y := ℕ)).countablyMetacompactSpace

private lemma not_pseudocompactSpace_coneDowkerPlusNat :
    ¬PseudocompactSpace (HedgehogCone DowkerPlusNat) := by
  refine HedgehogCone.not_pseudocompactSpace
    ⟨Sum.elim (fun _ ↦ 0) (fun n ↦ (n : ℝ)),
      Continuous.sumElim continuous_const continuous_of_discreteTopology⟩ ?_
  rintro ⟨M, hM⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hmem : (n : ℝ) ∈ Set.range (Sum.elim (fun _ : CarvalhoRodriguesDowkerPSpace ↦ (0 : ℝ))
      (fun k : ℕ ↦ (k : ℝ))) := ⟨Sum.inr n, rfl⟩
  linarith [hM hmem]

/-- Resolution of TBE-OP-8552: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` is completely
regular, has the fixed-point property, and is not countably metacompact. -/
theorem tbe_op_8552 : Curated100Frontier8552 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    inferInstance,
    HedgehogCone.fixedPointProperty,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-8826: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, is regular, and is not countably metacompact. -/
theorem tbe_op_8826 : Curated100Frontier8826 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    inferInstance,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-10381: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, is semiregular, and is not countably metacompact. -/
theorem tbe_op_10381 : Curated100Frontier10381 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    inferInstance,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-10705: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, and is neither countably metacompact nor pseudocompact. -/
theorem tbe_op_10705 : Curated100Frontier10705 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat,
    not_pseudocompactSpace_coneDowkerPlusNat⟩

/-! ### Part 3: `TwoTopChain` and `WedgeWithTwoTop (HedgehogCone ℕ)` -/

/-- The poset `ℕ ⊕ {a, b, ⊤}` with `0 < 1 < ... < a, b < ⊤` and Alexandrov upper-set topology. -/
private inductive TwoTopChain : Type where
  | nat : ℕ → TwoTopChain
  | a : TwoTopChain
  | b : TwoTopChain
  | top : TwoTopChain
  deriving DecidableEq

private def TwoTopChain.le : TwoTopChain → TwoTopChain → Prop
  | .nat n, .nat m => n ≤ m
  | .nat _, .a => True
  | .nat _, .b => True
  | .nat _, .top => True
  | .a, .a => True
  | .a, .top => True
  | .b, .b => True
  | .b, .top => True
  | .top, .top => True
  | _, _ => False

private lemma twoTopChain_le_refl (x : TwoTopChain) : TwoTopChain.le x x := by
  cases x <;> simp [TwoTopChain.le]

private lemma twoTopChain_le_trans {x y z : TwoTopChain}
    (h1 : TwoTopChain.le x y) (h2 : TwoTopChain.le y z) : TwoTopChain.le x z := by
  cases x <;> cases y <;> cases z <;> simp only [TwoTopChain.le] at h1 h2 ⊢
  exact le_trans h1 h2

private instance : Countable TwoTopChain := by
  refine Function.Surjective.countable (f := fun n : ℕ ↦
    match n with
    | 0 => TwoTopChain.a
    | 1 => TwoTopChain.b
    | 2 => TwoTopChain.top
    | k + 3 => TwoTopChain.nat k) ?_
  intro x
  cases x with
  | a => exact ⟨0, rfl⟩
  | b => exact ⟨1, rfl⟩
  | top => exact ⟨2, rfl⟩
  | nat k => exact ⟨k + 3, rfl⟩

private instance : TopologicalSpace TwoTopChain where
  IsOpen U := ∀ x ∈ U, ∀ y, TwoTopChain.le x y → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV x hx y hxy := ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
  isOpen_sUnion _ hS x hx y hxy := by
    rcases hx with ⟨U, hUS, hxU⟩
    exact ⟨U, hUS, hS U hUS x hxU y hxy⟩

private lemma twoTopChain_continuous_monotone {f : TwoTopChain → TwoTopChain} (hf : Continuous f)
    {x y : TwoTopChain} (hxy : TwoTopChain.le x y) : TwoTopChain.le (f x) (f y) := by
  let U : Set TwoTopChain := {z | TwoTopChain.le (f x) z}
  have hUopen : IsOpen U := fun _ hz _ hzw ↦ twoTopChain_le_trans hz hzw
  have hpre : IsOpen (f ⁻¹' U) := hUopen.preimage hf
  exact hpre x (twoTopChain_le_refl (f x)) y hxy

private lemma twoTopChain_fixedPointProperty : FixedPointProperty TwoTopChain := by
  refine ⟨fun f hf ↦ ?_⟩
  have hmono : ∀ {x y}, TwoTopChain.le x y → TwoTopChain.le (f x) (f y) :=
    fun h ↦ twoTopChain_continuous_monotone hf h
  have hfin_chain : ∀ k : ℕ, (∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m) →
      ∃ n ≤ k, f (.nat n) = .nat n := by
    intro k hmap
    classical
    let S : Finset ℕ := (Finset.range (k + 1)).filter fun n ↦
      ∃ m, f (.nat n) = .nat m ∧ n ≤ m
    have h0S : 0 ∈ S := by
      rw [Finset.mem_filter, Finset.mem_range]
      rcases hmap 0 (Nat.zero_le k) with ⟨m, _, hm⟩
      exact ⟨Nat.zero_lt_succ k, m, hm, Nat.zero_le m⟩
    let n₀ := S.max' ⟨0, h0S⟩
    have hn₀S : n₀ ∈ S := Finset.max'_mem S ⟨0, h0S⟩
    rw [Finset.mem_filter, Finset.mem_range] at hn₀S
    rcases hn₀S with ⟨hn₀lt, m₀, hm₀, hn₀le⟩
    have hn₀k : n₀ ≤ k := Nat.lt_succ_iff.mp hn₀lt
    have hm₀k : m₀ ≤ k := by
      rcases hmap n₀ hn₀k with ⟨m', hm'k, hm'eq⟩
      have : m₀ = m' := by injection (hm₀.symm.trans hm'eq)
      exact this ▸ hm'k
    rcases hmap m₀ hm₀k with ⟨m₁, _, hm₁⟩
    have hle1 : m₀ ≤ m₁ := by
      have h := hmono (x := .nat n₀) (y := .nat m₀) hn₀le
      rw [hm₀, hm₁] at h
      exact h
    have hm₀S : m₀ ∈ S := by
      rw [Finset.mem_filter, Finset.mem_range]
      exact ⟨Nat.lt_succ_of_le hm₀k, m₁, hm₁, hle1⟩
    have hm₀_le_n₀ : m₀ ≤ n₀ := Finset.le_max' S m₀ hm₀S
    have heq : m₀ = n₀ := le_antisymm hm₀_le_n₀ hn₀le
    exact ⟨n₀, hn₀k, heq ▸ hm₀⟩
  cases htop : f .top with
  | top => exact ⟨.top, htop⟩
  | nat k =>
    have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
      intro n _
      have h := hmono (x := .nat n) (y := .top) trivial
      rw [htop] at h
      cases hfn : f (.nat n) with
      | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
      | a => rw [hfn] at h; exact False.elim h
      | b => rw [hfn] at h; exact False.elim h
      | top => rw [hfn] at h; exact False.elim h
    rcases hfin_chain k hmap with ⟨n, _, hn⟩
    exact ⟨.nat n, hn⟩
  | a =>
    have ha_le : TwoTopChain.le (f .a) .a := htop ▸ hmono (x := .a) (y := .top) trivial
    cases hfa : f .a with
    | a => exact ⟨.a, hfa⟩
    | b => rw [hfa] at ha_le; exact False.elim ha_le
    | top => rw [hfa] at ha_le; exact False.elim ha_le
    | nat k =>
      have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
        intro n _
        have h := hmono (x := .nat n) (y := .a) trivial
        rw [hfa] at h
        cases hfn : f (.nat n) with
        | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
        | a => rw [hfn] at h; exact False.elim h
        | b => rw [hfn] at h; exact False.elim h
        | top => rw [hfn] at h; exact False.elim h
      rcases hfin_chain k hmap with ⟨n, _, hn⟩
      exact ⟨.nat n, hn⟩
  | b =>
    have hb_le : TwoTopChain.le (f .b) .b := htop ▸ hmono (x := .b) (y := .top) trivial
    cases hfb : f .b with
    | b => exact ⟨.b, hfb⟩
    | a => rw [hfb] at hb_le; exact False.elim hb_le
    | top => rw [hfb] at hb_le; exact False.elim hb_le
    | nat k =>
      have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
        intro n _
        have h := hmono (x := .nat n) (y := .b) trivial
        rw [hfb] at h
        cases hfn : f (.nat n) with
        | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
        | a => rw [hfn] at h; exact False.elim h
        | b => rw [hfn] at h; exact False.elim h
        | top => rw [hfn] at h; exact False.elim h
      rcases hfin_chain k hmap with ⟨n, _, hn⟩
      exact ⟨.nat n, hn⟩

private lemma twoTopChain_specLE_iff (x y : TwoTopChain) :
    SpecLE x y ↔ TwoTopChain.le x y := by
  rw [SpecLE, mem_closure_iff]
  constructor
  · intro h
    obtain ⟨z, hz, hzy⟩ := h {z | TwoTopChain.le x z}
      (fun _ hz _ hzw ↦ twoTopChain_le_trans hz hzw) (twoTopChain_le_refl x)
    have hzy' : z = y := hzy
    exact hzy' ▸ hz
  · intro hxy U hU hxU
    exact ⟨y, hU x hxU y hxy, rfl⟩

private lemma twoTopChain_not_dSpace : ¬DSpace TwoTopChain := by
  intro hd
  let D : Set TwoTopChain := Set.range TwoTopChain.nat
  have hDne : D.Nonempty := ⟨.nat 0, 0, rfl⟩
  have hDdir : DirectedOn SpecLE D := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    refine ⟨.nat (max n m), ⟨max n m, rfl⟩, ?_, ?_⟩
    · rw [twoTopChain_specLE_iff]; exact le_max_left n m
    · rw [twoTopChain_specLE_iff]; exact le_max_right n m
  obtain ⟨x, ⟨hxub, hxmin⟩, _⟩ := hd.exists_lub_and_mem_closure D hDne hDdir
  have hxa' : TwoTopChain.le x .a := (twoTopChain_specLE_iff x .a).mp <| hxmin .a (by
    rintro _ ⟨n, rfl⟩
    rw [twoTopChain_specLE_iff]; trivial)
  have hxb' : TwoTopChain.le x .b := (twoTopChain_specLE_iff x .b).mp <| hxmin .b (by
    rintro _ ⟨n, rfl⟩
    rw [twoTopChain_specLE_iff]; trivial)
  cases x with
  | nat k =>
    have hge : TwoTopChain.le (.nat (k + 1)) (.nat k) :=
      (twoTopChain_specLE_iff _ _).mp (hxub (.nat (k + 1)) ⟨k + 1, rfl⟩)
    simp [TwoTopChain.le] at hge
  | a => simp [TwoTopChain.le] at hxb'
  | b => simp [TwoTopChain.le] at hxa'
  | top => simp [TwoTopChain.le] at hxa'

private lemma twoTopChain_not_rigidSpace : ¬RigidSpace TwoTopChain := by
  intro hrig
  let swap : TwoTopChain → TwoTopChain
    | .a => .b
    | .b => .a
    | x => x
  have hinv : Function.Involutive swap := fun x ↦ by cases x <;> rfl
  have hmono : ∀ x y, TwoTopChain.le x y → TwoTopChain.le (swap x) (swap y) := fun x y h ↦ by
    cases x <;> cases y <;> simp only [swap, TwoTopChain.le] at h ⊢
    exact h
  have hcont : Continuous swap :=
    continuous_def.mpr fun U hU x hx y hxy ↦ hU (swap x) hx (swap y) (hmono x y hxy)
  let e : TwoTopChain ≃ₜ TwoTopChain :=
    { toFun := swap
      invFun := swap
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : e = Homeomorph.refl TwoTopChain := hrig.out e
  have : e .a = .a := congrArg (fun f : TwoTopChain ≃ₜ TwoTopChain ↦ f .a) heq
  simp [e, swap] at this

/-- Resolution of TBE-OP-10803: `TwoTopChain` has the fixed-point property, is not a d-space,
and is not rigid. -/
theorem tbe_op_10803 : Curated100Frontier10803 :=
  ⟨TwoTopChain, inferInstance,
    twoTopChain_fixedPointProperty,
    twoTopChain_not_dSpace,
    twoTopChain_not_rigidSpace⟩

/-- Resolution of TBE-OP-11058: `TwoTopChain` has the fixed-point property, has a countable
dispersion set (since it is countable), and is not a d-space. -/
theorem tbe_op_11058 : Curated100Frontier11058 :=
  ⟨TwoTopChain, inferInstance,
    twoTopChain_fixedPointProperty,
    inferInstance,
    twoTopChain_not_dSpace⟩

/-- Wedge of a pointed space `(X, x₀)` with `TwoTopChain` glued at `x₀ ~ .nat 0`. -/
private inductive WedgeWithTwoTop (X : Type) (x₀ : X) : Type where
  | base : X → WedgeWithTwoTop X x₀
  | step : ℕ → WedgeWithTwoTop X x₀
  | branchA : WedgeWithTwoTop X x₀
  | branchB : WedgeWithTwoTop X x₀
  | top : WedgeWithTwoTop X x₀

private def WedgeWithTwoTop.iR {X : Type} {x₀ : X} : TwoTopChain → WedgeWithTwoTop X x₀
  | .nat 0 => .base x₀
  | .nat (n + 1) => .step n
  | .a => .branchA
  | .b => .branchB
  | .top => .top

private def WedgeWithTwoTop.rL {X : Type} {x₀ : X} : WedgeWithTwoTop X x₀ → X
  | .base x => x
  | _ => x₀

private def WedgeWithTwoTop.rR {X : Type} {x₀ : X} : WedgeWithTwoTop X x₀ → TwoTopChain
  | .base _ => .nat 0
  | .step n => .nat (n + 1)
  | .branchA => .a
  | .branchB => .b
  | .top => .top

private instance {X : Type} [TopologicalSpace X] {x₀ : X} :
    TopologicalSpace (WedgeWithTwoTop X x₀) where
  IsOpen U :=
    IsOpen (WedgeWithTwoTop.base ⁻¹' U) ∧
      IsOpen (WedgeWithTwoTop.iR (x₀ := x₀) ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ hU hV := ⟨hU.1.inter hV.1, hU.2.inter hV.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2

private lemma wedgeWithTwoTop_continuous_base {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.base (x₀ := x₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

private lemma wedgeWithTwoTop_continuous_iR {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.iR (x₀ := x₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.2

private lemma wedgeWithTwoTop_continuous_rL {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.rL (x₀ := x₀)) := by
  refine continuous_def.mpr fun U hU ↦ ⟨hU, fun y hy z _ ↦ ?_⟩
  have h0 : x₀ ∈ U := by
    cases y with
    | nat n => cases n <;> exact hy
    | a => exact hy
    | b => exact hy
    | top => exact hy
  cases z with
  | nat m => cases m <;> exact h0
  | a => exact h0
  | b => exact h0
  | top => exact h0

private lemma wedgeWithTwoTop_continuous_rR {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.rR (x₀ := x₀)) := by
  refine continuous_def.mpr fun U hU ↦ ⟨?_, fun y hy z hyz ↦ ?_⟩
  · by_cases h0 : TwoTopChain.nat 0 ∈ U
    · convert isOpen_univ; ext x; simp [h0, WedgeWithTwoTop.rR]
    · convert isOpen_empty; ext x; simp [h0, WedgeWithTwoTop.rR]
  · have hri : ∀ w : TwoTopChain, WedgeWithTwoTop.rR (WedgeWithTwoTop.iR (x₀ := x₀) w) = w := by
      intro w; cases w with
      | nat n => cases n <;> rfl
      | a => rfl
      | b => rfl
      | top => rfl
    change WedgeWithTwoTop.rR (WedgeWithTwoTop.iR (x₀ := x₀) z) ∈ U
    rw [hri z]
    have hy' : y ∈ U := by simpa [hri y] using hy
    exact hU y hy' z hyz

private lemma wedgeWithTwoTop_fixedPointProperty {X : Type} [TopologicalSpace X] {x₀ : X}
    (hX : FixedPointProperty X) : FixedPointProperty (WedgeWithTwoTop X x₀) := by
  refine ⟨fun f hf ↦ ?_⟩
  let gL : X → X := WedgeWithTwoTop.rL ∘ f ∘ WedgeWithTwoTop.base
  have hgL : Continuous gL :=
    wedgeWithTwoTop_continuous_rL.comp (hf.comp wedgeWithTwoTop_continuous_base)
  obtain ⟨x, hx⟩ := hX.out gL hgL
  cases hfx : f (.base x) with
  | base y =>
    have hyx : y = x := by simpa [gL, hfx, WedgeWithTwoTop.rL] using hx
    exact ⟨.base x, hyx ▸ hfx⟩
  | step _ | branchA | branchB | top =>
    have hx0 : x = x₀ := by simpa [gL, hfx, WedgeWithTwoTop.rL] using hx.symm
    let gR : TwoTopChain → TwoTopChain := WedgeWithTwoTop.rR ∘ f ∘ WedgeWithTwoTop.iR
    have hgR : Continuous gR :=
      wedgeWithTwoTop_continuous_rR.comp (hf.comp wedgeWithTwoTop_continuous_iR)
    obtain ⟨w, hw⟩ := twoTopChain_fixedPointProperty.out gR hgR
    cases hfw : f (WedgeWithTwoTop.iR w) with
    | base y =>
      have hw0 : w = .nat 0 := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      rw [hw0] at hfw
      change f (.base x₀) = .base y at hfw
      rw [hx0] at hfx
      rw [hfx] at hfw
      cases hfw
    | step n =>
      have hwn : w = .nat (n + 1) := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.step n, by simpa [hwn, WedgeWithTwoTop.iR] using hfw⟩
    | branchA =>
      have hwa : w = .a := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.branchA, by simpa [hwa, WedgeWithTwoTop.iR] using hfw⟩
    | branchB =>
      have hwb : w = .b := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.branchB, by simpa [hwb, WedgeWithTwoTop.iR] using hfw⟩
    | top =>
      have hwt : w = .top := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.top, by simpa [hwt, WedgeWithTwoTop.iR] using hfw⟩

private lemma wedgeWithTwoTop_not_semiregularSpace {X : Type} [TopologicalSpace X] {x₀ : X} :
    ¬SemiregularSpace (WedgeWithTwoTop X x₀) := by
  intro hsr
  have htop_open : IsOpen ({WedgeWithTwoTop.top} : Set (WedgeWithTwoTop X x₀)) := by
    refine ⟨?_, ?_⟩
    · convert isOpen_empty; ext x; simp
    · intro y hy z hyz
      cases y with
      | nat n => cases n <;> cases hy
      | a => cases hy
      | b => cases hy
      | top =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact False.elim hyz
        | b => exact False.elim hyz
        | top => rfl
  obtain ⟨U, hUreg, htopU, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (Set.mem_singleton WedgeWithTwoTop.top)
      htop_open
  have hUeq : U = {WedgeWithTwoTop.top} :=
    Set.Subset.antisymm hUsub (Set.singleton_subset_iff.mpr htopU)
  -- `{.branchA, .top}` is open and contained in `closure {.top}`.
  have hAtop_open : IsOpen ({WedgeWithTwoTop.branchA, WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) := by
    refine ⟨?_, ?_⟩
    · convert isOpen_empty; ext x; simp
    · intro y hy z hyz
      cases y with
      | nat n =>
        cases n with
        | zero => rcases hy with h | h <;> cases h
        | succ _ => rcases hy with h | h <;> cases h
      | a =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact Or.inl rfl
        | b => exact False.elim hyz
        | top => exact Or.inr rfl
      | b => rcases hy with h | h <;> cases h
      | top =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact False.elim hyz
        | b => exact False.elim hyz
        | top => exact Or.inr rfl
  have hA_cl : WedgeWithTwoTop.branchA ∈ closure ({WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) := by
    rw [mem_closure_iff]
    intro V hVo hAV
    refine ⟨WedgeWithTwoTop.top, ?_, rfl⟩
    exact hVo.2 TwoTopChain.a hAV TwoTopChain.top trivial
  have hAtop_sub : ({WedgeWithTwoTop.branchA, WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) ⊆ closure U := by
    rw [hUeq]
    rintro z (rfl | rfl)
    · exact hA_cl
    · exact subset_closure rfl
  have hA_int : WedgeWithTwoTop.branchA ∈ interior (closure U) :=
    interior_maximal hAtop_sub hAtop_open (Or.inl rfl)
  change interior (closure U) = U at hUreg
  rw [hUreg, hUeq] at hA_int
  cases hA_int

/-- Resolution of TBE-OP-10994: `WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex` has the
fixed-point property, is not pseudocompact, and is not semiregular. -/
theorem tbe_op_10994 : Curated100Frontier10994 := by
  let X := WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex
  refine ⟨X, inferInstance,
    wedgeWithTwoTop_fixedPointProperty HedgehogCone.fixedPointProperty, ?_,
    wedgeWithTwoTop_not_semiregularSpace⟩
  intro hp
  have hbase_np : ¬PseudocompactSpace (HedgehogCone ℕ) := by
    refine HedgehogCone.not_pseudocompactSpace
      ⟨fun n : ℕ ↦ (n : ℝ), continuous_of_discreteTopology⟩ ?_
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hmem : (n : ℝ) ∈ Set.range (fun k : ℕ ↦ (k : ℝ)) := ⟨n, rfl⟩
    linarith [hM hmem]
  apply hbase_np
  refine ⟨fun g ↦ ?_⟩
  have h1 : BddAbove (Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex))) :=
    hp.bddAbove_range ⟨g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex),
      g.continuous.comp wedgeWithTwoTop_continuous_rL⟩
  have h2 : BddBelow (Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex))) := by
    obtain ⟨M, hM⟩ := hp.bddAbove_range ⟨-(g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex)),
      (g.continuous.comp wedgeWithTwoTop_continuous_rL).neg⟩
    refine ⟨-M, ?_⟩
    rintro _ ⟨z, rfl⟩
    have : -(g (WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex) z)) ≤ M := hM ⟨z, rfl⟩
    change -M ≤ g (WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex) z)
    linarith
  have hsub : Set.range g ⊆ Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨WedgeWithTwoTop.base x, rfl⟩
  exact ⟨h1.mono hsub, h2.mono hsub⟩

end TopologyByExample.OpenProblems.Solutions.Batch49

end

end _Consolidated_006

-- Source: TightPProfiles.lean
section _Consolidated_007

/-!
# Countable tightness and countable dense homogeneity in P-spaces

Hereditary separability and sequentiality each imply countable tightness.
The resulting Alexandrov topology supplies the local and sequential properties
in the first four groups. The last group uses the T₁ separation axiom alone
in addition to the P-space hypothesis.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TightPProfiles

open FrontierMined CompactHausdorff


/-! ### Countably tight P-spaces -/

/-- TBE-OP-7478. Countably tight P-spaces are first countable. -/
theorem op7478 : ¬ Curated100Frontier7478 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8376. Countably tight P-spaces are locally compact. -/
theorem op8376 : ¬ Curated100Frontier8376 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8601. Countably tight P-spaces are Fréchet–Urysohn. -/
theorem op8601 : ¬ Curated100Frontier8601 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9062. Countably tight P-spaces are locally path connected. -/
theorem op9062 : ¬ Curated100Frontier9062 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9395. Countably tight P-spaces are weakly locally compact. -/
theorem op9395 : ¬ Curated100Frontier9395 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9685. Countably tight P-spaces are locally connected. -/
theorem op9685 : ¬ Curated100Frontier9685 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9718. Countably tight P-spaces are core-compact. -/
theorem op9718 : ¬ Curated100Frontier9718 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9906. Countably tight P-spaces are sequential. -/
theorem op9906 : ¬ Curated100Frontier9906 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Hereditarily separable P-spaces -/

/-- TBE-OP-7972. Hereditarily separable P-spaces are first countable. -/
theorem op7972 : ¬ Curated100Frontier7972 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8767. Hereditarily separable P-spaces are locally connected. -/
theorem op8767 : ¬ Curated100Frontier8767 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8935. Hereditarily separable P-spaces are Fréchet–Urysohn. -/
theorem op8935 : ¬ Curated100Frontier8935 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9066. Hereditarily separable P-spaces are sequential. -/
theorem op9066 : ¬ Curated100Frontier9066 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9128. Hereditarily separable P-spaces are locally path connected. -/
theorem op9128 : ¬ Curated100Frontier9128 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9154. Hereditarily separable P-spaces are locally compact. -/
theorem op9154 : ¬ Curated100Frontier9154 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9301. Hereditarily separable P-spaces are weakly locally compact. -/
theorem op9301 : ¬ Curated100Frontier9301 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9580. Hereditarily separable P-spaces are core-compact. -/
theorem op9580 : ¬ Curated100Frontier9580 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-! ### Sequential P-spaces -/

/-- TBE-OP-8215. Sequential P-spaces are first countable. -/
theorem op8215 : ¬ Curated100Frontier8215 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9456. Sequential P-spaces are locally compact. -/
theorem op9456 : ¬ Curated100Frontier9456 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9457. Sequential P-spaces are locally path connected. -/
theorem op9457 : ¬ Curated100Frontier9457 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9570. Sequential P-spaces are weakly locally compact. -/
theorem op9570 : ¬ Curated100Frontier9570 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9581. Sequential P-spaces are core-compact. -/
theorem op9581 : ¬ Curated100Frontier9581 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9588. Sequential P-spaces are Fréchet–Urysohn. -/
theorem op9588 : ¬ Curated100Frontier9588 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9598. Sequential P-spaces are locally connected. -/
theorem op9598 : ¬ Curated100Frontier9598 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Fréchet–Urysohn P-spaces -/

/-- TBE-OP-9103. Fréchet–Urysohn P-spaces are locally compact. -/
theorem op9103 : ¬ Curated100Frontier9103 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9164. Fréchet–Urysohn P-spaces are first countable. -/
theorem op9164 : ¬ Curated100Frontier9164 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9239. Fréchet–Urysohn P-spaces are weakly locally compact. -/
theorem op9239 : ¬ Curated100Frontier9239 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9240. Fréchet–Urysohn P-spaces are locally connected. -/
theorem op9240 : ¬ Curated100Frontier9240 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9260. Fréchet–Urysohn P-spaces are core-compact. -/
theorem op9260 : ¬ Curated100Frontier9260 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9277. Fréchet–Urysohn P-spaces are locally path connected. -/
theorem op9277 : ¬ Curated100Frontier9277 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### T₁ P-spaces -/

/-- TBE-OP-7744. KC P-spaces are countable dense homogeneous. -/
theorem op7744 : ¬ Curated100Frontier7744 := by
  rintro ⟨X, _, _, _, h⟩
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8213. Functionally Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8213 : ¬ Curated100Frontier8213 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8366. Realcompact P-spaces are countable dense homogeneous. -/
theorem op8366 : ¬ Curated100Frontier8366 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8452. Totally disconnected P-spaces are countable dense homogeneous. -/
theorem op8452 : ¬ Curated100Frontier8452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8636. Urysohn P-spaces are countable dense homogeneous. -/
theorem op8636 : ¬ Curated100Frontier8636 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8659. Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8659 : ¬ Curated100Frontier8659 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8705. Fully normal T₁ P-spaces are countable dense homogeneous. -/
theorem op8705 : ¬ Curated100Frontier8705 := by
  rintro ⟨X, _, ⟨-, _⟩, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

end TopologyByExample.OpenProblems.Solutions.TightPProfiles

end

end _Consolidated_007
