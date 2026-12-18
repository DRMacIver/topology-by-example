/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.LeafBundle003
public import TopologyByExample.Operators.TwoPoleTransfers

/-!
# Finite cardinal functions of the two-pole extension

Adjoining two poles below a nonempty finite T₀ space preserves its isolated
points and replaces its closed points by the two poles. Every antichain lies
entirely in the original space or entirely in the pair of poles.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology
open Cardinal hiding univ
open TopologyByExample.TwoPoleExtension

namespace TopologyByExample.Cardinals.Unfloored

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem poles_card : #(range (pole : Bool → TwoPoleExtension X)) = 2 := by
  rw [mk_range_eq _ (fun _ _ h ↦ pole.inj h), mk_bool]

private theorem isolated [Nonempty X] :
    {z : TwoPoleExtension X | IsOpen ({z} : Set (TwoPoleExtension X))} =
      base '' {x : X | IsOpen ({x} : Set X)} := by
  ext z
  constructor
  · intro hz
    cases z with
    | base x =>
      refine ⟨x, ?_, rfl⟩
      change IsOpen ({x} : Set X)
      have heq : base ⁻¹' ({base x} : Set (TwoPoleExtension X)) = {x} := by ext; simp
      rw [← heq]
      exact hz.1
    | pole b =>
      obtain ⟨x⟩ := ‹Nonempty X›
      have hx : base x ∈ ({pole b} : Set (TwoPoleExtension X)) := hz.2 b rfl x
      simp at hx
  rintro ⟨x, hx, rfl⟩
  simpa using openEmbedding.isOpenMap {x} hx

/-- On a nonempty finite T₀ space, adjoining the two poles preserves density,
makes the Lindelöf degree and extent two, and raises the spread to at least two. -/
theorem Profile.twoPole [Finite X] [T0Space X] [Nonempty X] {n w d l s e : ℕ}
    (h : Profile X n w d l s e) : Profile (TwoPoleExtension X) (n + 2) (n + 2) d 2 (max s 2) 2 := by
  have : Finite (TwoPoleExtension X) := TwoPoleExtension.finite_iff.mpr inferInstance
  have : T0Space (TwoPoleExtension X) := t0Space_iff.mpr inferInstance
  have hn : #(TwoPoleExtension X) = (↑(n + 2 : ℕ) : Cardinal) := by
    rw [mk_congr (equivSumBool X), ← Cardinal.add_def, mk_bool, h.size]
    simp
  have he : Unfloored.extent (TwoPoleExtension X) = 2 := by
    have heq : {z : TwoPoleExtension X | IsClosed ({z} : Set (TwoPoleExtension X))} =
        range pole := by
      ext z
      simp only [mem_ofPred_eq, isClosed_singleton_iff, mem_range, eq_comm]
    rw [extent_eq_mk_closed, heq, poles_card]
  have hl := (extent_eq_lindelofDegree (TwoPoleExtension X)).symm.trans he
  refine profile hn ((weight_eq_mk _).trans hn) ?_ (by simpa using hl) ?_ (by simpa using he)
  · rw [density_eq_mk_isolated, isolated, mk_image_eq openEmbedding.injective,
      ← density_eq_mk_isolated, h.density]
  have mono : Monotone (fun i : ℕ ↦ (i : Cardinal.{0})) := by
    intro i j hij
    simpa using hij
  rw [mono.map_max, Nat.cast_ofNat, ← h.spread]
  apply le_antisymm
  · refine (spread_le_iff _).mpr fun D hd ↦ ?_
    by_cases hb : ∃ x : X, base x ∈ D
    · obtain ⟨x, hx⟩ := hb
      have hs : D ⊆ range base := by
        rintro (y | b) hy
        · exact mem_range_self y
        have hsp : base x ⤳ pole b :=
          specializes_iff_forall_open.mpr fun _ hu hp ↦ hu.2 b hp x
        have hne : base x ≠ pole b := by simp
        exact (hne (hd.eq_of_specializes hsp hx hy)).elim
      have hpre := hd.preimage openEmbedding.continuous.continuousOn openEmbedding.injective
      have hcard := mk_le_spread X hpre
      rw [← mk_image_eq openEmbedding.injective, image_preimage_eq_of_subset hs] at hcard
      exact hcard.trans (le_max_left _ _)
    have hs : D ⊆ range pole := by
      rintro (x | b) hx
      · exact (hb ⟨x, hx⟩).elim
      exact mem_range_self b
    exact (mk_le_mk_of_subset hs).trans (poles_card.le.trans (le_max_right _ _))
  · refine max_le ((spread_le_iff X).mpr fun D hd ↦ ?_)
      (hl.ge.trans (lindelofDegree_le_spread _))
    simpa only [mk_image_eq openEmbedding.injective] using
      mk_le_spread (TwoPoleExtension X) (hd.image openEmbedding.isEmbedding.isInducing)

/-- The two-pole extension of the antipodal sign quotient has fifteen points. -/
theorem SignRanks.twoPole_size : #(TwoPoleExtension SignTriples.Space) = 15 := by
  rw [mk_congr (equivSumBool _), ← Cardinal.add_def, SignRanks.antipodal_size, mk_bool]
  norm_num

/-- The four maximal points and the antichain of six edge classes survive. -/
theorem SignRanks.twoPole : Profile (TwoPoleExtension SignTriples.Space) 15 15 4 2 6 2 := by
  have := SignTriples.t0
  have := SignTriples.finite
  have := SignTriples.nonempty
  exact SignRanks.antipodal.twoPole

end TopologyByExample.Cardinals.Unfloored
