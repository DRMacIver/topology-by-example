/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01

/-!
# A fixed-point-free map from a shortest cycle of minimal points

Let `P` be a finite partial order in which every point lies above at most two minimal points.
Call two distinct minimal points adjacent when some point lies above both. Suppose these
adjacencies contain a cycle `c 0, c 1, …, c (k - 1), c k = c 0` with `3 ≤ k`, and let `e j` be a
point above `c j` and `c (j + 1)`. The `2k` points `c j`, `e j` form a crown.

Let `d₀` and `d₁` be the graph distances to `c 0` and `c 1`. Each point `x` of `P` lies above one
minimal point `m` (doubled distances `2 d₀ m`, `2 d₁ m`) or two minimal points `m ≠ n`
(doubled distances `2 min (d₀ m) (d₀ n) + 1` and likewise for `d₁`). From these two numbers we
read off a position on the crown: its distance `δ` from the midpoint `e 0` of the edge from
`c 0` to `c 1`, on the side of the nearer of `c 0` and `c 1`; positions at distance at least
`k` all go to the antipode of `e 0`. When the cycle is a shortest one, this is a monotone
retraction onto the crown, and following it by the rotation of the crown by one step gives a
monotone self-map of `P` with no fixed point.

The graph-theoretic input is abstracted into hypotheses on `d₀` and `d₁`: they change by at
most one along adjacencies and differ by at most one, the values on the cycle are the cyclic
distances, and two inequalities record that no cycle through the edge from `c 0` to `c 1` is
shorter than `k`.

## Main results

* `TopologyByExample.FinitePoset.CrownRetraction.not_orderFixedPointProperty_of_crown`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

namespace CrownRetraction

/-- The position on the crown of `2k` points (minimal points at even positions) of a point with
doubled distances `D₀` and `D₁` to `c 0` and `c 1`. -/
def pos (k D₀ D₁ : ℕ) : ℤ :=
  if k ≤ 1 + min D₀ D₁ then 1 + k
  else if D₀ = D₁ then 1
  else if D₁ < D₀ then 1 + (1 + min D₀ D₁ : ℕ) else 1 - (1 + min D₀ D₁ : ℕ)

/-- Two crown positions are equal, or the first is even and the second is adjacent to it,
modulo `2k`. -/
def CrownRel (k : ℕ) (a b : ℤ) : Prop :=
  b - a = 0 ∨ b - a = 2 * k ∨ b - a = -(2 * k) ∨
    (a % 2 = 0 ∧ (b - a = 1 ∨ b - a = -1 ∨ b - a = 1 - 2 * k ∨ b - a = 2 * k - 1))

theorem pos_bounds {k D₀ D₁ : ℕ} (hk : 3 ≤ k) :
    2 - (k : ℤ) ≤ pos k D₀ D₁ ∧ pos k D₀ D₁ ≤ 1 + k := by
  unfold pos
  split_ifs <;> omega

/-- The key arithmetic: a point above the single minimal point `m` lies below a point above `m`
and `n`; the positions are related. Here `a₀, a₁` are the distances of `m` and `b₀, b₁` those
of `n`. -/
theorem crownRel_vertex_edge {k a₀ a₁ b₀ b₁ : ℕ} (hk : 3 ≤ k)
    (hL₀ : b₀ ≤ a₀ + 1) (hL₀' : a₀ ≤ b₀ + 1) (hL₁ : b₁ ≤ a₁ + 1) (hL₁' : a₁ ≤ b₁ + 1)
    (hAa : a₀ ≤ a₁ + 1) (hAa' : a₁ ≤ a₀ + 1) (hAb : b₀ ≤ b₁ + 1) (hAb' : b₁ ≤ b₀ + 1)
    (hGa : a₀ = a₁ → k ≤ 2 * a₀ + 1) (hGb : b₀ = b₁ → k ≤ 2 * b₀ + 1)
    (hGab : a₀ = b₁ → b₀ = a₀ + 1 → a₁ = a₀ + 1 → 1 ≤ a₀ → k ≤ 2 * a₀ + 2)
    (hGba : b₀ = a₁ → a₀ = b₀ + 1 → b₁ = b₀ + 1 → 1 ≤ b₀ → k ≤ 2 * b₀ + 2) :
    CrownRel k (pos k (2 * a₀) (2 * a₁)) (pos k (2 * min a₀ b₀ + 1) (2 * min a₁ b₁ + 1)) := by
  unfold pos CrownRel
  split_ifs <;> omega

