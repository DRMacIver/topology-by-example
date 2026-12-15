/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.EventualBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable box power of the reals

Pointwise domination gives neighbourhood bases of size 𝔡 by shrinking
box radii. The sequences with no zero coordinates are dense, and any
subfamily still accumulating at zero must have size at least 𝔡. This
gives matching lower bounds on tightness and π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open BoxRealPower CardinalCharacteristics Filter Metric

theorem box_cellularity : 𝔠 ≤ cellularity Space := by
  rw [← mk_real, ← mk_range_eq _ drift_boxes_injective]
  apply mk_le_cellularity
  · rintro _ ⟨r, rfl⟩
    exact ⟨isOpen_unitBox _, ⟨_, mem_unitBox _⟩⟩
  rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
  exact disjoint_drift_boxes (fun he ↦ hne (he ▸ rfl))

private def radius (k : ℕ) : ℝ := 1 / (k + 1 : ℝ)

private theorem radius_pos (k : ℕ) : 0 < radius k := by unfold radius; positivity

private theorem radius_anti : Antitone radius := by
  intro m n h
  apply one_div_le_one_div_of_le (by positivity)
  gcongr

private def around (x : Space) (f : ℕ → ℕ) : Set Space :=
  box (fun i ↦ ball (x.coord i) (radius (f i)))

private theorem around_open (x : Space) (f : ℕ → ℕ) : IsOpen (around x f) :=
  isOpen_box (fun _ ↦ isOpen_ball)

private theorem mem_around (x : Space) (f : ℕ → ℕ) : x ∈ around x f :=
  fun _ ↦ mem_ball_self (radius_pos _)

private theorem around_refines {U : Set Space} {x : Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ g : ℕ → ℕ, ∀ f, g ≤ f → around x f ⊆ U := by
  obtain ⟨_, ⟨V, hV, rfl⟩, hv, hs⟩ := BoxRealPower.basis.isOpen_iff.mp ho x hx
  choose ε hp hr using fun i ↦ Metric.mem_nhds_iff.mp ((hV i).mem_nhds (hv i))
  choose g hg using fun i ↦ exists_nat_one_div_lt (hp i)
  refine ⟨g, fun f hf y hy ↦ hs fun i ↦ hr i ?_⟩
  exact ball_subset_ball ((radius_anti (hf i)).trans (hg i).le) (hy i)

theorem box_character : character Space ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × F) := around x (fun i ↦ max p.1 (p.2.val i))
  refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨around_open _ _, mem_around _ _⟩
  · intro U ho hx
    obtain ⟨g, hg⟩ := around_refines ho hx
    obtain ⟨f, hf, hh⟩ := hd g
    obtain ⟨j, hj⟩ := eventually_atTop.mp hh
    let m := (Finset.range j).sup g
    refine ⟨_, mem_range_self (m, ⟨f, hf⟩), hg _ fun i ↦ ?_⟩
    rcases lt_or_ge i j with h | h
    · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
    exact le_max_of_le_right (hj i h)
  rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]

private def nonzeroCoords : Set Space := {x | ∀ i, x.coord i ≠ 0}

private theorem dense_nonzeroCoords : Dense nonzeroCoords := by
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨g, hg⟩ := around_refines ho hx
  have h : ∀ i, ∃ r ∈ ball (x.coord i) (radius (g i)), r ≠ 0 := by
    intro i
    by_cases he : x.coord i = 0
    · rw [he]
      have hp := radius_pos (g i)
      refine ⟨radius (g i) / 2, ?_, by positivity⟩
      rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (by positivity)]
      linarith
    exact ⟨_, mem_ball_self (radius_pos _), he⟩
  choose y hy hn using h
  exact ⟨⟨y⟩, hg _ le_rfl hy, hn⟩

private def origin : Space := ⟨fun _ ↦ 0⟩

private theorem dominates_of_mem_closure {D : Set Space} (hd : D ⊆ nonzeroCoords)
    (hx : origin ∈ closure D) : dominatingNumber ≤ #D := by
  choose g hg using fun d : D ↦ fun i ↦ exists_nat_one_div_lt (abs_pos.mpr (hd d.property i))
  refine le_trans (b := #(range g)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro f
  obtain ⟨d, hm, hD⟩ := mem_closure_iff.mp hx _ (around_open origin f) (mem_around _ _)
  refine ⟨_, mem_range_self ⟨d, hD⟩, Eventually.of_forall fun i ↦ ?_⟩
  have h : |d.coord i| < radius (f i) := by
    simpa [Real.dist_eq, origin] using mem_ball.mp (hm i)
  exact le_of_not_gt (fun he ↦ (h.trans_le (radius_anti he.le)).not_ge (hg ⟨d, hD⟩ i).le)

theorem box_tightness : dominatingNumber ≤ tightness Space := by
  obtain ⟨D, hd, hb, hx⟩ := (tightness_le_iff (aleph0_le_tightness Space)).mp le_rfl
    nonzeroCoords origin (dense_nonzeroCoords origin)
  exact (dominates_of_mem_closure hd hx).trans hb

theorem box_piCharacter : dominatingNumber ≤ piCharacter Space := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter Space)).mp le_rfl origin
  choose d hm hd using fun b : B ↦ dense_nonzeroCoords.inter_open_nonempty _
    (ho b.val b.property).1 (ho b.val b.property).2
  refine (dominates_of_mem_closure (D := range d) ?_ ?_).trans (mk_range_le.trans hb)
  · rintro _ ⟨b, rfl⟩
    exact hd b
  rw [_root_.mem_closure_iff]
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ hu hx
  exact ⟨_, hs (hm ⟨b, hB⟩), mem_range_self _⟩

assert_standard_axioms box_cellularity
assert_standard_axioms box_tightness
assert_standard_axioms box_piCharacter
assert_standard_axioms box_character

end TopologyByExample.Cardinals.Standard
