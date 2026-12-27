/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreOrbit
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Counting orbits by finite power types

All finite exponents occur. Equality of two different power types
propagates to the right, reducing the list to finitely many terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} {L : Set I}

theorem reduce_power [TopologicalSpace G] {n m : ℕ} (hn : n < m)
    (e : (Fin n → G) ≃ₜ (Fin m → G)) (k : ℕ) :
    ∃ i : Fin m, Nonempty ((Fin k → G) ≃ₜ (Fin i.val → G)) := by
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    rcases lt_or_ge k m with h | h
    · exact ⟨⟨k, h⟩, ⟨Homeomorph.refl _⟩⟩
    obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le h
    obtain ⟨i, ⟨f⟩⟩ := ih (n + p) (Nat.add_lt_add_right hn p)
    exact ⟨i, ⟨(((Fin.appendHomeomorph m p).symm.trans
      (e.symm.prodCongr (Homeomorph.refl _))).trans (Fin.appendHomeomorph n p)).trans f⟩⟩

variable [Infinite I]

theorem all_live_sizes [One G] (hl : L.Finite) (n : ℕ) :
    ∃ x : Mixed G L, (live x).ncard = n := by
  obtain ⟨F, _, hf, he⟩ := (infinite_univ (α := I)).exists_subset_ncard_eq n
  let x := LiveBlock.write hf (fun _ : F ↦ (1 : G)) (emptyTuple G hl)
  have hx : live x = F := by
    ext i
    change active (x.val i) = true ↔ _
    by_cases hi : i ∈ F
    · rw [show x.val i = Sum.inl 1 from LiveBlock.write_live hf _ _ hi hi]
      exact iff_of_true rfl hi
    rw [show x.val i = star from LiveBlock.write_off hf _ _ hi]
    exact iff_of_false Bool.false_ne_true hi
  exact ⟨x, hx ▸ he⟩

variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PreconnectedSpace G]

theorem countable_orbits (hl : L.Finite) : Countable (Quotient (homeoOrbitSetoid (Mixed G L))) := by
  choose x hx using all_live_sizes (G := G) hl
  rw [← countable_univ_iff]
  apply (countable_range (fun i ↦ Quotient.mk (homeoOrbitSetoid _) (x i))).mono
  intro q _
  obtain ⟨y, rfl⟩ := Quotient.exists_rep q
  refine ⟨(live y).ncard, Quotient.sound ((orbit_iff hl _ _).mpr ?_)⟩
  rw [hx]
  exact ⟨Homeomorph.refl _⟩

theorem finite_orbits_iff (hl : L.Finite) :
    FinitelyManyOrbitsSpace (Mixed G L) ↔
      ∃ n m : ℕ, n < m ∧ Nonempty ((Fin n → G) ≃ₜ (Fin m → G)) := by
  choose x hx using all_live_sizes (G := G) hl
  constructor
  · intro h
    have := h.out
    obtain ⟨i, j, hn, he⟩ := Finite.exists_ne_map_eq_of_infinite
      (fun i ↦ Quotient.mk (homeoOrbitSetoid _) (x i))
    have ht := (orbit_iff hl (x i) (x j)).mp (Quotient.exact he)
    rw [hx, hx] at ht
    rcases hn.lt_or_gt with h | h
    · exact ⟨i, j, h, ht⟩
    exact ⟨j, i, h, ht.map Homeomorph.symm⟩
  rintro ⟨n, m, hn, ⟨e⟩⟩
  constructor
  apply Finite.of_surjective (fun i : Fin m ↦ Quotient.mk (homeoOrbitSetoid _) (x i.val))
  intro q
  obtain ⟨y, rfl⟩ := Quotient.exists_rep q
  obtain ⟨i, ⟨f⟩⟩ := reduce_power hn e (live y).ncard
  refine ⟨i, Quotient.sound ((orbit_iff hl _ _).mpr ?_)⟩
  rw [hx]
  exact ⟨f.symm⟩

end TopologyByExample.WeakProduct.Switch