/-- The position of the cycle point `c j`. -/
theorem pos_vertex {k j : ℕ} (hk : 3 ≤ k) (hj : j < k) :
    pos k (2 * min j (k - j)) (2 * if j = 0 then 1 else min (j - 1) (k + 1 - j)) = 2 * j ∨
      pos k (2 * min j (k - j)) (2 * if j = 0 then 1 else min (j - 1) (k + 1 - j)) =
        2 * j - 2 * k := by
  unfold pos
  split_ifs <;> omega

/-- The position of a point above `c j` and `c (j + 1)`; here `a₀, a₁` are the distances of
`c j` and `b₀, b₁` those of `c (j + 1)` (which is `c 0` when `j + 1 = k`). -/
theorem pos_edge {k j a₀ a₁ b₀ b₁ : ℕ} (hk : 3 ≤ k) (hj : j < k) (ha₀ : a₀ = min j (k - j))
    (ha₁ : a₁ = if j = 0 then 1 else min (j - 1) (k + 1 - j))
    (hb₀ : b₀ = if j + 1 = k then 0 else min (j + 1) (k - (j + 1)))
    (hb₁ : b₁ = if j + 1 = k then 1 else min j (k - j)) :
    pos k (2 * min a₀ b₀ + 1) (2 * min a₁ b₁ + 1) = 2 * j + 1 ∨
      pos k (2 * min a₀ b₀ + 1) (2 * min a₁ b₁ + 1) = 2 * j + 1 - 2 * k := by
  subst ha₀ ha₁ hb₀ hb₁
  unfold pos
  split_ifs <;> omega

/-- Reduction of an integer in `[-2k, 4k)` into `[0, 2k)`. -/
def red (k : ℕ) (i : ℤ) : ℤ :=
  if i < 0 then i + 2 * k else if 2 * k ≤ i then i - 2 * k else i

variable {P : Type*} [PartialOrder P]

/-- The crown point at a position: `c j` at `2j` and `e j` at `2j + 1`, modulo `2k`. -/
def crownPoint (k : ℕ) (c e : ℕ → P) (i : ℤ) : P :=
  if (red k i).toNat % 2 = 0 then c ((red k i).toNat / 2) else e ((red k i).toNat / 2)

omit [PartialOrder P] in
theorem crownPoint_of_eq {k : ℕ} {c e : ℕ → P} {i : ℤ} {R : ℕ} (h : (red k i).toNat = R) :
    crownPoint k c e i = if R % 2 = 0 then c (R / 2) else e (R / 2) := by
  rw [crownPoint, h]

/-- Related positions give comparable crown points. -/
theorem crownPoint_mono {k : ℕ} {c e : ℕ → P} (hk : 3 ≤ k)
    (hce : ∀ j, c j ≤ e j ∧ c (j + 1) ≤ e j) (hck : c k = c 0) {a b : ℤ}
    (ha : -(2 * k : ℤ) ≤ a ∧ a < 4 * k) (hb : -(2 * k : ℤ) ≤ b ∧ b < 4 * k)
    (h : CrownRel k a b) : crownPoint k c e a ≤ crownPoint k c e b := by
  unfold CrownRel at h
  obtain ⟨R, hR⟩ : ∃ R : ℕ, (red k a).toNat = R := ⟨_, rfl⟩
  obtain ⟨S, hS⟩ : ∃ S : ℕ, (red k b).toNat = S := ⟨_, rfl⟩
  have hRa : (R : ℤ) = red k a := by
    rw [← hR, Int.toNat_of_nonneg (by unfold red; split_ifs <;> omega)]
  have hSb : (S : ℤ) = red k b := by
    rw [← hS, Int.toNat_of_nonneg (by unfold red; split_ifs <;> omega)]
  unfold red at hRa hSb
  rw [crownPoint_of_eq hR, crownPoint_of_eq hS]
  have hcases : S = R ∨ (R % 2 = 0 ∧ S = R + 1) ∨ (R % 2 = 0 ∧ 2 ≤ R ∧ S + 1 = R) ∨
      (R = 0 ∧ S + 1 = 2 * k) := by
    split_ifs at hRa hSb <;> omega
  rcases hcases with rfl | ⟨hR2, rfl⟩ | ⟨hR2, hR', hSR⟩ | ⟨rfl, hSk⟩
  · exact le_rfl
  · have h1 : ¬ (R + 1) % 2 = 0 := by omega
    simp only [hR2, h1, ↓reduceIte, show (R + 1) / 2 = R / 2 by omega]
    exact (hce _).1
  · have h1 : ¬ S % 2 = 0 := by omega
    simp only [hR2, h1, ↓reduceIte, show R / 2 = S / 2 + 1 by omega]
    exact (hce _).2
  · have h1 : ¬ S % 2 = 0 := by omega
    simp only [Nat.zero_mod, h1, ↓reduceIte, Nat.zero_div]
    rw [← hck, show k = S / 2 + 1 by omega]
    exact (hce _).2

