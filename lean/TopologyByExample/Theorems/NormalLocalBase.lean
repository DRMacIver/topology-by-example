/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheoryProperties

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Bases
import Mathlib.Data.Set.Countable

/-!
# Local bases in countable completely normal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

private theorem separate_incomparable {x y : X} (h : ¬ x ⤳ y) (k : ¬ y ⤳ x) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_singleton_right.mpr
      (mt specializes_iff_mem_closure.mpr h)) (disjoint_singleton_left.mpr
      (mt specializes_iff_mem_closure.mpr k)))
  exact ⟨U, V, hu, hv, hx (mem_singleton _), hy (mem_singleton _), hd⟩

private theorem comparable_below {x y z : X} (hy : x ⤳ y) (hz : x ⤳ z) :
    y ⤳ z ∨ z ⤳ y := by
  by_contra! h
  obtain ⟨U, V, hu, hv, hu', hv', hd⟩ := separate_incomparable h.1 h.2
  exact disjoint_left.mp hd (hy.mem_open hu hu') (hz.mem_open hv hv')

/-- Compact neighbourhoods can be chosen to exclude all unwanted specialisations
using only countably many choices. Incomparable points are then eliminated by
finite intersections of separating neighbourhoods. -/
theorem firstCountableTopology_of_countable_completelyNormal_locallyCompact
    [Countable X] [LocallyCompactSpace X] : FirstCountableTopology X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let A : Set X := {y | x ⤳ y ∧ ¬ y ⤳ x}
  let B : Option X → Set X
    | none => Aᶜ
    | some y => (closure {y})ᶜ
  have compactChoice (i : Option X) :
      ∃ K : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧ (B i ∈ 𝓝 x → K ⊆ B i) := by
    by_cases h : B i ∈ 𝓝 x
    · obtain ⟨K, hn, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ h
      exact ⟨K, hn, hk, fun _ ↦ hs⟩
    obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
    exact ⟨K, hn, hk, fun h' ↦ (h h').elim⟩
  choose K hn hk hs using compactChoice
  let Z := {z : X // ¬ x ⤳ z ∧ ¬ z ⤳ x}
  have sep (z : Z) := separate_incomparable z.property.1 z.property.2
  choose V W hv hw hx hz hd using sep
  let base (p : Option X × Finset Z) := K p.1 ∩ ⋂ z ∈ p.2, V z
  suffices (𝓝 x).HasBasis (fun _ ↦ True) base from this.isCountablyGenerated
  refine ⟨fun S ↦ ⟨fun hS ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hu, ho, hxu⟩ := mem_nhds_iff.mp hS
    have pick : ∃ i, ∀ z ∈ K i \ U, ¬ x ⤳ z := by
      by_cases h : (U ∩ A).Nonempty
      · obtain ⟨y, hy, hxy, hyx⟩ := h
        have hB : B (some y) ∈ 𝓝 x :=
          isClosed_closure.isOpen_compl.mem_nhds (mt specializes_iff_mem_closure.mpr hyx)
        refine ⟨some y, fun z hzu hxz ↦ ?_⟩
        rcases comparable_below hxy hxz with h | h
        · exact hs (some y) hB hzu.1 (specializes_iff_mem_closure.mp h)
        exact hzu.2 (h.mem_open ho hy)
      have hB : B none ∈ 𝓝 x :=
        mem_of_superset (ho.mem_nhds hxu) fun y hy ha ↦ h ⟨y, hy, ha⟩
      exact ⟨none, fun z hzu hxz ↦ hs none hB hzu.1
        ⟨hxz, fun hzx ↦ hzu.2 (hzx.mem_open ho hxu)⟩⟩
    obtain ⟨i, hi⟩ := pick
    have hc : K i \ U ⊆ ⋃ z, W z := fun z h ↦
      mem_iUnion.mpr ⟨⟨z, hi z h, fun hzx ↦ h.2 (hzx.mem_open ho hxu)⟩, hz _⟩
    obtain ⟨F, hf⟩ := ((hk i).diff ho).elim_finite_subcover W hw hc
    refine ⟨(i, F), trivial, fun y hy ↦ hu ?_⟩
    by_contra h
    obtain ⟨z, hF, hw'⟩ := mem_iUnion₂.mp (hf ⟨hy.1, h⟩)
    exact disjoint_left.mp (hd z) (mem_iInter₂.mp hy.2 z hF) hw'
  rintro ⟨⟨i, F⟩, -, h⟩
  exact mem_of_superset (inter_mem (hn i)
    ((biInter_mem F.finite_toSet).mpr fun z _ ↦ (hv z).mem_nhds (hx z))) h

variable [Countable X]

private theorem common_below {U : Set X} (hU : IsPreconnected U) {x z : X}
    (hx : x ∈ U) (hz : z ∈ U) : ∃ w ∈ U, x ⤳ w ∧ z ⤳ w := by
  have : PreconnectedSpace U := Subtype.preconnectedSpace hU
  have : NormalSpace U := Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace
  have : StronglyConnectedSpace U := stronglyConnectedSpace_of_preconnectedSpace_of_countable
  have : UltraconnectedSpace U := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  obtain ⟨w, hw, hw'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty
    (⟨x, hx⟩ : U) ⟨z, hz⟩
  exact ⟨w, w.property, (specializes_iff_mem_closure.mpr hw).map continuous_subtypeVal,
    (specializes_iff_mem_closure.mpr hw').map continuous_subtypeVal⟩

/-- In a countable completely normal locally connected space, each neighbourhood
contains a principal upper set that is still a neighbourhood. -/
theorem cSpace_of_countable_completelyNormal_locallyConnected [LocallyConnectedSpace X] :
    CSpace X := by
  refine ⟨fun U hu x hx ↦ ?_⟩
  by_cases h : ∃ y ∈ U, x ⤳ y ∧ ¬ y ⤳ x
  · obtain ⟨y, hy, hxy, hyx⟩ := h
    have hm : x ∈ (closure {y})ᶜ := fun he ↦ hyx (specializes_iff_mem_closure.mpr he)
    have hxV := mem_connectedComponentIn hm
    refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
      (isClosed_closure.isOpen_compl.connectedComponentIn.mem_nhds hxV) ?_)⟩
    intro z hz
    obtain ⟨w, hw, hxw, hzw⟩ := common_below isPreconnected_connectedComponentIn hxV hz
    have hwy := (comparable_below hxy hxw).resolve_left fun he ↦
      (connectedComponentIn_subset _ _ hw) he.mem_closure
    exact mem_sInter.mpr fun _ ho ↦ (hzw.trans hwy).mem_open ho.1 (ho.2 rfl)
  have hxV := mem_connectedComponentIn hx
  refine ⟨x, hx, mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
    (hu.connectedComponentIn.mem_nhds hxV) ?_)⟩
  intro z hz
  obtain ⟨w, hw, hxw, hzw⟩ := common_below isPreconnected_connectedComponentIn hxV hz
  have hwx : w ⤳ x := Classical.byContradiction fun hn ↦
    h ⟨w, connectedComponentIn_subset _ _ hw, hxw, hn⟩
  exact mem_sInter.mpr fun _ ho ↦ (hzw.trans hwx).mem_open ho.1 (ho.2 rfl)

end TopologyByExample
