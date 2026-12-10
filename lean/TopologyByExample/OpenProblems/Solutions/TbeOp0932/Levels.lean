/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.NestedSubcontinua
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Order.Compact

/-!
# Continuous decompositions into subcontinua of fixed Whitney value

For a continuum with nested intersecting subcontinua, every point belongs to a unique
subcontinuum of each intermediate Whitney value. Boundary bumping supplies a continuum
strictly between any two nested ones. Compactness then gives the desired intermediate
value, and a closed graph yields continuous dependence on the point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X]

/-- The connected members of the Vietoris hyperspace form a closed set. -/
theorem isClosed_connected_compacts :
    IsClosed {K : NonemptyCompacts X | IsConnected (K : Set X)} := by
  classical
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro K hK
  have hdis : ¬IsPreconnected (K : Set X) := fun h ↦ hK ⟨K.nonempty, h⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed K.isCompact.isClosed] at hdis
  push Not at hdis
  obtain ⟨A, B, hA, hB, hcover, hAB, hKA, hKB⟩ := hdis
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  let S := {L : NonemptyCompacts X | (L : Set X) ⊆ U ∪ V} ∩
    {L : NonemptyCompacts X | ((L : Set X) ∩ U).Nonempty} ∩
    {L : NonemptyCompacts X | ((L : Set X) ∩ V).Nonempty}
  refine ⟨S, ?_, ?_, ?_⟩
  · rintro L ⟨⟨hc, hu⟩, hv⟩ hLc
    obtain ⟨z, _, hzU, hzV⟩ := hLc.isPreconnected U V hU hV hc hu hv
    exact hUV.notMem_of_mem_left hzU hzV
  · exact ((NonemptyCompacts.isOpen_subsets_of_isOpen (hU.union hV)).inter
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU)).inter
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV)
  · obtain ⟨a, ha, haB⟩ := not_subset.mp hKB
    obtain ⟨b, hb, hbA⟩ := not_subset.mp hKA
    exact ⟨⟨hcover.trans (union_subset_union hAU hBV),
      a, ha, hAU ((hcover ha).resolve_right haB)⟩,
      b, hb, hBV ((hcover hb).resolve_left hbA)⟩

/-- There is a subcontinuum strictly between any properly nested pair of subcontinua. -/
theorem exists_intermediate_continuum {A B : NonemptyCompacts X}
    (hA : IsConnected (A : Set X)) (hB : IsConnected (B : Set X)) (hAB : A < B) :
    ∃ C : NonemptyCompacts X, IsConnected (C : Set X) ∧ A < C ∧ C < B := by
  obtain ⟨b, hbB, hbA⟩ := exists_of_ssubset (show (A : Set X) ⊂ B from hAB)
  obtain ⟨U, V, hU, hV, hAU, hbV', hUV⟩ := normal_separation A.isCompact.isClosed
    (isClosed_singleton (x := b)) (disjoint_singleton_right.mpr hbA)
  have hbV : b ∈ V := hbV' (mem_singleton b)
  obtain ⟨x, hx⟩ := A.nonempty
  let F := (B : Set X) \ V
  have hAF : (A : Set X) ⊆ F := fun a ha ↦ ⟨hAB.le ha, hUV.notMem_of_mem_left (hAU ha)⟩
  have hxF := hAF hx
  let C := connectedComponentIn F x
  have hAC : (A : Set X) ⊆ C := hA.2.subset_connectedComponentIn hx hAF
  have hCF : C ⊆ F := connectedComponentIn_subset F x
  have hCc : IsCompact C := by
    let : CompactSpace F := isCompact_iff_compactSpace.mp (B.isCompact.diff hV)
    rw [show C = Subtype.val '' connectedComponent (⟨x, hxF⟩ : F) from
      connectedComponentIn_eq_image hxF]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  obtain ⟨z, hzC, hzV⟩ := connectedComponentIn_diff_inter_closure_nonempty hB.2 B.isCompact
    hV ⟨b, hbB, hbV⟩ hxF
  let K : NonemptyCompacts X := ⟨⟨C, hCc⟩, x, hAC hx⟩
  refine ⟨K, isConnected_connectedComponentIn_iff.mpr hxF, lt_of_le_not_ge hAC ?_,
    lt_of_le_not_ge (fun a ha ↦ (hCF ha).1) ?_⟩
  · intro hCA
    exact (hUV.closure_right hU).notMem_of_mem_left (hAU (hCA hzC)) hzV
  · intro hBC
    exact (hCF (hBC hbB)).2 hbV

/-- Two intersecting subcontinua at the same strictly increasing Whitney value coincide. -/
theorem level_unique (hnest : HasNestedSubcontinua X) {w : NonemptyCompacts X → ℝ}
    (hm : StrictMono w) {A B : NonemptyCompacts X}
    (hA : IsConnected (A : Set X)) (hB : IsConnected (B : Set X))
    (hi : ((A : Set X) ∩ B).Nonempty) (heq : w A = w B) : A = B := by
  have hcomp : A ≤ B ∨ B ≤ A := hnest A B A.isCompact hA.2 B.isCompact hB.2 hi
  rcases hcomp with hab | hba
  · exact hab.eq_of_not_lt (fun h ↦ (hm h).ne heq)
  · exact (hba.eq_of_not_lt (fun h ↦ (hm h).ne heq.symm)).symm

