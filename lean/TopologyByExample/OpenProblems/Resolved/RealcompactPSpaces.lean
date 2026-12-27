/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.Resolved.InjectiveLayers
import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.Theorems.RealUltrafilters
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.SparseTwin044

/-!
# A realcompact P-space that is not countably metacompact

Let `B` be a set with `ℵ₂` elements that contains the natural numbers, and let `A` be a set with
more elements. The set of all functions from `A` to `B` has a topology in which a neighbourhood of a
function is determined by countably many of its values. It is a zero-dimensional Hausdorff
P-space. A countably complete ultrafilter on the set `B` is principal, so each real ultrafilter
of clopen sets converges coordinatewise, and the space is realcompact.

For a natural number `n` the functions which are injective outside the fibre of `n` form a closed
set. These sets are pairwise disjoint because `A` is larger than `B`. Open sets that contain them
have a common point. So the space is neither normal nor countably metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.InjectiveLayers

open FrontierMined

/-- The functions from `A` to `B`. -/
def Fn (A : Type) : Type := A → B

variable {A : Type}

instance : TopologicalSpace (Fn A) where
  IsOpen U := ∀ x ∈ U, ∃ S : Set A, S.Countable ∧ ∀ y : A → B, (∀ a ∈ S, y a = x a) → y ∈ U
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨S, hS, h1⟩ := hU x hx.1
    obtain ⟨T, hT, h2⟩ := hV x hx.2
    exact ⟨S ∪ T, hS.union hT, fun y hy ↦ ⟨h1 y fun a ha ↦ hy a (Or.inl ha),
      h2 y fun a ha ↦ hy a (Or.inr ha)⟩⟩
  isOpen_sUnion C hC x hx := by
    obtain ⟨U, hUC, hU⟩ := hx
    obtain ⟨S, hS, h⟩ := hC U hUC x hU
    exact ⟨S, hS, fun y hy ↦ ⟨U, hUC, h y hy⟩⟩

theorem isOpen_iff {U : Set (Fn A)} : IsOpen U ↔ ∀ x ∈ U, ∃ S : Set A, S.Countable ∧
    ∀ y : A → B, (∀ a ∈ S, y a = x a) → y ∈ U := Iff.rfl

/-- The functions that agree with `x` on a countable set. -/
def cyl (x : Fn A) (S : Set A) : Set (Fn A) := {y | ∀ a ∈ S, (y : A → B) a = (x : A → B) a}

theorem isClopen_cyl (x : Fn A) {S : Set A} (hS : S.Countable) : IsClopen (cyl x S) := by
  refine ⟨⟨fun y hy ↦ ?_⟩, fun y hy ↦ ⟨S, hS, fun z hz a ha ↦ (hz a ha).trans (hy a ha)⟩⟩
  have h : ¬ ∀ a ∈ S, (y : A → B) a = (x : A → B) a := hy
  push Not at h
  obtain ⟨a, ha, hne⟩ := h
  exact ⟨{a}, countable_singleton a, fun z hz h' ↦ hne ((hz a rfl).symm.trans (h' a ha))⟩

theorem isClopen_value (a : A) (C : Set B) : IsClopen {x : Fn A | (x : A → B) a ∈ C} := by
  refine ⟨⟨fun y hy ↦ ⟨{a}, countable_singleton a, fun z hz h ↦ hy ?_⟩⟩,
    fun y hy ↦ ⟨{a}, countable_singleton a, fun z hz ↦ ?_⟩⟩
  · have h1 : z a ∈ C := h
    exact mem_of_eq_of_mem (x := (y : A → B) a) (hz a rfl).symm h1
  · exact mem_of_eq_of_mem (x := z a) (hz a rfl) hy

instance : ZeroDimensionalSpace (Fn A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.isOpen) fun x U hx hU ↦ ?_
  obtain ⟨S, hS, h⟩ := hU x hx
  exact ⟨cyl x S, isClopen_cyl x hS, fun _ _ ↦ rfl, h⟩

instance : T1Space (Fn A) := by
  refine ⟨fun x ↦ ⟨fun y hy ↦ ?_⟩⟩
  obtain ⟨a, ha⟩ := Function.ne_iff.mp (show (y : A → B) ≠ x from hy)
  exact ⟨{a}, countable_singleton a, fun z hz h ↦ ha ((hz a rfl).symm.trans (congrFun h a))⟩

