/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5Proof
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Compact countable clopen transversals

A compact countable subset meeting every nonempty clopen set of a normal,
totally disconnected space is the whole space. The proof uses the compact
countable image under evaluation on clopens and Urysohn separation on a fiber
whose complement is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private theorem exists_isolated_in_countable_compact
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] [Countable Y]
    {s : Set Y} (hs : s.Nonempty) :
    ∃ y ∈ s, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ U ∩ s ⊆ {y} := by
  let C := closure s
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : Nonempty C := (hs.mono subset_closure).to_subtype
  obtain ⟨y, z, hz⟩ := nonempty_interior_of_iUnion_of_closed
    (fun a : C ↦ isClosed_singleton (x := a)) (by
      ext x
      simp only [mem_iUnion, mem_singleton_iff, mem_univ, iff_true]
      exact ⟨x, rfl⟩)
  have hzy : z = y := interior_subset hz
  subst z
  have hopen : IsOpen ({y} : Set C) := by
    have heq : interior ({y} : Set C) = {y} :=
      Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
    exact heq ▸ isOpen_interior
  obtain ⟨U, hU, hpre⟩ := isOpen_induced_iff.mp hopen
  have hyU : y.val ∈ U := by
    change y ∈ Subtype.val ⁻¹' U
    rw [hpre]
    exact mem_singleton y
  have hyS : y.val ∈ s := by
    obtain ⟨w, hwU, hws⟩ := mem_closure_iff.mp y.property U hU hyU
    have hwC : w ∈ C := subset_closure hws
    have hwy : (⟨w, hwC⟩ : C) = y := by
      have hm : (⟨w, hwC⟩ : C) ∈ Subtype.val ⁻¹' U := hwU
      rwa [hpre] at hm
    exact (congrArg Subtype.val hwy) ▸ hws
  refine ⟨y.val, hyS, U, hU, hyU, ?_⟩
  intro w hw
  have hm : (⟨w, subset_closure hw.2⟩ : C) ∈ Subtype.val ⁻¹' U := hw.1
  rw [hpre] at hm
  exact congrArg Subtype.val hm

