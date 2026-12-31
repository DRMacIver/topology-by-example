/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocallyCompactCoherentProduct
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Compact tests on a countable product of locally compact spaces

Start with a compact box around a point, and shrink each component
to a compact neighbourhood so that the new box misses the set under
test. A sequence approaching the box in more and more coordinates
would have a cluster point there. A larger compact box containing
the sequence detects that cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped Set.Notation

namespace TopologyByExample.Alpha.CompactProducts

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Shrink a neighbourhood of a point on a compact box. -/
private theorem shrink_box [∀ i, LocallyCompactSpace (Y i)] {A : Set (∀ i, Y i)}
    (ha : ∀ K, IsCompact K → IsClosed (K ↓∩ A)) {x : ∀ i, Y i} (hx : x ∉ A) :
    ∃ B : ∀ i, Set (Y i), (∀ i, B i ∈ 𝓝 (x i)) ∧ (∀ i, IsCompact (B i)) ∧
      ∀ z ∈ univ.pi B, z ∉ A := by
  classical
  choose K hk _ hc using fun i ↦ local_compact_nhds (univ_mem : univ ∈ 𝓝 (x i))
  obtain ⟨W, hw, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp
    (ha _ (isCompact_univ_pi hc)).isOpen_compl
  have hxw : x ∈ W := by
    have h : x ∈ univ.pi K := fun i _ ↦ mem_of_mem_nhds (hk i)
    change (⟨x, h⟩ : univ.pi K) ∈ Subtype.val ⁻¹' W
    rw [he]
    exact hx
  obtain ⟨J, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hxw
  have hm (i) : K i ∩ (if i ∈ J then V i else univ) ∈ 𝓝 (x i) := by
    refine inter_mem (hk i) ?_
    split
    · exact (hv i ‹_›).1.mem_nhds (hv i ‹_›).2
    exact univ_mem
  choose B hb hsub hc' using fun i ↦ local_compact_nhds (hm i)
  refine ⟨B, hb, hc', fun z hz ↦ ?_⟩
  have hz' : z ∈ univ.pi K := fun i hi ↦ (hsub i (hz i hi)).1
  change (⟨z, hz'⟩ : univ.pi K) ∈ (univ.pi K ↓∩ A)ᶜ
  rw [← he]
  refine hs fun i hi ↦ ?_
  have h : i ∈ J := hi
  simpa only [ite_eq_left h] using (hsub i (hz i trivial)).2

/-- Countable products of locally compact spaces are compactly coherent.
No separation axiom is needed. -/
theorem coherent_pi [Countable I] [∀ i, LocallyCompactSpace (Y i)] :
    CompactlyCoherentSpace (∀ i, Y i) := by
  refine .of_isClosed fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨B, hb, hc, hs⟩ := shrink_box ha hn
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  choose a hm hA using fun n ↦ mem_closure_iff_nhds.mp hx _
    (set_pi_mem_nhds ((finite_Iic n).preimage he.injOn) fun i _ ↦ hb i)
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have hu : (u : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  have hlim (i) : ∃ z ∈ B i, Tendsto (fun n ↦ a n i) (u : Filter ℕ) (𝓝 z) :=
    (hc i).ultrafilter_le_nhds' (u.map fun n ↦ a n i)
      (mem_map.mpr (hu ((eventually_ge_atTop (e i)).mono fun n hn ↦ hm n i hn)))
  choose z hz ht using hlim
  have htz : Tendsto a (u : Filter ℕ) (𝓝 z) := tendsto_pi_nhds.mpr ht
  let L (i) := B i ∪ (fun n ↦ a n i) '' Iio (e i)
  have hl (i) : IsCompact (L i) := (hc i).union (((finite_Iio _).image _).isCompact)
  have hL (n) : a n ∈ univ.pi L := by
    intro i _
    rcases le_or_gt (e i) n with h | h
    · exact .inl (hm n i h)
    exact .inr (mem_image_of_mem _ h)
  have hz' : z ∈ univ.pi B := fun i _ ↦ hz i
  have hzL : z ∈ univ.pi L := fun i _ ↦ .inl (hz i)
  have htz' : Tendsto (fun n ↦ (⟨a n, hL n⟩ : univ.pi L)) (u : Filter ℕ)
      (𝓝 (⟨z, hzL⟩ : univ.pi L)) := by
    rw [IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff]
    exact htz
  exact hs z hz' ((ha _ (isCompact_univ_pi hl)).mem_of_tendsto htz' (Eventually.of_forall hA))

end TopologyByExample.Alpha.CompactProducts
