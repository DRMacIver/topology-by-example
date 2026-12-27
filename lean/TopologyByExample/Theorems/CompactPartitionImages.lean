/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
import TopologyByExample.Theorems.SparseTwin010

/-!
# Compact partitions of Polish spaces

An uncountable partition of a Polish space into compact sets induces
a compact partition of Baire space. Even after discarding prescribed
countably many parts, one can embed Baire space so it cuts each part
in a compact set. The embedding has closed image in a suitable Gδ
subspace of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.CompactPartitions

variable {K : Type*} [TopologicalSpace K] {X : Type*}

/-- Restrict to the points near which the function takes uncountably many values.
In a second countable space only countably many labels are discarded. -/
private theorem kernel [SecondCountableTopology K] {p : K → X}
    (hu : ¬(range p).Countable) :
    ∃ C : Set K, IsClosed C ∧ C.Nonempty ∧
      ∀ U : Set C, IsOpen U → U.Nonempty → ¬((p ∘ Subtype.val) '' U).Countable := by
  let S := {U : Set K | IsOpen U ∧ (p '' U).Countable}
  let A := ⋃ U ∈ S, U
  have ho : IsOpen A := isOpen_biUnion fun _ h ↦ h.1
  have ha : (p '' A).Countable := by
    obtain ⟨T, ht, hc, he⟩ := isOpen_biUnion_countable S id fun _ h ↦ h.1
    change (⋃ U ∈ T, U) = A at he
    rw [← he, image_iUnion₂]
    exact hc.biUnion fun U h ↦ (ht h).2
  refine ⟨Aᶜ, ho.isClosed_compl, ?_, ?_⟩
  · by_contra hn
    have he : A = univ := eq_univ_of_forall fun x ↦ by_contra fun hx ↦ hn ⟨x, hx⟩
    exact hu (by simpa [he] using ha)
  intro U hU hne hc
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  have hs : V ∈ S := by
    refine ⟨hv, (ha.union hc).mono ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    by_cases h : x ∈ A
    · exact Or.inl (mem_image_of_mem _ h)
    exact Or.inr ⟨⟨x, h⟩, hx, rfl⟩
  obtain ⟨x, hx⟩ := hne
  exact x.property (mem_iUnion₂.mpr ⟨V, hs, hx⟩)

/-- A dense subspace with dense complement in a Hausdorff space has no compact neighbourhoods. -/
theorem interior_eq_empty [T2Space K] {B : Set K} (hd : Dense B) (hc : Dense Bᶜ)
    {T : Set B} (hk : IsCompact T) : interior T = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  let F := (Subtype.val : B → K) '' T
  have hf : IsClosed F := (hk.image continuous_subtypeVal).isClosed
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := T))
  have hs : U ∩ B ⊆ F :=
    fun v hv ↦ ⟨⟨v, hv.2⟩, interior_subset (he.subset hv.1), rfl⟩
  obtain ⟨v, hv, hv'⟩ := hc.inter_open_nonempty U ho ⟨z.val, he.symm.subset hz⟩
  obtain ⟨w, _, rfl⟩ := closure_minimal hs hf (hd.open_subset_closure_inter ho hv)
  exact hv' w.property

/-- A dense Gδ with dense complement in a nonempty Polish space contains a
relatively closed copy of Baire space. -/
theorem exists_closedEmbedding [PolishSpace K] [Nonempty K] {B : Set K}
    (hg : IsGδ B) (hd : Dense B) (hc : Dense Bᶜ) :
    ∃ e : (ℕ → ℕ) → B, IsClosedEmbedding e := by
  have := hg.isCompletelyMetrizableSpace
  let := upgradeIsCompletelyMetrizable B
  obtain ⟨x, hx⟩ := hd.nonempty
  apply Morita.HurewiczScheme.exists_isClosedEmbedding isClosed_univ _ (mem_univ (⟨x, hx⟩ : B))
  intro z _ r hr hk
  rw [univ_inter] at hk
  exact notMem_empty z (interior_eq_empty hd hc hk ▸
    (mem_interior_iff_mem_nhds.mpr (closedBall_mem_nhds z hr)))

/-- For a function on a Polish space with compact fibres and uncountable range,
Baire space embeds in the domain avoiding any specified countable set of labels,
and the resulting restriction still has compact fibres. -/
theorem exists_embedding_of_uncountable [PolishSpace K] {p : K → X}
    (hp : ∀ x, IsCompact (p ⁻¹' {x})) (hu : ¬(range p).Countable)
    {D : Set X} (hD : D.Countable) :
    ∃ e : (ℕ → ℕ) → K, IsEmbedding e ∧ (∀ t, p (e t) ∉ D) ∧
      ∀ x, IsCompact ((p ∘ e) ⁻¹' {x}) := by
  obtain ⟨C, hc, hn, hu⟩ := kernel hu
  have : Nonempty C := hn.to_subtype
  have := hc.polishSpace
  let q := p ∘ (Subtype.val : C → K)
  have hq (x : X) : IsCompact (q ⁻¹' {x}) :=
    hc.isClosedEmbedding_subtypeVal.isCompact_preimage (hp x)
  obtain ⟨S, hs, hd⟩ := exists_countable_dense C
  let E := D ∪ q '' S
  have he : E.Countable := hD.union (hs.image _)
  let B := q ⁻¹' Eᶜ
  have hg : IsGδ B := by
    have eq : B = ⋂ x ∈ E, (q ⁻¹' {x})ᶜ := by
      ext t
      simp only [mem_iInter, mem_compl_iff, mem_preimage, mem_singleton_iff]
      exact ⟨fun h _ hi eq ↦ h (eq.symm ▸ hi), fun h hq ↦ h _ hq rfl⟩
    rw [eq]
    exact IsGδ.biInter_of_isOpen he fun x _ ↦ (hq x).isClosed.isOpen_compl
  have hb : Dense B := by
    apply dense_iff_inter_open.mpr
    intro U hU hn
    by_contra h
    apply hu U hU hn
    refine he.mono ?_
    rintro _ ⟨u, hv, rfl⟩
    exact by_contra fun hw ↦ h ⟨u, hv, hw⟩
  have hbc : Dense Bᶜ := hd.mono fun y hy h ↦ h (Or.inr (mem_image_of_mem q hy))
  obtain ⟨e, h⟩ := exists_closedEmbedding hg hb hbc
  refine ⟨Subtype.val ∘ Subtype.val ∘ e,
    IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp h.isEmbedding),
    fun t ht ↦ (e t).property (Or.inl ht), fun x ↦ ?_⟩
  apply h.isCompact_preimage (K := (q ∘ (Subtype.val : B → C)) ⁻¹' {x})
  by_cases hx : x ∈ E
  · have hempty : (q ∘ (Subtype.val : B → C)) ⁻¹' {x} = ∅ := by
      ext t
      exact iff_of_false (fun he ↦ t.property (show q t.val ∈ E by
        rw [show q t.val = x from he]; exact hx)) (notMem_empty _)
    rw [hempty]
    exact isCompact_empty
  apply IsEmbedding.subtypeVal.isInducing.isCompact_preimage' (hK := hq x)
  intro y hy
  exact ⟨⟨y, show q y ∉ E by rw [show q y = x from hy]; exact hx⟩, rfl⟩

end TopologyByExample.CompactPartitions
