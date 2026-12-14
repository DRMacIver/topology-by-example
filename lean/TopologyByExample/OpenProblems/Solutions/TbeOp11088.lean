/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Resolution of `TBE-OP-11088` (Homogeneous non-normal Alexandrov space)

We construct an explicit homogeneous Alexandrov-discrete space that is not normal, resolving
`TBE-OP-11088` affirmatively in ZFC.

On the carrier `X = ℤ × ℚ`, define the preorder
`(m₁, d₁) ≼ (m₂, d₂) ↔ m₁ ≤ m₂ ∧ ∃ k : ℤ, (d₂ - d₁) * (2 : ℚ) ^ m₂ = k`
and equip `X` with the upper-set (Alexandrov) topology: a set `U ⊆ X` is open iff it is upward
closed under `≼`.

* **Alexandrov-discrete:** arbitrary intersections of upper sets are upper sets.
* **Homogeneous:** the affine bijection
  `(m, d) ↦ (m + (m₂ - m₁), (2 : ℚ) ^ (m₁ - m₂) * (d - d₁) + d₂)`
  is an order-automorphism (hence an autohomeomorphism) mapping `(m₁, d₁)` to `(m₂, d₂)`.
* **Not normal:** the principal downsets `↓(0, 0)` and `↓(0, 1/2)` are disjoint closed sets
  (any common element `(m, d)` would satisfy `-d ∈ ℤ` and `1/2 - d ∈ ℤ`, forcing `1/2 ∈ ℤ`),
  yet `(1, 0)` lies above both `(0, 0)` and `(0, 1/2)`, so every open neighborhood of `↓(0, 0)`
  and every open neighborhood of `↓(0, 1/2)` both contain `(1, 0)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11088

/-- The carrier `ℤ × ℚ` of the dyadic affine Alexandrov space. -/
private abbrev X : Type := ℤ × ℚ

/-- The dyadic affine preorder on `ℤ × ℚ`:
`(m₁, d₁) ≼ (m₂, d₂) ↔ m₁ ≤ m₂ ∧ ∃ k : ℤ, (d₂ - d₁) * (2 : ℚ) ^ m₂ = k`. -/
private def rel (p q : X) : Prop :=
  p.1 ≤ q.1 ∧ ∃ k : ℤ, (q.2 - p.2) * (2 : ℚ) ^ q.1 = (k : ℚ)

private theorem rel_refl (p : X) : rel p p :=
  ⟨le_rfl, 0, by simp⟩

private theorem rel_trans {p q r : X} (hpq : rel p q) (hqr : rel q r) : rel p r := by
  refine ⟨hpq.1.trans hqr.1, ?_⟩
  obtain ⟨k₁, hk₁⟩ := hpq.2
  obtain ⟨k₂, hk₂⟩ := hqr.2
  have hsub : 0 ≤ r.1 - q.1 := sub_nonneg.2 hqr.1
  let n : ℕ := (r.1 - q.1).toNat
  have hn : (n : ℤ) = r.1 - q.1 := Int.toNat_of_nonneg hsub
  refine ⟨k₂ + k₁ * (2 : ℤ) ^ n, ?_⟩
  have hpow : (2 : ℚ) ^ r.1 = (2 : ℚ) ^ q.1 * (2 : ℚ) ^ (n : ℤ) := by
    rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), hn, add_sub_cancel]
  have hcalc : (r.2 - p.2) * (2 : ℚ) ^ r.1 =
      (r.2 - q.2) * (2 : ℚ) ^ r.1 + (q.2 - p.2) * (2 : ℚ) ^ q.1 * (2 : ℚ) ^ (n : ℤ) := by
    rw [hpow]; ring
  rw [hcalc, hk₁, hk₂, zpow_natCast]
  push_cast
  ring

/-- The Alexandrov upper-set topology on `X` induced by `rel`. -/
private abbrev instTopX : TopologicalSpace X where
  IsOpen U := ∀ ⦃p q : X⦄, p ∈ U → rel p q → q ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter := fun _ _ hs ht _ _ ⟨hp1, hp2⟩ h ↦ ⟨hs hp1 h, ht hp2 h⟩
  isOpen_sUnion := fun _ hS _ _ ⟨U, hUS, hpU⟩ h ↦ ⟨U, hUS, hS U hUS hpU h⟩

private theorem alexandrovDiscrete_X : @AlexandrovDiscrete X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun S hS p q hp hrel ↦ ?_⟩
  rintro U hUS
  exact hS U hUS (hp U hUS) hrel

private theorem homogeneousSpace_X : @HomogeneousSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun p₀ q₀ ↦ ?_⟩
  let a : ℤ := q₀.1 - p₀.1
  let f : X → X := fun p ↦ (p.1 + a, (2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)
  let g : X → X := fun p ↦ (p.1 - a, (2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)
  have hf_rel : ∀ {p q : X}, rel p q → rel (f p) (f q) := by
    rintro p q ⟨hm, k, hk⟩
    refine ⟨Int.add_le_add_right hm a, k, ?_⟩
    have hpow : (2 : ℚ) ^ (-a) * (2 : ℚ) ^ (q.1 + a) = (2 : ℚ) ^ q.1 := by
      rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0)]
      congr 1; ring
    change ((2 : ℚ) ^ (-a) * (q.2 - p₀.2) + q₀.2 - ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)) *
        (2 : ℚ) ^ (q.1 + a) = (k : ℚ)
    calc ((2 : ℚ) ^ (-a) * (q.2 - p₀.2) + q₀.2 - ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)) *
          (2 : ℚ) ^ (q.1 + a)
        = (q.2 - p.2) * ((2 : ℚ) ^ (-a) * (2 : ℚ) ^ (q.1 + a)) := by ring
      _ = (q.2 - p.2) * (2 : ℚ) ^ q.1 := by rw [hpow]
      _ = (k : ℚ) := hk
  have hg_rel : ∀ {p q : X}, rel p q → rel (g p) (g q) := by
    rintro p q ⟨hm, k, hk⟩
    refine ⟨sub_le_sub_right hm a, k, ?_⟩
    have hpow : (2 : ℚ) ^ a * (2 : ℚ) ^ (q.1 - a) = (2 : ℚ) ^ q.1 := by
      rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0)]
      congr 1; ring
    change ((2 : ℚ) ^ a * (q.2 - q₀.2) + p₀.2 - ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)) *
        (2 : ℚ) ^ (q.1 - a) = (k : ℚ)
    calc ((2 : ℚ) ^ a * (q.2 - q₀.2) + p₀.2 - ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)) *
          (2 : ℚ) ^ (q.1 - a)
        = (q.2 - p.2) * ((2 : ℚ) ^ a * (2 : ℚ) ^ (q.1 - a)) := by ring
      _ = (q.2 - p.2) * (2 : ℚ) ^ q.1 := by rw [hpow]
      _ = (k : ℚ) := hk
  have hfg : ∀ p : X, f (g p) = p := fun p ↦ by
    apply Prod.ext
    · change p.1 - a + a = p.1; ring
    · change (2 : ℚ) ^ (-a) * ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2 - p₀.2) + q₀.2 = p.2
      have hpow : (2 : ℚ) ^ (-a) * (2 : ℚ) ^ a = 1 := by
        rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), neg_add_cancel, zpow_zero]
      calc (2 : ℚ) ^ (-a) * ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2 - p₀.2) + q₀.2
          = ((2 : ℚ) ^ (-a) * (2 : ℚ) ^ a) * (p.2 - q₀.2) + q₀.2 := by ring
        _ = p.2 := by rw [hpow]; ring
  have hgf : ∀ p : X, g (f p) = p := fun p ↦ by
    apply Prod.ext
    · change p.1 + a - a = p.1; ring
    · change (2 : ℚ) ^ a * ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2 - q₀.2) + p₀.2 = p.2
      have hpow : (2 : ℚ) ^ a * (2 : ℚ) ^ (-a) = 1 := by
        rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), add_neg_cancel, zpow_zero]
      calc (2 : ℚ) ^ a * ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2 - q₀.2) + p₀.2
          = ((2 : ℚ) ^ a * (2 : ℚ) ^ (-a)) * (p.2 - p₀.2) + p₀.2 := by ring
        _ = p.2 := by rw [hpow]; ring
  refine ⟨
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := continuous_def.2 fun U hU p q hp hrel ↦ hU hp (hf_rel hrel)
      continuous_invFun := continuous_def.2 fun U hU p q hp hrel ↦ hU hp (hg_rel hrel) }, ?_⟩
  apply Prod.ext
  · change p₀.1 + (q₀.1 - p₀.1) = q₀.1; ring
  · change (2 : ℚ) ^ (-a) * (p₀.2 - p₀.2) + q₀.2 = q₀.2; ring

private theorem not_normalSpace_X : ¬ @NormalSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  intro hN
  let p : X := (0, 0)
  let q : X := (0, (1 : ℚ) / 2)
  let s : Set X := {x | rel x p}
  let t : Set X := {x | rel x q}
  have hs_closed : IsClosed s := by
    rw [← isOpen_compl_iff]
    intro x y hx hxy hy
    exact hx (rel_trans hxy hy)
  have ht_closed : IsClosed t := by
    rw [← isOpen_compl_iff]
    intro x y hx hxy hy
    exact hx (rel_trans hxy hy)
  have hdisj : Disjoint s t := Set.disjoint_left.2 fun x ⟨_, k₁, hk₁⟩ ⟨_, k₂, hk₂⟩ ↦ by
    simp only [p, q, zpow_zero, mul_one] at hk₁ hk₂
    have hhalf : ((1 : ℚ) / 2) = ((k₂ - k₁ : ℤ) : ℚ) := by push_cast; linarith
    have h2 : (1 : ℚ) = (2 : ℚ) * ((k₂ - k₁ : ℤ) : ℚ) := by linarith
    have h2z : (1 : ℤ) = 2 * (k₂ - k₁) := by exact_mod_cast h2
    omega
  obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := normal_separation hs_closed ht_closed hdisj
  let r : X := (1, 0)
  have hpr : rel p r := ⟨by change (0 : ℤ) ≤ 1; omega, 0, by simp [p, r]⟩
  have hqr : rel q r := ⟨by change (0 : ℤ) ≤ 1; omega, -1, by norm_num [q, r]⟩
  have hru : r ∈ u := hu (hsu (rel_refl p)) hpr
  have hrv : r ∈ v := hv (htv (rel_refl q)) hqr
  exact Set.disjoint_left.1 huv hru hrv

/-- Resolution of `TBE-OP-11088`: the dyadic affine Alexandrov space on `ℤ × ℚ` is
Alexandrov-discrete, homogeneous, and not normal. -/
theorem curated100Frontier11088 : Curated100Frontier11088 :=
  ⟨X, instTopX, alexandrovDiscrete_X, homogeneousSpace_X, not_normalSpace_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11088
