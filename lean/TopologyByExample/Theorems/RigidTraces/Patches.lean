/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Category
public import TopologyByExample.Theorems.ProjectiveProperties
import TopologyByExample.Theorems.ProjectiveSizes
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle014

/-!
# Continuous maps and closed discrete sets in every open patch

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin PiNat
open Cardinal hiding univ

private def encode (x : Branch) (n : ℕ) (a : Branch) : Branch :=
  fun i ↦ if i < n then x i else if (i - n) % 2 = 0 then a ((i - n) / 2) else 0

private theorem prefix_mem (x : Branch) (n : ℕ) (a : Branch) :
    encode x n a ∈ cyl x n := by
  apply mem_cylinder_iff.mpr
  exact fun i hi ↦ by simp [encode, hi]

private theorem read_back (x : Branch) (n : ℕ) (a : Branch) (k : ℕ) :
    encode x n a (n + 2 * k) = a k := by
  simp [encode, Nat.not_lt.mpr (Nat.le_add_right n _)]

private theorem thin_code (x : Branch) (n : ℕ) : IsNowhereDense (range (encode x n)) := by
  have h (k : ℕ) : closure (range (encode x n)) ⊆ {z : Branch | z (n + 2 * k + 1) = 0} := by
    refine closure_minimal ?_ (isClosed_eq (continuous_apply _) continuous_const)
    rintro _ ⟨a, rfl⟩
    change encode x n a _ = _
    unfold encode
    split_ifs <;> first | rfl | omega
  apply eq_empty_iff_forall_notMem.mpr
  intro z hz
  obtain ⟨k, hk⟩ := cyl_basis (mem_interior_iff_mem_nhds.mp hz)
  let i := n + 2 * k + 1
  have he : update z i 1 ∈ cyl z k :=
    cyl_anti z (show k ≤ i by unfold i; omega) (update_mem_cylinder z i 1)
  have hm : update z i 1 i = 0 := h k (hk he)
  simp at hm

variable {Y : Type} [TopologicalSpace Y] {e : Y → Full}

/-- In every nonempty open patch there is a continuous map onto
ordinary Baire space with a closed discrete section. -/
theorem section_patch [Nonempty Y] (he : IsOpenEmbedding e) :
    ∃ f : Y → Branch, ∃ r : Branch → Y, Continuous f ∧ LeftInverse f r ∧
      IsClosed (range r) ∧ IsDiscrete (range r) := by
  obtain ⟨z, hz⟩ := range_nonempty e
  obtain ⟨T, ht, hm, hs⟩ := (model direction univ).isOpen_iff.mp he.isOpen_range _ hz
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hm
  obtain ⟨n, hn⟩ := cyl_basis ((show IsOpen T from ht).mem_nhds hx)
  have hr (a : Branch) : ∃ y : Y, e y = ⟨⟨encode x n a, trivial⟩⟩ :=
    hs (mem_trace ht (hn (prefix_mem x n a)))
  choose r hr using hr
  let f (y : Y) : Branch := fun k ↦ project (e y) (n + 2 * k)
  have hc (D : Set Y) (hs : D ⊆ range r) : IsClosed D := by
    have h : IsNowhereDense (e '' D) := by
      apply (nowhere_iff dense_univ).mpr
      apply (thin_code x n).mono
      rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      obtain ⟨a, rfl⟩ := hs hy
      rw [hr]
      exact mem_range_self a
    simpa only [preimage_image_eq _ he.injective] using
      (nodec dense_univ _ h).preimage he.continuous
  refine ⟨f, r, continuous_pi fun k ↦
    (continuous_apply _).comp (continuous_project.comp he.continuous), ?_,
    hc _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hb ↦
      ⟨B, hc B hb, inter_eq_self_of_subset_left hb⟩⟩
  intro a
  funext k
  unfold f
  rw [hr]
  exact read_back _ _ _ _

theorem large_patch [Nonempty Y] (he : IsOpenEmbedding e) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨f, r, _, hi, hc, hd⟩ := section_patch he
  exact ⟨_, hc, hd, mk_branch.ge.trans_eq (mk_congr (Equiv.ofInjective r hi.injective))⟩

theorem not_normal_patch [Nonempty Y] (he : IsOpenEmbedding e) : ¬ NormalSpace Y := by
  have := separable dense_univ
  have := he.separableSpace
  exact not_normalSpace_of_exists_closed_discrete_continuum_le (large_patch he)

theorem not_projectively_menger_patch [Nonempty Y] (he : IsOpenEmbedding e) :
    ¬ ProjectivelyMenger Y := by
  intro h
  obtain ⟨f, r, hc, hi, _⟩ := section_patch he
  have hm := CoverGames.menger_iff_selection.mp (h _ f hc hi.surjective)
  exact hm.not_isDominating_range continuous_id fun g ↦
    ⟨g, mem_range_self _, Filter.Eventually.of_forall fun _ ↦ le_rfl⟩

/-- Every nonempty open patch maps onto ordinary Baire space with a closed
discrete section, and is neither normal nor projectively Menger. -/
theorem patch_profile [Nonempty Y] (he : IsOpenEmbedding e) :
    (∃ f : Y → Branch, ∃ r : Branch → Y, Continuous f ∧ LeftInverse f r ∧
      IsClosed (range r) ∧ IsDiscrete (range r)) ∧
      ¬ NormalSpace Y ∧ ¬ ProjectivelyMenger Y :=
  ⟨section_patch he, not_normal_patch he, not_projectively_menger_patch he⟩

end TopologyByExample.RigidTraces