theorem crownRel_add_two {k : ℕ} {a b : ℤ} (h : CrownRel k a b) : CrownRel k (a + 2) (b + 2) := by
  unfold CrownRel at *
  omega

/-- **The crown map.** Under the stated hypotheses (see the module docstring), the finite partial
order `P` has a monotone self-map without fixed points. -/
theorem not_orderFixedPointProperty_of_crown (lo hi : P → P)
    (hlo : ∀ x, IsMin (lo x) ∧ lo x ≤ x) (hhi : ∀ x, IsMin (hi x) ∧ hi x ≤ x)
    (hS : ∀ x m, IsMin m → m ≤ x → m = lo x ∨ m = hi x)
    (k : ℕ) (hk : 3 ≤ k) (c e : ℕ → P) (hc : ∀ j, IsMin (c j))
    (hce : ∀ j, c j ≤ e j ∧ c (j + 1) ≤ e j) (hck : c k = c 0)
    (hcne : ∀ j < k, c j ≠ c (j + 1)) (d₀ d₁ : P → ℕ)
    (hL₀ : ∀ u w x, IsMin u → IsMin w → u ≤ x → w ≤ x → d₀ w ≤ d₀ u + 1)
    (hL₁ : ∀ u w x, IsMin u → IsMin w → u ≤ x → w ≤ x → d₁ w ≤ d₁ u + 1)
    (hA : ∀ u, IsMin u → d₀ u ≤ d₁ u + 1 ∧ d₁ u ≤ d₀ u + 1)
    (hG₁ : ∀ u, IsMin u → d₀ u = d₁ u → k ≤ 2 * d₀ u + 1)
    (hG₂ : ∀ u w x, IsMin u → IsMin w → u ≤ x → w ≤ x → d₀ u = d₁ w → d₀ w = d₀ u + 1 →
      d₁ u = d₀ u + 1 → 1 ≤ d₀ u → k ≤ 2 * d₀ u + 2)
    (hC₀ : ∀ j < k, d₀ (c j) = min j (k - j))
    (hC₁ : ∀ j < k, d₁ (c j) = if j = 0 then 1 else min (j - 1) (k + 1 - j)) :
    ¬ OrderFixedPointProperty P := by
  classical
  -- Doubled distances of a point.
  let D (d : P → ℕ) (x : P) : ℕ :=
    if lo x = hi x then 2 * d (lo x) else 2 * min (d (lo x)) (d (hi x)) + 1
  let p (x : P) : ℤ := pos k (D d₀ x) (D d₁ x)
  let F (x : P) : P := crownPoint k c e (p x + 2)
  have hlohi_of_eq {x y : P} (h₁ : lo x = lo y) (h₂ : hi x = hi y) : p x = p y := by
    simp only [p, D, h₁, h₂]
  have hlohi_of_swap {x y : P} (h₁ : lo x = hi y) (h₂ : hi x = lo y) : p x = p y := by
    simp only [p, D, h₁, h₂]
    by_cases h : hi y = lo y
    · simp [h]
    · simp [h, Ne.symm h, min_comm]
  have hmin_eq {m x : P} (hm : IsMin m) (hmx : m ≤ x) (hx : IsMin x) : m = x :=
    le_antisymm hmx (hx hmx)
  -- The position of a point above exactly the single minimal point `m`, and of a point above
  -- exactly `m ≠ n`.
  have hp_vertex {x m : P} (h₁ : lo x = m) (h₂ : hi x = m) :
      p x = pos k (2 * d₀ m) (2 * d₁ m) := by
    simp [p, D, h₁, h₂]
  have hp_edge {x m n : P} (hmn : m ≠ n) (h₁ : lo x = m) (h₂ : hi x = n) :
      p x = pos k (2 * min (d₀ m) (d₀ n) + 1) (2 * min (d₁ m) (d₁ n) + 1) := by
    simp [p, D, h₁, h₂, hmn]
  have hbound (x : P) : -(2 * k : ℤ) ≤ p x + 2 ∧ p x + 2 < 4 * k := by
    have := pos_bounds (D₀ := D d₀ x) (D₁ := D d₁ x) hk
    simp only [p]
    constructor <;> omega
  have hmono : Monotone F := by
    intro x y hxy
    refine crownPoint_mono hk hce hck (hbound x) (hbound y) (crownRel_add_two ?_)
    have hlx := hS y (lo x) (hlo x).1 ((hlo x).2.trans hxy)
    have hhx := hS y (hi x) (hhi x).1 ((hhi x).2.trans hxy)
    -- If `x` lies above two distinct minimal points, they are those of `y`.
    by_cases hx : lo x = hi x
    · by_cases hy : lo y = hi y
      · have h1 : lo x = lo y := by rcases hlx with h | h <;> [exact h; exact h.trans hy.symm]
        rw [hlohi_of_eq h1 (hx.symm.trans (h1.trans hy))]
        exact Or.inl (sub_self _)
      -- `x` is above `m` alone and `y` above `m` and `n`.
      have key {m n : P} (hm : lo x = m) (hmn : m ≠ n) (hmy : m ≤ y) (hny : n ≤ y)
          (hmmin : IsMin m) (hnmin : IsMin n)
          (hy' : p y = pos k (2 * min (d₀ m) (d₀ n) + 1) (2 * min (d₁ m) (d₁ n) + 1)) :
          CrownRel k (p x) (p y) := by
        rw [hp_vertex hm (hx ▸ hm), hy']
        have := hA m hmmin
        have := hA n hnmin
        exact crownRel_vertex_edge hk (hL₀ m n y hmmin hnmin hmy hny)
          (hL₀ n m y hnmin hmmin hny hmy) (hL₁ m n y hmmin hnmin hmy hny)
          (hL₁ n m y hnmin hmmin hny hmy) (hA m hmmin).1 (hA m hmmin).2 (hA n hnmin).1
          (hA n hnmin).2 (hG₁ m hmmin) (hG₁ n hnmin)
          (hG₂ m n y hmmin hnmin hmy hny) (hG₂ n m y hnmin hmmin hny hmy)
      rcases hlx with h | h
      · exact key h (h ▸ hy) ((hlo y).2) ((hhi y).2) (h ▸ (hlo x).1) (hhi y).1
          (hp_edge (h ▸ hy) rfl rfl)
      · refine key h (fun h' ↦ hy (h'.symm)) ((hhi y).2) ((hlo y).2) (h ▸ (hlo x).1) (hlo y).1 ?_
        rw [hp_edge hy rfl rfl, min_comm (d₀ (lo y)), min_comm (d₁ (lo y))]
    · -- `x` is above two distinct minimal points; so is `y`, and they are the same.
      rcases hlx with h1 | h1 <;> rcases hhx with h2 | h2
      · exact absurd (h1.trans h2.symm) hx
      · rw [hlohi_of_eq h1 h2]
        exact Or.inl (sub_self _)
      · rw [hlohi_of_swap h1 h2]
        exact Or.inl (sub_self _)
      · exact absurd (h1.trans h2.symm) hx
  refine not_orderFixedPointProperty_of_map F hmono fun x hx ↦ ?_
  -- A fixed point would be a crown point whose position is two less than itself.
  have hb := hbound x
  obtain ⟨R, hR⟩ : ∃ R : ℕ, (red k (p x + 2)).toNat = R := ⟨_, rfl⟩
  have hRr : (R : ℤ) = red k (p x + 2) := by
    rw [← hR, Int.toNat_of_nonneg (by unfold red; split_ifs <;> omega)]
  have hRr' : 0 ≤ (R : ℤ) ∧ (R : ℤ) < 2 * k ∧ ((R : ℤ) = p x + 2 ∨ (R : ℤ) = p x + 2 + 2 * k ∨
      (R : ℤ) = p x + 2 - 2 * k) := by
    rw [hRr]
    unfold red
    split_ifs <;> omega
  clear hRr
  simp only [F, crownPoint_of_eq hR] at hx
  have hRk : R / 2 < k := by omega
  split_ifs at hx with hpar
  · -- `x = c j` with `R = 2j`.
    set j := R / 2 with hj
    have hxmin : IsMin x := hx ▸ hc j
    have h1 : lo x = x := le_antisymm (hlo x).2 (hxmin (hlo x).2)
    have h2 : hi x = x := le_antisymm (hhi x).2 (hxmin (hhi x).2)
    have hpx := hp_vertex h1 h2
    rw [show d₀ x = _ from hx ▸ hC₀ j hRk, show d₁ x = _ from hx ▸ hC₁ j hRk] at hpx
    rcases pos_vertex hk hRk with h | h <;> rw [← hpx] at h <;> omega
  · -- `x = e j` with `R = 2j + 1`.
    set j := R / 2 with hj
    set j' := if j + 1 = k then 0 else j + 1 with hj'
    have hj'k : j' < k := by simp only [hj']; split_ifs <;> omega
    have hcj' : c (j + 1) = c j' := by
      simp only [hj']
      split_ifs with h
      · rw [h, hck]
      · rfl
    have hne : c j ≠ c j' := hcj' ▸ hcne j hRk
    have hcx : c j ≤ x := hx ▸ (hce j).1
    have hcx' : c j' ≤ x := hx ▸ hcj' ▸ (hce j).2
    have hpx : p x = pos k (2 * min (d₀ (c j)) (d₀ (c j')) + 1)
        (2 * min (d₁ (c j)) (d₁ (c j')) + 1) := by
      rcases hS x (c j) (hc j) hcx with h1 | h1 <;>
        rcases hS x (c j') (hc j') hcx' with h2 | h2
      · exact absurd (h1.trans h2.symm) hne
      · exact hp_edge hne h1.symm h2.symm
      · rw [hp_edge (fun h ↦ hne h.symm) h2.symm h1.symm, min_comm (d₀ (c j')),
          min_comm (d₁ (c j'))]
      · exact absurd (h1.trans h2.symm) hne
    have hj'v : (j + 1 = k ∧ j' = 0) ∨ (j + 1 ≠ k ∧ j' = j + 1) := by
      by_cases h : j + 1 = k
      · exact Or.inl ⟨h, by simp [hj', h]⟩
      · exact Or.inr ⟨h, by simp [hj', h]⟩
    have hb₀ : d₀ (c j') = if j + 1 = k then 0 else min (j + 1) (k - (j + 1)) := by
      rw [hC₀ j' hj'k]
      rcases hj'v with ⟨h, h'⟩ | ⟨h, h'⟩ <;> simp [h, h']
    have hb₁ : d₁ (c j') = if j + 1 = k then 1 else min j (k - j) := by
      rw [hC₁ j' hj'k]
      rcases hj'v with ⟨h, h'⟩ | ⟨h, h'⟩
      · simp [h, h']
      · simp only [h, h', Nat.add_one_ne_zero, ↓reduceIte]
        omega
    rcases pos_edge hk hRk (hC₀ j hRk) (hC₁ j hRk) hb₀ hb₁ with h | h <;> rw [← hpx] at h <;>
      omega

end CrownRetraction

end TopologyByExample.FinitePoset
