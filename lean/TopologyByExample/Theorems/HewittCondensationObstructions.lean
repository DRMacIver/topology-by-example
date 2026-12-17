/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HewittTPDCondensation

/-!
# Countable Compactness and Separability Obstructions for Hewitt Condensations

Extracted from `Theorems.Consolidated.Sweep30Part04` so that consumers of these two
condensation obstructions do not wait on the `MediumCluster2MainClosures` / `Sweep30Part04` chain.

This file was refactored by Antigravity (Google's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

open TopologyByExample
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- `HewittBaseCondensation.Condensed B attach` is never countably compact: picking one ordinary
point per real-indexed corkscrew copy yields an infinite closed discrete subset. -/
theorem hewittBaseCondensation_not_countablyCompactSpace {B : Type} [TopologicalSpace B]
    (attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B) :
    ¬CountablyCompactSpace (HewittBaseCondensation.Condensed B attach) := by
  open HewittBaseCondensation in
  intro _
  let f (n : ℕ) : Condensed B attach := ⟨.cork (.inr (n : ℝ)) 0 (Niemytzki.axisPt 0)⟩
  have hfinj : Function.Injective f := fun m n h ↦ by
    have hraw := congrArg Condensed.toRaw h
    injection hraw with hi _ _
    exact_mod_cast Sum.inr.inj hi
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    rw [isClosed_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base attach ⁻¹' T = ∅ := eq_empty_of_forall_notMem fun b hb ↦ by
        obtain ⟨n, hn⟩ := hT hb
        have hraw := congrArg Condensed.toRaw hn
        cases hraw
      rw [hpre]
      exact isClosed_empty
    · have hsub : copy attach j ⁻¹' T ⊆
          {DoubleJones.Space.neg, DoubleJones.Space.pos,
            DoubleJones.Space.point 0 (Niemytzki.axisPt 0)} := by
        intro t ht
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr (Or.inl rfl)
        | point k y =>
          obtain ⟨n, hn⟩ := hT ht
          have hraw := congrArg Condensed.toRaw hn
          injection hraw with _ hk hy
          exact Or.inr (Or.inr (by subst hk hy; rfl))
      exact (((Set.finite_singleton _).insert _).insert _).subset hsub |>.isClosed
  exact Set.infinite_range_of_injective hfinj hfin

/-- The corkscrew copy index of a point in `HewittTPDCondensation.Condensed B attach`, if it is
not a base point. -/
private def hewittTPDIdx {B : Type} {attach : (B ⊕ ℝ) → HewittTPDCondensation.RawPoint B ×
    HewittTPDCondensation.RawPoint B}
    (x : HewittTPDCondensation.Condensed B attach) : Option (B ⊕ ℝ) :=
  match x.toRaw with
  | .base _ => none
  | .cork i _ _ => some i

/-- `HewittTPDCondensation.Condensed B attach` is never separable (for any `B` and `attach`). -/
theorem hewittTPDCondensation_not_separableSpace {B : Type} [TopologicalSpace B]
    (attach : (B ⊕ ℝ) → HewittTPDCondensation.RawPoint B × HewittTPDCondensation.RawPoint B) :
    ¬SeparableSpace (HewittTPDCondensation.Condensed B attach) := by
  open HewittTPDCondensation in
  intro _
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense (Condensed B attach)
  let J : ℕ → Set (B ⊕ ℝ) := Nat.rec
    { i | ∃ x ∈ D, hewittTPDIdx x = some i }
    (fun _ prev ↦ { i | ∃ j ∈ prev, ∃ b : Bool, hewittTPDIdx (anchor attach j b) = some i })
  have hJcount : ∀ n, (J n).Countable := by
    intro n
    induction n with
    | zero =>
      have hsub : J 0 ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (hewittTPDIdx '' D) := by
        rintro i ⟨x, hxD, hxi⟩
        exact ⟨some i, ⟨x, hxD, hxi⟩, rfl⟩
      exact ((hDcount.image hewittTPDIdx).image _).mono hsub
    | succ n ih =>
      let f : (B ⊕ ℝ) × Bool → Option (B ⊕ ℝ) := fun p ↦ hewittTPDIdx (anchor attach p.1 p.2)
      have hprod : (J n ×ˢ (univ : Set Bool)).Countable := ih.prod Set.countable_univ
      have hsub : J (n + 1) ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (f '' (J n ×ˢ (univ : Set Bool))) := by
        rintro i ⟨j, hj, b, hjb⟩
        exact ⟨some i, ⟨(j, b), ⟨hj, trivial⟩, hjb⟩, rfl⟩
      exact ((hprod.image f).image _).mono hsub
  let Jall : Set (B ⊕ ℝ) := ⋃ n, J n
  have hJall_count : Jall.Countable := Set.countable_iUnion hJcount
  have hex : ∃ i₀ : B ⊕ ℝ, i₀ ∉ Jall := by
    by_contra h
    push Not at h
    have hcount : Countable (B ⊕ ℝ) :=
      (Set.countable_univ_iff.1 (by rwa [eq_univ_of_forall h] at hJall_count))
    have hR : Countable ℝ := Function.Injective.countable (Sum.inr_injective (α := B) (β := ℝ))
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum) (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨i₀, hi₀⟩ := hex
  let W : Set (Condensed B attach) := { x | ∃ i ∉ Jall, hewittTPDIdx x = some i }
  have hWopen : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base attach ⁻¹' W = ∅ := by
        ext b
        simp [W, hewittTPDIdx, base]
      rw [hpre]
      exact isOpen_empty
    · by_cases hj : j ∈ Jall
      · obtain ⟨n, hjn⟩ := mem_iUnion.1 hj
        have hpre : copy attach j ⁻¹' W = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨i, hi, hti⟩
          cases t with
          | neg => exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, false, hti⟩)
          | pos => exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, true, hti⟩)
          | point k y =>
            have hji : j = i := Option.some.inj hti
            exact hi (hji ▸ hj)
        rw [hpre]
        exact isOpen_empty
      · rw [← isClosed_compl_iff]
        have hsub : (copy attach j ⁻¹' W)ᶜ ⊆ {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
          intro t ht
          cases t with
          | neg => exact Or.inl rfl
          | pos => exact Or.inr rfl
          | point k y => exact (ht ⟨j, hj, rfl⟩).elim
        exact ((Set.finite_singleton _).union (Set.finite_singleton _)).subset hsub |>.isClosed
  have hWne : W.Nonempty :=
    ⟨⟨.cork i₀ 0 (BernsteinTPDCorkscrew.axis 0)⟩, i₀, hi₀, rfl⟩
  obtain ⟨x, ⟨i, hi, hxi⟩, hxD⟩ := hDdense.inter_open_nonempty W hWopen hWne
  exact hi (mem_iUnion.2 ⟨0, x, hxD, hxi⟩)

end TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
