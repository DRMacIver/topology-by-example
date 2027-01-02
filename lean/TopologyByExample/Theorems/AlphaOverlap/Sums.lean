/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Thin
public import TopologyByExample.Theorems.TowerUltrafilterPoints
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable ultrafilter sums preserve compact-incidence thinning

Membership of a row in each summand defines a new incidence array.
An ultrafilter on these indices computes the same incidence limit as
the corresponding sum on the original set. This is where the requirement
on all ultrafilters enters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

variable {X Y : Type}

/-- Images preserve the compact-incidence subunion property. -/
theorem Thin.map {u : Ultrafilter X} (h : Thin u) (f : X → Y) : Thin (u.map f) := by
  intro s hs I hi hh
  obtain ⟨J, hj, hJ, hn⟩ := h (fun n ↦ f ⁻¹' s n) (fun v ↦ hs (v.map f)) I hi hh
  refine ⟨J, hj, hJ, ?_⟩
  change f ⁻¹' (⋃ n ∈ J, s n) ∉ u
  simpa only [preimage_iUnion] using hn

private theorem diagonal {I : Set ℕ} (hi : I.Infinite) (Q : ℕ → Set ℕ → Prop)
    (hs : ∀ i A, A ⊆ I → A.Infinite → ∃ B ⊆ A, B.Infinite ∧ Q i B) :
    ∃ J ⊆ I, J.Infinite ∧ ∀ i, ∃ B, Q i B ∧ (J \ B).Finite := by
  let T := {A : Set ℕ // A ⊆ I ∧ A.Infinite}
  let step (i : ℕ) (A : T) : T :=
    ⟨(hs i A.val A.property.1 A.property.2).choose,
      (hs i A.val A.property.1 A.property.2).choose_spec.1.trans A.property.1,
      (hs i A.val A.property.1 A.property.2).choose_spec.2.1⟩
  let U (n : ℕ) := Nat.rec (motive := fun _ ↦ T) ⟨I, Subset.rfl, hi⟩ step n
  have hm : Antitone fun n ↦ (U n).val :=
    antitone_nat_of_succ_le fun n ↦ (hs n _ (U n).property.1 (U n).property.2).choose_spec.1
  choose f hf hle using fun n ↦ (U n).property.2.exists_gt n
  refine ⟨range f, range_subset_iff.mpr fun n ↦ (U n).property.1 (hf n),
    infinite_of_forall_exists_gt fun n ↦ ⟨f n, mem_range_self _, hle n⟩, fun i ↦ ?_⟩
  refine ⟨(U (i + 1)).val, (hs i _ (U i).property.1 (U i).property.2).choose_spec.2.2,
    ((finite_Iic i).image f).subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, show n ≤ i from le_of_not_gt fun h ↦ hn (hm h (hf n)), rfl⟩

/-- Countable ultrafilter sums preserve the subunion property, even
when the summands are not concentrated on disjoint sets. -/
theorem Thin.bind {u : Ultrafilter ℕ} (hu : Thin u) {v : ℕ → Ultrafilter X}
    (hv : ∀ i, Thin (v i)) : Thin (u.bind v) := by
  intro s hs I hi hh
  let t n := {i | s n ∈ v i}
  have ht : CompactIncidence t := fun q ↦ hs (q.bind v)
  obtain ⟨K, hk, hK, hku⟩ := hu t ht I hi hh
  let E := (⋃ n ∈ K, t n)ᶜ
  have he : E ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hku
  have he' (i) (h : i ∈ E) (n) (hn : n ∈ K) : s n ∉ v i :=
    fun hm ↦ h (mem_iUnion₂.mpr ⟨n, hn, hm⟩)
  let Q i (A : Set ℕ) := i ∈ E → (⋃ n ∈ A, s n) ∉ v i
  have step (i) (A : Set ℕ) (ha : A ⊆ K) (hA : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ Q i B := by
    by_cases h : i ∈ E
    · obtain ⟨B, hb, hB, h'⟩ := hv i s hs A hA (fun n hn ↦ he' i h n (ha hn))
      exact ⟨B, hb, hB, fun _ ↦ h'⟩
    exact ⟨A, Subset.rfl, hA, fun h' ↦ (h h').elim⟩
  obtain ⟨J, hj, hJ, hm⟩ := diagonal hK Q step
  refine ⟨J, hj.trans hk, hJ, fun h ↦ ?_⟩
  change {i | (⋃ n ∈ J, s n) ∈ v i} ∈ u at h
  obtain ⟨i, hei, hi⟩ := Ultrafilter.nonempty_of_mem (inter_mem he h)
  obtain ⟨B, hb, hf⟩ := hm i
  have hn : (⋃ n ∈ J, s n) ⊆ (⋃ n ∈ B, s n) ∪ ⋃ n ∈ J \ B, s n := by
    intro x hx
    obtain ⟨n, hjn, hx⟩ := mem_iUnion₂.mp hx
    by_cases h : n ∈ B
    · exact .inl (mem_iUnion₂.mpr ⟨n, h, hx⟩)
    exact .inr (mem_iUnion₂.mpr ⟨n, ⟨hjn, h⟩, hx⟩)
  obtain ⟨n, hnj, hn⟩ := (Ultrafilter.finite_biUnion_mem_iff hf).mp
    ((Ultrafilter.union_mem_iff.mp (mem_of_superset hi hn)).resolve_left (hb hei))
  exact he' i hei n (hj hnj.1) hn

/-- The Fubini square of a free ultrafilter always blocks full
cofinite amalgamation of the standard rows. -/
theorem square_bound {u : Ultrafilter ℕ} (h : (u : Filter ℕ) ≤ cofinite) :
    Bound (u.bind fun i ↦ u.map (Prod.mk i)) := by
  constructor
  · intro n hn
    have hm : {i | Prod.mk i ⁻¹' row n ∈ u} ∈ u := hn
    obtain ⟨i, hi, hw⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem hm (h (finite_singleton n).compl_mem_cofinite))
    obtain ⟨_, he⟩ := Ultrafilter.nonempty_of_mem hi
    exact hw he
  · intro A ha
    change {i | Prod.mk i ⁻¹' A ∈ u} ∈ u
    refine mem_of_superset univ_mem fun i _ ↦ h (mem_cofinite.mpr ?_)
    exact ((ha i).preimage (Prod.mk_right_injective i).injOn).subset fun k hk ↦ ⟨rfl, hk⟩

open Cardinal TowerUltrafilter CardinalCharacteristics in
/-- A tower-generated ultrafilter has all the required countable
pseudointersections. Its square permits the compact-incidence
selections while blocking full cofinite amalgamation. -/
theorem exists_thin (h : pseudoIntersectionNumber = 𝔠) :
    ∃ u : Ultrafilter D, Bound u ∧ Thin u := by
  have ht := pseudoIntersectionNumber_eq_continuum_iff_towerNumber_eq.mp h
  obtain ⟨u, A, hu, -⟩ := exists_towerGenerated ht.ge (fun _ ↦ univ) (fun _ _ _ _ ↦ .inl trivial)
  have hm : Thin u := thin_of_pseudointersections u fun B hb ↦
    hu.exists_pseudoIntersection B (by rw [mk_nat, ht]; exact aleph0_lt_continuum) hb
  exact ⟨_, square_bound hu.le_cofinite, hm.bind fun i ↦ hm.map (Prod.mk i)⟩

end TopologyByExample.Alpha.Overlap
