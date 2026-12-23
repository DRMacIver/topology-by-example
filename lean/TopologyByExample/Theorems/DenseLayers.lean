/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayeredTopology
public import Mathlib.Topology.Sequences

/-!
# Layered topologies with dense layers

Let `ℓ : X → P` be a function to an ordered set such that every nonempty open set of `X` meets every
fibre of `ℓ`. We say that `ℓ` has *dense layers*. This is weaker than the condition that `ℓ` is
spread, and it allows convergent sequences in the layered topology.

## Main definitions

* `TopologyByExample.DenseLayers`: every nonempty open set meets every fibre.

## Main statements

* `TopologyByExample.DenseLayers.seqCompactSpace`: a condition for sequential compactness.
* `TopologyByExample.DenseLayers.isClopen_preimage`: the layered topology has the same clopen sets
  as the space `X`.
* `TopologyByExample.DenseLayers.isPreconnected_above`: connected layers give connected sets.
* `TopologyByExample.DenseLayers.semiregularSpace`,
  `TopologyByExample.DenseLayers.not_semiregularSpace`,
  `TopologyByExample.DenseLayers.isMeagre_univ`: semiregularity and category.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X P : Type*} [TopologicalSpace X]

/-- Every nonempty open set meets every fibre of `ℓ`. -/
class DenseLayers (ℓ : X → P) : Prop where
  /-- A point of a given fibre in an open set. -/
  exists_mem : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ p, ∃ y ∈ U, ℓ y = p

namespace DenseLayers

variable {ℓ : X → P}

section Preorder

variable [Preorder P]

/-- The layered topology is sequentially compact if every sequence of `X` has a subsequence with a
limit whose layer lies below those of almost all its terms. -/
theorem seqCompactSpace (h : ∀ x : ℕ → X, ∃ (y : X) (φ : ℕ → ℕ), StrictMono φ ∧
    Tendsto (x ∘ φ) atTop (𝓝 y) ∧ ∀ᶠ n in atTop, ℓ y ≤ ℓ (x (φ n))) :
    SeqCompactSpace (Layered ℓ) := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, φ, hφ, hy, hl⟩ := h fun n ↦ (x n).base
  refine ⟨⟨y⟩, trivial, φ, hφ, fun s hs ↦ ?_⟩
  obtain ⟨V, hV, hyV, hVs⟩ := Layered.mem_nhds_iff'.1 hs
  refine mem_map.2 ?_
  filter_upwards [hy.eventually_mem (hV.mem_nhds hyV), hl] with n h1 h2 using hVs _ h1 h2

variable [DenseLayers ℓ]

/-- A layer is in the closure of every higher layer, inside any open set. -/
theorem mem_closure_layer {U : Set X} (hU : IsOpen U) {x : Layered ℓ} (hx : x.base ∈ U) {p : P}
    (hp : ℓ x.base ≤ p) : x ∈ closure {y : Layered ℓ | y.base ∈ U ∧ ℓ y.base = p} := by
  refine Layered.mem_closure_iff'.2 fun V hV hxV ↦ ?_
  obtain ⟨y, hy, hyp⟩ := exists_mem (ℓ := ℓ) _ (hV.inter hU) ⟨x.base, hxV, hx⟩ p
  exact ⟨⟨y⟩, ⟨hy.2, hyp⟩, hy.1, hp.trans hyp.ge⟩