variable [CompactSpace X] [ConnectedSpace X]

private theorem exists_level_through (hnest : HasNestedSubcontinua X)
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (hm : StrictMono w)
    (hzero : ∀ x : X, w {x} = 0) {t : ℝ} (ht : 0 < t) (hmax : t < w ⊤) (x : X) :
    ∃ K : NonemptyCompacts X, x ∈ K ∧ IsConnected (K : Set X) ∧ w K = t := by
  let P := {K : NonemptyCompacts X | x ∈ K} ∩ {K | IsConnected (K : Set X)}
  have hP : IsClosed P :=
    (NonemptyCompacts.isClosed_setOfPred_mem.preimage
      (continuous_const.prodMk continuous_id)).inter isClosed_connected_compacts
  obtain ⟨A, ⟨⟨hxA, hA⟩, hAt⟩, hAmax⟩ :=
    (hP.inter (isClosed_le hw continuous_const)).isCompact.exists_isMaxOn
      (show (P ∩ {K | w K ≤ t}).Nonempty from
        ⟨{x}, ⟨by simp, isConnected_singleton⟩, (hzero x).trans_le ht.le⟩) hw.continuousOn
  obtain ⟨B, ⟨⟨hxB, hB⟩, htB⟩, hBmin⟩ :=
    (hP.inter (isClosed_le continuous_const hw)).isCompact.exists_isMinOn
      (show (P ∩ {K | t ≤ w K}).Nonempty from
        ⟨⊤, ⟨mem_univ x, isConnected_univ⟩, hmax.le⟩) hw.continuousOn
  obtain hAt | hAt := (show w A ≤ t from hAt).lt_or_eq
  swap
  · exact ⟨A, hxA, hA, hAt⟩
  obtain htB | htB := (show t ≤ w B from htB).lt_or_eq
  swap
  · exact ⟨B, hxB, hB, htB.symm⟩
  have hwAB := hAt.trans htB
  have hcomp : A ≤ B ∨ B ≤ A :=
    hnest A B A.isCompact hA.2 B.isCompact hB.2 ⟨x, hxA, hxB⟩
  have hAB : A < B :=
    lt_of_le_not_ge (hcomp.resolve_right (fun h ↦ hwAB.not_ge (hm.monotone h)))
      (fun h ↦ hwAB.not_ge (hm.monotone h))
  obtain ⟨C, hC, hAC, hCB⟩ := exists_intermediate_continuum hA hB hAB
  have hCP : C ∈ P := ⟨hAC.le hxA, hC⟩
  rcases le_total (w C) t with hle | hge
  · exact (not_le_of_gt (hm hAC) (isMaxOn_iff.mp hAmax C ⟨hCP, hle⟩)).elim
  · exact (not_le_of_gt (hm hCB) (isMinOn_iff.mp hBmin C ⟨hCP, hge⟩)).elim

/-- The unique subcontinuum of an intermediate Whitney value through a point varies
continuously with that point in a continuum with nested intersecting subcontinua. -/
theorem exists_continuous_level (hnest : HasNestedSubcontinua X)
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (hm : StrictMono w)
    (hzero : ∀ x : X, w {x} = 0) {t : ℝ} (ht : 0 < t) (hmax : t < w ⊤) :
    ∃ q : X → NonemptyCompacts X, Continuous q ∧
      ∀ x, x ∈ q x ∧ IsConnected ((q x : NonemptyCompacts X) : Set X) ∧ w (q x) = t := by
  choose q hmem hconn hval using exists_level_through hnest w hw hm hzero ht hmax
  refine ⟨q, continuous_of_isClosed_graph ?_, fun x ↦ ⟨hmem x, hconn x, hval x⟩⟩
  have heq : Function.graph q =
      {p : X × NonemptyCompacts X | p.1 ∈ p.2} ∩
        Prod.snd ⁻¹' {K | IsConnected (K : Set X)} ∩ {p | w p.2 = t} := by
    ext ⟨x, K⟩
    constructor
    · rintro (rfl : q x = K)
      exact ⟨⟨hmem x, hconn x⟩, hval x⟩
    · rintro ⟨⟨hxK, hK⟩, hwK⟩
      exact level_unique hnest hm (hconn x) hK ⟨x, hmem x, hxK⟩ ((hval x).trans hwK.symm)
  rw [heq]
  exact (NonemptyCompacts.isClosed_setOfPred_mem.inter
    (isClosed_connected_compacts.preimage continuous_snd)).inter
    (isClosed_eq (hw.comp continuous_snd) continuous_const)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
