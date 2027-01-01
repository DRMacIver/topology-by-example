/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Stable
public import TopologyByExample.Theorems.AlphaTiming.Fubini

/-!
# Stability under Fubini sums with arbitrary outer ideal

A row can concentrate on one fibre or escape all the first n fibres.
Every fixed fibre receives only finitely many points of the second kind.
Use stability in the inner ideal for all the remaining contributions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

variable {I : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

/-- Thin a row to concentrate on a single label or avoid all small labels. -/
theorem concentrate {X : Type*} (p : X → ℕ) (A : Set X) (ha : A.Infinite) (n : ℕ) :
    ∃ i, ∃ B ⊆ A, B.Infinite ∧ ∀ x ∈ B, p x = i ∨ n ≤ p x := by
  by_cases h : (labels p A).Nonempty
  · obtain ⟨i, hi⟩ := h
    exact ⟨i, {x ∈ A | p x = i}, fun _ hz ↦ hz.1, hi, fun _ hz ↦ .inl hz.2⟩
  have hf := (finite_Iio n).biUnion fun i _ ↦
    show {x ∈ A | p x = i}.Finite from not_infinite.mp fun hi ↦ h ⟨i, hi⟩
  refine ⟨0, _, sdiff_subset, ha.sdiff hf, fun x hx ↦ .inr ?_⟩
  exact le_of_not_gt fun h ↦ hx.2 (mem_iUnion₂.mpr ⟨p x, h, hx.1, rfl⟩)

/-- No stability assumption is needed on the outer ideal. -/
theorem stable_fubini_sum (hi : Law I) (hk : ∀ i, Law (K i))
    (h : ∀ i, StableSelectors (K i)) :
    StableSelectors {S | {i | {j | Nat.pair i j ∈ S} ∉ K i} ∈ I} := by
  intro s hs
  choose p t ht hf he using fun n ↦ concentrate index (s n) (hs n) n
  let q (k : ℕ) := k.unpair.2
  choose g u hu hu' hg using fun i ↦ (h i).labels (hk i) q t hf
  let r n := Nat.pair (p n) (g (p n) n)
  refine ⟨r, fun n ↦ u (p n) n, fun n ↦ (hu _ _).trans (ht n), fun n ↦ hu' _ _,
    fun a H ha hr ↦ hi.lower ?_ hr⟩
  intro i hm hk'
  let E := {n ∈ H | p n = i}
  have hg' : g i '' E ∈ K i := by
    refine (hk i).lower ?_ hk'
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨n, hn.1, by simp only [r, hn.2]⟩
  have hu'' (n) (hn : n ∈ E) : a n ∈ u i n := hn.2 ▸ ha n hn.1
  apply hm
  refine (hk i).lower ?_ ((hk i).union (hg i a E hu'' hg')
    ((hk i).finite ((finite_Iic i).image (q ∘ a))))
  rintro j ⟨n, hn, hnj⟩
  have h₁ : index (a n) = i := by rw [index, hnj, Nat.unpair_pair]
  have h₂ : (q ∘ a) n = j := by simp only [comp_apply, q, hnj, Nat.unpair_pair]
  rcases he n _ (hu _ _ (ha n hn)) with he' | hle
  · exact .inl ⟨n, ⟨hn, he'.symm.trans h₁⟩, h₂⟩
  exact .inr ⟨n, hle.trans_eq h₁, h₂⟩

/-- Every ideal followed by a factor of Fin is stable under thinning. -/
theorem stable_fubini (hi : Law I) : StableSelectors (fubini I) := by
  have he : fubini I = {S | {i | {j | Nat.pair i j ∈ S} ∉ fin} ∈ I} :=
    Set.ext fun _ ↦ mem_fubini
  rw [he]
  exact stable_fubini_sum hi (K := fun _ ↦ fin) (fun _ ↦ law_fin) (fun _ ↦ stable_fin)

end TopologyByExample.Alpha.Timing
