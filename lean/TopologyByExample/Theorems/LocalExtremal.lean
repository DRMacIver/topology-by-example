/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.Compactness

/-!
# Local connectedness from sequentially compact neighbourhoods

The alternating subsequence argument for sequentially compact extremally disconnected
spaces in the work of Deklan Webster in this library also applies within a fixed
sequentially compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

private theorem no_disjoint_sequence {K : Set X} (hk : IsSeqCompact K)
    (V : ℕ → Set X) (ho : ∀ i, IsOpen (V i)) (hd : Pairwise (Disjoint on V))
    (hm : ∀ i, (V i ∩ K).Nonempty) : False := by
  choose u hu using hm
  obtain ⟨p, _, f, hf, hp⟩ := hk (fun i ↦ (hu i).2)
  let A (n : ℕ) := ⋃ i, V (f (2 * i + n))
  have avoid : Disjoint (A 0) (A 1) := by
    refine disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦ hd ?_
    exact hf.injective.ne (by omega)
  have adheres (n : ℕ) : p ∈ closure (A n) := by
    have ht : Tendsto (fun i : ℕ ↦ 2 * i + n) atTop atTop :=
      tendsto_atTop_mono (fun i ↦ by simp only [id]; omega) tendsto_id
    apply mem_closure_of_tendsto (hp.comp ht)
    exact Eventually.of_forall fun i ↦ mem_iUnion.mpr ⟨i, (hu _).1⟩
  have hopen (n : ℕ) : IsOpen (A n) := isOpen_iUnion fun i ↦ ho _
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    avoid (hopen 0) (hopen 1)) (adheres 0) (adheres 1)

omit [ExtremallyDisconnected X] in
/-- A neighbourhood meeting no infinite disjoint sequence of open sets
gives a connected open neighbourhood basis at the point. -/
theorem connected_basis_of_no_disjoint_sequence {x : X} {K : Set X}
    (hK : ∀ V : ℕ → Set X, (∀ i, IsOpen (V i)) → Pairwise (Disjoint on V) →
      (∀ i, (V i ∩ K).Nonempty) → False)
    (hx : K ∈ 𝓝 x) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ IsConnected V := by
  obtain ⟨O, hs, ho, hxo⟩ := mem_nhds_iff.mp (inter_mem hx hu)
  by_contra h
  let S := {W : Set X // W ⊆ O ∧ IsOpen W ∧ x ∈ W}
  have step (W : S) : ∃ P : S, ∃ Q : Set X, P.val ⊆ W.val ∧ Q ⊆ W.val ∧
      IsOpen Q ∧ Q.Nonempty ∧ Disjoint P.val Q := by
    have hnc : ¬ IsPreconnected W.val := fun hc ↦
      h ⟨_, W.property.1.trans (hs.trans inter_subset_right),
        W.property.2.1, W.property.2.2, ⟨x, W.property.2.2⟩, hc⟩
    unfold IsPreconnected at hnc
    push Not at hnc
    obtain ⟨A, B, ha, hb, hcov, hwa, hwb, hno⟩ := hnc
    have dis : Disjoint (W.val ∩ A) (W.val ∩ B) :=
      disjoint_left.mpr fun y hy hz ↦ not_nonempty_iff_eq_empty.mpr hno ⟨y, hy.1, hy.2, hz.2⟩
    rcases hcov W.property.2.2 with hxa | hxb
    · exact ⟨⟨_, inter_subset_left.trans W.property.1, W.property.2.1.inter ha,
        W.property.2.2, hxa⟩, _, inter_subset_left, inter_subset_left,
        W.property.2.1.inter hb, hwb, dis⟩
    exact ⟨⟨_, inter_subset_left.trans W.property.1, W.property.2.1.inter hb,
      W.property.2.2, hxb⟩, _, inter_subset_left, inter_subset_left,
      W.property.2.1.inter ha, hwa, dis.symm⟩
  choose P Q hp hq hqo hqn hd using step
  let W : ℕ → S := Nat.rec (motive := fun _ ↦ S) ⟨O, Subset.rfl, ho, hxo⟩ fun _ w ↦ P w
  have anti : Antitone (fun i ↦ (W i).val) := antitone_nat_of_succ_le fun i ↦ hp (W i)
  have avoid (i j : ℕ) (hij : i < j) : Disjoint (Q (W i)) (Q (W j)) :=
    (hd (W i)).symm.mono_right ((hq (W j)).trans (anti hij))
  refine hK (fun i ↦ Q (W i)) (fun i ↦ hqo _) ?_ ?_
  · intro i j hij
    exact (lt_or_gt_of_ne hij).elim (avoid i j) (fun hji ↦ (avoid j i hji).symm)
  intro i
  obtain ⟨y, hy⟩ := hqn (W i)
  exact ⟨y, hy, (hs ((W i).property.1 (hq _ hy))).1⟩

/-- A point with a sequentially compact neighbourhood has a basis of connected open sets
in an extremally disconnected space. -/
theorem connected_basis_of_extremallyDisconnected {x : X} {K : Set X} (hk : IsSeqCompact K)
    (hx : K ∈ 𝓝 x) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ IsConnected V :=
  connected_basis_of_no_disjoint_sequence (no_disjoint_sequence hk) hx hu

/-- Countable weakly locally compact extremally disconnected spaces are locally connected. -/
theorem locallyConnectedSpace_of_countable_extremallyDisconnected_weaklyLocallyCompact
    [Countable X] [WeaklyLocallyCompactSpace X] : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact connected_basis_of_extremallyDisconnected
    (isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable) hx hu

end TopologyByExample
