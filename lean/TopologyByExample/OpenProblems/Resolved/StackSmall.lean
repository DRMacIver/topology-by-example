/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StackCover
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.SmallInd
import Mathlib.Tactic

/-!
# Small inductive dimension of the constructed space

If the attached space has small inductive dimension at most two, and the base has small
neighbourhoods which cut the exceptional fibres only at points of the sectors with positive number,
then the constructed space has small inductive dimension at most two: each point has small
neighbourhoods whose frontiers have large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions Solutions.TbeOp1242

namespace Splits

theorem cut_one_of_small {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {S : Set X}
    (hS : IsClosed S) (h : SmallInductiveDimLe 0 S) : Cut 1 S := by
  have := smallInductiveDimLe_zero_iff.1 h
  exact (cut_one_iff hS).2 (totallyDisconnectedSpace_subtype_iff.1 inferInstance)

/-- For compact spaces small inductive dimension at most one implies large inductive dimension at
most one. -/
theorem cut_two_of_small {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : SmallInductiveDimLe 1 X) : Cut 2 (univ : Set X) := by
  intro A B hA hB hAB
  obtain ⟨V, hV, hAV, hVB, t, K, hK, hVK, hK0⟩ := SmallInd.exists_separation h hA hB hAB
  refine ⟨closure V, Vᶜ, isClosed_closure, hV.isClosed_compl, fun x _ ↦ ?_, hVB,
    disjoint_compl_left_iff_subset.2 hAV, ?_⟩
  · exact (em (x ∈ V)).imp (fun h ↦ subset_closure h) id
  · refine (cut_one_biUnion_finset t (fun x _ ↦ hK x)
      fun x hx ↦ cut_one_of_small (hK x) (hK0 x hx)).mono ?_
    rw [univ_inter]
    intro x hx
    refine hVK ?_
    rw [hV.frontier_eq]
    exact hx

/-- Small neighbourhoods with frontiers of dimension one. -/
theorem exists_nhds_of_small {S : Type} [TopologicalSpace S] [CompactSpace S] [T2Space S]
    (h : SmallInductiveDimLe 2 S) {y : S} {O : Set S} (hO : IsOpen O) (hy : y ∈ O) :
    ∃ V, IsOpen V ∧ y ∈ V ∧ closure V ⊆ O ∧ Cut 2 (frontier V) := by
  obtain ⟨t, ht, htc, htO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hy)
  obtain ⟨V, hV, hyV, hVt, h1⟩ := h y (interior t) isOpen_interior (mem_interior_iff_mem_nhds.2 ht)
  refine ⟨V, hV, hyV, (closure_minimal (hVt.trans interior_subset) htc).trans htO, ?_⟩
  have : CompactSpace (frontier V) := isCompact_iff_compactSpace.1 isClosed_frontier.isCompact
  have h2 := cut_image isClosed_frontier.isClosedEmbedding_subtypeVal (cut_two_of_small h1)
  rwa [image_univ, Subtype.range_coe] at h2

