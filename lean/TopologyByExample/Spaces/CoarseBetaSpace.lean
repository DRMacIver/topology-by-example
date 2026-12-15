/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.InfiniteThinning

/-!
# A coarsening of `βℕ` that is compact, sequentially discrete and not Baire

Fix a free ultrafilter `p` on `ℕ`. On the set of ultrafilters on `ℕ` take as open sets the
empty set and the open subsets `U` of `βℕ` whose trace `{n | pure n ∈ U}` on `ℕ` belongs to `p`.
This topology is coarser than that of `βℕ`, so the space is compact.

* The copy of `ℕ` is open, while each of its points is nowhere dense (every nonempty open set
  meets `ℕ` in a member of `p`, hence in infinitely many points). So the space is not Baire.
* The space is `T₁`: the complement of a point is open in `βℕ`, and its trace is cofinite.
* Thinning: given an infinite set `A` and a point `x`, either `A` meets `ℕ` in an infinite set `R`,
  and then an infinite `H ⊆ R` lying in neither `x` nor `p` gives the open set `{u | Hᶜ ∈ u}`
  around `x` missing `H`; or `A` has infinitely many points outside `ℕ`, and an open set of `βℕ`
  around `x` missing infinitely many of them (which exists since `βℕ` is sequentially discrete),
  enlarged by `ℕ`, works. A `T₁` space with this property is sequentially discrete.

