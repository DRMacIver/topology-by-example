/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Plan
public import TopologyByExample.Theorems.AlphaTiming.Transfer
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Ensuring all the prescribed ordinary hits

Cofinite or infinite hits can be read off from the bounding ideal.
For ordinary hits we additionally protect a transversal whenever the
input rows lie over distinct labels forming a member of T.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix SetTheory Timing PowerMatrices CardinalCharacteristics

variable {p : Ultrafilter ℕ} {B H T : Set (Set ℕ)}

private def DistinctLabels (T : Set (Set ℕ)) (s : ℕ → Set D) : Prop :=
  ∃ g : ℕ → ℕ, Injective g ∧ range g ∈ T ∧ ∀ n, s n ⊆ row (g n)

private def transversal (T : Set (Set ℕ)) (s : ℕ → Set D) (A : Set D) : Prop :=
  DistinctLabels T s → ∀ n, (s n ∩ A).Nonempty

private theorem allowed_range (hp : IsPPointUltrafilter p) (hc : Nested B H T)
    {s : ℕ → Set D} (hd : DistinctLabels T s) (u : ℕ → D) (hu : ∀ n, u n ∈ s n) :
    Allowed p B H T (range u) := by
  obtain ⟨g, hg, ht, hw⟩ := hd
  have he (n) : (u n).1 = g n := hw n (hu n)
  refine of_finite_many hp hc (finite_empty.subset ?_) (hc.hit.lower ?_ ht)
  · intro i hi
    apply mem_many.mp hi
    apply Set.Subsingleton.finite
    rintro _ ⟨hx, n, rfl⟩ _ ⟨hy, m, rfl⟩
    exact congrArg u (hg ((he n).symm.trans ((show (u n).1 = i from hx).trans
      ((show (u m).1 = i from hy).symm.trans (he m)))))
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact ⟨n, (he n).symm⟩

private theorem feasible (hp : IsPPointUltrafilter p) (hc : Nested B H T)
    (ht : Tall T) (hb : B ≠ univ) : Feasible (plan hp hc ht hb) (transversal T) := by
  intro s hs U _ hu
  have ht' (n) : (s n ∩ U).Infinite := by
    simpa only [_root_.sdiff_sdiff_right_self] using (hs n).sdiff (hu n)
  obtain ⟨u, h, hm⟩ := choose_distinct _ ht'
  have sub := range_subset_iff.mpr fun n ↦ (hm n).2
  by_cases hd : DistinctLabels T s
  · have hit (n) : (s n ∩ range u).Nonempty := ⟨u n, (hm n).1, mem_range_self n⟩
    exact ⟨range u, sub, infinite_range_of_injective h, allowed_range hp hc hd u
      (fun n ↦ (hm n).1), infinite_univ.mono fun n _ ↦ hit n, fun _ ↦ hit⟩
  obtain ⟨E, he, ha⟩ := Triple.thin hp hc ht u
  exact ⟨_, (image_subset_range _ _).trans sub, he.image h.injOn, ha,
    he.mono fun n hn ↦ ⟨u n, (hm n).1, mem_image_of_mem u hn⟩, fun e ↦ (hd e).elim⟩

private theorem all_hits (m : Data)
    (hr : ∀ s, Rows (corner m) s → ∃ A, Converges (corner m) A ∧ transversal T s A) :
    T ⊆ rowIdeal .hit (corner m) row := by
  intro L hl
  by_cases hf : L.Finite
  · exact rowIdeal.finite (rows m) hf
  have : Infinite L := Set.infinite_coe_iff.mpr hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ L) := nonempty_equiv_of_countable
  let g (n : ℕ) := (e n).val
  have he : range g = L := by
    refine Subset.antisymm (range_subset_iff.mpr fun n ↦ (e n).property) fun i hi ↦ ?_
    exact ⟨e.symm ⟨i, hi⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  obtain ⟨A, ha, hw⟩ := hr _ ((rows m).reindex g)
  have hd : DistinctLabels T (row ∘ g) :=
    ⟨g, Subtype.val_injective.comp e.injective, he.symm ▸ hl, fun _ ↦ Subset.rfl⟩
  refine ⟨A, ha, fun i hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he.symm.subset hi
  exact hw hd n

/-- A matrix with the prescribed bound, automatic cofinite
amalgamation on allowed unions, and the required standard hits. -/
structure Built (m : Data) (p : Ultrafilter ℕ) (B H T : Set (Set ℕ)) : Prop where
  /-- The filter for the strongest test is a P-point. -/
  point : IsPPointUltrafilter p
  /-- The three bounds are nested ideals. -/
  nested : Nested B H T
  /-- Identify the allowed sets of the plan. -/
  bound : ∀ A, m.plan.small A ↔ Allowed p B H T A
  /-- All indicated cofinite amalgamations were protected. -/
  merge : Amalgamates m
  /-- Every T-set of standard labels can be hit. -/
  hits : T ⊆ rowIdeal .hit (corner m) row
  /-- The model satisfies α₄. -/
  four : Space .four (PowerMatrices.Point m)

/-- Build a matrix respecting all three bounds and every request
for ordinary hits indexed by a T-set on the standard array. -/
theorem construct (h : pseudoIntersectionNumber = 𝔠) (hc : Nested B H T)
    (ht : Tall T) (hb : B ≠ univ) : ∃ m p, Built m p B H T := by
  obtain ⟨p, hp⟩ := exists_filter h
  obtain ⟨m, he, hm, hr⟩ := Timing.realize h (plan hp hc ht hb) rfl _ (feasible hp hc ht hb)
  exact ⟨m, p, hp, hc, fun _ ↦ by rw [he]; rfl, hm, all_hits m hr, positive_of_plan m he⟩

end TopologyByExample.Alpha.Triple
