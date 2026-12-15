/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# The special Luzin example for finite selections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A continuous coordinate system defeating every pointwise bound obstructs finite
selection. The set witnessing failure of a bound may depend on the entire sequence. -/
private theorem no_bound {k : Kind} (z : X → ℕ → ℤ)
    (hc : ∀ n, Continuous (fun x ↦ z x n))
    (hf : ∀ s : Set X, k.target s → s.Finite)
    (h : ∀ b : ℕ → ℤ, ∃ s, k.target s ∧ ∀ n, ∃ x ∈ s, b n ≤ z x n) :
    ¬ Wins k .fin .sequence X := by
  classical
  intro hw
  let U (n : ℕ) (i : ℤ) := {x | z x n < i}
  have hl (n : ℕ) : Legal k (range (U n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun i ↦ isOpen_Iio.preimage (hc n), ?_, ?_⟩
    · rintro _ ⟨i, he⟩
      obtain ⟨_, _, hb⟩ := h (fun _ ↦ i)
      obtain ⟨x, _, hx⟩ := hb n
      exact hx.not_gt (show x ∈ U n i from he.symm ▸ mem_univ x)
    · intro s hs
      obtain ⟨i, hi⟩ := ((hf s hs).image fun x ↦ z x n).bddAbove
      exact ⟨_, ⟨i + 1, rfl⟩, fun _ hx ↦
        (hi (mem_image_of_mem _ hx)).trans_lt (lt_add_one i)⟩
  obtain ⟨F, _, hw⟩ := hw.out
  obtain ⟨hs, hcov⟩ := hw _ hl
  choose! f hmem using fun n v (hv : v ∈ F (fun n ↦ range (U n)) n) ↦ (hs n).1 hv
  choose b hb using fun n ↦ (Set.Finite.image (f n) (hs n).2).bddAbove
  obtain ⟨s, ht, hbad⟩ := h b
  obtain ⟨v, hv, hsub⟩ := hcov s ht
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  obtain ⟨x, hx, hle⟩ := hbad n
  rw [← hmem n v hn] at hsub
  exact ((hb n (mem_image_of_mem _ hn)).trans hle).not_gt (hsub hx)

/-- No finite selections from the coordinate ω-covers can capture every pair. -/
theorem special_luzin_not_omega_menger (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Wins .omega .fin .sequence SpecialLuzinSpace := by
  apply no_bound (k := .omega) _ (fun x ↦ x.val)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal) (fun _ hs ↦ hs)
  intro b
  obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH (fun n ↦ b n + b n)
  refine ⟨{⟨x, hx⟩, ⟨y, hy⟩}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  rcases le_or_gt (b n) (x n) with hle | hlt
  · exact ⟨_, Or.inl rfl, hle⟩
  refine ⟨_, Or.inr rfl, le_of_not_gt fun h ↦ ?_⟩
  exact (add_lt_add hlt h).ne (congrFun he n)

/-- Under CH the square of the special Luzin set is not Menger. -/
theorem special_luzin_square_not_menger (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Wins .point .fin .sequence (SpecialLuzinSpace × SpecialLuzinSpace) := by
  apply no_bound _ (fun x ↦ x.1.val + x.2.val)
  · intro n
    exact (continuous_apply n).comp
      ((continuous_subtypeVal.comp continuous_fst).add
        (continuous_subtypeVal.comp continuous_snd))
  · rintro _ ⟨x, rfl⟩
    exact finite_singleton _
  · intro b
    obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH b
    exact ⟨{(⟨x, hx⟩, ⟨y, hy⟩)}, ⟨_, rfl⟩, fun n ↦ ⟨_, rfl, (congrFun he n).ge⟩⟩

/-- The special Luzin space realizes the metrizable Menger non-ω-Menger profile under CH. -/
theorem special_luzin_counter (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    MetrizableSpace SpecialLuzinSpace ∧ Wins .point .fin .sequence SpecialLuzinSpace ∧
      ¬ Wins .omega .fin .sequence SpecialLuzinSpace :=
  ⟨SpecialLuzinSpace.metrizableSpace, (special_rothberger hCH).finite,
    special_luzin_not_omega_menger hCH⟩

end TopologyByExample.ForbiddenTriples
