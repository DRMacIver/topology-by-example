/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectivePoints

/-!
# Distance colourings detect selectivity

Following Mira, *ℤ-Ramsey ultrafilters, distinct distances, and selectivity*
(https://github.com/Mira-Cult/math/tree/8bc23435450aedaf8129b23060f337bc13eb6cc9/notes/set-theory/z-ramsey-ultrafilters),
we prove the natural-number and integer versions. A ternary colouring forces eventual
congruence. A second colouring then gives a member on which each positive
distance identifies its endpoints. This is an independent formalization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- Every two-colouring of distances is constant on the positive gaps of some member. -/
def IsDistanceRamsey (U : Ultrafilter ℕ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x < y → (y - x ∈ C ↔ b)

private def digit (n : ℕ) : Prop :=
  if 0 < n ∧ n % 3 = 0 then digit (n / 3) else n % 3 = 1
termination_by n
decreasing_by omega

/-- Two gaps with the same first nonzero ternary digit cannot cancel at that digit. -/
private theorem no_cancel {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (he : digit a ↔ digit b) (k : ℕ) (hs : 3 ^ k ∣ a + b) : 3 ^ k ∣ a := by
  induction k generalizing a b with
  | zero => simp
  | succ k ih =>
    rw [pow_succ'] at hs ⊢
    obtain ⟨t, ht⟩ := hs
    rw [mul_assoc] at ht
    have h : (a + b) % 3 = 0 := by rw [ht, Nat.mul_mod_right]
    rw [digit.eq_def a, digit.eq_def b] at he
    have ha' : a % 3 = 0 := by
      by_contra hn
      rw [ite_eq_right (by omega), ite_eq_right (by omega)] at he
      omega
    have hb' : b % 3 = 0 := by omega
    rw [ite_eq_left ⟨ha, ha'⟩, ite_eq_left ⟨hb, hb'⟩] at he
    obtain ⟨u, hu⟩ := ih (a := a / 3) (b := b / 3) (by omega) (by omega) he
      ⟨t, by omega⟩
    exact ⟨u, by rw [mul_assoc]; omega⟩

open StoneCechRemainder

private theorem later {p : StoneCechRemainder} {A : Set ℕ} (hA : A ∈ p.val) (n : ℕ) :
    ∃ x ∈ A, n < x :=
  (show A.Infinite from fun hf ↦ notMem_of_finite p hf hA).exists_gt n

private theorem congruent_tail {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ A ∈ p.val, ∀ k : ℕ, ∃ N : ℕ, ∀ x ∈ A, ∀ y ∈ A,
      N < x → x < y → 3 ^ k ∣ y - x := by
  obtain ⟨A, hA, b, h⟩ := hp {n | digit n}
  refine ⟨A, hA, fun k ↦ ?_⟩
  let r (x : ℕ) : Fin (3 ^ k) := ⟨x % 3 ^ k, Nat.mod_lt _ (by positivity)⟩
  obtain ⟨i, hi⟩ := exists_constant_member (U := p.val) r
  obtain ⟨u, hu, -⟩ := later (p := p) (inter_mem hA hi) 0
  have aux (v : ℕ) (hv : v ∈ A) (huv : u < v) : 3 ^ k ∣ v - u := by
    obtain ⟨w, hw, hvw⟩ := later (p := p) (inter_mem hA hi) v
    have hm : u ≡ w [MOD 3 ^ k] :=
      congrArg Fin.val ((show r u = i from hu.2).trans (show r w = i from hw.2).symm)
    apply no_cancel (b := w - v) (by omega) (by omega)
      ((h u hu.1 v hv huv).trans (h v hv w hw.1 hvw).symm)
    rw [show v - u + (w - v) = w - u by omega]
    exact (Nat.modEq_iff_dvd' (by omega : u ≤ w)).mp hm
  refine ⟨u, fun x hx y hy hux hxy ↦ ?_⟩
  rw [show y - x = y - u - (x - u) by omega]
  exact Nat.dvd_sub (aux y hy (by omega)) (aux x hx hux)

/-- On a suitable member every increasing pair more than doubles. -/
theorem IsDistanceRamsey.doubling {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ H ∈ p.val, ∀ x ∈ H, ∀ y ∈ H, x < y → 2 * x < y := by
  obtain ⟨A, hA, ht⟩ := congruent_tail hp
  let C := {d : ℕ | ∃ x ∈ A, ∃ y ∈ A, x < y ∧ y ≤ 2 * x ∧ y - x = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have hn : ¬ b := by
    intro hb
    obtain ⟨x, hx, -⟩ := later (p := p) hB 0
    obtain ⟨y, hy, hxy⟩ := later (p := p) hB x
    obtain ⟨N, hN⟩ := ht y
    obtain ⟨z, hz, hz'⟩ := later (p := p) hB (N + y)
    have aux (u : ℕ) (hu : u ∈ B) (hu' : u ≤ y) : 3 ^ y ∣ z - u := by
      obtain ⟨v, hv, w, hw, hvw, _, he⟩ := (h u hu z hz (by omega)).mpr hb
      rw [← he]
      exact hN v hv w hw (by omega) hvw
    have hd := Nat.dvd_sub (aux x hx hxy.le) (aux y hy le_rfl)
    rw [show z - x - (z - y) = y - x by omega] at hd
    have := Nat.le_of_dvd (by omega : 0 < y - x) hd
    have := Nat.lt_two_pow_self (n := y)
    have := Nat.pow_le_pow_left (by decide : 2 ≤ 3) y
    omega
  refine ⟨A ∩ B, inter_mem hA hB, fun x hx y hy hxy ↦ ?_⟩
  exact lt_of_not_ge fun he ↦ hn ((h x hx.2 y hy.2 hxy).mp ⟨x, hx.1, y, hy.1, hxy, he, rfl⟩)

/-- A distance colouring can encode equality of function values on a doubling set. -/
theorem IsDistanceRamsey.isSelective {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    IsSelective p.val := by
  intro f
  obtain ⟨A, hA, gap⟩ := hp.doubling
  let C := {d : ℕ | ∃ u ∈ A, ∃ v ∈ A, u < v ∧ f u = f v ∧ v - u = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have decode (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hlt : x < y) :
      f x = f y ↔ b := by
    rw [← h x hx.2 y hy.2 hlt]
    refine ⟨fun he ↦ ⟨x, hx.1, y, hy.1, hlt, he, rfl⟩, ?_⟩
    rintro ⟨u, hu, v, hv, huv, he, hd⟩
    have h₁ := gap x hx.1 y hy.1 hlt
    have h₂ := gap u hu v hv huv
    have hvy : v = y := by
      rcases lt_trichotomy v y with hl | heq | hl
      · have := gap v hv y hy.1 hl
        omega
      · exact heq
      · have := gap y hy.1 v hv hl
        omega
    rwa [show x = u by omega, ← hvy]
  have test (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hne : x ≠ y) :
      f x = f y ↔ b := by
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact decode x hx y hy hlt
    · exact eq_comm.trans (decode y hy x hx hlt)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  by_cases hb : b
  · obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA hB)
    refine Or.inl ⟨f x, fun y hy ↦ ?_⟩
    by_cases he : y = x
    · rw [he]
    exact (test y hy x hx he).mpr hb
  · exact Or.inr fun x hx y hy he ↦ by_contra fun hn ↦ hb ((test x hx y hy hn).mp he)

/-- For free ultrafilters on the naturals, binary distance tests suffice for selectivity. -/
theorem distanceRamsey_iff_selective (p : StoneCechRemainder) :
    IsDistanceRamsey p.val ↔ IsSelective p.val := by
  classical
  refine ⟨IsDistanceRamsey.isSelective, fun hs C ↦ ?_⟩
  let c (s : Finset ℕ) : Fin 2 :=
    if ∃ x ∈ s, ∃ y ∈ s, x < y ∧ y - x ∈ C then 0 else 1
  obtain ⟨A, hA, i, hi⟩ := (isSelective_iff_finiteRamsey _).mp hs 2 2 c
  refine ⟨A, hA, i = 0, fun x hx y hy hxy ↦ ?_⟩
  have he := hi {x, y} (by simpa only [Finset.coe_insert, Finset.coe_singleton,
    insert_subset_iff, singleton_subset_iff] using And.intro hx hy) (Finset.card_pair hxy.ne)
  rw [← he]
  simp [c, hxy, not_lt_of_ge hxy.le]

/-- Metric Ramsey ultrafilters are topological P-points in the Stone–Čech remainder. -/
theorem IsDistanceRamsey.isPPoint {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    SpecialPoints.IsPPoint p := hp.isSelective.isPPoint

/-- A binary colouring of unordered integer pairs invariant under translations
is determined by the absolute difference of the endpoints. -/
def IsIntegerRamsey (U : Ultrafilter ℤ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ((y - x).natAbs ∈ C ↔ b)

private theorem half_line (U : Ultrafilter ℤ) :
    ∃ S ∈ U, ∃ e : ℕ → ℤ, ∀ z ∈ S, e z.natAbs = z ∧
      ∀ w ∈ S, z.natAbs < w.natAbs → (w - z).natAbs = w.natAbs - z.natAbs := by
  rcases U.mem_or_compl_mem {z | 0 ≤ z} with h | h
  · refine ⟨_, h, fun n ↦ n, fun z hz ↦ ?_⟩
    change 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change 0 ≤ w at hw; omega⟩
  · refine ⟨_, h, fun n ↦ -(n : ℤ), fun z hz ↦ ?_⟩
    change ¬ 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change ¬ 0 ≤ w at hw; omega⟩

/-- Absolute value takes a free ℤ-Ramsey ultrafilter to a selective point of ℕ*.
The original ultrafilter is selective as well. -/
theorem IsIntegerRamsey.selective {U : Ultrafilter ℤ} (h : IsIntegerRamsey U)
    (hf : U ∉ range (pure : ℤ → Ultrafilter ℤ)) :
    (∃ p : StoneCechRemainder, p.val = U.map Int.natAbs ∧ IsSelective p.val) ∧
      ∀ f : ℤ → ℕ, ∃ A ∈ U, (∃ k, ∀ z ∈ A, f z = k) ∨ InjOn f A := by
  obtain ⟨S, hS, e, he⟩ := half_line U
  have free : U.map Int.natAbs ∉ range (pure : ℕ → Ultrafilter ℕ) := by
    rintro ⟨n, hn⟩
    have hn' : {n} ∈ U.map Int.natAbs := hn ▸ Ultrafilter.mem_pure.mpr rfl
    have hm : {e n} ∈ U := by
      apply mem_of_superset (inter_mem hS (Ultrafilter.mem_map.mp hn'))
      rintro z ⟨hz, hz'⟩
      change z.natAbs = n at hz'
      exact show z = e n by rw [← hz', (he z hz).1]
    obtain ⟨z, _, hz⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) hm
    exact hf ⟨z, hz.symm⟩
  let p : StoneCechRemainder := ⟨U.map Int.natAbs, free⟩
  have hp : IsDistanceRamsey p.val := by
    intro C
    obtain ⟨A, hA, b, hb⟩ := h C
    refine ⟨Int.natAbs '' (S ∩ A), Ultrafilter.mem_map.mpr
      (mem_of_superset (inter_mem hS hA) (subset_preimage_image _ _)), b, ?_⟩
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ hlt
    rw [← (he z hz.1).2 w hw.1 hlt]
    exact hb z hz.2 w hw.2 (by omega)
  refine ⟨⟨p, rfl, hp.isSelective⟩, fun f ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hp.isSelective (f ∘ e)
  refine ⟨S ∩ Int.natAbs ⁻¹' B, inter_mem hS (Ultrafilter.mem_map.mp hB), ?_⟩
  rcases hc with ⟨k, hk⟩ | hi
  · refine Or.inl ⟨k, ?_⟩
    intro z hz
    simpa only [Function.comp_apply, (he z hz.1).1] using hk z.natAbs hz.2
  · right
    intro z hz w hw hzw
    have heq : z.natAbs = w.natAbs := hi hz.2 hw.2 (by
      simp only [Function.comp_apply, (he z hz.1).1, (he w hw.1).1, hzw])
    exact (he z hz.1).1.symm.trans ((congrArg e heq).trans (he w hw.1).1)

end TopologyByExample.UltrafilterProperties
