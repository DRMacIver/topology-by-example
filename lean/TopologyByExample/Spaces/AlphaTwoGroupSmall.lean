/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupExhaust
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Small families of thinning requirements

Use the tower recursion to refine an infinite set simultaneously
for fewer than 𝔭 thinning requirements. For each requirement the
final infinite set is almost contained in one of its solutions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.RamseyGroup

open CardinalCharacteristics

/-- The families used at a proper stage of the construction. -/
def Small {X : Type} (S : Set X) : Prop := #S < pseudoIntersectionNumber

theorem omega_lt_p : ℵ₀ < pseudoIntersectionNumber :=
  aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber

variable {X : Type} {S : Set X}

theorem Small.of_countable (h : S.Countable) : Small S :=
  h.le_aleph0.trans_lt omega_lt_p

theorem Small.insert (h : Small S) (x : X) : Small (insert x S) := by
  rw [← singleton_union]
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt omega_lt_p.le
    (Small.of_countable (countable_singleton x)) h)

theorem Small.finsets (h : Small S) : #(Finset S) < pseudoIntersectionNumber := by
  rcases finite_or_infinite S with hf | hi
  · exact mk_le_aleph0.trans_lt omega_lt_p
  rw [mk_finset_of_infinite]
  exact h

/-- Thin an arbitrary infinite set for a small family of dense
requirements, up to finitely many exceptions per requirement. -/
theorem refine_many {ι : Type} (hi : #ι < pseudoIntersectionNumber)
    {S : Set ℕ} (hs : S.Infinite) (P : ι → Set ℕ → Prop)
    (hd : ∀ i L, L ⊆ S → L.Infinite → ∃ N ⊆ L, N.Infinite ∧ P i N) :
    ∃ M ⊆ S, M.Infinite ∧ ∀ i, ∃ N, P i N ∧ (M \ N).Finite := by
  let I := (#ι).ord.ToType
  have he : #I = #ι := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let f := Nat.nth (· ∈ S)
  have hf : StrictMono f := Nat.nth_strictMono hs
  have hh (i) : f i ∈ S := Nat.nth_mem_of_infinite hs i
  let Q (i : I) (A : Set ℕ) := P (e i) (f '' A)
  have step (i : I) (A : Set ℕ) (ha : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧ Q i B := by
    obtain ⟨D, hd', hi', he'⟩ := exists_infinite_subset_infinite_sdiff ha
    obtain ⟨N, hn, hN, hp⟩ := hd (e i) (f '' D) (image_subset_iff.mpr fun j _ ↦ hh j)
      (hi'.image hf.injective.injOn)
    have hb : f ⁻¹' N ⊆ D := (preimage_mono hn).trans
      (hf.injective.preimage_image D).le
    have hq : f '' (f ⁻¹' N) = N := image_preimage_eq_of_subset (hn.trans (image_subset_range _ _))
    have hg : A \ D ⊆ A \ (f ⁻¹' N) := fun _ h ↦ ⟨h.1, fun he ↦ h.2 (hb he)⟩
    refine ⟨f ⁻¹' N, hb.trans hd', ?_, he'.mono hg, ?_⟩
    · intro h
      exact hN (hq ▸ h.image f)
    unfold Q
    rwa [hq]
  obtain ⟨Y, hy, hY⟩ := exists_pseudoIntersection_of_step
    ((he.trans_lt hi).trans_le pseudoIntersectionNumber_le_towerNumber) Q step
  refine ⟨f '' Y, image_subset_iff.mpr fun j _ ↦ hh j, hy.image hf.injective.injOn, ?_⟩
  intro i
  obtain ⟨j, rfl⟩ := e.surjective i
  obtain ⟨B, hb, h⟩ := hY j
  have hh' : (Y \ B).Finite := h
  refine ⟨_, hb, (hh'.image f).subset ?_⟩
  rintro _ ⟨⟨n, hn, rfl⟩, h'⟩
  exact ⟨n, ⟨hn, fun h ↦ h' ⟨n, h, rfl⟩⟩, rfl⟩

end TopologyByExample.Alpha.RamseyGroup
