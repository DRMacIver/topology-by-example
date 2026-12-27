/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Separation
public import Mathlib.Analysis.Normed.Module.Ball.Pointwise

/-!
# Chains of thin collars around native holes

A walk joins points by finitely many moves inside thin collars of the allowed
squares. Removing one square leaves either a walk in the remainder or a walk from
each endpoint to the removed collar in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

/-- The thin collar including the closed square itself. -/
def narrow (D : Square) : Set P := thickening (D.r / 16) D.disk

/-- A larger collar for the endpoint estimate. -/
def wide (D : Square) : Set P := thickening (D.r / 2) D.disk

/-- Equivalent points can be joined by finitely many moves within thin collars. -/
inductive Walk (I : Set Square) : P → P → Prop where
  /-- No move. -/
  | refl (x : P) : Walk I x x
  /-- Move inside a single collar. -/
  | move {x y : P} {D : Square} (h : D ∈ I) (hx : x ∈ narrow D) (hy : y ∈ narrow D) :
    Walk I x y
  /-- Reverse the walk. -/
  | symm {x y : P} (h : Walk I x y) : Walk I y x
  /-- Concatenate walks. -/
  | trans {x y z : P} (h : Walk I x y) (h' : Walk I y z) : Walk I x z

variable {x y : P} {D : Square} {I J : Set Square}

theorem narrow_eq (D : Square) : narrow D = ball D.c (D.r + D.r / 16) := by
  rw [narrow, Square.disk, thickening_closedBall (by linarith [D.positive]) D.positive.le,
    add_comm]

theorem narrow_subset (D : Square) : narrow D ⊆ wide D := by
  intro x hx
  obtain ⟨z, hz, hz'⟩ := mem_thickening_iff.mp hx
  exact mem_thickening_iff.mpr ⟨z, hz, by linarith [D.positive]⟩

namespace Walk

theorem mono (h : Walk I x y) (hs : I ⊆ J) : Walk J x y := by
  induction h with
  | refl => exact .refl _
  | move hd hx hy => exact .move (hs hd) hx hy
  | symm _ ih => exact .symm ih
  | trans _ _ ih ih' => exact .trans ih ih'

theorem finite (h : Walk I x y) :
    ∃ F : Finset Square, (F : Set Square) ⊆ I ∧ Walk ↑F x y := by
  classical
  induction h with
  | refl => exact ⟨∅, by simp, .refl _⟩
  | @move _ _ D hd hx hy =>
    exact ⟨{D}, by simpa using hd, .move (Finset.mem_singleton_self _) hx hy⟩
  | symm _ ih =>
    obtain ⟨F, hf, hw⟩ := ih
    exact ⟨F, hf, hw.symm⟩
  | trans _ _ ih ih' =>
    obtain ⟨F, hf, hw⟩ := ih
    obtain ⟨G, hg, hw'⟩ := ih'
    refine ⟨F ∪ G, ?_, ?_⟩
    · rw [Finset.coe_union]
      exact union_subset hf hg
    · rw [Finset.coe_union]
      exact (hw.mono subset_union_left).trans (hw'.mono subset_union_right)

private def touched (D : Square) (J : Set Square) (x : P) : Prop :=
  ∃ t ∈ narrow D, Walk J x t

private theorem split (h : Walk I x y) (hm : ∀ E ∈ I, E = D ∨ E ∈ J) :
    Walk J x y ∨ touched D J x ∧ touched D J y := by
  have next {x y : P} (h : Walk J x y) (ht : touched D J y) : touched D J x := by
    obtain ⟨t, ht', hw⟩ := ht
    exact ⟨t, ht', h.trans hw⟩
  induction h with
  | refl => exact Or.inl (.refl _)
  | move hd hx hy =>
    rcases hm _ hd with rfl | he
    · exact Or.inr ⟨⟨_, hx, .refl _⟩, ⟨_, hy, .refl _⟩⟩
    exact Or.inl (.move he hx hy)
  | symm _ ih => exact ih.imp Walk.symm And.symm
  | trans _ _ ih ih' =>
    rcases ih with h | h <;> rcases ih' with h' | h'
    · exact Or.inl (h.trans h')
    · exact Or.inr ⟨next h h'.1, h'.2⟩
    · exact Or.inr ⟨h.1, next h'.symm h.2⟩
    · exact Or.inr ⟨h.1, h'.2⟩

theorem wide_dist {E : Square} (hx : x ∈ wide E) (hy : y ∈ wide E) :
    dist x y < 3 * E.r := by
  obtain ⟨u, hu, hu'⟩ := mem_thickening_iff.mp hx
  obtain ⟨v, hv, hv'⟩ := mem_thickening_iff.mp hy
  linarith [dist_triangle x u y, dist_triangle u v y, dist_comm v y, E.diameter hu hv]

private theorem absorb {E : Square} (hd : D ∈ holes) (he : E ∈ holes)
    (hne : E ≠ D) (hr : E.r ≤ D.r) (h : y ∈ narrow D) (hy : y ∈ wide E)
    (hx : x ∈ wide E) : x ∈ wide D := by
  obtain ⟨u, hu, hu'⟩ := mem_thickening_iff.mp h
  obtain ⟨v, hv, hv'⟩ := mem_thickening_iff.mp hy
  have hs := separated he hd hne hv hu
  rw [min_eq_left (by linarith : 2 * E.r ≤ 2 * D.r)] at hs
  have h₁ : 24 * E.r ≤ D.r := by
    linarith [dist_triangle v y u, dist_comm v y]
  exact mem_thickening_iff.mpr ⟨u, hu, by
    linarith [wide_dist hx hy, dist_triangle x y u, D.positive]⟩

private theorem bounded_fin (F : Finset Square) (hs : (F : Set Square) ⊆ holes)
    (h : Walk ↑F x y) :
    x = y ∨ ∃ D ∈ F, x ∈ wide D ∧ y ∈ wide D := by
  classical
  induction F using Finset.strongInductionOn generalizing x y with
  | _ F ih =>
    by_cases hne : F.Nonempty
    · obtain ⟨D, hd, hm⟩ := F.exists_max_image Square.r hne
      have sub : ((F.erase D : Finset Square) : Set Square) ⊆ holes :=
        fun _ he ↦ hs (Finset.mem_of_mem_erase he)
      have lift {z : P} (hz : touched D ↑(F.erase D) z) : z ∈ wide D := by
        obtain ⟨t, ht, hw⟩ := hz
        rcases ih (F.erase D) (Finset.erase_ssubset hd) sub hw with rfl | ⟨E, he, h₁, h₂⟩
        · exact narrow_subset _ ht
        obtain ⟨hne, hem⟩ := Finset.mem_erase.mp he
        exact absorb (hs hd) (hs hem) hne (hm E hem) ht h₂ h₁
      have h₀ (E) (hE : E ∈ (F : Set Square)) : E = D ∨ E ∈ ((F.erase D : Finset Square) :
          Set Square) := (eq_or_ne E D).imp_right fun hn ↦ Finset.mem_erase.mpr ⟨hn, hE⟩
      rcases h.split h₀ with hw | ⟨hx, hy⟩
      · rcases ih (F.erase D) (Finset.erase_ssubset hd) sub hw with he | ⟨E, he, he'⟩
        · exact Or.inl he
        exact Or.inr ⟨E, Finset.mem_of_mem_erase he, he'⟩
      · exact Or.inr ⟨D, hd, lift hx, lift hy⟩
    · left
      clear ih
      induction h with
      | refl => rfl
      | move hd _ _ => exact (hne ⟨_, hd⟩).elim
      | symm _ ih => exact ih.symm
      | trans _ _ ih ih' => exact ih.trans ih'

/-- A nontrivial walk stays at its two endpoints inside an enlarged collar of a
single allowed square. The bound is independent of the length of the walk. -/
theorem bounded (h : Walk I x y) (hs : I ⊆ holes) :
    x = y ∨ ∃ D ∈ I, x ∈ wide D ∧ y ∈ wide D := by
  obtain ⟨F, hf, hw⟩ := h.finite
  rcases bounded_fin F (hf.trans hs) hw with he | ⟨D, hd, he⟩
  · exact Or.inl he
  exact Or.inr ⟨D, hf hd, he⟩

theorem small (h : Walk I x y) (hs : I ⊆ holes) {ε : ℝ} (hε : 0 < ε)
    (ht : ∀ D ∈ I, 2 * D.r < ε / 2) : dist x y < ε := by
  rcases h.bounded hs with rfl | ⟨D, hd, hx, hy⟩
  · rwa [dist_self]
  exact (wide_dist hx hy).trans (by linarith [ht D hd])

end Walk

end TopologyByExample.CarpetMatching
