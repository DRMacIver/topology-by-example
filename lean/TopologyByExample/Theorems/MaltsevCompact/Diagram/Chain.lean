/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Trail
public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Fork

/-!
# The chain alternative for connected finite diagrams

A connected diagram whose determinant has absolute value greater than
four has no multiple edges or three-way branches. Its longest path
from a vertex of degree at most one therefore contains every vertex
and gives the chain numbering.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

/-- An entry of the usual matrix of type A. -/
def chain (i j : ℕ) : ℝ :=
  if i = j then 2 else if i + 1 = j ∨ j + 1 = i then -1 else 0

/-- Absence of vertices of degree at least three. -/
def Narrow := ∀ i j k l, ¬ D.Fork i j k l

variable {D} {s : I} {p : ℕ → I} {n : ℕ}

theorem Trail.neighbours (h : D.Trail s p n) (hs : D.End s) (hn : D.Narrow)
    {i : ℕ} (hi : i < n) {y : I} (hy : D.Edge (p i) y) :
    y = p (i + 1) ∨ (0 < i ∧ y = p (i - 1)) := by
  by_cases he : i = 0
  · subst i
    rw [← h.start] at hs
    exact Or.inl (hs _ _ hy (h.step 0 hi))
  by_cases h₁ : y = p (i + 1)
  · exact Or.inl h₁
  by_cases h₂ : y = p (i - 1)
  · exact Or.inr ⟨by omega, h₂⟩
  have ht : D.Edge (p i) (p (i - 1)) := by
    simpa only [Nat.sub_add_cancel (show 1 ≤ i by omega)] using (h.step (i - 1) (by omega)).symm
  have hd : p (i + 1) ≠ p (i - 1) := fun e ↦
    absurd (h.simple _ (by omega) _ (by omega) e) (by omega)
  exact (hn _ _ _ _ ⟨hy, h.step _ hi, ht, h₁, h₂, hd⟩).elim

theorem Trail.numbers (h : D.Trail s p n) (hs : D.End s) (hn : D.Narrow) (hc : D.Joined)
    (hl : ∀ y, D.Edge (p n) y → ∃ i ≤ n, p i = y) :
    Bijective (fun i : Fin (n + 1) ↦ p i.val) := by
  refine ⟨fun a b he ↦ Fin.ext (h.simple _ (by omega) _ (by omega) he), fun y ↦ ?_⟩
  by_contra hy
  let A := {z | ∃ i ≤ n, p i = z}
  have h₁ : A.Nonempty := ⟨p 0, 0, Nat.zero_le _, rfl⟩
  have h₂ : Aᶜ.Nonempty := by
    refine ⟨y,?_⟩
    rintro ⟨i, hi, e⟩
    exact hy ⟨⟨i, by omega⟩, e⟩
  obtain ⟨_,⟨i, hi, rfl⟩, z, hz, he⟩ := hc A h₁ h₂
  apply hz
  rcases hi.eq_or_lt with rfl | hi
  · exact hl z he
  rcases h.neighbours hs hn hi he with e | ⟨_, e⟩
  · exact ⟨i + 1, hi, e.symm⟩
  · exact ⟨i - 1, by omega, e.symm⟩

theorem Trail.adjacent (h : D.Trail s p n) (hs : D.End s) (hn : D.Narrow)
    {i j : ℕ} (hj : j ≤ n) (hij : i < j) (he : D.Edge (p i) (p j)) : i + 1 = j := by
  rcases h.neighbours hs hn (by omega : i < n) he with e | ⟨_, e⟩
  · exact (h.simple _ hj _ (by omega) e).symm
  · have := h.simple _ hj _ (by omega) e
    omega

theorem Trail.form (h : D.Trail s p n) (hs : D.End s) (hn : D.Narrow)
    (hu : ∀ i j, D.Edge i j → D.C i j = -1) {i j : ℕ} (hi : i ≤ n) (hj : j ≤ n) :
    D.C (p i) (p j) = chain i j := by
  unfold chain
  split
  · next e => rw [e, D.diag]
  · next hne =>
    split
    · next he =>
      apply hu
      rcases he with he | he
      · subst j
        exact h.step i (by omega)
      · subst i
        exact (h.step j (by omega)).symm
    · next he =>
      refine zero_of_not_edge (fun e ↦ hne (h.simple _ hi _ hj e)) (fun e ↦ he ?_)
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · exact Or.inl (h.adjacent hs hn hj hlt e)
      · exact Or.inr (h.adjacent hs hn hi hlt e.symm)

/-- The chain alternative without classification of the remaining diagrams. -/
theorem Joined.chain_or_small [Nonempty I] [DecidableEq I] (hc : D.Joined) :
    |D.C.det| ≤ 4 ∨
      ∃ (m : ℕ) (f : Fin m ≃ I), ∀ i j, D.C (f i) (f j) = chain i.val j.val := by
  by_cases he : |D.C.det| ≤ 4
  · exact Or.inl he
  have hn : D.Narrow := fun _ _ _ _ h ↦ he (hc.fork h)
  have hu : ∀ i j, D.Edge i j → D.C i j = -1 :=
    fun _ _ h ↦ Classical.byContradiction fun hm ↦ he (hc.multiple h hm)
  obtain ⟨s, hs⟩ := D.exists_end
  obtain ⟨n, p, h, hl⟩ := D.longest s
  exact Or.inr ⟨n + 1, Equiv.ofBijective _ (h.numbers hs hn hc hl),
    fun i j ↦ h.form hs hn hu (by omega) (by omega)⟩

end TopologyByExample.MaltsevCompact.Diagram
