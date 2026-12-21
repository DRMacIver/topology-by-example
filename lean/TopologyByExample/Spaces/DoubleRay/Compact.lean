/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Compact sets on two open sides and the closed base

Compact saturated sets meet a side in the entire cap or in a compact
subset of its open copy. This describes the tests needed for coherence
and for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}
variable {K : Set (Space q)}

/-- Compact sets have compact trace on the closed base. -/
theorem base_trace (hk : IsCompact K) : IsCompact (base ⁻¹' K) :=
  base_emb.isCompact_preimage hk

/-- Both poles force the entire side into any saturated set. -/
theorem cap_subset (hs : IsSaturated K) {b i : Bool} (h : pole b i ∈ K) : cap b ⊆ K :=
  fun _ hz ↦ isSaturated_iff_forall_specLE.mp hs _ h _
    (specLE_iff_specializes.mpr (spec_pole hz i))

private theorem bool_eq {a b : Bool} (h : a ≠ !b) : a = b := by
  cases a <;> cases b <;> simp_all

/-- Finitely many opens cover all fibres over the compact base trace.
Closedness extends this to a band. The remaining part lies on the wing. -/
theorem wing_trace (hk : IsCompact K) (sk : IsSaturated K) (b : Bool)
    (h : pole b false ∉ K) : IsCompact (wing b ⁻¹' K) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  have hf : q.map ⁻¹' (base ⁻¹' K) ⊆ ⋃ i, U i := by
    intro y hy
    exact hc (isSaturated_iff_forall_specLE.mp sk _ hy _
      (specLE_iff_specializes.mpr (wing_base b y)))
  obtain ⟨s, hs⟩ := (q.proper.isCompact_preimage (base_trace hk)).elim_finite_subcover U ho hf
  let V := ⋃ i ∈ s, U i
  let A := (q.map '' Vᶜ)ᶜ
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have ha : IsOpen A := (q.proper.isClosedMap _ hv.isClosed_compl).isOpen_compl
  let D := cap (!b) ∪ band q A
  have sub : K \ D ⊆ ⋃ i, wing b '' U i := by
    rintro (x | ⟨a, x⟩ | ⟨a, i⟩) ⟨hx, hd⟩
    · exfalso
      apply hd
      refine .inr (base_mem_band.mpr ?_)
      rintro ⟨y, hy, rfl⟩
      exact hy (hs hx)
    · have e : a = b := bool_eq fun he ↦ hd (.inl (wing_mem_cap.mpr he))
      subst a
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
    · have e : a = b := bool_eq fun he ↦ hd (.inl (pole_mem_cap.mpr he))
      subst a
      exact (h (cap_subset sk hx (by simp))).elim
  obtain ⟨t, ht⟩ := (hk.diff ((cap_open (!b)).union (band_open ha))).elim_finite_subcover
    (fun i ↦ wing b '' U i) (fun i ↦ wing_open b _ (ho i)) sub
  classical
  refine ⟨s ∪ t, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ V
  · obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hu⟩
  have hd : wing b y ∉ D := by
    rintro (h' | h')
    · simp at h'
    exact wing_mem_band.mp h' ⟨y, hm, rfl⟩
  obtain ⟨i, hi, z, hz, he⟩ := mem_iUnion₂.mp (ht ⟨hy, hd⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, (wing.inj he).2 ▸ hz⟩

/-- A countably compact base and the two compact caps cover the space. -/
theorem countablyCompact [CountablyCompactSpace X] : CountablyCompactSpace (Space q) := by
  have e : (univ : Set (Space q)) = base '' (univ : Set X) ∪ cap false ∪ cap true := by
    ext z
    cases z with
    | base x => simp
    | wing b x | pole b i => cases b <;> simp
  constructor
  rw [e]
  exact ((CountablyCompactSpace.isCountablyCompact_univ.image base_cont).union
    (cap_compact false).isCountablyCompact).union (cap_compact true).isCountablyCompact

end TopologyByExample.DoubleRay
