/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Topology.Sequences

/-!
# Closed discrete complements on a diagonal set

Diagonalize against projections of closed subsets of the square of Baire space.
Give the diagonal set the topology in which nonempty open sets have closed
discrete complements in its original topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoDiscreteCodes

/-- The parameters for the coding. -/
abbrev B := ℕ → ℕ

theorem enumeration :
    ∃ U : ℕ → Set (B × B), IsTopologicalBasis (range U) := by
  obtain ⟨V, hv, -⟩ := (isBasis_countableBasis (B × B)).exists_subset_of_mem_open
    (mem_univ (Classical.arbitrary (B × B))) isOpen_univ
  obtain ⟨U, hU⟩ := (countable_countableBasis (B × B)).exists_eq_range ⟨V, hv⟩
  exact ⟨U, hU ▸ isBasis_countableBasis (B × B)⟩

/-- A fixed enumeration of a countable basis of the square. -/
def basic : ℕ → Set (B × B) := enumeration.choose

/-- A code lists the basic open sets forming the complement. -/
def code (x : B) := (⋃ n, ⋃ _ : x n = 1, basic n)ᶜ

theorem exists_code {C : Set (B × B)} (hc : IsClosed C) : ∃ x, code x = C := by
  classical
  let x (n : ℕ) : ℕ := if basic n ⊆ Cᶜ then 1 else 0
  refine ⟨x, compl_injective ?_⟩
  rw [code, compl_compl]
  refine subset_antisymm (iUnion₂_subset fun n hn ↦ ?_) fun p hp ↦ ?_
  · exact by_contra fun h ↦ by simp [x, h] at hn
  have hb : IsTopologicalBasis (range basic) := enumeration.choose_spec
  obtain ⟨_, ⟨n, rfl⟩, hm, hs⟩ := hb.exists_subset_of_mem_open hp hc.isOpen_compl
  exact mem_iUnion₂.mpr ⟨n, by simp [x, hs], hm⟩

/-- A code lies in the set precisely when its own projection omits it. -/
def diagonalSet : Set B := {x | ∀ p, (p, x) ∉ code x}

theorem not_projection {C : Set (B × B)} (hc : IsClosed C) :
    Prod.snd '' C ≠ diagonalSet := by
  obtain ⟨x, rfl⟩ := exists_code hc
  intro he
  have h : x ∈ diagonalSet ↔ x ∉ diagonalSet := by
    conv => rhs; rw [← he]
    simp [diagonalSet, mem_image]
  exact iff_not_self h

/-- A copy of the diagonal set for the coarser topology. -/
@[ext] structure Space where
  /-- The underlying point of Baire space. -/
  val : B
  /-- The point lies in the diagonal set. -/
  property : val ∈ diagonalSet

open Space

/-- Each point has an ordinary neighbourhood meeting the set only finitely often. -/
def Thin (D : Set Space) : Prop :=
  ∀ x : Space, ∃ V : Set B, IsOpen V ∧ x.val ∈ V ∧ (D ∩ val ⁻¹' V).Finite

theorem Thin.mono {D E : Set Space} (h : Thin D) (he : E ⊆ D) : Thin E := by
  intro x
  obtain ⟨V, ho, hx, hf⟩ := h x
  exact ⟨V, ho, hx, hf.subset (inter_subset_inter_left _ he)⟩

theorem Thin.union {D E : Set Space} (h : Thin D) (he : Thin E) : Thin (D ∪ E) := by
  intro x
  obtain ⟨V, ho, hx, hf⟩ := h x
  obtain ⟨W, ho', hx', hf'⟩ := he x
  refine ⟨V ∩ W, ho.inter ho', ⟨hx, hx'⟩, (hf.union hf').subset ?_⟩
  rintro y ⟨h | h, hV, hW⟩
  · exact .inl ⟨h, hV⟩
  exact .inr ⟨h, hW⟩

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Thin Uᶜ
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, by simp⟩
  isOpen_inter _ _ hu hv hn := by
    rw [compl_inter]
    exact (hu (hn.mono inter_subset_left)).union (hv (hn.mono inter_subset_right))
  isOpen_sUnion _ hu hn := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hn.choose_spec
    exact (hu U hU ⟨_, hx⟩).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU))

theorem Thin.isClosed {D : Set Space} (h : Thin D) : IsClosed D :=
  isOpen_compl_iff.mp fun _ ↦ by rwa [compl_compl]

instance : T1Space Space where
  t1 x := Thin.isClosed fun _ ↦ ⟨univ, isOpen_univ, trivial,
    (finite_singleton x).subset inter_subset_left⟩

theorem nodec : NodecSpace Space := by
  intro D hd
  apply Thin.isClosed
  intro x
  have ho : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hn : (closure D)ᶜ.Nonempty := by
    by_contra he
    have hh := compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp he)
    change interior (closure D) = ∅ at hd
    rw [hh, interior_univ] at hd
    exact hd.subset (mem_univ x)
  have hu : Thin (closure D)ᶜᶜ := ho hn
  rw [compl_compl] at hu
  exact hu.mono subset_closure x

theorem network : CountableNetwork Space := by
  refine ⟨_, (countable_countableBasis B).image (preimage val), fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hV, hf⟩ := ho (show U.Nonempty from ⟨x, hx⟩) x
  have he : val x ∉ val '' (Uᶜ ∩ val ⁻¹' V) := by
    rintro ⟨y, hy, he⟩
    exact hy.1 (Space.ext he ▸ hx)
  obtain ⟨W, hw, hm, hs⟩ := (isBasis_countableBasis B).exists_subset_of_mem_open
    (show x.val ∈ V \ val '' (Uᶜ ∩ val ⁻¹' V) from ⟨hV, he⟩) (hv.sdiff (hf.image val).isClosed)
  refine ⟨_, mem_image_of_mem (preimage val) hw, hm, fun y hy ↦ ?_⟩
  by_contra hn
  exact (hs hy).2 (mem_image_of_mem val ⟨hn, (hs hy).1⟩)

/-- The range of a sequence converging in Baire space to an omitted
point is relatively closed discrete in the original subspace. -/
theorem escaping {u : ℕ → Space} {y : B} (hy : y ∉ diagonalSet)
    (ht : Tendsto (val ∘ u) atTop (𝓝 y)) : Thin (range u) := by
  intro x
  obtain ⟨V, W, hv, hw, hx, hyw, hd⟩ :=
    t2_separation (show x.val ≠ y from fun h ↦ hy (h ▸ x.property))
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually (hw.eventually_mem hyw))
  refine ⟨V, hv, hx, ((finite_Iio m).image u).subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun h ↦ disjoint_left.mp hd hn (hm n h), rfl⟩

end TopologyByExample.CoDiscreteCodes
