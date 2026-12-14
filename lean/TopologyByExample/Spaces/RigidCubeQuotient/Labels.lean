/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCellLabels
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Disjoint closed sets of different cardinalities in a cube

Choose one centre for each finite partial assignment, distinguishing the centres by
infinite rows of reserved coordinates. Each centre can be varied in one coordinate
from a block of its own. The resulting closed sets have distinct cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal
open scoped Cardinal

namespace TopologyByExample.RigidCubeQuotient

open RigidCellLabels

/-- Coordinates in the block reserved for the centre with index `a`. -/
abbrev Block (a : CellIndex) := (label (0, a)).out

/-- The first summand distinguishes centres and the second allows variations. -/
abbrev Coord := (CellIndex × ℕ) ⊕ Σ a, Block a

/-- Binary markers in a space of cardinality at most the continuum. -/
structure Data (B : Type) where
  /-- The background value. -/
  zero : B
  /-- The distinguished value. -/
  one : B
  /-- The two values differ. -/
  ne : zero ≠ one
  /-- The alphabet is small enough to enumerate finite patterns. -/
  small : #B ≤ 𝔠

/-- The index type is larger than the continuum. -/
theorem continuum_lt_index : 𝔠 < #CellIndex :=
  (cantor _).trans large_index

private theorem index_size : ℵ₀ ≤ #CellIndex :=
  aleph0_le_continuum.trans continuum_lt_index.le

private theorem coord_size : #Coord = #CellIndex := by
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat,
    ← mk_congr (fiberEquiv 0), mul_eq_left index_size index_size aleph0_pos.ne',
    add_eq_left index_size le_rfl]

namespace Data

variable {B : Type} (d : Data B)

include d in
/-- There are enough indices to list all the patterns. -/
theorem patterns_le : #(Finset (Coord × B)) ≤ #CellIndex := by
  have : Nonempty B := ⟨d.zero⟩
  have : Infinite Coord := infinite_iff.mpr (coord_size.symm ▸ index_size)
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, coord_size]
  exact (mul_eq_left index_size (d.small.trans continuum_lt_index.le)
    (mk_ne_zero_iff.mpr inferInstance)).le

/-- Enumeration of finite partial assignments, allowing inconsistent entries. -/
def patterns : CellIndex → Finset (Coord × B) :=
  invFun (Classical.choice d.patterns_le : Finset (Coord × B) ↪ CellIndex)

private theorem patterns_surjective : Surjective d.patterns :=
  invFun_surjective (Embedding.injective _)

/-- The default marker on a row. -/
def marker (a : CellIndex) (i : Coord) : B :=
  open Classical in
  if ∃ n, i = Sum.inl (a, n) then d.one else d.zero

/-- Extend the prescribed finite assignment, using the row of `a` beyond it. -/
def centre (a : CellIndex) (i : Coord) : B :=
  open Classical in
  if h : ∃ b, (i, b) ∈ d.patterns a then h.choose else d.marker a i

/-- Every open set meets the centres if it is nonempty. -/
theorem dense_centres [TopologicalSpace B] : Dense (range d.centre) := by
  classical
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  have hn := ho.mem_nhds hx
  rw [nhds_pi] at hn
  obtain ⟨s, t, ht, hs⟩ := Filter.mem_pi'.mp hn
  obtain ⟨a, ha⟩ := d.patterns_surjective (s.image fun i ↦ (i, x i))
  refine ⟨d.centre a, hs ?_, a, rfl⟩
  intro i hi
  have hex : ∃ b, (i, b) ∈ d.patterns a :=
    ⟨x i, ha.symm ▸ Finset.mem_image.mpr ⟨i, hi, rfl⟩⟩
  generalize hval : hex.choose = b
  have he : (i, b) ∈ d.patterns a := hval ▸ hex.choose_spec
  simp only [ha] at he
  obtain ⟨j, _, hj⟩ := Finset.mem_image.mp he
  have hij : j = i := congrArg Prod.fst hj
  have hb : x i = b := (congrArg x hij).symm.trans (congrArg Prod.snd hj)
  rw [centre, dite_eq_left hex, hval, ← hb]
  exact mem_of_mem_nhds (ht i)

private theorem agree_marker (a b : CellIndex)
    (h : ∀ n, d.centre a (.inl (a, n)) = d.centre b (.inl (a, n))) : a = b := by
  classical
  by_contra hab
  let k : ℕ → Coord := fun n ↦ .inl (a, n)
  have hi : Injective k := by intro i j he; simpa [k] using he
  let F := (d.patterns a ∪ d.patterns b).image Prod.fst
  obtain ⟨n, hn⟩ := ((F.finite_toSet).preimage hi.injOn).exists_notMem
  have fa : ¬∃ t, (k n, t) ∈ d.patterns a := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n,t), Finset.mem_union_left _ ht, rfl⟩)
  have fb : ¬∃ t, (k n, t) ∈ d.patterns b := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n,t), Finset.mem_union_right _ ht, rfl⟩)
  have he : d.centre a (k n) = d.centre b (k n) := h n
  rw [centre, centre, dite_eq_right fa, dite_eq_right fb] at he
  exact d.ne (by simpa [marker, k, hab] using he.symm)

