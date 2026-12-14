/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.CompactHausdorffCore
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Metacompactness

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
