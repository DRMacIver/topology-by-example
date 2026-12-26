/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakDiamond.TwoRows
public import TopologyByExample.Theorems.BorelGuesses.LeastNumber
import TopologyByExample.Theorems.BorelGuesses.Step
import all TopologyByExample.Theorems.WeakDiamond.TwoRows

/-!
# Systems which depend on one bit at each point in a measurable way

A function `g` from the nodes of a tree to `Bool` determines a system of neighbourhoods, in which
`g d` chooses between two rows at `d`. We show that this can be done in such a way that, for all
points `d` and `y` and each number `n`, the functions `g` for which `y` belongs to the `n`-th
neighbourhood of `d` form a measurable set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

universe u v

namespace TopologyByExample.NeighbourhoodSystem.IsLevelTree

open BorelGuesses

variable {X : Type u} {L : Type v} [LinearOrder X] [LinearOrder L] [SuccOrder L]
  {P : X → X → Prop} {lev : X → L} (hT : IsLevelTree P lev) [WellFoundedLT X] [NoMaxOrder L]

include hT

/-- **Two rows, with measurable choices.** The two rows at `d` are functions of the system on the
earlier points. If the earlier rows depend on a parameter in a measurable way, then so do the two
rows at `d`. -/
theorem exists_measurable_isTwoRows (d : X) :
    ∃ S : (X → ℕ → Set X) → Bool → ℕ → Set X,
      (∀ N, IsSystem N → (∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) →
        IsTwoRows P lev N d (S N)) ∧
      ∀ {Ω : Type u} [MeasurableSpace Ω] (N : Ω → X → ℕ → Set X),
        (∀ a < d, ∀ n y, Measurable fun ω ↦ y ∈ N ω a n) →
          ∀ i n y, Measurable fun ω ↦ y ∈ S (N ω) i n := by
  obtain ⟨S, hS, hSm⟩ := hT.exists_measurable_isTreeStage d
  by_cases hd : IsSuccLimit (lev d)
  · exact ⟨fun N _ ↦ S N, fun N hN h ↦ ⟨fun _ ↦ hS N hN h, fun h ↦ (h hd).elim⟩,
      fun N hN _ ↦ hSm N hN⟩
  rcases (Iio d).eq_empty_or_nonempty with he | hne
  · exact ⟨fun N _ ↦ S N, fun N hN h ↦ ⟨fun _ ↦ hS N hN h, fun _ B hBd hB ↦
      (hB (finite_empty.subset (he ▸ hBd))).elim⟩, fun N hN _ ↦ hSm N hN⟩
  obtain ⟨x, hx⟩ := (hT.countable_Iio d).exists_eq_range hne
  refine ⟨fun N i ↦ bif i then S N else coRow N (fun j ↦ (x j, 0)) (S N) d,
    fun N hN h ↦ hT.isTwoRows_coRow hN h hd (hS N hN h) hx.symm, fun N hN i n y ↦ ?_⟩
  cases i with
  | true => exact hSm N hN n y
  | false =>
    exact measurable_const.or (measurable_const.and ((hSm N hN 0 y).not.and
      (.forall fun i ↦ .forall fun _ ↦ (hN _ (hx ▸ mem_range_self i : x i ∈ Iio d) 0 y).not)))

/-- **Systems given by a function to `Bool` in a measurable way.** Each function `g` from the points
to `Bool` gives a system which satisfies the requirements at each node. The row at `d` depends only
on the values of `g` up to `d`, and it is a measurable function of `g`. If `d` is not of limit
level, then each infinite set of earlier points accumulates below `d` or, for one of the two
possible values of `g d`, at `d`. -/
theorem exists_measurable_isSystem_bool :
    ∃ N : (X → Bool) → X → ℕ → Set X, (∀ g, IsSystem (N g)) ∧
      (∀ g d, IsTreeStage P lev (fun _ ↦ ∅) (N g) d (N g d)) ∧
      (∀ g g' d, (∀ x ≤ d, g x = g' x) → N g d = N g' d) ∧
      (∀ g d, ¬ IsSuccLimit (lev d) → ∀ B ⊆ Iio d, B.Infinite →
        (∃ x < d, ∀ n, (N g x n ∩ B).Infinite) ∨
          ∃ i, ∀ n, (N (Function.update g d i) d n ∩ B).Infinite) ∧
      ∀ d n y, Measurable fun g ↦ y ∈ N g d n := by
  choose S hS hSm using hT.exists_measurable_isTwoRows
  obtain ⟨N, h₁, h₂, h₃, h₄, h₅⟩ := exists_isSystem_bool_of_step S hS
  refine ⟨N, h₁, h₂, h₃, h₄, fun d ↦ ?_⟩
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    intro n y
    have h (i : Bool) := hSm d
      (fun g x n ↦ {y | y ∈ N g x n ∧ x < d ∨ y = x ∧ ¬ x < d})
      (fun a ha n y ↦ ((ih a ha n y).and measurable_const).or measurable_const) i n y
    have he : (fun g ↦ y ∈ N g d n) = fun g ↦ ∃ i, g d = i ∧
        y ∈ S d (fun x n ↦ {y | y ∈ N g x n ∧ x < d ∨ y = x ∧ ¬ x < d}) i n := by
      funext g
      rw [h₅ g d]
      simp
    rw [he]
    exact .exists fun i ↦ (measurable_eq (measurable_pi_apply d) i).and (h i)

end TopologyByExample.NeighbourhoodSystem.IsLevelTree
