/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelPPoint.Decode
import all TopologyByExample.Theorems.BorelSelectionDelta
import all TopologyByExample.Theorems.BorelSelectionBalls

/-!
# Small subspaces of δₚ spaces

For each set of at most ℵ₁ points, the P-point property lets us replace
each ultrafilter limit on those points by a lower limit along a subsequence,
up to inclusion. Apply the finite test and ball covering arguments for the
Gerlits–Nagy δ property to these points. The other points can be inserted
in each set before testing it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BorelPPoint

open Set Filter Metric SelectionPrinciples SelectionPrinciples.GerlitsNagyDelta
open Cardinal hiding univ

variable {X : Type} {p : Ultrafilter ℕ}

/-- The closure condition on each open ω-cover at the single ultrafilter `p`. -/
def DeltaAt (p : Ultrafilter ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 ∈ omegaCovers X, ∀ 𝒱 : Set (Set X), 𝒰 ⊆ 𝒱 →
    (∀ V : ℕ → Set X, (∀ n, V n ∈ 𝒱) → {x | {n | x ∈ V n} ∈ (p : Filter ℕ)} ∈ 𝒱) →
    univ ∈ 𝒱

private theorem subsequence (hp : LargePPoint p) {R : Set X} (hr : #R ≤ ℵ₁)
    (V : ℕ → Set X) :
    ∃ u : ℕ → ℕ, ∀ x ∈ R, {n | x ∈ V n} ∈ (p : Filter ℕ) →
      ∀ᶠ k in atTop, x ∈ V (u k) := by
  let A (x : X) := {n | x ∈ V n}
  let S := {x ∈ R | A x ∈ p}
  have hc : #(A '' S) ≤ ℵ₁ := (mk_image_le).trans ((mk_le_mk_of_subset
    (show S ⊆ R from fun _ h ↦ h.1)).trans hr)
  obtain ⟨B, hb, hs⟩ := hp.2 _ hc (by rintro _ ⟨x, hx, rfl⟩; exact hx.2)
  have hi : B.Infinite := fun h ↦ Ultrafilter.compl_notMem_iff.mpr hb
    (hp.1 (mem_cofinite.mpr (by simpa using h)))
  let e := hi.natEmbedding _
  refine ⟨fun k ↦ (e k).val, fun x hx h ↦ ?_⟩
  have hf := hs _ (mem_image_of_mem A (show x ∈ S from ⟨hx, h⟩))
  rw [← Nat.cofinite_eq_atTop]
  exact (hf.preimage (Subtype.val_injective.comp e.injective).injOn).subset
    fun k hk ↦ ⟨(e k).property, hk⟩

variable [TopologicalSpace X]