/-- A clopen set of the layered topology is clopen in `X` if `P` has a least element. -/
theorem isClopen_preimage {o : P} (ho : ∀ p, o ≤ p) {D : Set (Layered ℓ)} (hD : IsClopen D) :
    IsClopen (Layered.mk ⁻¹' D : Set X) := by
  have key {E : Set (Layered ℓ)} (hE : IsClopen E) {x : X} (hx : (⟨x⟩ : Layered ℓ) ∈ E) :
      ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, ℓ y = o → (⟨y⟩ : Layered ℓ) ∈ E := by
    obtain ⟨V, hV, hxV, h⟩ := Layered.isOpen_iff.1 hE.isOpen _ hx
    refine ⟨V, hV, hxV, fun y hy hyo ↦ closure_minimal ?_ hE.isClosed
      (mem_closure_layer hV (x := ⟨y⟩) hy (hyo.le.trans (ho (ℓ x))))⟩
    exact fun z hz ↦ h z hz.1 hz.2.ge
  have hopen {E : Set (Layered ℓ)} (hE : IsClopen E) : IsOpen (Layered.mk ⁻¹' E : Set X) := by
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    obtain ⟨V, hV, hxV, h⟩ := key hE hx
    refine ⟨V, fun y hy ↦ by_contra fun hn ↦ ?_, hV, hxV⟩
    obtain ⟨W, hW, hyW, h'⟩ := key hE.compl hn
    obtain ⟨z, hz, hzo⟩ := exists_mem (ℓ := ℓ) _ (hV.inter hW) ⟨y, hy, hyW⟩ o
    exact h' z hz.2 hzo (h z hz.1 hzo)
  exact ⟨isOpen_compl_iff.1 (hopen hD.compl), hopen hD⟩

/-- The layered topology is connected if `X` is and `P` has a least element. -/
theorem preconnectedSpace [PreconnectedSpace X] {o : P} (ho : ∀ p, o ≤ p) :
    PreconnectedSpace (Layered ℓ) := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  have hsurj : Surjective (Layered.mk (ℓ := ℓ)) := (Layered.equiv ℓ).symm.surjective
  exact (isClopen_iff.1 (isClopen_preimage ho hs)).imp
    (fun h ↦ hsurj.preimage_injective (h.trans preimage_empty.symm))
    fun h ↦ hsurj.preimage_injective (h.trans preimage_univ.symm)

/-- If the parts of the layers in an open set are connected, then so is the part of the open set
above any element. -/
theorem isPreconnected_above {U : Set X} (hU : IsOpen U)
    (h : ∀ p, IsPreconnected {x ∈ U | ℓ x = p}) (p : P) :
    IsPreconnected {y : Layered ℓ | y.base ∈ U ∧ p ≤ ℓ y.base} := by
  have hl (q : P) : IsPreconnected {y : Layered ℓ | y.base ∈ U ∧ ℓ y.base = q} := by
    have hc : ContinuousOn (Layered.mk (ℓ := ℓ)) {x ∈ U | ℓ x = q} := fun x hx s hs ↦ by
      obtain ⟨V, hV, hxV, hVs⟩ := Layered.mem_nhds_iff'.1 hs
      refine mem_map.2 ?_
      filter_upwards [mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hxV), self_mem_nhdsWithin]
        with y h1 h2
      exact hVs _ h1 (hx.2.trans h2.2.symm).le
    convert (h q).image _ hc using 1
    ext y
    exact ⟨fun hy ↦ ⟨y.base, hy, rfl⟩, by rintro ⟨x, hx, rfl⟩; exact hx⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · simpa using isPreconnected_empty
  obtain ⟨x, hx, hxp⟩ := exists_mem (ℓ := ℓ) U hU hn p
  refine isPreconnected_of_forall ⟨x⟩ fun y hy ↦ ?_
  refine ⟨{z | z.base ∈ U ∧ ℓ z.base = p} ∪ {z | z.base ∈ U ∧ ℓ z.base = ℓ y.base}, ?_,
    .inl ⟨hx, hxp⟩, .inr ⟨hy.1, rfl⟩, ?_⟩
  · rintro z (hz | hz)
    · exact ⟨hz.1, hz.2.ge⟩
    · exact ⟨hz.1, hy.2.trans hz.2.ge⟩
  · rw [union_comm]
    refine (hl (ℓ y.base)).subset_closure subset_union_left (union_subset subset_closure ?_)
    exact fun z hz ↦ mem_closure_layer hU hz.1 (hz.2.le.trans hy.2)

/-- The closure of the part of an open set above `p` consists of the points of its closure whose
layer is compatible with `p`. -/
theorem mem_closure_above {U : Set X} (hU : IsOpen U) {p : P} {x : Layered ℓ} :
    x ∈ closure {y : Layered ℓ | y.base ∈ U ∧ p ≤ ℓ y.base} ↔
      x.base ∈ closure U ∧ ∃ r, p ≤ r ∧ ℓ x.base ≤ r := by
  constructor
  · intro h
    refine ⟨mem_closure_iff.2 fun V hV hx ↦ ?_, ?_⟩
    · obtain ⟨y, hy, hyV, -⟩ := Layered.mem_closure_iff'.1 h V hV hx
      exact ⟨y.base, hyV, hy.1⟩
    · obtain ⟨y, hy, -, hl⟩ := Layered.mem_closure_iff'.1 h univ isOpen_univ (mem_univ _)
      exact ⟨_, hy.2, hl⟩
  · rintro ⟨hx, r, hpr, hr⟩
    refine Layered.mem_closure_iff'.2 fun V hV hxV ↦ ?_
    obtain ⟨y, hy, hyr⟩ := exists_mem (ℓ := ℓ) _ (hV.inter hU)
      (mem_closure_iff.1 hx V hV hxV) r
    exact ⟨⟨y⟩, ⟨hy.2, hpr.trans hyr.ge⟩, hy.1, hr.trans hyr.ge⟩

/-- The layered topology over a regular space is semiregular if the ordered set is separative. -/
theorem semiregularSpace [RegularSpace X]
    (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Layered ℓ) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x A hx hA ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  obtain ⟨V, hV, hxV, h⟩ := hA x hx
  obtain ⟨N, hN, hNc, hNV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hxV)
  have hcl : closure (interior N) ⊆ N := closure_minimal interior_subset hNc
  refine ⟨{y | y.base ∈ interior N ∧ ℓ x.base ≤ ℓ y.base}, ?_,
    ⟨mem_interior_iff_mem_nhds.2 hN, le_rfl⟩, fun y hy ↦ h y (hNV (interior_subset hy.1)) hy.2⟩
  refine Subset.antisymm (fun y hy ↦ ?_)
    ((Layered.isOpen_above isOpen_interior _).subset_interior_iff.2 subset_closure)
  obtain ⟨W, hW, hyW, hWs⟩ := Layered.mem_nhds_iff'.1 (mem_interior_iff_mem_nhds.1 hy)
  have hWc (r : P) (hr : ℓ y.base ≤ r) (z : X) (hz : z ∈ W) (hzr : ℓ z = r) :
      z ∈ N ∧ ∃ s, ℓ x.base ≤ s ∧ r ≤ s := by
    have hz' := (mem_closure_above isOpen_interior).1 (hWs ⟨z⟩ hz (hr.trans hzr.ge))
    exact ⟨hcl hz'.1, hzr ▸ hz'.2⟩
  refine ⟨mem_interior.2 ⟨W, fun z hz ↦ ?_, hW, hyW⟩, ?_⟩
  · refine hNc.closure_eq ▸ mem_closure_iff.2 fun O hO hzO ↦ ?_
    obtain ⟨w, hw, hwr⟩ := exists_mem (ℓ := ℓ) _ (hO.inter hW) ⟨z, hzO, hz⟩ (ℓ y.base)
    exact ⟨w, hw.1, (hWc _ le_rfl w hw.2 hwr).1⟩
  · by_contra hn
    obtain ⟨r, hr, hrs⟩ := hP _ _ hn
    obtain ⟨z, hz, hzr⟩ := exists_mem (ℓ := ℓ) _ hW ⟨_, hyW⟩ r
    obtain ⟨-, s, hs, hs'⟩ := hWc r hr z hz hzr
    exact hrs s hs hs'