/-- The block over `a` in the second summand. -/
def block (a : CellIndex) : Set Coord := range fun j : Block a ↦ Sum.inr ⟨a,j⟩

/-- A centre and all changes of at most one coordinate in its own block. -/
def cluster (a : CellIndex) : Set (Coord → B) :=
  {x | (∀ i, i ∉ block a → x i = d.centre a i) ∧
    ∀ i j, i ≠ j → x i = d.centre a i ∨ x j = d.centre a j}

/-- The centre belongs to its cluster. -/
theorem centre_mem (a : CellIndex) : d.centre a ∈ d.cluster a :=
  ⟨fun _ _ ↦ rfl, fun _ _ _ ↦ .inl rfl⟩

/-- The clusters are closed in the product topology. -/
theorem closed_cluster [TopologicalSpace B] [T2Space B] (a : CellIndex) :
    IsClosed (d.cluster a) := by
  have eq (i : Coord) : IsClosed {x : Coord → B | x i = d.centre a i} :=
    isClosed_eq (continuous_apply _) continuous_const
  unfold cluster
  simp only [ofPred_and, ofPred_forall, ofPred_or]
  exact (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ eq i).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (eq i).union (eq j))

/-- Distinct indices have disjoint clusters. -/
theorem cluster_unique {a b : CellIndex} {x : Coord → B}
    (ha : x ∈ d.cluster a) (hb : x ∈ d.cluster b) : a = b := by
  apply d.agree_marker
  intro n
  exact (ha.1 _ (by simp [block])).symm.trans (hb.1 _ (by simp [block]))

private def slot {a : CellIndex} (i : Block a) : Coord := .inr ⟨a, i⟩

private theorem slot_injective {a : CellIndex} : Injective (slot (a := a)) := by
  intro i j h
  simpa [slot] using h

open Classical in
private theorem update_mem {a : CellIndex} (i : Block a) (b : B) :
    update (d.centre a) (slot i) b ∈ d.cluster a := by
  refine ⟨fun j hj ↦ update_of_ne (fun e ↦ hj ⟨i, e.symm⟩) _ _, fun j k hjk ↦ ?_⟩
  by_cases hj : j = slot i
  · exact .inr (update_of_ne (fun he ↦ hjk (hj.trans he.symm)) _ _)
  · exact .inl (update_of_ne hj _ _)

/-- The size of each cluster recovers its index through the cardinal label. -/
theorem cluster_size (a : CellIndex) : #(d.cluster a) = label (0, a) := by
  classical
  have hb : #B ≤ label (0, a) := d.small.trans (continuum_le_label _)
  have hi := aleph0_le_continuum.trans (continuum_le_label (0,a))
  have hB : Nonempty B := ⟨d.zero⟩
  have hA : Nonempty (Block a) := by
    rw [← mk_ne_zero_iff, show #(Block a) = label (0,a) from mk_out _]
    exact (aleph0_pos.trans_le hi).ne'
  have he : #(Block a) = label (0, a) := mk_out _
  apply le_antisymm
  · let u : Block a × B → Coord → B := fun p ↦ update (d.centre a) (slot p.1) p.2
    have hs : d.cluster a ⊆ range u := by
      intro x hx
      by_cases h : x = d.centre a
      · obtain ⟨i⟩ := hA
        exact ⟨(i, d.centre a (slot i)), by simp [u, h]⟩
      obtain ⟨j, hj⟩ := Function.ne_iff.mp h
      obtain ⟨i, rfl⟩ := show j ∈ block a from by_contra fun hn ↦ hj (hx.1 j hn)
      refine ⟨(i, x (slot i)), ?_⟩
      funext k
      change update (d.centre a) (slot i) (x (slot i)) k = x k
      by_cases hk : k = slot i
      · simp [hk]
      · rw [update_of_ne hk]
        exact ((hx.2 _ _ hk).resolve_right hj).symm
    refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
    rw [mk_prod, lift_id, lift_id, he, mul_eq_left hi hb (mk_ne_zero_iff.mpr hB)]
  · let val (i : Block a) := if d.centre a (slot i) = d.zero then d.one else d.zero
    let f : Block a → d.cluster a := fun i ↦ ⟨_, d.update_mem i (val i)⟩
    have hf : Injective f := by
      intro i j h
      by_contra hne
      have heq := congrFun (congrArg Subtype.val h) (slot i)
      change update (d.centre a) (slot i) (val i) (slot i) =
        update (d.centre a) (slot j) (val j) (slot i) at heq
      rw [update_self, update_of_ne (slot_injective.ne hne)] at heq
      unfold val at heq
      split at heq
      · exact d.ne (by grind)
      · exact absurd heq.symm (by assumption)
    exact he.ge.trans (mk_le_of_injective hf)

end Data

end TopologyByExample.RigidCubeQuotient
