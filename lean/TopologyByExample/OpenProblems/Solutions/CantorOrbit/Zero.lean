/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Euler

/-!
# A simultaneous zero from arbitrarily fine chains

For each nontrivial character, colour the vertices by the sign of its real-valued
function. At a zero, use the parity of the signs of the first nonzero coordinates
in the sphere factors belonging to the character. If there is no common zero,
compactness gives a scale at which some colour is constant on every simplex.
This contradicts the parity argument for the top chain.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {d n : ℕ}

private theorem one_add_one_mod_two : (1 : ZMod 2) + 1 = 0 := by decide

private noncomputable def nonzeroIndices (x : Sphere d) : Finset (Fin (d + 1)) :=
  Finset.univ.filter fun i ↦ x.val i ≠ 0

private theorem nonzeroIndices_nonempty (x : Sphere d) : (nonzeroIndices x).Nonempty := by
  classical
  by_contra h
  have he (i : Fin (d + 1)) : x.val i = 0 := by
    by_contra hi
    exact h ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
  have hsum := x.property
  simp [he] at hsum

private theorem nonzeroIndices_antipode (x : Sphere d) :
    nonzeroIndices (antipode x) = nonzeroIndices x := by
  classical
  ext i
  simp [nonzeroIndices, antipode]

private noncomputable def firstNonzero (x : Sphere d) : Fin (d + 1) :=
  (nonzeroIndices x).min' (nonzeroIndices_nonempty x)

private theorem firstNonzero_mem (x : Sphere d) : firstNonzero x ∈ nonzeroIndices x :=
  Finset.min'_mem _ _

private theorem firstNonzero_antipode (x : Sphere d) :
    firstNonzero (antipode x) = firstNonzero x := by
  apply le_antisymm
  · apply Finset.min'_le
    rw [nonzeroIndices_antipode]
    exact firstNonzero_mem x
  · apply Finset.min'_le
    rw [← nonzeroIndices_antipode x]
    exact firstNonzero_mem (antipode x)

private noncomputable def factorColour (x : Sphere d) : ZMod 2 :=
  if 0 < x.val (firstNonzero x) then 0 else 1

private theorem factorColour_antipode (x : Sphere d) :
    factorColour (antipode x) = factorColour x + 1 := by
  unfold factorColour
  rw [firstNonzero_antipode]
  have hm : x.val (firstNonzero x) ≠ 0 :=
    (Finset.mem_filter.mp (firstNonzero_mem x)).2
  change (if 0 < -x.val (firstNonzero x) then (0 : ZMod 2) else 1) =
    (if 0 < x.val (firstNonzero x) then (0 : ZMod 2) else 1) + 1
  rcases lt_or_gt_of_ne hm with hn | hp
  · simp [hn.not_gt, neg_pos.mpr hn, one_add_one_mod_two]
  · simp [hp, (neg_nonpos.mpr hp.le).not_gt]

private noncomputable def fallbackColour (s : Supports n) (x : Block n) : ZMod 2 :=
  ∑ i ∈ s.val, factorColour (x i)

private theorem fallbackColour_flip (s : Supports n) (j : Fin n) (x : Block n) :
    fallbackColour s (flip j x) = fallbackColour s x + if j ∈ s.val then 1 else 0 := by
  classical
  have h (i : Fin n) :
      factorColour (flip j x i) = factorColour (x i) + if i = j then 1 else 0 := by
    by_cases hi : i = j
    · subst i
      simpa [flip] using factorColour_antipode (x j)
    · simp [flip, hi]
  simp only [fallbackColour, h, Finset.sum_add_distrib, Finset.sum_ite_eq']

private noncomputable def signColour (g : Supports n → Block n → ℝ) (s : Supports n)
    (x : Block n) : ZMod 2 :=
  if g s x = 0 then fallbackColour s x else if 0 < g s x then 0 else 1

private theorem signColour_flip (g : Supports n → Block n → ℝ)
    (hg : ∀ s j x, g s (flip j x) = if j ∈ s.val then -g s x else g s x)
    (s : Supports n) (j : Fin n) (x : Block n) :
    signColour g s (flip j x) = signColour g s x + if j ∈ s.val then 1 else 0 := by
  unfold signColour
  rw [hg s j x, fallbackColour_flip]
  by_cases hj : j ∈ s.val
  · by_cases hz : g s x = 0
    · simp [hj, hz]
    · rcases lt_or_gt_of_ne hz with hn | hp
      · simp [hj, hz, hn.not_gt, neg_pos.mpr hn, one_add_one_mod_two]
      · simp [hj, hz, hp, (neg_nonpos.mpr hp.le).not_gt]
  · simp [hj]

/-- Arbitrarily fine product chains force a common zero of any continuous
equivariant family. -/
theorem commonZero_of_fine
    (fine : ∀ (n : ℕ) (ε : ℝ), 0 < ε → ∃ C : ChainSystem n,
      ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val), ∀ x ∈ l, ∀ y ∈ l, dist x y < ε) : CommonZero := by
  intro n g hg he
  by_contra! hn
  let U (p : Supports n × Bool) : Set (Block n) :=
    if p.2 then {x | 0 < g p.1 x} else {x | g p.1 x < 0}
  have ho (p : Supports n × Bool) : IsOpen (U p) := by
    unfold U
    split
    · exact isOpen_lt continuous_const (hg p.1)
    · exact isOpen_lt (hg p.1) continuous_const
  have hc : univ ⊆ ⋃ p, U p := by
    intro x _
    obtain ⟨s, hs⟩ := hn x
    rcases lt_or_gt_of_ne hs with hl | hr
    · exact mem_iUnion.mpr ⟨(s, false), hl⟩
    · exact mem_iUnion.mpr ⟨(s, true), hr⟩
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc
  obtain ⟨C, hdiam⟩ := fine n ε hε
  obtain ⟨l, hl, hr⟩ := exists_rainbow C (signColour g) (signColour_flip g he)
  obtain ⟨s, _⟩ := hn (default : Block n)
  obtain ⟨v, hv, _⟩ := hr s
  obtain ⟨p, hp⟩ := hball v (mem_univ v)
  obtain ⟨x, hx, y, hy, hxy⟩ := hr p.1
  have hux := hp (Metric.mem_ball.mpr (hdiam l hl x hx v hv))
  have huy := hp (Metric.mem_ball.mpr (hdiam l hl y hy v hv))
  apply hxy
  cases hsign : p.2
  · have hnegX : g p.1 x < 0 := by simpa [U, hsign] using hux
    have hnegY : g p.1 y < 0 := by simpa [U, hsign] using huy
    simp [signColour, hnegX.ne, hnegY.ne, hnegX.not_gt, hnegY.not_gt]
  · have hposX : 0 < g p.1 x := by simpa [U, hsign] using hux
    have hposY : 0 < g p.1 y := by simpa [U, hsign] using huy
    simp [signColour, hposX.ne', hposY.ne', hposX, hposY]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
