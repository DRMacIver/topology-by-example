/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinkedTracksBasic
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.TypeStar

/-!
# Dimension and cardinality of linked tracks

For branches with at most one nonisolated point the linked space has
dimension at most one and splits into four discrete pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.LinkedTracks

open Space

section Dimension

variable {τ B X : Type*} [TopologicalSpace B] (t : τ → B → X) (p : B)
  (hp : ∀ {b : B}, b ≠ p → IsOpen {b})

include hp

/-- Give each root and vertex a colour with open fibres on the branch.
Links need only the colours of the two endpoints. -/
theorem dimAtMostOne : DimAtMostOneSpace (Space t) := by
  classical
  constructor
  intro m U ho hu
  have hcov (z : Space t) : ∃ i, z ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ z)
  choose c hc using hcov
  let d (a : τ) (b : B) :=
    if vertex a b ∈ U (c (vertex a p)) then c (vertex a p) else c (vertex a b)
  have hd (a : τ) (b : B) : vertex a b ∈ U (d a b) := by
    unfold d
    split
    · assumption
    · exact hc _
  have hf (a : τ) (i : Fin m) : IsOpen {b | d a b = i} := by
    apply isOpen_iff_forall_mem_open.mpr
    intro b hb
    by_cases h : b = p
    · subst b
      have hi : c (vertex a p) = i := by simpa [d] using hb
      subst i
      refine ⟨_, ?_, (ho (c (vertex a p))).1 a, hc _⟩
      intro b hb
      change vertex a b ∈ U (c (vertex a p)) at hb
      simp [d, hb]
    · exact ⟨_, singleton_subset_iff.mpr hb, hp h, rfl⟩
  let colours : Space t → Set (Fin m)
    | root x => {c (root x)}
    | vertex a b => {d a b}
    | link a b => {c (root (t a b)), d a b}
  let V := fun i ↦ {z | i ∈ colours z}
  refine ⟨V, fun i ↦ ⟨fun a ↦ ?_, ?_⟩, fun i z hz ↦ ?_, ?_, fun z ↦ ?_⟩
  · simpa [V, preimage, colours, eq_comm] using hf a i
  · intro a b h
    exact h.elim Or.inr Or.inl
  · cases z with
    | root x => exact (show i = c (root x) from hz).symm ▸ hc _
    | vertex a b => exact (show i = d a b from hz).symm ▸ hd a b
    | link a b =>
      rcases (show i = c (root (t a b)) ∨ i = d a b from hz) with rfl | rfl
      · exact (ho _).2 a b (.inr (hc _))
      · exact (ho _).2 a b (.inl (hd a b))
  · apply eq_univ_of_forall
    intro z
    apply mem_iUnion.mpr
    cases z with
    | root x => exact ⟨_, rfl⟩
    | vertex a b => exact ⟨_, rfl⟩
    | link a b => exact ⟨_, Or.inl rfl⟩
  · change (colours z).ncard ≤ 1 + 1
    cases z with
    | root x => simp [colours]
    | vertex a b => simp [colours]
    | link a b =>
      refine (ncard_insert_le _ _).trans ?_
      rw [ncard_singleton]

/-- Roots, links, vertices at the distinguished point and all remaining
vertices form four discrete pieces. -/
theorem countableDimensional : CountableDimensionalSpace (Space t) := by
  classical
  let d : Space t → Option (Option Bool)
    | root _ => none
    | link _ _ => some none
    | vertex _ b => some (some (decide (b = p)))
  apply CountableDimensionalSpace.of_discrete_pieces d
  intro z
  cases z with
  | root x =>
    refine ⟨_, isOpen_star t x, .inl rfl, ?_⟩
    rintro y (rfl | ⟨a, b, _, rfl⟩) hy
    · rfl
    · cases hy
  | link a b => exact ⟨_, isOpen_link t a b, rfl, fun _ h _ ↦ h⟩
  | vertex a b =>
    by_cases h : b = p
    · subst b
      refine ⟨_, isOpen_patch t a isOpen_univ, .inl ⟨p, trivial, rfl⟩, ?_⟩
      rintro y (⟨b, _, rfl⟩ | ⟨b, _, rfl⟩) hy
      · exact congrArg (vertex a) (by simpa [d] using hy)
      · cases hy
    · refine ⟨_, isOpen_patch t a (hp h), .inl ⟨b, rfl, rfl⟩, ?_⟩
      rintro y (⟨_, rfl, rfl⟩ | ⟨_, rfl, rfl⟩) hy
      · rfl
      · cases hy

end Dimension

/-- Any infinite cardinal bounding the three parameter sets also
bounds the linked space. -/
theorem cardinality {τ B X : Type} (t : τ → B → X) {κ : Cardinal}
    (hκ : ℵ₀ ≤ κ) (hx : #X ≤ κ) (ht : #τ ≤ κ) (hb : #B ≤ κ) : #(Space t) ≤ κ := by
  have hp : #(τ × B) ≤ κ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ht hb).trans_eq (mul_eq_self hκ)
  let f : X ⊕ (τ × B) ⊕ (τ × B) → Space t
    | .inl x => root x
    | .inr (.inl (a, b)) => vertex a b
    | .inr (.inr (a, b)) => link a b
  have hf : Function.Surjective f := by
    intro z
    cases z with
    | root x => exact ⟨.inl x, rfl⟩
    | vertex a b => exact ⟨.inr (.inl (a, b)), rfl⟩
    | link a b => exact ⟨.inr (.inr (a, b)), rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  simp only [mk_sum, lift_id]
  exact (add_le_add hx ((add_le_add hp hp).trans_eq (add_eq_self hκ))).trans_eq
    (add_eq_self hκ)

end TopologyByExample.LinkedTracks