The declarations are in the namespace `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CoarseBetaSpace

/-- A space that is sequentially discrete has, for each infinite set and each point, an open
neighbourhood of the point missing infinitely many points of the set. -/
theorem exists_isOpen_infinite_diff {Y : Type*} [TopologicalSpace Y] [SequentiallyDiscreteSpace Y]
    {A : Set Y} (hA : A.Infinite) (x : Y) : ∃ U : Set Y, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite := by
  by_contra! h
  let a := hA.natEmbedding A
  have hinj : Function.Injective fun n ↦ (a n : Y) := Subtype.val_injective.comp a.injective
  have ht : Tendsto (fun n ↦ (a n : Y)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    have hfin : {n | (a n : Y) ∉ U}.Finite := by
      refine Set.Finite.of_finite_image (f := fun n ↦ (a n : Y)) ((h U hU hxU).subset ?_)
        hinj.injOn
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(a n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact mem_of_superset hfin.compl_mem_cofinite fun n hn ↦ not_not.1 hn
  exact CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence ⟨⟨_, x, hinj, ht⟩⟩

/-- The set of ultrafilters on `ℕ`, to be given a coarser topology than that of `βℕ`. -/
def CoarseBeta : Type := Ultrafilter ℕ

/-- The identity map from `βℕ` onto the coarsened space. -/
def ofU : Ultrafilter ℕ → CoarseBeta := id

/-- The identity map from the coarsened space onto `βℕ`. -/
def toU : CoarseBeta → Ultrafilter ℕ := id

/-- The points of `ℕ`, as principal ultrafilters. -/
def ι (n : ℕ) : CoarseBeta := ofU (pure n)

/-- The trace of a set on `ℕ`. -/
def trace (U : Set CoarseBeta) : Set ℕ := {n | ι n ∈ U}

/-- The fixed free ultrafilter. -/
noncomputable abbrev p : Ultrafilter ℕ := hyperfilter ℕ

/-- Open sets are the empty set and the open sets of `βℕ` whose trace on `ℕ` lies in `p`. -/
instance : TopologicalSpace CoarseBeta where
  IsOpen U := IsOpen (ofU ⁻¹' U) ∧ (U.Nonempty → trace U ∈ p)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun ⟨x, hxU, hxV⟩ ↦
    inter_mem (hU.2 ⟨x, hxU⟩) (hV.2 ⟨x, hxV⟩)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨x, hx⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
      exact mem_of_superset ((hS U hU).2 ⟨x, hxU⟩) fun n hn ↦ mem_sUnion.2 ⟨U, hU, hn⟩

theorem isOpen_iff {U : Set CoarseBeta} :
    IsOpen U ↔ IsOpen (ofU ⁻¹' U) ∧ (U.Nonempty → trace U ∈ p) := Iff.rfl

theorem ι_injective : Function.Injective ι := Ultrafilter.pure_injective

theorem continuous_ofU : Continuous ofU := continuous_def.2 fun _ hU ↦ hU.1

instance : CompactSpace CoarseBeta := by
  refine ⟨?_⟩
  have h := (isCompact_univ (X := Ultrafilter ℕ)).image continuous_ofU
  rwa [image_univ_of_surjective (f := ofU) (fun y ↦ ⟨y, rfl⟩)] at h

/-- The basic set `{u | S ∈ u}` is open when `S ∈ p`. -/
theorem isOpen_basic {S : Set ℕ} (hS : S ∈ p) : IsOpen {u : CoarseBeta | S ∈ toU u} :=
  ⟨ultrafilter_isOpen_basic S, fun _ ↦ mem_of_superset hS fun n hn ↦
    show S ∈ (pure n : Ultrafilter ℕ) from Ultrafilter.mem_pure.2 hn⟩

/-- An open set of `βℕ` together with `ℕ` is open. -/
theorem isOpen_union_range {U : Set CoarseBeta} (hU : IsOpen (ofU ⁻¹' U)) :
    IsOpen (U ∪ range ι) := by
  refine ⟨?_, fun _ ↦ mem_of_superset univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩⟩
  have hr : ofU ⁻¹' range ι = ⋃ n : ℕ, {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext u
    simp only [mem_preimage, mem_range, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨n, by rw [← show (pure n : Ultrafilter ℕ) = u from hn]; exact rfl⟩
    · rintro ⟨n, hn⟩
      obtain ⟨m, hm, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hn
      exact ⟨m, rfl⟩
  rw [preimage_union, hr]
  exact hU.union (isOpen_iUnion fun n ↦ ultrafilter_isOpen_basic _)

theorem isOpen_range : IsOpen (range ι) := by
  simpa using isOpen_union_range (U := ∅) (by simp)

instance : T1Space CoarseBeta := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun _ ↦ ?_⟩
  · exact (isClosed_singleton (x := toU x)).isOpen_compl
  · have hfin : {n | ι n = x}.Finite :=
      Set.Subsingleton.finite fun a ha b hb ↦ ι_injective (ha.trans hb.symm)
    exact mem_of_superset (compl_mem_hyperfilter_of_finite hfin) fun n hn ↦ hn

/-- The coarsened space is not a Baire space. -/
theorem not_baireSpace : ¬BaireSpace CoarseBeta := by
  intro hB
  have hopen : ∀ n, IsOpen ({ι n}ᶜ : Set CoarseBeta) := fun n ↦ isOpen_compl_singleton
  have hdense : ∀ n, Dense ({ι n}ᶜ : Set CoarseBeta) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hU hne
    have ht : trace U ∈ p := hU.2 hne
    obtain ⟨m, hmU, hmn⟩ : (trace U ∩ {n}ᶜ).Nonempty :=
      Ultrafilter.nonempty_of_mem (inter_mem ht (compl_mem_hyperfilter_of_finite
        (finite_singleton n)))
    exact ⟨ι m, hmU, fun h ↦ hmn (ι_injective h)⟩
  have hD := hB.baire_property _ hopen hdense
  have hI : (⋂ n, ({ι n}ᶜ : Set CoarseBeta)) = (range ι)ᶜ := by
    ext x; simp [eq_comm]
  rw [hI, dense_iff_inter_open] at hD
  obtain ⟨y, hy, hy'⟩ := hD _ isOpen_range ⟨ι 0, 0, rfl⟩
  exact hy' hy

/-- The coarsened space is sequentially discrete. -/
instance : SequentiallyDiscreteSpace CoarseBeta := by
  refine InfiniteThinning.sequentiallyDiscreteSpace_of_thinning fun A hA x ↦ ?_
  by_cases hR : (A ∩ range ι).Infinite
  · have hR' : (ι ⁻¹' A).Infinite := by
      refine fun hfin ↦ hR ((hfin.image ι).subset ?_)
      rintro _ ⟨hy, n, rfl⟩
      exact ⟨n, hy, rfl⟩
    obtain ⟨H, hHA, hH, hHx, hHp⟩ :=
      InfiniteThinning.exists_infinite_subset_notMem₂ hR' (toU x) p
    refine ⟨{u | Hᶜ ∈ toU u}, isOpen_basic (Ultrafilter.compl_mem_iff_notMem.2 hHp),
      Ultrafilter.compl_mem_iff_notMem.2 hHx, ?_⟩
    refine (hH.image ι_injective.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨hHA hn, fun h ↦ ?_⟩
    have h' : Hᶜ ∈ (pure n : Ultrafilter ℕ) := h
    exact (Ultrafilter.mem_pure.1 h') hn
  · have hA' : (toU '' (A \ range ι)).Infinite := by
      refine (Set.Infinite.image (fun _ _ _ _ h ↦ h) ?_)
      intro hfin
      exact hA ((hfin.union (not_infinite.1 hR)).subset fun y hy ↦ by
        by_cases h : y ∈ range ι
        · exact Or.inr ⟨hy, h⟩
        · exact Or.inl ⟨hy, h⟩)
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
      have := StoneCechNaturals.extremallyDisconnected
      exact SequentiallyDiscreteSpace.of_extremallyDisconnected
    obtain ⟨U, hU, hxU, hAU⟩ := exists_isOpen_infinite_diff hA' (toU x)
    refine ⟨ofU '' U ∪ range ι, isOpen_union_range ?_, Or.inl ⟨toU x, hxU, rfl⟩, ?_⟩
    · rwa [preimage_image_eq U (f := ofU) fun _ _ h ↦ h]
    · refine hAU.mono ?_
      rintro _ ⟨⟨y, ⟨hyA, hyr⟩, rfl⟩, hyU⟩
      exact ⟨hyA, fun h ↦ h.elim (fun ⟨z, hz, hzy⟩ ↦ hyU (hzy ▸ hz)) hyr⟩

theorem not_hasNontrivialConvergentSequence :
    ¬HasNontrivialConvergentSequence CoarseBeta :=
  CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace CoarseBeta :=
  ⟨fun _ ↦ ⟨univ, isOpen_univ, trivial, by simpa using isCompact_univ⟩⟩

end TopologyByExample.CoarseBetaSpace
