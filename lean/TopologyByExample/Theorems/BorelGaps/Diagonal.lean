/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.MetricSpace.Polish
import all TopologyByExample.Theorems.AlphaTestKernel
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Diagonal unions on one side of an orthogonal pair

Fix an ultrafilter. Either countably many patches of the parameter space
with small unions cover it, or a closed remainder has large unions on
every open patch. In either case one side of the pair can be avoided
by countably many members of the ultrafilter. The opposite side then
admits diagonal unions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {I : Set (Set X)} {μ : Ultrafilter X}

/-- Countably many members of the ultrafilter suffice to meet every member
of the family in a finite set, using one of the countably many for each. -/
def Avoidable (I : Set (Set X)) (μ : Ultrafilter X) : Prop :=
  ∃ V : ℕ → Set X, (∀ n, V n ∈ μ) ∧ ∀ A ∈ I, ∃ n, (A ∩ V n).Finite

/-- Diagonal selection from decreasing members of the ultrafilter preserves
membership of the union in the family. -/
def DiagonalAt (I : Set (Set X)) (μ : Ultrafilter X) : Prop :=
  ∃ D : ℕ → Set X, (∀ n, D n ∈ μ) ∧ Antitone D ∧
    ∀ A : ℕ → Set X, (∀ n, A n ∈ I) → (∀ n, A n ⊆ D n) → (⋃ n, A n) ∈ I

/-- Finite intersections of the avoiding sets work for the opposite family. -/
theorem Avoidable.diagonal (h : Avoidable I μ) : DiagonalAt (orth I) μ := by
  obtain ⟨V, hv, ha⟩ := h
  let D (n : ℕ) := ⋂ i ≤ n, V i
  refine ⟨D, fun n ↦ (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hv i,
    fun i j hij ↦ iInter₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩, ?_⟩
  intro A hi hd B hb
  obtain ⟨m, hm⟩ := ha B hb
  refine (hm.union ((finite_Iio m).biUnion (t := fun n ↦ A n ∩ B)
    fun n _ ↦ hi n B hb)).subset ?_
  rintro z ⟨hz, hzb⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz
  rcases lt_or_ge n m with hl | hl
  · exact .inr (mem_iUnion₂.mpr ⟨n, hl, hn, hzb⟩)
  exact .inl ⟨hzb, mem_iInter₂.mp (hd n hn) m hl⟩

/-- An open membership parametrisation makes at least one side avoidable
at any given ultrafilter. -/
theorem avoidable_or_orth (μ : Ultrafilter X)
    (hc : ∃ f : (ℕ → ℕ) → Set X, range f = I ∧ ∀ x : X, IsOpen {p | x ∈ f p}) :
    Avoidable I μ ∨ Avoidable (orth I) μ := by
  classical
  obtain ⟨f, rfl, ho⟩ := hc
  let F := {W : Set (ℕ → ℕ) | (⋃ p ∈ W, f p) ∉ μ}
  by_cases hs : Tests.Small F univ
  · left
    obtain ⟨G, hg, hgc, hcov⟩ := hs
    obtain ⟨U, hu, -⟩ := hcov (mem_univ (fun _ ↦ 0))
    obtain ⟨v, rfl⟩ := hgc.exists_eq_range ⟨U, hu⟩
    refine ⟨fun n ↦ (⋃ p ∈ v n, f p)ᶜ,
      fun n ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hg (mem_range_self n)), ?_⟩
    rintro _ ⟨p, rfl⟩
    obtain ⟨_, ⟨n, rfl⟩, hp⟩ := hcov (mem_univ p)
    exact ⟨n, finite_empty.subset fun _ hz ↦ (hz.2 (mem_iUnion₂.mpr ⟨p, hp, hz.1⟩)).elim⟩
  right
  obtain ⟨K, hk, hne, hpatch⟩ := Tests.remainder hs
  have : Nonempty K := hne.to_subtype
  have : PolishSpace K := hk.polishSpace
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  refine ⟨fun n ↦ ⋃ p ∈ v n, f p.val, fun n ↦ ?_, fun B hb ↦ ?_⟩
  · by_contra hn
    apply hpatch _ (hv.isOpen (mem_range_self n)) (hnv n) (Subtype.val '' v n) _ Subset.rfl
    intro hu
    refine hn (μ.mem_of_superset hu ?_)
    intro z hz
    obtain ⟨_, ⟨p, hp, rfl⟩, hzb⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨p, hp, hzb⟩
  obtain ⟨V, hV, hne, hs⟩ := Tests.uniform (B := fun p : K ↦ f p.val) (A := B)
    (fun z _ ↦ (ho z).preimage continuous_subtypeVal) (fun p ↦ hb _ (mem_range_self p.val))
  obtain ⟨_, ⟨n, rfl⟩, -, hn⟩ := hv.exists_nonempty_subset hne hV
  refine ⟨n, hs.subset ?_⟩
  rintro z ⟨hz, hzf⟩
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp hzf
  exact ⟨hz, p, hn hp, hm⟩

/-- At least one member of a mutual orthogonal pair admits diagonal
unions at the given ultrafilter if the first family has open membership codes. -/
theorem Bipolar.diagonal_or_orth (hi : Bipolar I) (μ : Ultrafilter X)
    (hc : ∃ f : (ℕ → ℕ) → Set X, range f = I ∧ ∀ x : X, IsOpen {p | x ∈ f p}) :
    DiagonalAt I μ ∨ DiagonalAt (orth I) μ := by
  rcases avoidable_or_orth μ hc with h | h
  · exact .inr h.diagonal
  left
  have hd := h.diagonal
  rwa [show orth (orth I) = I from hi] at hd

end TopologyByExample.Alpha.Transversal.Separation
