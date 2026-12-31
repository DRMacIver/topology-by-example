/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Deletion
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# Images and fibres of punctured ccc compacta

For a continuous map to a second countable Hausdorff space, all but
countably many values have their entire fibre inside a single σ-compact
subspace. Off that subspace the value is determined by any one vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E Y : Type} {C : Set (Finset E)} (h : IsCccComplex C)
    [TopologicalSpace Y] [SecondCountableTopology Y] [T2Space Y]
    {f : Space C → Y}

include h in
/-- Countably many coordinates control the effect of deletions on a map. -/
theorem control (hf : Continuous f) :
    ∃ S : Set E, S.Countable ∧ ∀ x y : Space C,
      (∀ i, bits y i = true → bits x i = true) →
      (∀ i ∈ S, bits y i = bits x i) → f x = f y := by
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis Y
  choose S hs hctrl using fun V : B ↦
    open_control h ((hbase.isOpen V.property).preimage hf)
  have := hb.to_subtype
  refine ⟨⋃ V, S V, countable_iUnion hs, fun x y hle he ↦ ?_⟩
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  obtain ⟨W, hw, hxw, hwu⟩ := hbase.exists_subset_of_mem_open hx hu
  have hc := hctrl ⟨W, hw⟩ x hxw y hle (fun i hi ↦ he i (mem_iUnion.mpr ⟨⟨W, hw⟩, hi⟩))
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc _ (hv.preimage hf) hy
  exact disjoint_left.mp hd (hwu hz') hz

include h in
/-- A single σ-compact set carries all fibres except for countably many values. -/
theorem sigma_core (hf : Continuous f) :
    ∃ K : Set (Space C), IsSigmaCompact K ∧ (f '' Kᶜ).Countable := by
  classical
  obtain ⟨S, hs, hc⟩ := control h hf
  let K := ⋃ i ∈ S, hit (C := C) i
  refine ⟨K, isSigmaCompact_biUnion hs (fun i _ ↦ (compact_hit i).isSigmaCompact), ?_⟩
  have heq {x : Space C} (hx : x ∉ K) (i) (hi : bits x i = true) :
      f x = f (vertex h i) := by
    apply hc
    · intro j hj
      rwa [(bits_vertex _ _ _).mp hj]
    · intro j hj
      refine Bool.eq_iff_iff.mpr ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩
      · rwa [(bits_vertex _ _ _).mp h']
      · exact (hx (mem_biUnion hj h')).elim
  let D := f '' Kᶜ
  have pick (y : D) : ∃ i ∉ S, f (vertex h i) = y.val := by
    obtain ⟨x, hx, he⟩ := y.property
    obtain ⟨i, hi⟩ := x.property
    exact ⟨i, fun hi' ↦ hx (mem_biUnion hi' hi), (heq hx i hi).symm.trans he⟩
  choose a ha he using pick
  let W (y : D) : Set (Space C) := hit (a y)
  have hn (y : D) : (W y).Nonempty :=
    ⟨vertex h (a y), (bits_vertex _ _ _).mpr rfl⟩
  have hd : Pairwise fun y z ↦ Disjoint (W y) (W z) := by
    intro y z hne
    refine disjoint_left.mpr ?_
    intro w hy hz
    let g (i) := if i ∈ S then false else bits w i
    have hy' : g (a y) = true := by simpa [g, ha y] using (show bits w (a y) = true from hy)
    have hz' : g (a z) = true := by simpa [g, ha z] using (show bits w (a z) = true from hz)
    obtain ⟨u, hu⟩ := restrict_bits (x := w) g (fun i hi ↦ by
      unfold g at hi
      split at hi
      · contradiction
      · exact hi) ⟨a y, hy'⟩
    have huk : u ∉ K := by
      intro hu'
      obtain ⟨i, hi, hui⟩ := mem_iUnion₂.mp hu'
      have : bits u i = true := hui
      simp [hu, g, hi] at this
    apply hne
    refine Subtype.ext ((he y).symm.trans ?_)
    rw [← heq huk (a y) (by rwa [hu]), heq huk (a z) (by rwa [hu])]
    exact he z
  have hw : (range W).Countable := by
    refine ccc h _ (forall_mem_range.mpr fun y ↦ ⟨(clopen_hit _).isOpen, hn y⟩) ?_
    rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ hne
    exact hd fun e ↦ hne (congrArg W e)
  have hi : Injective W := by
    intro y z e
    by_contra hne
    obtain ⟨w, hw⟩ := hn y
    exact disjoint_left.mp (hd hne) hw (e ▸ hw)
  have := hw.to_subtype
  have hi' : Injective (rangeFactorization W) := fun _ _ e ↦ hi (congrArg Subtype.val e)
  exact countable_coe_iff.mp hi'.countable

include h in
/-- At most countably many fibres fail to be σ-compact. -/
theorem exceptional_fibres (hf : Continuous f) :
    {y | ¬ IsSigmaCompact (f ⁻¹' {y})}.Countable := by
  obtain ⟨K, hk, hc⟩ := sigma_core h hf
  refine hc.mono ?_
  intro y hy
  by_contra he
  apply hy
  refine hk.of_isClosed_subset (isClosed_singleton.preimage hf) ?_
  intro x hx
  exact by_contra fun hn ↦ he ⟨x, hn, hx⟩

include h in
theorem projective : ProjectivelySigmaCompact (Space C) := by
  intro Y _ _ _ f hf hs
  let := metrizableSpaceMetric Y
  obtain ⟨K, hk, hc⟩ := sigma_core h hf
  let A := insert (f '' K) ((fun y : Y ↦ {y}) '' (f '' Kᶜ))
  have ha : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hs y
    by_cases hx : x ∈ K
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, mem_image_of_mem _ hx⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ (mem_image_of_mem f hx)), rfl⟩
  rw [← isSigmaCompact_univ_iff, ← ha]
  apply isSigmaCompact_sUnion _ ((hc.image _).insert _)
  rintro ⟨s, hs⟩
  rcases hs with rfl | ⟨y, _, rfl⟩
  · exact hk.image hf
  · exact isCompact_singleton.isSigmaCompact

end Punctured

end TopologyByExample.Independence
