/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Cap

/-!
# Factoring a pointed walk through its two contours

Use the next fresh label on each side to lift the two legs
independently. This gives a sign-preserving first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A contour path on each side of the marked position. -/
structure Shape (t : ℤ → ℤ) (l r : ℕ) : Prop where
  /-- Genuine length of the left contour. -/
  left : Contour (Accessible.left t) l
  /-- Genuine length of the right contour. -/
  right : Contour (Accessible.right t) r

variable {p q : ℕ → ℤ} {t u : ℤ → ℤ} {l r n : ℕ}

/-- The segment between the two genuine endpoints. -/
def inside (l r : ℕ) : Set ℤ := Icc (-(l : ℤ)) r

theorem Shape.walk (h : Shape t l r) : Walk t := by
  have he : join (Accessible.left t) (Accessible.right t) = t := by
    funext i
    unfold join Accessible.left Accessible.right
    split <;> congr 1 <;> omega
  exact he ▸ h.left.toLeg.join h.right.toLeg

theorem exists_shape (hu : Walk u) {N : ℕ} (hb : ∀ i, (u i).natAbs ≤ N) :
    ∃ t l r, Shape t l r ∧ Parallel t u := by
  obtain ⟨p, l, hp, hep⟩ := exists_contour hu.left (N := N) (fun _ ↦ hb _)
  obtain ⟨q, r, hq, heq⟩ := exists_contour hu.right (N := N) (fun _ ↦ hb _)
  have hl := left_join hp.toLeg hq.toLeg
  exact ⟨join p q, l, r, ⟨hl.symm ▸ hp, by rw [right_join]; exact hq⟩,
    by unfold Parallel; rw [hl, right_join]; exact ⟨hep, heq⟩⟩

theorem Leg.exists_lift (hp : Leg p) (hq : Contour q n) (he : trace q = trace p) :
    ∃ s, Leg s ∧ (∀ i, 0 ≤ s i ∧ s i ≤ n) ∧ ∀ i, q (s i).toNat = p i := by
  let s (i) := readBack q n (seen p i) (p i)
  have hmem (i) : seen p i ∈ trace q := he.symm ▸ seen_mem_trace p i
  have hsub (i) : seen p i ⊆ seen q n := by
    obtain ⟨j, hj⟩ := hmem i
    rw [← hj]
    rcases le_total j n with h | h
    · exact seen_mono q h
    rw [hq.toStops.seen h]
  have hs : s 0 = 0 := by
    have h₀ : seen p 0 = seen q 0 := by
      ext x
      simp [seen_iff, hp.zero, hq.zero]
    unfold s
    rw [h₀, hp.zero, ← hq.zero, hq.readBack_seen hq.last (Nat.zero_le n)]
  refine ⟨fun i ↦ s i, ⟨by simp [hs], fun i ↦ ?_⟩, fun i ↦ ⟨Int.natCast_nonneg _, ?_⟩, fun i ↦ ?_⟩
  · have hh := hq.readBack_step hq.last (hmem i) (seen_mono p i.le_succ) (x := p i)
      (y := p (i + 1)) (by
      rintro _ ⟨k, hk, rfl⟩
      rcases (mem_Iic.mp hk).eq_or_lt with rfl | hk
      · exact mem_insert _ _
      exact mem_insert_of_mem _ (mem_seen (Nat.le_of_lt_succ hk))) (by have := hp.step i; omega)
    change ((s i : ℤ) - s (i + 1)).natAbs ≤ 1 at hh
    change ((s (i + 1) : ℤ) - s i).natAbs ≤ 1
    omega
  · dsimp only [s]
    exact_mod_cast readBack_le q n (seen p i) (p i)
  · simpa only [Int.toNat_natCast] using
      hq.value_readBack hq.last (hmem i) (hsub i) (seen_self p i)

/-- A walk factors through any pair of contours with matching traces. -/
theorem Shape.lift (h : Shape t l r) (hu : Walk u) (he : Parallel t u) :
    ∃ s, Walk s ∧ (∀ i, s i ∈ inside l r) ∧ ∀ i, t (s i) = u i := by
  obtain ⟨f, hf, hbf, hef⟩ := hu.left.exists_lift h.left he.1
  obtain ⟨g, hg, hbg, heg⟩ := hu.right.exists_lift h.right he.2
  have hf' : Leg (fun i ↦ -f i) :=
    ⟨by simp [hf.zero], fun i ↦ by have := hf.step i; omega⟩
  refine ⟨join (fun i ↦ -f i) g, hf'.join hg, fun i ↦ ?_, fun i ↦ ?_⟩
  · have := hbf i.natAbs
    have := hbg i.natAbs
    unfold inside join
    rw [mem_Icc]
    dsimp only
    split <;> omega
  · unfold join
    split
    · have := hbf i.natAbs
      have hh := hef i.natAbs
      unfold Accessible.left at hh
      rwa [Int.toNat_of_nonneg this.1, show -(i.natAbs : ℤ) = i by omega] at hh
    have := hbg i.natAbs
    have hh := heg i.natAbs
    unfold Accessible.right at hh
    rwa [Int.toNat_of_nonneg this.1, show (i.natAbs : ℤ) = i by omega] at hh

end TopologyByExample.Accessible
