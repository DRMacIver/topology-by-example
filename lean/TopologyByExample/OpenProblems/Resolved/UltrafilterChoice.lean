/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Logic.Equiv.List
import TopologyByExample.OpenProblems.Resolved.DisjointChoice

/-!
# Choosing pairwise distinct ultrafilters on the natural numbers

For at most continuum many finite systems of injective maps `ℕ → ℕ` with disjoint ranges there are
free ultrafilters `u i` such that all the images of the `u i` under the maps of the systems are
pairwise distinct.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterChoice

/-- The finite initial segment of length `n` of a sequence of truth values. -/
private def seg (x : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map x

private theorem seg_eq {x y : ℕ → Bool} {m n : ℕ} (h : seg x m = seg y n) :
    m = n ∧ ∀ i < m, x i = y i := by
  have hl : m = n := by simpa [seg] using congrArg List.length h
  subst hl
  refine ⟨rfl, fun i hi ↦ ?_⟩
  simpa [seg, hi] using congrArg (fun l ↦ l[i]?) h

/-- There are continuum many free ultrafilters on the natural numbers. -/
private theorem exists_family : ∃ u : (ℕ → Bool) → Ultrafilter ℕ, Function.Injective u ∧
    ∀ x, (u x : Filter ℕ) ≤ cofinite := by
  obtain ⟨e, he⟩ := exists_injective_nat (List Bool)
  have hinj (x : ℕ → Bool) : Function.Injective fun n ↦ e (seg x n) := fun m n h ↦
    (seg_eq (he h)).1
  refine ⟨fun x ↦ (hyperfilter ℕ).map fun n ↦ e (seg x n), fun x y hxy ↦ ?_, fun x ↦ ?_⟩
  · by_contra hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    have h1 : (fun n ↦ e (seg x n)) '' Ioi i ∈ (hyperfilter ℕ).map fun n ↦ e (seg x n) :=
      image_mem_map (hyperfilter_le_cofinite (by simp [Set.finite_Iic]))
    have h2 : (fun n ↦ e (seg y n)) '' Ioi i ∈ (hyperfilter ℕ).map fun n ↦ e (seg y n) :=
      image_mem_map (hyperfilter_le_cofinite (by simp [Set.finite_Iic]))
    dsimp only at hxy
    rw [← hxy] at h2
    obtain ⟨z, ⟨m, hm, rfl⟩, ⟨n, hn, hmn⟩⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 h2)
    have := seg_eq (he hmn)
    exact hi (this.2 i hn).symm
  · exact (map_mono hyperfilter_le_cofinite).trans (hinj x).tendsto_cofinite

/-- For at most continuum many finite systems of injections with disjoint ranges there are free
ultrafilters all of whose images under these maps are distinct. -/
public theorem exists_ultrafilters {ι : Type} {κ : ι → Type} [∀ i, Finite (κ i)] (hι : #ι ≤ 𝔠)
    (s : ∀ i, κ i → ℕ → ℕ)
    (hs : ∀ i k, Function.Injective (s i k))
    (hd : ∀ i k l, k ≠ l → Disjoint (range (s i k)) (range (s i l))) :
    ∃ u : ι → Ultrafilter ℕ, (∀ i, (u i : Filter ℕ) ≤ cofinite) ∧
      (∀ i j k l, (u i).map (s i k) = (u j).map (s j l) → i = j) ∧
      ∀ i k l, (u i).map (s i k) = (u i).map (s i l) → k = l := by
  obtain ⟨v, hv, hvc⟩ := exists_family
  obtain ⟨P, hP, hPd⟩ := exists_disjoint_choice hι
    (fun i ↦ {P | ∃ x, P = range fun k ↦ (v x).map (s i k)}) (fun i Z hZ ↦ by
      by_contra! hcon
      have h1 (x : ℕ → Bool) : ∃ k, (v x).map (s i k) ∈ Z := by
        have := hcon _ ⟨x, rfl⟩ (finite_range _)
        rw [Set.not_disjoint_iff] at this
        obtain ⟨_, ⟨k, rfl⟩, hz⟩ := this
        exact ⟨k, hz⟩
      choose k hk using h1
      have hinj : Function.Injective fun x ↦ (k x, (⟨_, hk x⟩ : Z)) := by
        intro x y hxy
        simp only [Prod.mk.injEq, Subtype.mk.injEq] at hxy
        obtain ⟨hk', h2⟩ := hxy
        rw [hk'] at h2
        refine hv (Ultrafilter.coe_injective (map_injective (hs i (k y)) ?_))
        exact congrArg Ultrafilter.toFilter h2
      have h2 := mk_le_of_injective hinj
      have h3 : #(ℕ → Bool) = 𝔠 := by simp
      rw [h3, mk_prod, lift_id, lift_id] at h2
      exact absurd h2 (not_le.mpr (mul_lt_of_lt aleph0_le_continuum
        ((lt_aleph0_of_finite (κ i)).trans_le aleph0_le_continuum) hZ)))
  choose x hx using hP
  refine ⟨fun i ↦ v (x i), fun i ↦ hvc _, fun i j k l h ↦ ?_, fun i k l h ↦ ?_⟩
  · by_contra hne
    have h1 : (v (x i)).map (s i k) ∈ P i := by
      rw [hx i]
      exact ⟨k, rfl⟩
    have h2 : (v (x i)).map (s i k) ∈ P j := by
      rw [hx j, h]
      exact ⟨l, rfl⟩
    exact Set.disjoint_left.mp (hPd hne) h1 h2
  by_contra hne
  have h1 : range (s i k) ∈ (v (x i)).map (s i k) := range_mem_map
  have h2 : range (s i l) ∈ (v (x i)).map (s i l) := range_mem_map
  rw [← h] at h2
  obtain ⟨z, hz, hz'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 h2)
  exact Set.disjoint_left.mp (hd i k l hne) hz hz'

end TopologyByExample.OpenProblems.Resolved.UltrafilterChoice