instance : T35Space (Fn A) where

instance : PSpace (Fn A) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  intro x hx
  have h (t : T) : ∃ S : Set A, S.Countable ∧ ∀ y : A → B, (∀ a ∈ S, y a = x a) → y ∈ t.val :=
    hTo t.val t.property x (hx t.val t.property)
  choose S hS hy using h
  have := hTc.to_subtype
  exact ⟨⋃ t, S t, countable_iUnion hS, fun y h t ht ↦
    hy ⟨t, ht⟩ y fun a ha ↦ h a (mem_iUnion.mpr ⟨⟨t, ht⟩, ha⟩)⟩

theorem mk_B : #B = ℵ_ 2 := by
  rw [mk_sum, lift_id, lift_id, mk_W, mk_nat]
  exact add_eq_right (aleph0_le_aleph 2) (aleph0_le_aleph 2)

theorem belowMeasurable_B : BelowMeasurable B := .finite_aleph 2 (by
  rw [mk_B]
  exact le_of_eq (congrArg _ (by norm_num)))

/-- A real ultrafilter is closed under intersections of clopen sets over a countable set. -/
theorem biInter_mem {u : Ultrafilter (Fn A)} (hu : RealConvergent (u : Filter (Fn A)))
    {I : Type} {S : Set I} (hS : S.Countable) (s : I → Set (Fn A)) (hs : ∀ i, IsClopen (s i))
    (hmem : ∀ i ∈ S, s i ∈ u) : (⋂ i ∈ S, s i) ∈ u := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · rw [biInter_empty]
    exact Filter.univ_mem
  · obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    rw [biInter_range]
    exact hu.iInter_mem _ (fun n ↦ hs _) fun n ↦ hmem _ ⟨n, rfl⟩

instance : RealcompactSpace (Fn A) := by
  refine RealcompactSpace.of_real_ultrafilters fun u hu ↦ ?_
  have h (a : A) : ∃ b, {x : Fn A | (x : A → B) a = b} ∈ u := by
    let v : Ultrafilter B := u.map fun x : Fn A ↦ (x : A → B) a
    have hv : CountableInterFilter (v : Filter B) := by
      refine ⟨fun T hT hTv ↦ ?_⟩
      have h1 := biInter_mem hu hT (fun C ↦ {x : Fn A | (x : A → B) a ∈ C})
        (fun C ↦ isClopen_value a C) hTv
      have h2 : {x : Fn A | (x : A → B) a ∈ ⋂₀ T} ∈ u :=
        mem_of_superset h1 fun x hx C hC ↦ mem_iInter₂.mp hx C hC
      exact h2
    obtain ⟨b, hb⟩ := belowMeasurable_B.out v hv
    exact ⟨b, hb⟩
  choose x hx using h
  refine ⟨x, fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨S, hS, h⟩ := hV x hxV
  refine mem_of_superset (biInter_mem hu hS (fun a ↦ {y : Fn A | (y : A → B) a = x a})
    (fun a ↦ isClopen_value a {x a}) fun a _ ↦ hx a) fun y hy ↦ hVU (h y fun a ha ↦ ?_)
  exact mem_iInter₂.mp hy a ha

/-! ### The layers -/