/-- The layered topology is not semiregular if some element that does not lie below `q` is
compatible with all elements above `q`. -/
theorem not_semiregularSpace [Nonempty X] {p q : P} (hpq : ¬p ≤ q)
    (h : ∀ r, q ≤ r → ∃ s, p ≤ s ∧ r ≤ s) : ¬SemiregularSpace (Layered ℓ) := by
  intro hs
  obtain ⟨x, -, hx⟩ := exists_mem (ℓ := ℓ) _ isOpen_univ univ_nonempty p
  obtain ⟨R, hR, hxR, hRp⟩ := hs.isTopologicalBasis.exists_subset_of_mem_open
    (a := (⟨x⟩ : Layered ℓ)) (u := {y | y.base ∈ univ ∧ p ≤ ℓ y.base}) ⟨mem_univ _, hx.ge⟩
    (Layered.isOpen_above isOpen_univ p)
  obtain ⟨V, hV, hxV, hVR⟩ := Layered.mem_nhds_iff'.1
    ((hs.isTopologicalBasis.isOpen hR).mem_nhds hxR)
  obtain ⟨y, hy, hyq⟩ := exists_mem (ℓ := ℓ) _ hV ⟨x, hxV⟩ q
  have hyR : (⟨y⟩ : Layered ℓ) ∈ interior (closure R) := by
    refine mem_interior_iff_mem_nhds.2 (Layered.mem_nhds_iff'.2 ⟨V, hV, hy, fun z hz hl ↦ ?_⟩)
    have hsub : {y : Layered ℓ | y.base ∈ V ∧ p ≤ ℓ y.base} ⊆ R :=
      fun w hw ↦ hVR w hw.1 (hx.le.trans hw.2)
    exact closure_mono hsub ((mem_closure_above hV).2
      ⟨subset_closure hz, h _ (hyq.ge.trans hl)⟩)
  rw [show interior (closure R) = R from hR] at hyR
  exact hpq ((hRp hyR).2.trans hyq.le)

/-- The layered topology is separable if `X` has a countable `π`-base. -/
theorem separableSpace [Countable P] [hX : CountablePiWeight X] : SeparableSpace (Layered ℓ) := by
  obtain ⟨B, hB, hc⟩ := hX.out
  have := hc.to_subtype
  choose x hxB hx using fun i : B × P ↦
    exists_mem (ℓ := ℓ) _ (hB.1 i.1 i.1.property).1 (hB.1 i.1 i.1.property).2 i.2
  refine ⟨range fun i ↦ (⟨x i⟩ : Layered ℓ), countable_range _, fun y ↦ ?_⟩
  refine Layered.mem_closure_iff'.2 fun V hV hy ↦ ?_
  obtain ⟨W, hW, hWV⟩ := hB.2 V hV ⟨_, hy⟩
  exact ⟨_, ⟨(⟨W, hW⟩, ℓ y.base), rfl⟩, hWV (hxB (⟨W, hW⟩, ℓ y.base)), (hx (⟨W, hW⟩, ℓ y.base)).ge⟩

/-- The countable chain condition passes to the layered topology. -/
theorem ccc [Countable P] (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) : ∀ S : Set (Set (Layered ℓ)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  choose x hx using fun s : S ↦ (hS s s.property).2
  choose V hV hxV h using fun s : S ↦ (hS s s.property).1 (x s) (hx s)
  have hinj {s t : S} (hp : ℓ (x s).base = ℓ (x t).base) (hn : (V s ∩ V t).Nonempty) : s = t := by
    obtain ⟨y, hy, hyp⟩ := exists_mem (ℓ := ℓ) _ ((hV s).inter (hV t)) hn (ℓ (x s).base)
    exact Subtype.ext (hd.elim_set s.property t.property ⟨y⟩ (h s ⟨y⟩ hy.1 hyp.ge)
      (h t ⟨y⟩ hy.2 (hp.symm.trans hyp.symm).le))
  have hc (p : P) : {s : S | ℓ (x s).base = p}.Countable := by
    refine countable_of_injective_of_countable_image (f := V) ?_ (hX (V '' _) ?_ ?_)
    · intro s hs t ht hst
      exact hinj (hs.trans ht.symm) ⟨(x s).base, hxV s, hst ▸ hxV s⟩
    · rintro _ ⟨s, -, rfl⟩
      exact ⟨hV s, _, hxV s⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun hn ↦ hne ?_)
      exact congrArg V (hinj (hs.trans ht.symm) hn)
  exact countable_coe_iff.1 (countable_univ_iff.1
    ((countable_iUnion hc).mono fun s _ ↦ mem_iUnion.2 ⟨_, rfl⟩))

end Preorder

/-- The layered topology is meagre if the ordered set is countable without maximal elements. -/
theorem isMeagre_univ [PartialOrder P] [DenseLayers ℓ] [Countable P] [NoMaxOrder P] :
    IsMeagre (univ : Set (Layered ℓ)) := by
  have h (p : P) : IsNowhereDense {y : Layered ℓ | ℓ y.base = p} := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨V, hV, hxV, hVs⟩ := Layered.mem_nhds_iff'.1 (mem_interior_iff_mem_nhds.1 hx)
    obtain ⟨z, hz, -, hl⟩ := Layered.mem_closure_iff'.1 (interior_subset hx) univ isOpen_univ
      (mem_univ _)
    obtain ⟨r, hr⟩ := exists_gt p
    obtain ⟨y, hy, hyr⟩ := exists_mem (ℓ := ℓ) _ hV ⟨_, hxV⟩ r
    obtain ⟨w, hw, -, hl'⟩ := Layered.mem_closure_iff'.1
      (hVs ⟨y⟩ hy ((hl.trans hz.le).trans (hr.le.trans hyr.ge))) univ isOpen_univ (mem_univ _)
    exact hr.not_ge (hyr.ge.trans (hl'.trans hw.le))
  exact (isMeagre_iUnion fun p ↦ (h p).isMeagre).mono fun x _ ↦ mem_iUnion.2 ⟨_, rfl⟩

end DenseLayers

end TopologyByExample
