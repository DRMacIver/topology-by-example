/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarRows
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Menger ultrafilters are P-points

A Menger selection from the initial segments of the finite intersections
yields a member of the ultrafilter almost contained in all given sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open CoverGames ReznichenkoUltrafilter MengerMore

/-- Every countable family of members has a pseudointersection in the ultrafilter. -/
def PPoint (p : Ultrafilter ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ i, A i ∈ p) → ∃ B ∈ p, ∀ i, (B \ A i).Finite

variable {p : Ultrafilter ℕ}

private def sweep (A : ℕ → Set ℕ) (hA : ∀ i, A i ∈ p) (n : ℕ) :
    Sweep (Space p) where
  sets m := ⋃ k ≤ m, ⋃ (_ : ∀ i ≤ n, k ∈ A i), coordinate p k
  opened _ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (isClopen_coordinate p _).isOpen
  mono _ _ hab _ hx := by
    obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨k, hk.trans hab, h⟩
  full x := by
    have hm : (⋂ i ∈ Iic n, A i) ∈ p.toFilter :=
      (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hA i
    obtain ⟨k, hk, hx⟩ := Filter.nonempty_of_mem (inter_mem hm x.property)
    exact ⟨k, mem_iUnion₂.mpr ⟨k, le_rfl, mem_iUnion.mpr
      ⟨fun i hi ↦ mem_iInter₂.mp hk i hi, hx⟩⟩⟩

/-- Every Menger ultrafilter is a P-point. -/
theorem ppoint_of_menger (h : Wins .point .fin .sequence (Space p)) : PPoint p := by
  intro A hA
  obtain ⟨g, hg⟩ := bounded (sweep A hA) h
  let B : Set ℕ := {k | ∃ n, k ≤ g n ∧ ∀ i ≤ n, k ∈ A i}
  have hb : B ∈ p := by
    rcases p.mem_or_compl_mem B with hb | hb
    · exact hb
    obtain ⟨x, hx⟩ := point hb
    obtain ⟨n, hn⟩ := hg x
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hn
    obtain ⟨ha, hy⟩ := mem_iUnion.mp hm
    have he : k ∈ ones x.val := hy
    rw [hx] at he
    exact (he ⟨n, hk, ha⟩).elim
  refine ⟨B, hb, fun i ↦ ((finite_Iio i).biUnion fun n _ ↦ finite_Iic (g n)).subset ?_⟩
  rintro k ⟨⟨n, hk, h⟩, hi⟩
  exact mem_biUnion (show n ∈ Iio i from lt_of_not_ge (fun hn ↦ hi (h i hn))) hk

/-- An ultrafilter containing all sets cofinite on cofinitely many rows is not a P-point. -/
theorem RowLarge.not_ppoint (hp : RowLarge p) : ¬ PPoint p := by
  intro h
  let A (n : ℕ) := {k : ℕ | n ≤ k.unpair.1}
  have ha (n) : A n ∈ p :=
    hp _ ((eventually_ge_atTop n).mono fun i hi ↦
      Eventually.of_forall fun j ↦ by simpa [A] using hi)
  obtain ⟨B, hb, he⟩ := h A ha
  have hc : Bᶜ ∈ p := by
    apply hp
    apply Eventually.of_forall
    intro i
    obtain ⟨m, hm⟩ := (he (i + 1)).bddAbove
    refine (eventually_gt_atTop m).mono fun j hj hB ↦ ?_
    have hl : Nat.pair i j ≤ m := hm ⟨hB, by simp [A]⟩
    exact hj.not_ge ((Nat.right_le_pair i j).trans hl)
  obtain ⟨k, hk, hck⟩ := Filter.nonempty_of_mem
    (inter_mem (f := p.toFilter) hb hc)
  exact hck hk

end TopologyByExample.Canjar