theorem not_exists_common_layer {n m : ℕ} (hA : #B < #A) (hnm : n ≠ m) {x : A → B}
    (hn : x ∈ Layer A n) (hm : x ∈ Layer A m) : False := by
  refine absurd (mk_le_of_injective (f := x) fun a b h ↦ ?_) (not_le.mpr hA)
  by_contra hab
  exact hnm (Sum.inl_injective ((hn a b hab h).symm.trans (hm a b hab h)))

theorem isClosed_iUnion_layer (I : Set ℕ) : IsClosed (⋃ i ∈ I, Layer A i : Set (Fn A)) := by
  refine ⟨fun x hx ↦ ?_⟩
  have h (i : I) : ∃ p : A × A, p.1 ≠ p.2 ∧ (x : A → B) p.1 = (x : A → B) p.2 ∧
      (x : A → B) p.1 ≠ .inl i := by
    by_contra! h
    exact hx (mem_iUnion₂.mpr ⟨i.val, i.property, fun a b hab he ↦ h (a, b) hab he⟩)
  choose p h1 h2 h3 using h
  refine ⟨⋃ i, {(p i).1, (p i).2}, countable_iUnion fun i ↦
    ((finite_singleton _).insert _).countable, fun y hy hyF ↦ ?_⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hyF
  have h4 := hy _ (mem_iUnion.mpr ⟨⟨i, hi⟩, Or.inl rfl⟩)
  have h5 := hy _ (mem_iUnion.mpr ⟨⟨i, hi⟩, Or.inr rfl⟩)
  exact h3 ⟨i, hi⟩ (h4.symm.trans (hyi _ _ (h1 ⟨i, hi⟩) (h4.trans ((h2 ⟨i, hi⟩).trans h5.symm))))

theorem not_countablyMetacompactSpace (hA : #B < #A) : ¬ CountablyMetacompactSpace (Fn A) := by
  intro _
  let F (n : ℕ) : Set (Fn A) := ⋃ i ∈ Ici n, Layer A i
  obtain ⟨G, hG, hFG, hGe⟩ := exists_open_supersets_of_countablyMetacompactSpace F
    (fun n ↦ isClosed_iUnion_layer _)
    (fun a b hab ↦ biUnion_subset_biUnion_left (Ici_subset_Ici.mpr hab)) (by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
      obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (i + 1))
      exact not_exists_common_layer hA (Nat.lt_of_succ_le hj).ne hi hjx)
  obtain ⟨y, hy⟩ := exists_common G (fun n ↦ hG n) fun n x hx ↦
    hFG n (mem_iUnion₂.mpr ⟨n, le_refl n, hx⟩)
  exact (hGe ▸ mem_iInter.mpr hy : (y : Fn A) ∈ (∅ : Set (Fn A)))

theorem not_normalSpace (hA : #B < #A) : ¬ NormalSpace (Fn A) := by
  intro _
  let L (n : ℕ) : Set (Fn A) := Layer A n
  have hcl (n : ℕ) : IsClosed (L n) := by
    have h : (⋃ i ∈ ({n} : Set ℕ), L i) = L n := biUnion_singleton n L
    exact h ▸ isClosed_iUnion_layer {n}
  obtain ⟨U, V, hU, hV, hU', hV', hUV⟩ := normal_separation (hcl 0) (hcl 1)
    (disjoint_left.mpr fun x h0 h1 ↦ not_exists_common_layer hA zero_ne_one h0 h1)
  let G : ℕ → Set (Fn A) := fun n ↦ if n = 0 then U else if n = 1 then V else univ
  have hG (n : ℕ) : IsOpen (G n) := by
    unfold G
    split_ifs
    exacts [hU, hV, isOpen_univ]
  have hLG (n : ℕ) : L n ⊆ G n := by
    unfold G
    split_ifs with h h'
    · exact h ▸ hU'
    · exact h' ▸ hV'
    · exact subset_univ _
  obtain ⟨y, hy⟩ := exists_common G hG hLG
  exact hUV.le_bot ⟨hy 0, hy 1⟩

theorem lt_mk : #B < #(Set B) := by
  rw [mk_set]
  exact cantor _

/-- There is a realcompact P-space that is not countably metacompact. -/
public theorem op9540 : Curated100Frontier9540 :=
  ⟨Fn (Set B), inferInstance, inferInstance, inferInstance, not_countablyMetacompactSpace lt_mk⟩

/-- There is a realcompact P-space that is not paracompact. -/
public theorem op9337 : Curated100Frontier9337 :=
  ⟨Fn (Set B), inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_countablyMetacompactSpace lt_mk inferInstance⟩

/-- There is a realcompact P-space that is not normal. -/
public theorem op9998 : Curated100Frontier9998 :=
  ⟨Fn (Set B), inferInstance, inferInstance, inferInstance, not_normalSpace lt_mk⟩

/-- There is a realcompact P-space that is not countably paracompact. -/
public theorem op10386 : Curated100Frontier10386 :=
  ⟨Fn (Set B), inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_countablyMetacompactSpace lt_mk inferInstance⟩

/-- There is a realcompact P-space that is not metacompact. -/
public theorem op10394 : Curated100Frontier10394 :=
  ⟨Fn (Set B), inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_countablyMetacompactSpace lt_mk inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.InjectiveLayers
