/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerPairCover
public import TopologyByExample.Spaces.RayPowerPairEscape
public import TopologyByExample.Spaces.RayPowerCompact

/-!
# The Lindelöf criterion for arbitrary closed-ray powers

Except for compact powers, a Lindelöf power must have countably
many factors, and the alphabet must be countably coinitial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Function

variable {I J A : Type} [LinearOrder A] [Nonempty A]

theorem pair_obstruction [Uncountable J] (f : J ↪ I) (e : J ↪ (ℕ → Bool))
    (h : ¬ ∃ a : A, IsBot a) (hl : LindelofSpace (Space I A)) : False := by
  have : Nonempty I := ⟨f (Classical.arbitrary J)⟩
  obtain ⟨t, ht⟩ := pair_threshold e (coinitial_of_lindelof hl)
  let P := {p : J × J // p.1 ≠ p.2}
  let U (p : P) := {x : Space I A | toUpperSet (t p.val.1 p.val.2) ≤ x (f p.val.1)} ∩
    {x : Space I A | toUpperSet (t p.val.1 p.val.2) ≤ x (f p.val.2)}
  have ho (p : P) : IsOpen (U p) := (coordinate _ _).inter (coordinate _ _)
  have hc : univ ⊆ ⋃ p, U p := by
    intro x _
    obtain ⟨i, j, hij, hi, hj⟩ := ht fun i ↦ ofUpperSet (x (f i))
    exact mem_iUnion.mpr ⟨⟨(i, j), hij⟩, hi, hj⟩
  obtain ⟨C, hC, hcov⟩ := hl.isLindelof_univ.elim_countable_subcover U ho hc
  obtain ⟨x, hx⟩ := avoid_pairs h t
    ((hC.image fun p ↦ p.val.1).union (hC.image fun p ↦ p.val.2))
  let y := extend f (fun i ↦ toUpperSet (x i)) (fun _ ↦ toUpperSet (Classical.arbitrary A))
  obtain ⟨p, hp, hi, hj⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
  simp only [mem_ofPred_eq, y, f.injective.extend_apply] at hi hj
  rcases hx _ (.inl (mem_image_of_mem _ hp)) _ (.inr (mem_image_of_mem _ hp)) p.property with
    lt | lt
  · exact lt.not_ge hi
  · exact lt.not_ge hj

theorem countable_of_lindelof (h : ¬ ∃ a : A, IsBot a)
    (hl : LindelofSpace (Space I A)) : Countable I := by
  by_contra hn
  have := not_countable_iff.mp hn
  rcases Embedding.total I (ℕ → Bool) with ⟨⟨e⟩⟩ | ⟨⟨f⟩⟩
  · exact pair_obstruction (Embedding.refl _) e h hl
  have := cantor_uncountable
  exact pair_obstruction f (Embedding.refl _) h hl

theorem lindelof_iff [Nonempty I] :
    LindelofSpace (Space I A) ↔ (∃ a : A, IsBot a) ∨ Countable I ∧ SmallCoinit A := by
  refine ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦
    ⟨countable_of_lindelof hn h, coinitial_of_lindelof h⟩, ?_⟩
  rintro (hb | ⟨hc, hl⟩)
  · let _ := compact (I := I) hb
    infer_instance
  · exact lindelof_of_coinitial hl

end TopologyByExample.RayPowers
