/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SingleSupports
import all TopologyByExample.Spaces.ColouredFusion

/-!
# Preserving single selections while adding a support

A set almost disjoint from each earlier support meets each recorded
omission in only finitely many points. The remaining reserve can therefore
avoid one whole omission at a time while staying infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Coloured.Single

private theorem finite_inter {S : ℕ → Set I} {H : Set (Set I)} {B : Set I}
    (ha : Admissible S H) (hd : ∀ t ∈ H, (B ∩ t).Finite) (m : ℕ) :
    (B ∩ S m).Finite := by
  obtain ⟨F, hf, hfin⟩ := ha.small m
  refine (hfin.union (F.finite_toSet.biUnion fun t ht ↦ hd t (hf ht))).subset ?_
  rintro x ⟨hx, hm⟩
  by_cases h : x ∈ ⋃₀ (↑F : Set (Set I))
  · obtain ⟨t, ht, hxt⟩ := h
    exact Or.inr (mem_iUnion₂.mpr ⟨t, ht, hx, hxt⟩)
  exact Or.inl ⟨hm, h⟩

/-- Thin an almost disjoint set to preserve all earlier single selections. -/
theorem thin {P : Set (ℕ → Set I)} {H : Set (Set I)} {B : Set I} (hp : P.Countable)
    (hh : H.Countable) (hg : ∀ S ∈ P, Admissible S H ∧ Good S H)
    (hb : B.Infinite) (hd : ∀ t ∈ H, (B ∩ t).Finite) :
    ∃ A ⊆ B, A.Infinite ∧ ∀ S ∈ P, Good S (insert A H) := by
  classical
  let G := {F : Set (Set I) | F.Finite ∧ F ⊆ H}
  let Task := P × G × ℕ
  have : Countable P := hp.to_subtype
  have : Countable G := (countable_ofPred_finite_subset hh).to_subtype
  let T (q : Task) (A : Set I) :=
    A ⊆ B → ∃ m ≥ q.2.2, Disjoint (⋃₀ q.2.1.val ∪ A) (q.1.val m)
  have step (q : Task) (D : Finset I) (R : Set I) (hr : R.Infinite) :
      ∃ E ⊆ R, E.Infinite ∧ ∀ A ⊆ (↑D : Set I) ∪ E, T q A := by
    rcases q with ⟨⟨S, hs⟩, ⟨F, hf, hF⟩, N⟩
    obtain ⟨ha, hw⟩ := hg S hs
    obtain ⟨m, hm, hav⟩ := hw.avoid ha hf.toFinset (by simpa) D N
    rw [hf.coe_toFinset] at hav
    refine ⟨R \ (B ∩ S m), sdiff_subset, hr.sdiff (finite_inter ha hd m), ?_⟩
    refine fun A hA hsub ↦ ⟨m, hm, disjoint_left.mpr ?_⟩
    rintro x (hx | hx) hxm
    · exact disjoint_left.mp hav (Or.inl hx) hxm
    rcases hA hx with h | h
    · exact disjoint_left.mp hav (Or.inr h) hxm
    exact h.2 ⟨hsub hx, hxm⟩
  obtain ⟨A, ha, hi, hall⟩ := diagonal T step hb
  refine ⟨A, ha, hi, fun S hs F hf N ↦ ?_⟩
  let G' := (↑F : Set (Set I)) ∩ H
  have hG : G' ∈ G := ⟨F.finite_toSet.subset inter_subset_left, inter_subset_right⟩
  obtain ⟨m, hm, hw⟩ := hall (⟨S, hs⟩, ⟨G', hG⟩, N) ha
  refine ⟨m, hm, hw.mono_left ?_⟩
  rintro x ⟨U, hu, hx⟩
  rcases hf hu with rfl | h
  · exact Or.inr hx
  exact Or.inl ⟨U, ⟨hu, h⟩, hx⟩

end TopologyByExample.Coloured.Single