private theorem finite_tests (hp : LargePPoint p) (hx : DeltaAt p X) {R : Set X}
    (hr : #R ≤ ℵ₁) (P : ℕ → Set X → Prop) (he : ∀ n, P n ∅)
    (hf : ∀ n S, P n S ↔ ∀ F : Finset X, (F : Set X) ⊆ S → P n F)
    (ho : ∀ F : Finset X, ∃ U : Set X, IsOpen U ∧ (F : Set X) ⊆ U ∧ ∃ n, P n (U ∪ Rᶜ)) :
    ∃ A : ℕ → Set X, (∀ n, P n (A n)) ∧ ⋃ n, A n = univ := by
  by_cases hu : ∃ n, P n univ
  · obtain ⟨n, hn⟩ := hu
    refine ⟨fun i ↦ if i = n then univ else ∅, fun i ↦ ?_, iUnion_eq_univ_iff.mpr ?_⟩
    · by_cases hi : i = n
      · simpa [hi] using hn
      simpa [hi] using he i
    exact fun x ↦ ⟨n, by simp⟩
  let U := {V : Set X | IsOpen V ∧ ∃ n, P n (V ∪ Rᶜ)}
  have hU : U ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ fun F ↦ ?_
    · intro h
      exact hu (by simpa using h.2)
    obtain ⟨V, hv, hF, hn⟩ := ho F
    exact ⟨V, ⟨hv, hn⟩, hF⟩
  let W := {V : Set X | (∃ n, P n (V ∪ Rᶜ)) ∨ Approximated P (V ∪ Rᶜ)}
  have hw : univ ∈ W := by
    refine hx U hU W (fun _ h ↦ Or.inl h.2) fun V hv ↦ ?_
    obtain ⟨u, hu⟩ := subsequence hp hr V
    refine stable hf (fun k ↦ V (u k) ∪ Rᶜ) (fun k ↦ hv (u k)) _ fun x hx ↦ ?_
    by_cases h : x ∈ R
    · exact (hu x h (hx.resolve_right (not_not.mpr h))).mono fun _ hk ↦ .inl hk
    exact .of_forall fun _ ↦ .inr h
  apply Approximated.cover he
  simp only [W, mem_ofPred, univ_union] at hw
  exact hw.resolve_left hu

/-- For a space with the δₚ property and a P-point for families of size ℵ₁,
each real image of a subset of size at most ℵ₁ has strong measure zero. -/
theorem strongMeasureZero_image (hp : LargePPoint p) (hx : DeltaAt p X)
    {R : Set X} (hr : #R ≤ ℵ₁) {f : X → ℝ} (hf : Continuous f) :
    StrongMeasureZero (f '' R) := by
  intro ε hε
  have H (n : ℕ) : ∃ r : ℝ, 0 < r ∧ ∀ j ≤ n, r ≤ ε (Nat.pair n j) := by
    obtain ⟨i, _, hi⟩ := Finset.exists_min_image (Finset.range (n + 1))
      (fun j ↦ ε (Nat.pair n j)) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero _))
    exact ⟨_, hε (Nat.pair n i), fun j hj ↦ hi j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩
  choose r hpos hle using H
  let P (n : ℕ) (S : Set X) := Small f n (r n) (S ∩ R)
  have he (n) : P n ∅ := by
    intro F hs _
    have : F = ∅ := Finset.coe_eq_empty.mp (subset_empty_iff.mp (hs.trans inter_subset_left))
    simp [this]
  have htest (n S) : P n S ↔ ∀ F : Finset X, (F : Set X) ⊆ S → P n F := by
    refine ⟨fun h _ hs G hg ↦ h G (hg.trans (inter_subset_inter hs Subset.rfl)), ?_⟩
    intro h F hs
    exact h F (hs.trans inter_subset_left) F (subset_inter Subset.rfl (hs.trans inter_subset_right))
  have ho (F : Finset X) :
      ∃ U : Set X, IsOpen U ∧ (F : Set X) ⊆ U ∧ ∃ n, P n (U ∪ Rᶜ) := by
    let U := ⋃ x ∈ F, f ⁻¹' ball (f x) (r F.card / 2)
    refine ⟨U, isOpen_biUnion fun _ _ ↦ isOpen_ball.preimage hf, ?_, F.card, ?_⟩
    · exact fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_ball_self (half_pos (hpos _))⟩
    intro G hg
    exact small_of_balls f F (r F.card) G
      (hg.trans fun _ h ↦ h.1.resolve_right (not_not.mpr h.2))
  obtain ⟨A, ha, hc⟩ := finite_tests hp hx hr P he htest ho
  choose c hcov using fun n ↦ Small.balls (ha n) (hpos n)
  refine ⟨fun k ↦ c (Nat.unpair k).1 (Nat.unpair k).2, ?_⟩
  rintro _ ⟨x, hxr, rfl⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hc x
  obtain ⟨j, hj, hdist⟩ := hcov n x ⟨hn, hxr⟩
  refine mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩
  simp only [Nat.unpair_pair]
  exact hdist.trans_le (hle _ _ hj)

end TopologyByExample.Forcing.BorelPPoint
