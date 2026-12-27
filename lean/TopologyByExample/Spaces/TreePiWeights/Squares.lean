/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.NonPPoints

/-!
# Rudin–Keisler separation of Fubini squares

Projection to a P-point from a Fubini sum either factors through one summand or can
be realised by a map from the index ultrafilter. This preserves incomparability when
forming squares of P-points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Kannan SetTheory

/-- If the limit of ultrafilters different from a P-point is that P-point, then the latter
is an image of the index ultrafilter. -/
theorem image_of_limit {p q : Ultrafilter ℕ} (hq : IsPPointUltrafilter q)
    (Q : ℕ → Ultrafilter ℕ) (hne : ∀ n, Q n ≠ q)
    (hl : ∀ A ∈ q, {n | A ∈ Q n} ∈ p) : ∃ f : ℕ → ℕ, p.map f = q := by
  have he (n : ℕ) : ∃ B ∈ q, B ∉ Q n := by
    by_contra! hh
    exact hne n (Ultrafilter.eq_of_le hh)
  choose B hb hn using he
  obtain ⟨A, ha, hs⟩ := (pPoint_iff hq.1).mp hq B hb
  have h (n : ℕ) : ∃ k : ℕ, A ∈ Q n → Q n = pure k := by
    by_cases hm : A ∈ Q n
    · have hB : (B n)ᶜ ∈ Q n := Ultrafilter.compl_mem_iff_notMem.mpr (hn n)
      obtain ⟨k, _, hk⟩ := Ultrafilter.eq_pure_of_finite_mem (f := Q n) (hs n)
        (inter_mem (show A ∈ (Q n : Filter ℕ) from hm) hB)
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun h ↦ (hm h).elim⟩
  choose f hf using h
  refine ⟨f, Ultrafilter.eq_of_le ?_⟩
  intro S hS
  change {n | f n ∈ S} ∈ (p : Filter ℕ)
  refine mem_of_superset (inter_mem (hl A ha) (hl S hS)) ?_
  rintro n ⟨hA, hS⟩
  change S ∈ Q n at hS
  rw [hf n hA] at hS
  exact hS

/-- The Fubini square, coded on the tag-zero part of the alphabet. -/
def square (p : Ultrafilter ℕ) : Ultrafilter D :=
  p.bind fun n ↦ p.map (letter n)

theorem square_mem {p : Ultrafilter ℕ} {U : Set D} :
    U ∈ square p ↔ {n | {k | letter n k ∈ U} ∈ p} ∈ p := Iff.rfl

theorem square_le_rows {p : Ultrafilter ℕ} (hp : IsFreeUltrafilter p) :
    (square p : Filter D) ≤ rows := by
  intro U hu
  obtain ⟨V, hv, hs⟩ := mem_bind.mp hu
  apply square_mem.mpr
  refine mem_of_superset (hp (by rw [Nat.cofinite_eq_atTop]; exact hv)) ?_
  intro n hn
  have hf := mem_cofinite.mp (mem_map.mp (hs n hn))
  exact hp (mem_cofinite.mpr (hf.preimage (reindex ℕ Aux).injective.injOn))

theorem square_fst (p : Ultrafilter ℕ) : (square p).map Prod.fst = p := by
  apply Ultrafilter.eq_of_le
  intro U hu
  apply square_mem.mpr
  exact mem_of_superset hu fun _ hn ↦ univ_mem' fun _ ↦ hn

/-- Taking Fubini squares of a sequence of incomparable P-points preserves incomparability. -/
theorem incomparable_squares {p : ℕ → Ultrafilter ℕ} (hp : RKIncomparable p)
    (hq : ∀ i, IsPPointUltrafilter (p i)) : RKIncomparable (square ∘ p) := by
  intro i j hij g he
  change (square (p i)).map g = square (p j) at he
  let f := Prod.fst ∘ g
  have hm : (square (p i)).map f = p j := by
    rw [show f = Prod.fst ∘ g from rfl, ← Ultrafilter.map_map, he]
    exact square_fst _
  let Q (n : ℕ) := (p i).map (f ∘ letter n)
  have hl (A : Set ℕ) (ha : A ∈ p j) : {n | A ∈ Q n} ∈ p i := by
    rw [← hm] at ha
    exact ha
  obtain ⟨a, ha⟩ := image_of_limit (p := p i) (hq j) Q (fun _ ↦ hp i j hij _) hl
  exact hp i j hij a ha

end TopologyByExample.TreePiWeights
