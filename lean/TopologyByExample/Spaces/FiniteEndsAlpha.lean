/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteEndsTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamation at finitely many ideal points

Discard the finitely many added points from all rows. Each α-test
away from isolated points then reduces to a single test in the
orthogonal family of the corresponding ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds

variable {ι : Type} (I : ι → IdealPoint.System ℕ)

open Alpha

theorem infinite_trace [Finite ι] {A : Set (Space I)} (h : A.Infinite) :
    (point I ⁻¹' A).Infinite := by
  intro he
  apply h
  refine ((he.image (point I)).union (finite_range (tip I))).subset fun y hy ↦ ?_
  cases y with
  | inl n => exact Or.inl ⟨n, hy, rfl⟩
  | inr i => exact Or.inr (mem_range_self i)

private theorem captures [Finite ι] {S : ℕ → Set (Space I)} {A : Set ℕ}
    {k : Alpha.Kind} (h : Captures (fun n ↦ point I ⁻¹' S n) A k) :
    Captures S (point I '' A) k := by
  have cofin (n) (hf : (point I ⁻¹' S n \ A).Finite) :
      (S n \ point I '' A).Finite := by
    refine ((hf.image (point I)).union (finite_range (tip I))).subset fun y hy ↦ ?_
    cases y with
    | inl m => exact .inl ⟨m, ⟨hy.1, fun hm ↦ hy.2 ⟨m, hm, rfl⟩⟩, rfl⟩
    | inr i => exact .inr (mem_range_self i)
  have sub (n) : point I '' ((point I ⁻¹' S n) ∩ A) ⊆ S n ∩ point I '' A := by
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨hm.1, mem_image_of_mem _ hm.2⟩
  have inf (n) (hi : ((point I ⁻¹' S n) ∩ A).Infinite) :
      (S n ∩ point I '' A).Infinite :=
    (hi.image (point_injective I).injOn).mono (sub n)
  cases k with
  | one => exact fun n ↦ cofin n (h n)
  | half => exact Set.Infinite.mono (fun n ↦ cofin n) h
  | two => exact fun n ↦ inf n (h n)
  | three => exact Set.Infinite.mono (fun n ↦ inf n) h
  | four => exact Set.Infinite.mono (fun n hn ↦
      Set.Nonempty.mono (sub n) (Set.Nonempty.image _ hn)) h

/-- An amalgamation in each of the orthogonal families suffices for the space. -/
theorem alpha_of_polar [Finite ι] {k : Alpha.Kind}
    (h : ∀ i (S : ℕ → Set ℕ), (∀ n, (S n).Infinite ∧ polar (I i) (S n)) →
      (k = .half → Pairwise (Disjoint on S)) →
      ∃ A ⊆ ⋃ n, S n, A.Infinite ∧ polar (I i) A ∧ Alpha.Captures S A k) :
    Alpha.Space k (Space I) := by
  constructor
  intro x S hs hd
  cases x with
  | inl n =>
    obtain ⟨-, hi, hc⟩ := hs 0
    have hf := hc _ ((isOpen_point I n).mem_nhds (mem_singleton _))
    exact (hi (hf.insert (point I n) |>.subset fun _ h ↦
      or_iff_not_imp_left.mpr fun hn ↦ ⟨h, hn⟩)).elim
  | inr i =>
    obtain ⟨A, ha, hi, hp, he⟩ := h i (fun n ↦ point I ⁻¹' S n)
      (fun n ↦ ⟨infinite_trace I (hs n).2.1, polar_of_converges I (hs n).2.2⟩)
      (fun e _ _ hn ↦ (hd e hn).preimage (point I))
    refine ⟨point I '' A, image_subset_iff.mpr ?_, to_countable _,
      hi.image (point_injective I).injOn, image_converges I hp, captures I he⟩
    rwa [preimage_iUnion]

/-- A stronger selection rule which also suffices for the intermediate index. -/
theorem alpha [Finite ι] {k : Alpha.Kind}
    (h : ∀ i (S : ℕ → Set ℕ), (∀ n, (S n).Infinite ∧ polar (I i) (S n)) →
      ∃ A ⊆ ⋃ n, S n, A.Infinite ∧ polar (I i) A ∧ Alpha.Captures S A k) :
    Alpha.Space k (Space I) :=
  alpha_of_polar I fun i S hs _ ↦ h i S hs

end TopologyByExample.FiniteEnds