/-- A continuous map to a countable compact zero-dimensional Hausdorff space is
injective if its fibers cannot be split by clopens and its domain is normal and
totally disconnected. -/
theorem injective_of_continuous_of_countable_compact_clopen_fibers
    {X Y : Type*} [TopologicalSpace X] [NormalSpace X] [TotallyDisconnectedSpace X]
    [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] [Countable Y]
    [ZeroDimensionalSpace Y] {f : X → Y} (hf : Continuous f)
    (hclop : ∀ U : Set X, IsClopen U → ∀ x y, f x = f y → (x ∈ U ↔ y ∈ U)) :
    Function.Injective f := by
  classical
  let B : Set Y := {y | ¬(f ⁻¹' {y}).Subsingleton}
  have hB : B = ∅ := by
    by_contra hne
    obtain ⟨q, hqB, U, hU, hqU, hUB⟩ :=
      exists_isolated_in_countable_compact (ne_empty_iff_nonempty.mp hne)
    obtain ⟨W, hW, hqW, hWU⟩ := exists_isClopen_mem_of_isOpen hU hqU
    let Z : Set X := f ⁻¹' W
    have hZ : IsClopen Z := hW.preimage hf
    have : NormalSpace Z := hZ.isClosed.isClosedEmbedding_subtypeVal.normalSpace
    let Q : Set Z := {z | f z.val = q}
    have hQclosed : IsClosed Q := isClosed_singleton.preimage (hf.comp continuous_subtypeVal)
    have hQcount : Qᶜ.Countable := by
      have hinj : Set.InjOn (fun z : Z ↦ f z.val) Qᶜ := by
        intro x hx y hy hxy
        have hxnot : f x.val ∉ B := by
          intro hxB
          have hfx : f x.val = q := hUB ⟨hWU x.property, hxB⟩
          exact hx hfx
        have hsub : (f ⁻¹' {f x.val}).Subsingleton := not_not.mp hxnot
        exact Subtype.ext (hsub rfl hxy.symm)
      exact Set.countable_of_injective_of_countable_image hinj (Set.to_countable _)
    have hQconn : IsPreconnected Q :=
      isPreconnected_of_countable_compl_of_not_split_clopen hQclosed hQcount (by
        intro A hA
        let A' : Set X := Subtype.val '' A
        have hA' : IsClopen A' :=
          ⟨hZ.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hA.isClosed,
            hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap A hA.isOpen⟩
        by_cases hQA : ∃ x ∈ Q, x ∈ A
        · obtain ⟨x, hxQ, hxA⟩ := hQA
          left
          intro y hyQ
          have hyA' : y.val ∈ A' :=
            (hclop A' hA' x.val y.val (hxQ.trans hyQ.symm)).mp ⟨x, hxA, rfl⟩
          rcases hyA' with ⟨z, hzA, hzy⟩
          simpa only [Subtype.ext hzy] using hzA
        · right
          exact Set.disjoint_left.mpr fun x hxQ hxA ↦ hQA ⟨x, hxQ, hxA⟩)
    apply hqB
    intro x hx y hy
    let x' : Z := ⟨x, by
      change f x ∈ W
      rw [show f x = q from hx]
      exact hqW⟩
    let y' : Z := ⟨y, by
      change f y ∈ W
      rw [show f y = q from hy]
      exact hqW⟩
    exact congrArg Subtype.val (hQconn.subsingleton (show x' ∈ Q from hx)
      (show y' ∈ Q from hy))
  intro x y hxy
  have hx : f x ∉ B := by rw [hB]; exact notMem_empty _
  exact (not_not.mp hx) rfl hxy.symm

/-- A compact countable subset meeting every nonempty clopen set of a normal
totally disconnected space is the whole space. -/
theorem eq_univ_of_compact_countable_hits_clopen
    {X : Type*} [TopologicalSpace X] [NormalSpace X] [TotallyDisconnectedSpace X]
    {K : Set X} (hK : IsCompact K) (hKcount : K.Countable)
    (hhit : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ K).Nonempty) : K = univ := by
  classical
  let I := {U : Set X // IsClopen U}
  let j : X → (I → Bool) := fun x U ↦ U.val.boolIndicator x
  have hj : Continuous j := continuous_pi fun U ↦
    (continuous_boolIndicator_iff_isClopen U.val).mpr U.property
  have heq {x y : X} (hy : y ∈ quasiComponent x) : j x = j y := by
    funext U
    apply Bool.eq_iff_iff.mpr
    simp only [j, ← Set.mem_iff_boolIndicator]
    constructor
    · intro hx
      exact quasiComponent_subset_of_isClopen U.property hx hy
    · intro hyU
      by_contra hxU
      exact quasiComponent_subset_of_isClopen U.property.compl hxU hy hyU
  have hcov := eq_biUnion_quasiComponent_of_compact_hits_clopen hK hhit
  have hjK : ∀ x, j x ∈ j '' K := by
    intro x
    have hx : x ∈ ⋃ p ∈ K, quasiComponent p := hcov ▸ mem_univ x
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx
    exact ⟨p, hp, heq hxp⟩
  let Y := j '' K
  have : CompactSpace Y := isCompact_iff_compactSpace.mp (hK.image hj)
  have : Countable Y := (hKcount.image j).to_subtype
  let f : X → Y := fun x ↦ ⟨j x, hjK x⟩
  have hf : Continuous f := hj.subtype_mk _
  have hinj : Function.Injective f :=
    injective_of_continuous_of_countable_compact_clopen_fibers hf (by
      intro U hU x y hxy
      have he : U.boolIndicator x = U.boolIndicator y :=
        congrFun (congrArg Subtype.val hxy) ⟨U, hU⟩
      exact (U.mem_iff_boolIndicator x).trans
        ((congrArg (· = true) he).to_iff.trans (U.mem_iff_boolIndicator y).symm))
  apply eq_univ_of_forall
  intro x
  obtain ⟨p, hp, hpx⟩ := hjK x
  have hpx' : f p = f x := Subtype.ext hpx
  exact hinj hpx' ▸ hp

/-- A nontrivial connected normal space cannot be covered by two closed totally
disconnected subsets with compact countable intersection. -/
theorem not_connected_union_two_closed_totallyDisconnected_compact_countable_inter
    {X : Type*} [TopologicalSpace X] [NormalSpace X] [Nontrivial X] [PreconnectedSpace X]
    {A B : Set X} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : A ∪ B = univ)
    (hAtd : IsTotallyDisconnected A) (hBtd : IsTotallyDisconnected B)
    (hK : IsCompact (A ∩ B)) (hKcount : (A ∩ B).Countable) : False := by
  have hnottd : ∀ S : Set X, S = univ → IsTotallyDisconnected S → False := by
    intro S hS htd
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    exact hxy (htd univ (by rw [hS]) isPreconnected_univ (mem_univ x) (mem_univ y))
  have hBne : B.Nonempty := by
    rcases B.eq_empty_or_nonempty with hB | hB
    · exact (hnottd A (by simpa [hB] using hAB) hAtd).elim
    · exact hB
  have : NormalSpace A := hAc.isClosedEmbedding_subtypeVal.normalSpace
  have : TotallyDisconnectedSpace A := totallyDisconnectedSpace_subtype_iff.mpr hAtd
  let F : Set A := Subtype.val ⁻¹' (A ∩ B)
  have hFc : IsCompact F := hAc.isClosedEmbedding_subtypeVal.isCompact_preimage hK
  have hFcount : F.Countable := hKcount.preimage Subtype.val_injective
  have hFuniv : F = univ := eq_univ_of_compact_countable_hits_clopen hFc hFcount (by
    intro U hU hUne
    by_contra hdisj
    rw [Set.not_nonempty_iff_eq_empty] at hdisj
    let V : Set X := Subtype.val '' U
    have hVclosed : IsClosed V :=
      hAc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hU.isClosed
    have hVmiss : ∀ y ∈ B, y ∉ V := by
      rintro y hyB ⟨z, hzU, rfl⟩
      have hz : z ∈ U ∩ F := ⟨hzU, z.property, hyB⟩
      rwa [hdisj] at hz
    have hVopen : IsOpen V := by
      obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp hU.isOpen
      have heq : V = W ∩ Bᶜ := by
        ext z
        constructor
        · rintro ⟨w, hwU, rfl⟩
          refine ⟨?_, fun hwB ↦ hVmiss w.val hwB ⟨w, hwU, rfl⟩⟩
          have hw : w ∈ Subtype.val ⁻¹' W := hWU.symm ▸ hwU
          exact hw
        · rintro ⟨hzW, hzB⟩
          have hzA : z ∈ A := (hAB ▸ mem_univ z : z ∈ A ∪ B).resolve_right hzB
          refine ⟨⟨z, hzA⟩, ?_, rfl⟩
          rw [← hWU]
          exact hzW
      rw [heq]
      exact hW.inter hBc.isOpen_compl
    have hVuniv : V = univ := IsClopen.eq_univ ⟨hVclosed, hVopen⟩
      (hUne.image Subtype.val)
    obtain ⟨b, hb⟩ := hBne
    exact hVmiss b hb (hVuniv ▸ mem_univ b))
  have hAsub : A ⊆ B := by
    intro x hx
    have hm : (⟨x, hx⟩ : A) ∈ F := hFuniv ▸ mem_univ _
    exact hm.2
  apply hnottd B _ hBtd
  simpa only [union_eq_right.mpr hAsub] using hAB

end TopologyByExample
