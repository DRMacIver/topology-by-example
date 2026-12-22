/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrbitIdeals
public import TopologyByExample.Theorems.SeparationMore

/-!
# An exchanged pair of ultraconnected open sets

When a maximal noncompact piece moves, the multiplicity bound and commutation
with transpositions leave it a single neighbour. Connectedness forces this
pair to exhaust the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianSpace

universe u

variable {X : Type*} [TopologicalSpace X] {ι : Type*} [Finite ι] {U : ι → Set X}

private theorem permutes_ideals (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hn : ∀ i, (U i).Nonempty) (hu : ∀ i, UltraconnectedSpace (U i))
    (ha : ∀ i j, U i ⊆ U j → i = j) (e : X ≃ₜ X) (i : ι) :
    ∃ j, e '' U i = U j := by
  have := hu i
  obtain ⟨j, hj⟩ := subset_of_finite_cover (hn i) (U := fun j ↦ e ⁻¹' U j)
    (fun j ↦ (ho j).preimage e.continuous) (fun x _ ↦ hc (e x))
  have := hu j
  obtain ⟨k, hk⟩ := subset_of_finite_cover (hn j) (U := fun k ↦ e.symm ⁻¹' U k)
    (fun k ↦ (ho k).preimage e.symm.continuous) (fun x _ ↦ hc (e.symm x))
  obtain rfl := ha i k fun x hx ↦ by
    simpa using show e.symm (e x) ∈ U k from hk (hj hx)
  exact ⟨j, subset_antisymm (image_subset_iff.mpr hj)
    (fun y hy ↦ ⟨e.symm y, hk hy, e.apply_symm_apply _⟩)⟩

omit [Finite ι] in
private theorem exhaustive_pair [PreconnectedSpace X] (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) {i j : ι} (hn : (U i).Nonempty)
    (hi : ∀ k, (U i ∩ U k).Nonempty → k = i ∨ k = j)
    (hj : ∀ k, (U j ∩ U k).Nonempty → k = j ∨ k = i) :
    U i ∪ U j = univ := by
  suffices h : IsOpen (U i ∪ U j)ᶜ from
    IsClopen.eq_univ ⟨isOpen_compl_iff.mp h, (ho i).union (ho j)⟩
      (hn.mono subset_union_left)
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨k, hk⟩ := hc x
  have hne : k ≠ i ∧ k ≠ j :=
    ⟨fun h ↦ hx (Or.inl (h ▸ hk)), fun h ↦ hx (Or.inr (h ▸ hk))⟩
  refine Filter.mem_of_superset ((ho k).mem_nhds hk) ?_
  rintro y hy (h | h)
  · exact (hi k ⟨y, h, hy⟩).elim hne.1 hne.2
  exact (hj k ⟨y, h, hy⟩).elim hne.2 hne.1

variable [ArtinianSpace X] [CountablyCompactSpace X] [CoherentSpace X]
  [CountableHomeomorphismGroup X] [AbelianHomeomorphismGroup X]

private theorem unique_neighbour (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hn : ∀ i, (U i).Nonempty) (hu : ∀ i, UltraconnectedSpace (U i))
    (ha : ∀ i j, U i ⊆ U j → i = j)
    (hd : ∀ x i j k, x ∈ U i → x ∈ U j → x ∈ U k → i = j ∨ i = k ∨ j = k)
    (hnx : ¬HasIsolatedPoint X) {e : X ≃ₜ X} (he : ∀ x, e x ≠ x)
    {i : ι} (hi : ¬IsCompact (U i)) :
    ∃ j, ¬IsCompact (U j) ∧ (U i ∩ U j).Nonempty ∧ i ≠ j ∧ e '' U i = U j ∧
      ∀ k, (U i ∩ U k).Nonempty → k = i ∨ k = j := by
  have := hu i
  obtain ⟨j, hj⟩ := permutes_ideals ho hc hn hu ha e i
  have hm (z : X) (hs : U i ⊆ nhdsKer {z}) : z ∈ U i := by
    obtain ⟨k, hk⟩ := hc z
    have he := ha i k fun x hx ↦ (mem_nhdsKer_singleton.mp (hs hx)).mem_open (ho k) hk
    exact he.symm ▸ hk
  have hij : i ≠ j := by
    rintro rfl
    exact moves_noncompact (hn i) hi hm (ho i) he
      (fun _ hx ↦ hj ▸ mem_image_of_mem e hx)
  obtain ⟨x, hx, hx'⟩ := returns_to_open hnx e (ho i) (hn i)
  refine ⟨j, ?_, ⟨e x, hx', hj ▸ mem_image_of_mem e hx⟩, hij, hj, ?_⟩
  · rw [← hj]
    exact mt e.isEmbedding.isCompact_iff.mpr hi
  intro k hk
  obtain ⟨y, hy, hy'⟩ := returns_to_open hnx e ((ho i).inter (ho k)) hk
  exact ((hd (e y) i j k hy'.1 (hj ▸ mem_image_of_mem e hy.1) hy'.2).resolve_left
    hij).imp Eq.symm Eq.symm

variable [PreconnectedSpace X] [DimAtMostOneSpace X]

/-- Under the stated group and covering hypotheses a fixed-point-free homeomorphism
of a noncompact space without isolated points exchanges two noncompact maximal
ultraconnected open sets. Each misses every compact closed subset. -/
theorem exchanged_pair (hn : ¬CompactSpace X) (ho : ¬HasIsolatedPoint X)
    {e : X ≃ₜ X} (he : ∀ x, e x ≠ x) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A ∪ B = univ ∧ (A ∩ B).Nonempty ∧
      UltraconnectedSpace A ∧ UltraconnectedSpace B ∧ e '' A = B ∧ e '' B = A ∧
      ¬IsCompact A ∧ ¬IsCompact B ∧
      ∀ K : Set X, IsCompact K → IsClosed K → K = ∅ := by
  obtain ⟨m, V, hv, hc, hn', hu, ha⟩ := irredundant_cover (X := X)
  have hall : ⋃ i, V i = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  have hd (x i j k) (h₁ : x ∈ V i) (h₂ : x ∈ V j) (h₃ : x ∈ V k) :
      i = j ∨ i = k ∨ j = k := by
    obtain ⟨W, hw, hs, hcov, hb⟩ := DimAtMostOneSpace.out m V hv hall
    rw [no_shrinking hn' hu ha hw hs hcov] at hb
    by_contra! h
    exact (hb x).not_gt ((two_lt_ncard_iff (toFinite _)).mpr ⟨i, j, k, h₁, h₂, h₃, h⟩)
  obtain ⟨i, hi⟩ : ∃ i, ¬IsCompact (V i) := by
    by_contra! hk
    exact hn (isCompact_univ_iff.mp (hall ▸ isCompact_iUnion hk))
  obtain ⟨j, hj, hij, hne, he₁, h₁⟩ := unique_neighbour hv hc hn' hu ha hd ho he hi
  obtain ⟨k, -, -, -, he₂, h₂⟩ := unique_neighbour hv hc hn' hu ha hd ho he hj
  obtain rfl : i = k := (h₂ i (inter_comm _ _ ▸ hij)).resolve_left hne
  have hcov := exhaustive_pair hv hc (hn' i) h₁ h₂
  refine ⟨V i, V j, hv i, hv j, hcov, hij, hu i, hu j, he₁, he₂, hi, hj, ?_⟩
  intro K hk hcl
  have hd (l) (hl : ¬IsCompact (V l)) : Disjoint (V l) K := by
    have := hu l
    refine misses_compact_closed (hn' l) hl ?_ (hv l) hk hcl
    intro z hz
    obtain ⟨r, hr⟩ := hc z
    have he := ha l r fun y hy ↦ (mem_nhdsKer_singleton.mp (hz hy)).mem_open (hv r) hr
    exact he.symm ▸ hr
  exact eq_empty_of_forall_notMem fun x hx ↦
    (show x ∈ V i ∪ V j from hcov.symm ▸ mem_univ _).elim
      (fun h ↦ disjoint_left.mp (hd _ hi) h hx) (fun h ↦ disjoint_left.mp (hd _ hj) h hx)

/-- With no isolated points, a failure of pseudonormality forces the homeomorphism
fixed-point property in the noncompact coherent countably compact case. -/
theorem fixed_of_not_pseudonormal (hn : ¬CompactSpace X) (ho : ¬HasIsolatedPoint X)
    (hp : ¬PseudonormalSpace X) : HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  by_contra! he
  obtain ⟨_, _, -, -, -, -, -, -, -, -, -, -, h⟩ := exchanged_pair hn ho (e := e) he
  apply hp
  constructor
  intro K L hk hc _ _
  rw [h K (hk.isLindelof.isCompact hc.isCountablyCompact) hc]
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, empty_subset _, subset_univ _, empty_disjoint _⟩

end TopologyByExample.ArtinianSpace