theorem small_of_cut {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {S : Set X}
    (hS : IsClosed S) (h : Cut 2 S) : SmallInductiveDimLe 1 S :=
  smallInductiveDimLe_of_largeInductiveDimLe ((cut_succ_iff hS).1 h)

theorem cut_prod_set {D S : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
    [TotallyDisconnectedSpace D] [TopologicalSpace S] [CompactSpace S] [T2Space S] {F : Set S}
    (hF : IsClosed F) (h : Cut 2 F) : Cut 2 {p : D × S | p.2 ∈ F} := by
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  have h1 : Cut 2 (univ : Set F) := by
    refine cut_preimage hF.isClosedEmbedding_subtypeVal ?_
    rwa [image_univ, Subtype.range_coe]
  have h2 := (splitCut_prod (D := D) h1 (continuous_id (X := D)) (γ := (Empty.elim : Empty → F))
    fun O _ ↦ ⟨∅, isClopen_empty, fun x ↦ x.elim, fun x ↦ x.elim⟩).cut
  have h3 : IsClosedEmbedding fun p : D × F ↦ (p.1, p.2.val) :=
    Continuous.isClosedEmbedding (by fun_prop) fun p q h ↦
      Prod.ext (Prod.ext_iff.1 h).1 (Subtype.ext (Prod.ext_iff.1 h).2)
  refine (cut_image h3 h2).mono fun p hp ↦ ⟨(p.1, ⟨p.2, hp⟩), mem_univ _, rfl⟩

end Splits

open TopologyByExample.OpenProblems.Resolved.Splits

namespace Tails

variable {T K ι : Type} {D : ι → Type} {g : ∀ i, D i → K} [TopologicalSpace K]
  [∀ i, TopologicalSpace (D i)] [CompactSpace K] [T2Space K] [∀ i, CompactSpace (D i)]
  [∀ i, T2Space (D i)]

omit [CompactSpace K] [T2Space K] [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] in
theorem isOpen_image_Iic {b : Rank T} {i : ι} {Z : Set (Iic b × D i)} (hZ : IsOpen Z) :
    IsOpen ((fun p : Iic b × D i ↦ pt g p.1.val i p.2) '' Z) := by
  have h := isOpen_image_pt (g := g) (((Rank.isOpen_Iic b).isOpenMap_subtypeVal.prodMap
    IsOpenMap.id) _ hZ)
  rw [← image_comp] at h
  exact h

/-- Neighbourhoods of points of the base. -/
theorem exists_nhds (hg : ∀ i, Continuous (g i)) {U V : Set K} (hU : IsOpen U) (hV : IsClosed V)
    (hUV : U ⊆ V) {E : ∀ i, Set (D i)} (hE : ∀ i, IsClopen (E i)) (hUE : ∀ i d, g i d ∈ U → d ∈ E i)
    (hEV : ∀ i, ∀ d ∈ E i, g i d ∈ V) (hVU : Cut 2 (V \ U)) (b : Rank T) (Φ : Finset ι) :
    ∃ W : Set (Tails T g), IsOpen W ∧ (∀ k ∈ U, base g k ∈ W) ∧
      (∀ x ∈ W, proj x ∈ V ∧ x ∉ box g b Φ) ∧ Cut 2 (frontier W) := by
  have h1 := isClosed_spread (T := T) hg hU.isClosed_compl (fun i ↦ (hE i).compl.1)
    fun i d hd h ↦ hd (hUE i d h)
  have h2 := isClosed_spread (T := T) hg hV (fun i ↦ (hE i).1) hEV
  have hb := isClopen_box (T := T) (g := g) b Φ
  let W : Set (Tails T g) := (spread g Uᶜ fun i ↦ (E i)ᶜ)ᶜ ∩ (box g b Φ)ᶜ
  let W' : Set (Tails T g) := spread g V E ∩ (box g b Φ)ᶜ
  have hW : IsOpen W := h1.isOpen_compl.inter hb.compl.2
  have hWW : W ⊆ W' := by
    rintro x ⟨hx, hxb⟩
    refine ⟨?_, hxb⟩
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · exact base_mem_spread.2 (hUV (not_not.1 fun h ↦ hx (base_mem_spread.2 h)))
    · exact pt_mem_spread.2 (not_not.1 fun h ↦ hx (pt_mem_spread.2 h))
  refine ⟨W, hW, fun k hk ↦ ⟨fun h ↦ base_mem_spread.1 h hk, base_notMem_box⟩,
    fun x hx ↦ ⟨?_, hx.2⟩, ?_⟩
  · have h3 := (hWW hx).1
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · exact base_mem_spread.1 h3
    · exact hEV i d (pt_mem_spread.1 h3)
  · refine (cut_image (isClosedEmbedding_base (T := T) (g := g)) hVU).mono fun x hx ↦ ?_
    rw [hW.frontier_eq] at hx
    have h3 : x ∈ W' := closure_minimal hWW (h2.inter hb.compl.1) hx.1
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · refine ⟨k, ⟨base_mem_spread.1 h3.1, fun hk ↦ hx.2 ⟨fun h ↦ ?_, base_notMem_box⟩⟩, rfl⟩
      exact base_mem_spread.1 h hk
    · refine (hx.2 ⟨fun h ↦ ?_, h3.2⟩).elim
      exact pt_mem_spread.1 h (pt_mem_spread.1 h3.1)

end Tails

namespace Stack

open Tails

variable (A : Stack)

/-- The base has small neighbourhoods which cut the exceptional fibres only at points of the
sectors with positive number, and the exceptional sets have dimension zero. -/
structure Near : Prop where
  cut_om : ∀ e, Cut 1 (A.om e)
  nhds : ∀ (p : A.K) (O : Set A.K), IsOpen O → p ∈ O → ∃ (U : Set A.Z) (Φ : Finset A.E)
    (l : A.E → A.ι), IsClopen U ∧ A.π ⁻¹' {p} ⊆ U ∧ MapsTo A.π U O ∧
      ∀ z ∈ U, ∀ z' ∉ U, A.π z = A.π z' → ∃ e ∈ Φ, A.π z ∈ A.om e ∧ z ∈ A.sec e (some (l e))

instance : TotallyDisconnectedSpace A.K0 := Tails.totallyDisconnectedSpace A.continuous_gZ

/-- Neighbourhoods of the points of `K1` in the whole space. -/
theorem exists_nhds_base {k : A.K1} {O : Set A.Next} (hO : IsOpen O) (hk : base _ k ∈ O)
    (H : ∀ O' : Set A.K1, IsOpen O' → k ∈ O' → ∃ (U V : Set A.K1) (E : Set A.K0), IsOpen U ∧
      IsClosed V ∧ k ∈ U ∧ U ⊆ V ∧ V ⊆ O' ∧ IsClopen E ∧ A.cover ⁻¹' U ⊆ E ∧ E ⊆ A.cover ⁻¹' V ∧
        Cut 2 (V \ U)) :
    ∃ W, IsOpen W ∧ base _ k ∈ W ∧ W ⊆ O ∧ SmallInductiveDimLe 1 (frontier W) := by
  obtain ⟨O', hO', b, Φ, hb⟩ := mem_nhds_base.1 (hO.mem_nhds hk)
  obtain ⟨U, V, E, hU, hV, hkU, hUV, hVO, hE, hUE, hEV, hc⟩ := H (interior O') isOpen_interior
    (mem_interior_iff_mem_nhds.2 hO')
  obtain ⟨W, hW, h1, h2, h3⟩ := Tails.exists_nhds (T := A.T2) A.continuous_gX hU hV hUV
    (E := fun _ ↦ {d | d.1 ∈ E}) (fun _ ↦ hE.preimage continuous_fst) (fun _ d hd ↦ hUE hd)
    (fun _ d hd ↦ hEV hd) hc b Φ
  exact ⟨W, hW, h1 k hkU, fun x hx ↦ hb x (interior_subset (hVO (h2 x hx).1)) (h2 x hx).2,
    small_of_cut isClosed_frontier h3⟩

/-- Neighbourhoods of the points of the last piece. -/
theorem exists_nhds_last (hS : SmallInductiveDimLe 2 A.S) {a : Rank A.T2} {κ : A.K0} {y : A.S}
    {O : Set A.Next} (hO : IsOpen O) (hk : pt A.gX a () (κ, y) ∈ O) :
    ∃ W, IsOpen W ∧ pt A.gX a () (κ, y) ∈ W ∧ W ⊆ O ∧ SmallInductiveDimLe 1 (frontier W) := by
  have hj := isClosedEmbedding_pt (T := A.T2) A.continuous_gX a ()
  let f : (Iic a × A.K0) × A.S → A.Next := fun p ↦ pt A.gX p.1.1.val () (p.1.2, p.2)
  have hf : IsClosedEmbedding f := hj.comp (Homeomorph.prodAssoc _ _ _).isClosedEmbedding
  have hfo {Z : Set ((Iic a × A.K0) × A.S)} (hZ : IsOpen Z) : IsOpen (f '' Z) := by
    have h1 := isOpen_image_Iic (g := A.gX) (i := ())
      ((Homeomorph.prodAssoc (Iic a) A.K0 A.S).isOpenMap _ hZ)
    rw [← image_comp] at h1
    exact h1
  have h1 : (((⟨a, mem_Iic.2 le_rfl⟩, κ), y) : (Iic a × A.K0) × A.S) ∈ f ⁻¹' O := hk
  obtain ⟨M, hM, N, hN, hMN⟩ := mem_nhds_prod_iff.1 ((hO.preimage hf.continuous).mem_nhds h1)
  have : CompactSpace (Iic a) := isCompact_iff_compactSpace.1 (Rank.isCompact_Iic a)
  obtain ⟨M', hM', hxM, hMM⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
    (mem_interior_iff_mem_nhds.2 hM)
  obtain ⟨V, hV, hyV, hVN, hVc⟩ := exists_nhds_of_small hS isOpen_interior
    (mem_interior_iff_mem_nhds.2 hN)
  have hW := hfo (hM'.2.prod hV)
  refine ⟨_, hW, ⟨((⟨a, mem_Iic.2 le_rfl⟩, κ), y), ⟨hxM, hyV⟩, rfl⟩, ?_,
    small_of_cut isClosed_frontier ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hMN ⟨interior_subset (hMM hp.1), interior_subset (hVN (subset_closure hp.2))⟩
  · refine (cut_image hf (cut_prod_set (D := Iic a × A.K0) isClosed_frontier hVc)).mono ?_
    rw [hW.frontier_eq]
    rintro x ⟨hx, hx'⟩
    rw [hf.isClosedMap.closure_image_eq_of_continuous hf.continuous, closure_prod_eq,
      hM'.1.closure_eq] at hx
    obtain ⟨p, hp, rfl⟩ := hx
    refine ⟨p, ?_, rfl⟩
    change p.2 ∈ frontier V
    rw [hV.frontier_eq]
    exact ⟨hp.2, fun h ↦ hx' ⟨p, ⟨hp.1, h⟩, rfl⟩⟩

end Stack

end TopologyByExample.OpenProblems.Resolved
