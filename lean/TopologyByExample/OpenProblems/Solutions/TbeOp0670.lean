/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pigeonhole

/-!
# TBE-OP-0670: A discrete MAP group with no Bohr-convergent sequence need not be abelian-by-finite

Problem TBE-OP-0670 (`Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite`, from
Galindo, Hernández, and Wu, *Open Problems in Topology II* (2007), Ch. 42, Question 9(a), p. 416)
asks whether every discrete maximally almost periodic (MAP) group containing no nontrivial
Bohr-convergent sequence must have a normal abelian subgroup of finite index. The answer is no,
in ZFC.

## The proof

Let `G` be the free 2-step nilpotent group of exponent `3` on countably many generators, realized
explicitly as `G := V × W` where `V := ℕ →₀ ZMod 3`, `P := {p : ℕ × ℕ // p.1 < p.2}`,
`W := P →₀ ZMod 3`, with multiplication `(v₁, w₁) * (v₂, w₂) := (v₁ + v₂, w₁ + w₂ + B v₁ v₂)`
using the alternating bi-additive cocycle `B v₁ v₂ (i, j) := v₁ i * v₂ j - v₁ j * v₂ i`.

1. **Finite-dimensional unitary representations:** Every pair `α, β : ℕ → ZMod 3` defines a
   homomorphism `Φ α β : G →* H3` into the 27-element Heisenberg group `H3` over `ZMod 3`.
   Composing with the left regular permutation representation `permMat : H3 → UnitaryMatrix 27`
   yields continuous 27-dimensional unitary representations `rep α β : FinUnitaryRep G 27` that
   separate points of `G`, proving `IsMAPGroup G`.
2. **No finite-index abelian subgroup:** Pigeonhole on cosets of the generators
   `u n := (single n 1, 0)` yields two commuting-pair candidates `x, y ∈ A` whose supports are
   strictly separated (`i₁ < j₁ < i₂ < j₂`), whence `B x.v y.v (i₁, i₂) = 1 ≠ 0` and
   `x * y ≠ y * x`.
3. **No nontrivial Bohr-convergent sequence:** Any Bohr-convergent sequence `s k → x` forces
   `Φ α β (x⁻¹ * s k) = 1` eventually for all `α, β : ℕ → ZMod 3`. A dual-space escape lemma
   forces `(x⁻¹ * s k).v = 0` eventually, leaving an injective sequence `(w k)` in `W` with
   `Q α β (w k) = 0` eventually for all `α, β`. Splitting on whether the vertex supports of `w k`
   eventually all meet a fixed finite set `B` (Case A: reduced to dual-space escape on the rows of
   `B`) or repeatedly escape every finite `B` (Case B: recursive extension of `α, β` via the
   bilinear four-point identity `f(1,1) - f(1,0) - f(0,1) + f(0,0) = w_{k_{r+1}}(p*) ≠ 0`) yields
   a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0670

open Opit2Ch38To55

/-! ### 1. The free 2-step nilpotent group `G` of exponent 3 on `ℕ` -/

private abbrev V : Type := ℕ →₀ ZMod 3

private abbrev Pair : Type := {p : ℕ × ℕ // p.1 < p.2}

private abbrev W : Type := Pair →₀ ZMod 3

@[ext]
private structure G where
  v : V
  w : W

/-- Alternating bi-additive cocycle `B : V → V → W`. -/
private noncomputable def B (v₁ v₂ : V) : W :=
  let S : Finset ℕ := v₁.support ∪ v₂.support
  Finsupp.onFinset
    ((S ×ˢ S).subtype fun p : ℕ × ℕ ↦ p.1 < p.2)
    (fun p : Pair ↦ v₁ p.val.1 * v₂ p.val.2 - v₁ p.val.2 * v₂ p.val.1)
    (by
      intro p hp
      rw [Finset.mem_subtype, Finset.mem_product]
      by_cases h1 : v₁ p.val.1 = 0 ∧ v₂ p.val.1 = 0
      · exfalso
        exact hp (by simp [h1.1, h1.2])
      · by_cases h2 : v₁ p.val.2 = 0 ∧ v₂ p.val.2 = 0
        · exfalso
          exact hp (by simp [h2.1, h2.2])
        · constructor
          · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
            tauto
          · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
            tauto)

private lemma B_apply (v₁ v₂ : V) (p : Pair) :
    B v₁ v₂ p = v₁ p.val.1 * v₂ p.val.2 - v₁ p.val.2 * v₂ p.val.1 := by
  simp [B]

private lemma B_add_left (v₁ v₂ v₃ : V) : B (v₁ + v₂) v₃ = B v₁ v₃ + B v₂ v₃ := by
  ext p
  simp only [B_apply, Finsupp.add_apply]
  ring

private lemma B_add_right (v₁ v₂ v₃ : V) : B v₁ (v₂ + v₃) = B v₁ v₂ + B v₁ v₃ := by
  ext p
  simp only [B_apply, Finsupp.add_apply]
  ring

private lemma B_zero_left (v : V) : B 0 v = 0 := by
  ext p
  simp [B_apply]

private lemma B_zero_right (v : V) : B v 0 = 0 := by
  ext p
  simp [B_apply]

private lemma B_neg_left_self (v : V) : B (-v) v = 0 := by
  ext p
  simp only [B_apply, Finsupp.neg_apply, Finsupp.coe_zero, Pi.zero_apply]
  ring

private noncomputable instance : Group G where
  one := ⟨0, 0⟩
  mul x y := ⟨x.v + y.v, x.w + y.w + B x.v y.v⟩
  inv x := ⟨-x.v, -x.w⟩
  mul_assoc x y z := by
    ext p
    · change (x.v + y.v + z.v) p = (x.v + (y.v + z.v)) p
      rw [add_assoc]
    · change (x.w + y.w + B x.v y.v + z.w + B (x.v + y.v) z.v) p =
        (x.w + (y.w + z.w + B y.v z.v) + B x.v (y.v + z.v)) p
      rw [B_add_left, B_add_right]
      simp only [Finsupp.add_apply]
      ring
  one_mul x := by
    ext p
    · change (0 + x.v) p = x.v p
      simp
    · change (0 + x.w + B 0 x.v) p = x.w p
      simp [B_zero_left]
  mul_one x := by
    ext p
    · change (x.v + 0) p = x.v p
      simp
    · change (x.w + 0 + B x.v 0) p = x.w p
      simp [B_zero_right]
  inv_mul_cancel x := by
    ext p
    · change (-x.v + x.v) p = (0 : V) p
      simp
    · change (-x.w + x.w + B (-x.v) x.v) p = (0 : W) p
      simp [B_neg_left_self]

private lemma G_one_v : (1 : G).v = 0 := rfl
private lemma G_one_w : (1 : G).w = 0 := rfl
private lemma G_mul_v (x y : G) : (x * y).v = x.v + y.v := rfl
private lemma G_mul_w (x y : G) : (x * y).w = x.w + y.w + B x.v y.v := rfl
private lemma G_inv_v (x : G) : x⁻¹.v = -x.v := rfl
private lemma G_inv_w (x : G) : x⁻¹.w = -x.w := rfl

private instance : TopologicalSpace G := ⊥
private instance : DiscreteTopology G := ⟨rfl⟩

/-! ### 2. The 27-element Heisenberg group `H3` and its permutation representation -/

@[ext]
private structure H3 where
  a : ZMod 3
  b : ZMod 3
  c : ZMod 3
  deriving DecidableEq

private instance : Group H3 where
  one := ⟨0, 0, 0⟩
  mul x y := ⟨x.a + y.a, x.b + y.b, x.c + y.c + x.a * y.b - x.b * y.a⟩
  inv x := ⟨-x.a, -x.b, -x.c⟩
  mul_assoc x y z := by
    ext
    · change x.a + y.a + z.a = x.a + (y.a + z.a); ring
    · change x.b + y.b + z.b = x.b + (y.b + z.b); ring
    · change x.c + y.c + x.a * y.b - x.b * y.a + z.c + (x.a + y.a) * z.b - (x.b + y.b) * z.a =
        x.c + (y.c + z.c + y.a * z.b - y.b * z.a) + x.a * (y.b + z.b) - x.b * (y.a + z.a); ring
  one_mul x := by
    ext
    · change 0 + x.a = x.a; ring
    · change 0 + x.b = x.b; ring
    · change 0 + x.c + 0 * x.b - 0 * x.a = x.c; ring
  mul_one x := by
    ext
    · change x.a + 0 = x.a; ring
    · change x.b + 0 = x.b; ring
    · change x.c + 0 + x.a * 0 - x.b * 0 = x.c; ring
  inv_mul_cancel x := by
    ext
    · change -x.a + x.a = 0; ring
    · change -x.b + x.b = 0; ring
    · change -x.c + x.c + (-x.a) * x.b - (-x.b) * x.a = 0; ring

/-- Explicit equivalence `H3 ≃ Fin 27`. -/
private def equivH3 : H3 ≃ Fin 27 where
  toFun h := ⟨h.a.val + 3 * h.b.val + 9 * h.c.val, by
    have ha := h.a.val_lt
    have hb := h.b.val_lt
    have hc := h.c.val_lt
    omega⟩
  invFun k := ⟨(k.val % 3 : ℕ), ((k.val / 3) % 3 : ℕ), (k.val / 9 : ℕ)⟩
  left_inv h := by
    have ha := h.a.val_lt
    have hb := h.b.val_lt
    have hc := h.c.val_lt
    ext
    · apply ZMod.val_injective 3
      change (((h.a.val + 3 * h.b.val + 9 * h.c.val) % 3 : ℕ) : ZMod 3).val = h.a.val
      rw [ZMod.val_natCast]; omega
    · apply ZMod.val_injective 3
      change ((((h.a.val + 3 * h.b.val + 9 * h.c.val) / 3) % 3 : ℕ) : ZMod 3).val = h.b.val
      rw [ZMod.val_natCast]; omega
    · apply ZMod.val_injective 3
      change (((h.a.val + 3 * h.b.val + 9 * h.c.val) / 9 : ℕ) : ZMod 3).val = h.c.val
      rw [ZMod.val_natCast]; omega
  right_inv k := by
    ext
    have hk := k.isLt
    change ((k.val % 3 : ℕ) : ZMod 3).val + 3 * (((k.val / 3) % 3 : ℕ) : ZMod 3).val +
      9 * ((k.val / 9 : ℕ) : ZMod 3).val = k.val
    simp only [ZMod.val_natCast]
    omega

/-- Left regular permutation-matrix representation `H3 → UnitaryMatrix 27`. -/
private def permMat (h : H3) : UnitaryMatrix 27 :=
  ⟨fun i j ↦ if i = equivH3 (h * equivH3.symm j) then 1 else 0, by
    intro i j
    let k₀ : Fin 27 := equivH3 (h⁻¹ * equivH3.symm i)
    have hsingle : ∀ k ∈ (Finset.univ : Finset (Fin 27)), k ≠ k₀ →
        (if i = equivH3 (h * equivH3.symm k) then (1 : ℂ) else 0) *
          star (if j = equivH3 (h * equivH3.symm k) then (1 : ℂ) else 0) = 0 := by
      intro k _ hk
      have hne : i ≠ equivH3 (h * equivH3.symm k) := by
        intro heq
        apply hk
        have h1 : equivH3.symm i = h * equivH3.symm k := by
          rw [heq, Equiv.symm_apply_apply]
        have h2 : equivH3.symm k = h⁻¹ * equivH3.symm i := by
          rw [h1, inv_mul_cancel_left]
        calc k = equivH3 (equivH3.symm k) := (Equiv.apply_symm_apply _ _).symm
          _ = k₀ := by rw [h2]
      simp [hne]
    rw [Finset.sum_eq_single k₀ hsingle (by simp)]
    have hk0 : equivH3 (h * equivH3.symm k₀) = i := by
      simp [k₀]
    rw [hk0, ite_eq_left rfl, one_mul]
    by_cases hij : i = j
    · subst hij
      simp
    · have hji : j ≠ i := Ne.symm hij
      simp [hij, hji]⟩

private lemma permMat_one : (permMat 1).val = matId 27 := by
  ext i j
  simp [permMat, matId]

private lemma permMat_mul (h₁ h₂ : H3) :
    (permMat (h₁ * h₂)).val = matMul (permMat h₁).val (permMat h₂).val := by
  ext i j
  simp only [matMul, permMat]
  let k₀ : Fin 27 := equivH3 (h₂ * equivH3.symm j)
  have hsingle : ∀ k ∈ (Finset.univ : Finset (Fin 27)), k ≠ k₀ →
      (if i = equivH3 (h₁ * equivH3.symm k) then (1 : ℂ) else 0) *
        (if k = equivH3 (h₂ * equivH3.symm j) then (1 : ℂ) else 0) = 0 := by
    intro k _ hk
    simp [k₀] at hk
    simp [hk]
  rw [Finset.sum_eq_single k₀ hsingle (by simp)]
  simp [k₀, mul_assoc]

private lemma permMat_injective : Injective (fun h : H3 ↦ (permMat h).val) := by
  intro h₁ h₂ hEq
  have hentry := congr_fun (congr_fun hEq (equivH3 h₁)) (equivH3 1)
  simp only [permMat, Equiv.symm_apply_apply, mul_one, ↓reduceIte] at hentry
  by_cases h : equivH3 h₁ = equivH3 h₂
  · exact equivH3.injective h
  · simp [h] at hentry

private lemma eventually_eq_of_tendsto_permMat {h : ℕ → H3} {h₀ : H3}
    (ht : Tendsto (fun k ↦ permMat (h k)) atTop (𝓝 (permMat h₀))) :
    ∃ K : ℕ, ∀ k ≥ K, h k = h₀ := by
  let eval : UnitaryMatrix 27 → ℂ := fun U ↦ U.val (equivH3 h₀) (equivH3 1)
  have hcont : Continuous eval :=
    (continuous_apply (equivH3 1)).comp
      ((continuous_apply (equivH3 h₀)).comp continuous_subtypeVal)
  have ht' : Tendsto (fun k ↦ eval (permMat (h k))) atTop (𝓝 (eval (permMat h₀))) :=
    (hcont.tendsto _).comp ht
  have heval0 : eval (permMat h₀) = 1 := by
    simp [eval, permMat]
  rw [heval0] at ht'
  have hmem : {z : ℂ | z ≠ 0} ∈ 𝓝 (1 : ℂ) := isOpen_ne.mem_nhds one_ne_zero
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (ht'.eventually hmem)
  refine ⟨K, fun k hk ↦ ?_⟩
  have hne : eval (permMat (h k)) ≠ 0 := hK k hk
  simp only [eval, permMat, Equiv.symm_apply_apply, mul_one] at hne
  by_contra hneq
  have heq : equivH3 h₀ ≠ equivH3 (h k) := fun e ↦ hneq (equivH3.injective e).symm
  simp [heq] at hne

/-! ### 3. Linear and alternating-bilinear functionals `L`, `Q` and homomorphisms `Φ` -/

private def L (α : ℕ → ZMod 3) (v : V) : ZMod 3 :=
  v.sum fun i c ↦ α i * c

private def Q (α β : ℕ → ZMod 3) (w : W) : ZMod 3 :=
  w.sum fun p c ↦ (α p.val.1 * β p.val.2 - α p.val.2 * β p.val.1) * c

private lemma L_add (α : ℕ → ZMod 3) (v₁ v₂ : V) : L α (v₁ + v₂) = L α v₁ + L α v₂ := by
  simpa [L] using Finsupp.sum_add_index' (f := v₁) (g := v₂)
    (h := fun i c ↦ α i * c) (fun _ ↦ by ring) (fun _ _ _ ↦ by ring)

private lemma L_zero (α : ℕ → ZMod 3) : L α 0 = 0 := by
  simp [L]

private lemma Q_add (α β : ℕ → ZMod 3) (w₁ w₂ : W) : Q α β (w₁ + w₂) = Q α β w₁ + Q α β w₂ := by
  simpa [Q] using Finsupp.sum_add_index' (f := w₁) (g := w₂)
    (h := fun p c ↦ (α p.val.1 * β p.val.2 - α p.val.2 * β p.val.1) * c)
    (fun _ ↦ by ring) (fun _ _ _ ↦ by ring)

private lemma Q_zero (α β : ℕ → ZMod 3) : Q α β 0 = 0 := by
  simp [Q]

private lemma L_eq_sum_of_support_subset (α : ℕ → ZMod 3) (v : V) {S : Finset ℕ}
    (hS : v.support ⊆ S) : L α v = ∑ i ∈ S, α i * v i := by
  unfold L Finsupp.sum
  refine Finset.sum_subset hS fun i _ hi ↦ ?_
  dsimp only
  rw [Finsupp.notMem_support_iff.mp hi, mul_zero]

/-- Partitioning `S ×ˢ S` into `i < j`, `j < i`, and `i = j`. -/
private lemma sum_lt_add_swap (S : Finset ℕ) (F : ℕ → ℕ → ZMod 3) :
    (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F p.1 p.2 + F p.2 p.1)) +
      ∑ i ∈ S, F i i = ∑ i ∈ S, ∑ j ∈ S, F i j := by
  let P := S ×ˢ S
  let Plt := P.filter (fun p : ℕ × ℕ ↦ p.1 < p.2)
  let Pgt := P.filter (fun p : ℕ × ℕ ↦ p.2 < p.1)
  let Peq := P.filter (fun p : ℕ × ℕ ↦ p.1 = p.2)
  have hswap : ∑ p ∈ Plt, F p.2 p.1 = ∑ p ∈ Pgt, F p.1 p.2 := by
    refine Finset.sum_bij (fun p _ ↦ (p.2, p.1)) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [Plt, Pgt, P, Finset.mem_filter, Finset.mem_product] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, hp.2⟩
    · intro p₁ _ p₂ _ h
      exact Prod.ext (congr_arg Prod.snd h) (congr_arg Prod.fst h)
    · intro q hq
      refine ⟨(q.2, q.1), ?_, rfl⟩
      simp only [Plt, Pgt, P, Finset.mem_filter, Finset.mem_product] at hq ⊢
      exact ⟨⟨hq.1.2, hq.1.1⟩, hq.2⟩
    · intro _ _; rfl
  have hdiag : ∑ i ∈ S, F i i = ∑ p ∈ Peq, F p.1 p.2 := by
    refine Finset.sum_bij (fun i _ ↦ (i, i)) ?_ ?_ ?_ ?_
    · intro i hi
      simp [Peq, P, hi]
    · intro i₁ _ i₂ _ h
      exact congr_arg Prod.fst h
    · intro p hp
      simp only [Peq, P, Finset.mem_filter, Finset.mem_product] at hp
      exact ⟨p.1, hp.1.1, Prod.ext rfl hp.2⟩
    · intro _ _; rfl
  have hunion : Plt ∪ Pgt ∪ Peq = P := by
    ext p
    simp only [Plt, Pgt, Peq, P, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hp
      rcases lt_trichotomy p.1 p.2 with h | h | h
      · exact Or.inl (Or.inl ⟨hp, h⟩)
      · exact Or.inr ⟨hp, h⟩
      · exact Or.inl (Or.inr ⟨hp, h⟩)
  have hdisj1 : Disjoint Plt Pgt := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Plt, Pgt, Finset.mem_filter] at h1 h2
    exact lt_asymm h1.2 h2.2
  have hdisj2 : Disjoint (Plt ∪ Pgt) Peq := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Plt, Pgt, Peq, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact ne_of_lt h1.2 h2.2
    · exact ne_of_gt h1.2 h2.2
  rw [Finset.sum_add_distrib, hswap, hdiag, ← Finset.sum_union hdisj1,
    ← Finset.sum_union hdisj2, hunion, ← Finset.sum_product']

private lemma Q_B (α β : ℕ → ZMod 3) (v₁ v₂ : V) :
    Q α β (B v₁ v₂) = L α v₁ * L β v₂ - L β v₁ * L α v₂ := by
  let S : Finset ℕ := v₁.support ∪ v₂.support
  have hsup : (B v₁ v₂).support ⊆ (S ×ˢ S).subtype (fun p : ℕ × ℕ ↦ p.1 < p.2) := by
    intro p hp
    have hne : B v₁ v₂ p ≠ 0 := Finsupp.mem_support_iff.mp hp
    rw [B_apply] at hne
    rw [Finset.mem_subtype, Finset.mem_product]
    by_cases h1 : v₁ p.val.1 = 0 ∧ v₂ p.val.1 = 0
    · exfalso; exact hne (by simp [h1.1, h1.2])
    · by_cases h2 : v₁ p.val.2 = 0 ∧ v₂ p.val.2 = 0
      · exfalso; exact hne (by simp [h2.1, h2.2])
      · constructor <;>
        · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
          tauto
  have hQ : Q α β (B v₁ v₂) =
      ∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2),
        (α p.1 * β p.2 - α p.2 * β p.1) * (v₁ p.1 * v₂ p.2 - v₁ p.2 * v₂ p.1) := by
    unfold Q Finsupp.sum
    rw [Finset.sum_subset hsup (fun p _ hp ↦ by
      dsimp only
      rw [Finsupp.notMem_support_iff.mp hp, mul_zero])]
    refine Finset.sum_bij (fun p _ ↦ p.val) ?_ ?_ ?_ ?_
    · intro p hp
      rw [Finset.mem_subtype] at hp
      exact Finset.mem_filter.mpr ⟨hp, p.property⟩
    · intro p₁ _ p₂ _ h
      exact Subtype.ext h
    · intro q hq
      rw [Finset.mem_filter] at hq
      exact ⟨⟨q, hq.2⟩, Finset.mem_subtype.mpr hq.1, rfl⟩
    · intro p _
      rw [B_apply]
  rw [hQ]
  let F₁ : ℕ → ℕ → ZMod 3 := fun i j ↦ (α i * v₁ i) * (β j * v₂ j)
  let F₂ : ℕ → ℕ → ZMod 3 := fun i j ↦ (α i * v₂ i) * (β j * v₁ j)
  have hterm : ∀ p : ℕ × ℕ,
      (α p.1 * β p.2 - α p.2 * β p.1) * (v₁ p.1 * v₂ p.2 - v₁ p.2 * v₂ p.1) =
        (F₁ p.1 p.2 + F₁ p.2 p.1) - (F₂ p.1 p.2 + F₂ p.2 p.1) := by
    intro p; simp only [F₁, F₂]; ring
  simp_rw [hterm, Finset.sum_sub_distrib]
  have h1 := sum_lt_add_swap S F₁
  have h2 := sum_lt_add_swap S F₂
  have hdiag : (∑ i ∈ S, F₁ i i) = ∑ i ∈ S, F₂ i i := by
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [F₁, F₂]; ring
  have hdiff : (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F₁ p.1 p.2 + F₁ p.2 p.1)) -
      (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F₂ p.1 p.2 + F₂ p.2 p.1)) =
      (∑ i ∈ S, ∑ j ∈ S, F₁ i j) - (∑ i ∈ S, ∑ j ∈ S, F₂ i j) := by
    rw [← h1, ← h2, hdiag]
    ring
  rw [hdiff]
  have hF1 : ∑ i ∈ S, ∑ j ∈ S, F₁ i j = L α v₁ * L β v₂ := by
    rw [L_eq_sum_of_support_subset α v₁ Finset.subset_union_left,
      L_eq_sum_of_support_subset β v₂ Finset.subset_union_right,
      Finset.sum_mul_sum]
  have hF2 : ∑ i ∈ S, ∑ j ∈ S, F₂ i j = L β v₁ * L α v₂ := by
    rw [L_eq_sum_of_support_subset β v₁ Finset.subset_union_left,
      L_eq_sum_of_support_subset α v₂ Finset.subset_union_right,
      mul_comm, Finset.sum_mul_sum]
  rw [hF1, hF2]

/-- Group homomorphism `Φ α β : G →* H3`. -/
private def Φ (α β : ℕ → ZMod 3) : G →* H3 where
  toFun g := ⟨L α g.v, L β g.v, Q α β g.w⟩
  map_one' := by
    ext
    · exact L_zero α
    · exact L_zero β
    · exact Q_zero α β
  map_mul' x y := by
    ext
    · exact L_add α x.v y.v
    · exact L_add β x.v y.v
    · change Q α β (x.w + y.w + B x.v y.v) =
        Q α β x.w + Q α β y.w + L α x.v * L β y.v - L β x.v * L α y.v
      rw [Q_add, Q_add, Q_B]
      ring

/-- Continuous 27-dimensional unitary representation `rep α β : FinUnitaryRep G 27`. -/
private def rep (α β : ℕ → ZMod 3) : FinUnitaryRep G 27 :=
  ⟨⟨fun g ↦ permMat (Φ α β g), continuous_of_discreteTopology⟩,
    by simp [map_one, permMat_one],
    fun g h ↦ by simp [map_mul, permMat_mul]⟩

private def delta (i : ℕ) : ℕ → ZMod 3 := fun t ↦ if t = i then 1 else 0

private lemma L_delta (i : ℕ) (v : V) : L (delta i) v = v i := by
  by_cases hi : i ∈ v.support
  · unfold L Finsupp.sum
    rw [Finset.sum_eq_single i (fun j _ hj ↦ by simp [delta, hj]) (fun h ↦ (h hi).elim)]
    simp [delta]
  · unfold L Finsupp.sum
    rw [Finset.sum_eq_zero (fun j hj ↦ by
      have hne : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp [delta, hne])]
    exact (Finsupp.notMem_support_iff.mp hi).symm

private lemma Q_delta_delta (p : Pair) (w : W) : Q (delta p.val.1) (delta p.val.2) w = w p := by
  have hcoef : ∀ q : Pair,
      delta p.val.1 q.val.1 * delta p.val.2 q.val.2 -
        delta p.val.2 q.val.1 * delta p.val.1 q.val.2 =
        if q = p then 1 else 0 := by
    intro q
    by_cases hqp : q = p
    · subst hqp
      have hne : q.val.1 ≠ q.val.2 := ne_of_lt q.property
      simp [delta, hne, Ne.symm hne]
    · rw [ite_eq_right hqp]
      have h1 : delta p.val.1 q.val.1 * delta p.val.2 q.val.2 = 0 := by
        by_cases ha : q.val.1 = p.val.1
        · have hb : q.val.2 ≠ p.val.2 := fun hb ↦ hqp (Subtype.ext (Prod.ext ha hb))
          simp [delta, hb]
        · simp [delta, ha]
      have h2 : delta p.val.2 q.val.1 * delta p.val.1 q.val.2 = 0 := by
        by_cases ha : q.val.1 = p.val.2
        · have hb : q.val.2 ≠ p.val.1 := by
            intro hb
            have hlt1 : q.val.1 < q.val.2 := q.property
            have hlt2 : p.val.1 < p.val.2 := p.property
            omega
          simp [delta, hb]
        · simp [delta, ha]
      rw [h1, h2, sub_self]
  have hQeq :
      Q (delta p.val.1) (delta p.val.2) w = ∑ q ∈ w.support, (if q = p then 1 else 0) * w q := by
    unfold Q Finsupp.sum
    refine Finset.sum_congr rfl fun q _ ↦ ?_
    dsimp only
    rw [mul_comm (delta p.val.1 q.val.2) (delta p.val.2 q.val.1), hcoef q]
  rw [hQeq]
  by_cases hp : p ∈ w.support
  · rw [Finset.sum_eq_single p (fun q _ hq ↦ by simp [hq]) (fun h ↦ (h hp).elim)]
    simp
  · rw [Finset.sum_eq_zero (fun q hq ↦ by
      have hne : q ≠ p := fun h ↦ hp (h ▸ hq)
      simp [hne])]
    exact (Finsupp.notMem_support_iff.mp hp).symm

/-! ### 4. `G` is maximally almost periodic (MAP) -/

private lemma isMAPGroup_G : IsMAPGroup G := by
  intro g hg
  by_cases hv : g.v ≠ 0
  · obtain ⟨i, hi⟩ : ∃ i : ℕ, g.v i ≠ 0 := by
      by_contra h
      push Not at h
      exact hv (Finsupp.ext h)
    refine ⟨27, rep (delta i) 0, ?_⟩
    intro heq
    have heq' : (permMat (Φ (delta i) 0 g)).val = (permMat 1).val := heq.trans permMat_one.symm
    have h1 : Φ (delta i) 0 g = 1 := permMat_injective heq'
    have ha : L (delta i) g.v = 0 := congr_arg H3.a h1
    rw [L_delta] at ha
    exact hi ha
  · push Not at hv
    have hw : g.w ≠ 0 := fun hw0 ↦ hg (by ext <;> simp [hv, hw0, G_one_v, G_one_w])
    obtain ⟨p, hp⟩ : ∃ p : Pair, g.w p ≠ 0 := by
      by_contra h
      push Not at h
      exact hw (Finsupp.ext h)
    refine ⟨27, rep (delta p.val.1) (delta p.val.2), ?_⟩
    intro heq
    have heq' : (permMat (Φ (delta p.val.1) (delta p.val.2) g)).val = (permMat 1).val :=
      heq.trans permMat_one.symm
    have h1 : Φ (delta p.val.1) (delta p.val.2) g = 1 := permMat_injective heq'
    have hc : Q (delta p.val.1) (delta p.val.2) g.w = 0 := congr_arg H3.c h1
    rw [Q_delta_delta] at hc
    exact hp hc

/-! ### 5. `G` has no finite-index abelian subgroup -/

private lemma no_finite_index_abelian_subgroup :
    ¬ ∃ A : Subgroup G, A.Normal ∧ (∀ a ∈ A, ∀ b ∈ A, a * b = b * a) ∧
      ∃ F : Finset G, ⋃ g ∈ F, (fun x ↦ g * x) '' (A : Set G) = univ := by
  rintro ⟨A, _, hAb, F, hcov⟩
  let u : ℕ → G := fun n ↦ ⟨Finsupp.single n 1, 0⟩
  have hcoset : ∀ n : ℕ, ∃ f : F, ∃ a ∈ A, f.val * a = u n := by
    intro n
    have hmem : u n ∈ ⋃ g ∈ F, (fun x ↦ g * x) '' (A : Set G) := by rw [hcov]; trivial
    rw [mem_iUnion₂] at hmem
    obtain ⟨g, hgF, a, haA, hga⟩ := hmem
    exact ⟨⟨g, hgF⟩, a, haA, hga⟩
  let M : ℕ := F.card
  -- Helper extracting `i < j` in `[offset, offset + M]` with `(u i)⁻¹ * (u j) ∈ A`.
  have hpair : ∀ offset : ℕ,
      ∃ i j : ℕ, offset ≤ i ∧ i < j ∧ j ≤ offset + M ∧ (u i)⁻¹ * u j ∈ A := by
    intro offset
    let pick : Fin (M + 1) → F := fun k ↦ Classical.choose (hcoset (offset + k.val))
    have hcard : Fintype.card F < Fintype.card (Fin (M + 1)) := by
      simp [M]
    obtain ⟨k₁, k₂, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt pick hcard
    have hmemA : ∀ a b : Fin (M + 1), pick a = pick b →
        (u (offset + a.val))⁻¹ * u (offset + b.val) ∈ A := by
      intro a b hab
      obtain ⟨xa, hxaA, hxa⟩ := Classical.choose_spec (hcoset (offset + a.val))
      obtain ⟨xb, hxbA, hxb⟩ := Classical.choose_spec (hcoset (offset + b.val))
      have heq_prod : (u (offset + a.val))⁻¹ * u (offset + b.val) = xa⁻¹ * xb := by
        rw [← hxa, ← hxb, mul_inv_rev, mul_assoc, ← mul_assoc (pick a : G)⁻¹ (pick b : G) xb,
          hab, inv_mul_cancel, one_mul]
      rw [heq_prod]
      exact A.mul_mem (A.inv_mem hxaA) hxbA
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hlt
    · exact ⟨offset + k₁.val, offset + k₂.val, Nat.le_add_right _ _, by omega, by omega,
        hmemA k₁ k₂ heq⟩
    · exact ⟨offset + k₂.val, offset + k₁.val, Nat.le_add_right _ _, by omega, by omega,
        hmemA k₂ k₁ heq.symm⟩
  obtain ⟨i₁, j₁, _, hij₁, hj₁, hxA⟩ := hpair 0
  obtain ⟨i₂, j₂, hi₂, hij₂, _, hyA⟩ := hpair (M + 1)
  let x : G := (u i₁)⁻¹ * u j₁
  let y : G := (u i₂)⁻¹ * u j₂
  have hcomm : x * y = y * x := hAb x hxA y hyA
  let p : Pair := ⟨(i₁, i₂), by omega⟩
  have hxy : (x * y).w p = (y * x).w p := congr_arg (fun g : G ↦ g.w p) hcomm
  simp only [G_mul_w, Finsupp.add_apply, B_apply] at hxy
  have hxv1 : x.v i₁ = -1 := by
    have hne : j₁ ≠ i₁ := ne_of_gt hij₁
    simp [x, u, G_mul_v, G_inv_v, hne]
  have hxv2 : x.v i₂ = 0 := by
    have h1 : i₁ ≠ i₂ := by omega
    have h2 : j₁ ≠ i₂ := by omega
    simp [x, u, G_mul_v, G_inv_v, h1, h2]
  have hyv1 : y.v i₁ = 0 := by
    have h1 : i₂ ≠ i₁ := by omega
    have h2 : j₂ ≠ i₁ := by omega
    simp [y, u, G_mul_v, G_inv_v, h1, h2]
  have hyv2 : y.v i₂ = -1 := by
    have hne : j₂ ≠ i₂ := ne_of_gt hij₂
    simp [y, u, G_mul_v, G_inv_v, hne]
  simp only [p, hxv1, hxv2, hyv1, hyv2] at hxy
  have hcontra : (1 : ZMod 3) = -1 := by
    have h0 : x.w p + y.w p + (-1 * -1 - 0 * 0) = y.w p + x.w p + (0 * 0 - -1 * -1) := hxy
    linear_combination h0
  exact (by decide : (1 : ZMod 3) ≠ -1) hcontra

/-! ### 6. Dual-space escape lemma and absence of nontrivial Bohr-convergent sequences -/

private lemma dual_escape (u : ℕ → V)
    (h : ∀ α : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, L α (u k) = 0) :
    ∃ K₀ : ℕ, ∀ k ≥ K₀, u k = 0 := by
  classical
  by_contra hinf
  push Not at hinf
  have hfin_zero : ∀ S : Finset ℕ, ∃ K : ℕ, ∀ k ≥ K, ∀ i ∈ S, u k i = 0 := by
    intro S
    have hi : ∀ i : ℕ, ∃ K : ℕ, ∀ k ≥ K, u k i = 0 := fun i ↦ by
      obtain ⟨K, hK⟩ := h (delta i)
      exact ⟨K, fun k hk ↦ by simpa [L_delta] using hK k hk⟩
    let Kof : ℕ → ℕ := fun i ↦ Classical.choose (hi i)
    refine ⟨S.sup Kof, fun k hk i hiS ↦ ?_⟩
    exact Classical.choose_spec (hi i) k (le_trans (Finset.le_sup (f := Kof) hiS) hk)
  -- Recursively choose `k_r` with `u (k_r) ≠ 0` and pairwise disjoint supports.
  let nextK : Finset ℕ → ℕ → ℕ := fun S m ↦
    let K1 := Classical.choose (hfin_zero S)
    Classical.choose (hinf (max m K1))
  let recPair : ℕ → ℕ × Finset ℕ := fun r ↦
    Nat.rec
      (let k0 := Classical.choose (hinf 0); (k0, (u k0).support))
      (fun _ prev ↦
        let k := nextK prev.2 (prev.1 + 1)
        (k, prev.2 ∪ (u k).support))
      r
  let seq : ℕ → ℕ := fun r ↦ (recPair r).1
  let Bset : ℕ → Finset ℕ := fun r ↦ (recPair r).2
  have hseq_ne : ∀ r, u (seq r) ≠ 0 := by
    intro r
    cases r with
    | zero => exact (Classical.choose_spec (hinf 0)).2
    | succ r => exact (Classical.choose_spec (hinf _)).2
  have hseq_lt : ∀ r, seq r < seq (r + 1) := by
    intro r
    have hge := (Classical.choose_spec
      (hinf (max (seq r + 1) (Classical.choose (hfin_zero (Bset r)))))).1
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_trans (le_max_left _ _) hge)
  have hseq_ge : ∀ r, r ≤ seq r := by
    intro r
    induction r with
    | zero => exact Nat.zero_le _
    | succ r ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hseq_lt r))
  have hB_sub : ∀ r, (u (seq r)).support ⊆ Bset r := by
    intro r
    cases r with
    | zero => exact Subset.rfl
    | succ r => exact Finset.subset_union_right
  have hB_mono : ∀ {a b : ℕ}, a ≤ b → Bset a ⊆ Bset b := by
    intro a b hab
    induction hab with
    | refl => exact Subset.rfl
    | step _ ih => exact Subset.trans ih Finset.subset_union_left
  have hdisj_prev : ∀ r, ∀ i ∈ Bset r, u (seq (r + 1)) i = 0 := by
    intro r i hi
    have hge := (Classical.choose_spec
      (hinf (max (seq r + 1) (Classical.choose (hfin_zero (Bset r)))))).1
    exact Classical.choose_spec (hfin_zero (Bset r)) (seq (r + 1))
      (le_trans (le_max_right _ _) hge) i hi
  have hpick : ∀ r, ∃ i : ℕ, i ∈ (u (seq r)).support := by
    intro r
    by_contra hemp
    push Not at hemp
    exact hseq_ne r (Finsupp.ext fun i ↦ Finsupp.notMem_support_iff.mp (hemp i))
  let idx : ℕ → ℕ := fun r ↦ Classical.choose (hpick r)
  have hidx_mem : ∀ r, idx r ∈ (u (seq r)).support := fun r ↦ Classical.choose_spec (hpick r)
  have hidx_ne : ∀ r m, r ≠ m → idx m ∉ (u (seq r)).support := by
    intro r m hne hmem
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · -- `r < m`, so `idx m` lies in `(u (seq m)).support`, disjoint from `Bset (m - 1) ⊇ Bset r`.
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hinB : idx (r + d + 1) ∈ Bset (r + d) :=
        hB_mono (Nat.le_add_right r d) (hB_sub r hmem)
      have hzero : u (seq (r + d + 1)) (idx (r + d + 1)) = 0 := hdisj_prev (r + d) _ hinB
      exact (Finsupp.mem_support_iff.mp (hidx_mem (r + d + 1))) hzero
    · -- `m < r`, so `idx m ∈ Bset m ⊆ Bset (r - 1)`, hence `u (seq r) (idx m) = 0`.
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hinB : idx m ∈ Bset (m + d) :=
        hB_mono (Nat.le_add_right m d) (hB_sub m (hidx_mem m))
      have hzero : u (seq (m + d + 1)) (idx m) = 0 := hdisj_prev (m + d) _ hinB
      exact (Finsupp.mem_support_iff.mp hmem) hzero
  let α : ℕ → ZMod 3 := fun t ↦ if ∃ m : ℕ, t = idx m then 1 else 0
  obtain ⟨K, hK⟩ := h α
  have hL : L α (u (seq K)) = u (seq K) (idx K) := by
    unfold L Finsupp.sum
    rw [Finset.sum_eq_single (idx K)
      (fun j hj hne ↦ by
        have hno : ¬ ∃ m : ℕ, j = idx m := by
          rintro ⟨m, rfl⟩
          have hKm : K ≠ m := fun e ↦ hne (e ▸ rfl)
          exact hidx_ne K m hKm hj
        simp [α, hno])
      (fun h ↦ (h (hidx_mem K)).elim)]
    have hex : ∃ m : ℕ, idx K = idx m := ⟨K, rfl⟩
    simp [α, hex]
  have hzero : L α (u (seq K)) = 0 := hK (seq K) (hseq_ge K)
  rw [hL] at hzero
  exact (Finsupp.mem_support_iff.mp (hidx_mem K)) hzero

/-- Vertex support of `w : W`: all coordinates appearing in pairs of `w.support`. -/
private def Vsupp (w : W) : Finset ℕ :=
  w.support.biUnion fun p ↦ {p.val.1, p.val.2}

/-- Row functional `row i w : V` representing `j ↦ M(w)_{i, j}`. -/
private noncomputable def row (i : ℕ) (w : W) : V :=
  Finsupp.onFinset (Vsupp w)
    (fun j ↦ if h : i < j then w ⟨(i, j), h⟩ else if h' : j < i then -w ⟨(j, i), h'⟩ else 0)
    (by
      intro j hj
      by_cases h1 : i < j
      · simp only [dite_eq_left h1] at hj
        exact Finset.mem_biUnion.mpr ⟨⟨(i, j), h1⟩, Finsupp.mem_support_iff.mpr hj, by simp⟩
      · by_cases h2 : j < i
        · simp only [dite_eq_right h1, dite_eq_left h2, neg_ne_zero] at hj
          exact Finset.mem_biUnion.mpr ⟨⟨(j, i), h2⟩, Finsupp.mem_support_iff.mpr hj, by simp⟩
        · simp only [dite_eq_right h1, dite_eq_right h2] at hj
          exact (hj rfl).elim)

private lemma row_apply (i : ℕ) (w : W) (j : ℕ) :
    row i w j = if h : i < j then w ⟨(i, j), h⟩ else if h' : j < i then -w ⟨(j, i), h'⟩ else 0 := by
  simp [row]

private lemma L_row_eq_Q_delta (i : ℕ) (β : ℕ → ZMod 3) (w : W) :
    L β (row i w) = Q (delta i) β w := by
  have hsup : (row i w).support ⊆ Vsupp w := by
    intro j hj
    have hne : row i w j ≠ 0 := Finsupp.mem_support_iff.mp hj
    rw [row_apply] at hne
    by_cases h1 : i < j
    · simp only [dite_eq_left h1] at hne
      exact Finset.mem_biUnion.mpr ⟨⟨(i, j), h1⟩, Finsupp.mem_support_iff.mpr hne, by simp⟩
    · by_cases h2 : j < i
      · simp only [dite_eq_right h1, dite_eq_left h2, neg_ne_zero] at hne
        exact Finset.mem_biUnion.mpr ⟨⟨(j, i), h2⟩, Finsupp.mem_support_iff.mpr hne, by simp⟩
      · simp only [dite_eq_right h1, dite_eq_right h2] at hne
        exact (hne rfl).elim
  rw [L_eq_sum_of_support_subset β (row i w) hsup]
  -- Split `Vsupp w` into `j > i` and `j < i` and match with `w.support`.
  let S_gt := (Vsupp w).filter (fun j ↦ i < j)
  let S_lt := (Vsupp w).filter (fun j ↦ j < i)
  let S_eq := (Vsupp w).filter (fun j ↦ j = i)
  have hpart : S_gt ∪ S_lt ∪ S_eq = Vsupp w := by
    ext j
    simp only [S_gt, S_lt, S_eq, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hj
      rcases lt_trichotomy j i with h | h | h
      · exact Or.inl (Or.inr ⟨hj, h⟩)
      · exact Or.inr ⟨hj, h⟩
      · exact Or.inl (Or.inl ⟨hj, h⟩)
  have hd1 : Disjoint S_gt S_lt := by
    rw [Finset.disjoint_left]; intro j h1 h2
    simp only [S_gt, S_lt, Finset.mem_filter] at h1 h2
    exact lt_asymm h1.2 h2.2
  have hd2 : Disjoint (S_gt ∪ S_lt) S_eq := by
    rw [Finset.disjoint_left]; intro j h1 h2
    simp only [S_gt, S_lt, S_eq, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact ne_of_gt h1.2 h2.2
    · exact ne_of_lt h1.2 h2.2
  rw [← hpart, Finset.sum_union hd2, Finset.sum_union hd1]
  have hSeq : ∑ j ∈ S_eq, β j * row i w j = 0 := by
    refine Finset.sum_eq_zero fun j hj ↦ ?_
    have hji : j = i := (Finset.mem_filter.mp hj).2
    subst hji
    simp [row_apply]
  rw [hSeq, add_zero]
  -- Now split `w.support` into `p.val.1 = i`, `p.val.2 = i`, and neither.
  let W1 := w.support.filter (fun p : Pair ↦ p.val.1 = i)
  let W2 := w.support.filter (fun p : Pair ↦ p.val.2 = i)
  let W0 := w.support.filter (fun p : Pair ↦ p.val.1 ≠ i ∧ p.val.2 ≠ i)
  have hWpart : W1 ∪ W2 ∪ W0 = w.support := by
    ext p
    simp only [W1, W2, W0, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hp
      by_cases h1 : p.val.1 = i
      · exact Or.inl (Or.inl ⟨hp, h1⟩)
      · by_cases h2 : p.val.2 = i
        · exact Or.inl (Or.inr ⟨hp, h2⟩)
        · exact Or.inr ⟨hp, h1, h2⟩
  have hWd1 : Disjoint W1 W2 := by
    rw [Finset.disjoint_left]; intro p h1 h2
    simp only [W1, W2, Finset.mem_filter] at h1 h2
    exact ne_of_lt p.property (h1.2.trans h2.2.symm)
  have hWd2 : Disjoint (W1 ∪ W2) W0 := by
    rw [Finset.disjoint_left]; intro p h1 h2
    simp only [W1, W2, W0, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact h2.2.1 h1.2
    · exact h2.2.2 h1.2
  unfold Q Finsupp.sum
  rw [← hWpart, Finset.sum_union hWd2, Finset.sum_union hWd1]
  have hW0 : ∑ p ∈ W0, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p = 0 := by
    refine Finset.sum_eq_zero fun p hp ↦ ?_
    have hne := (Finset.mem_filter.mp hp).2
    simp [delta, hne.1, hne.2]
  rw [hW0, add_zero]
  have hsum1 : ∑ j ∈ S_gt, β j * row i w j =
      ∑ p ∈ W1, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p := by
    have hgt_sub : ∀ j ∈ S_gt, j ∉ (W1.image (fun p : Pair ↦ p.val.2)) → β j * row i w j = 0 := by
      intro j hj hnot
      have hlt : i < j := (Finset.mem_filter.mp hj).2
      rw [row_apply, dite_eq_left hlt]
      by_cases hw0 : w ⟨(i, j), hlt⟩ = 0
      · rw [hw0, mul_zero]
      · exfalso
        apply hnot
        exact Finset.mem_image.mpr ⟨⟨(i, j), hlt⟩,
          Finset.mem_filter.mpr ⟨Finsupp.mem_support_iff.mpr hw0, rfl⟩, rfl⟩
    have himg_sub : W1.image (fun p : Pair ↦ p.val.2) ⊆ S_gt := by
      intro j hj
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hj
      obtain ⟨hps, hpi⟩ := Finset.mem_filter.mp hp
      refine Finset.mem_filter.mpr ⟨?_, hpi ▸ p.property⟩
      exact Finset.mem_biUnion.mpr ⟨p, hps, by simp⟩
    rw [← Finset.sum_subset himg_sub hgt_sub]
    rw [Finset.sum_image (by
      intro p₁ hp₁ p₂ hp₂ heq
      have h1 : p₁.val.1 = i := (Finset.mem_filter.mp hp₁).2
      have h2 : p₂.val.1 = i := (Finset.mem_filter.mp hp₂).2
      exact Subtype.ext (Prod.ext (h1.trans h2.symm) heq))]
    refine Finset.sum_congr rfl fun p hp ↦ ?_
    have h1 : p.val.1 = i := (Finset.mem_filter.mp hp).2
    have hlt : i < p.val.2 := h1 ▸ p.property
    have hne : p.val.2 ≠ i := ne_of_gt hlt
    rw [row_apply, dite_eq_left hlt]
    have hpeq : (⟨(i, p.val.2), hlt⟩ : Pair) = p := Subtype.ext (Prod.ext h1.symm rfl)
    rw [hpeq]
    simp [delta, h1, hne]
  have hsum2 : ∑ j ∈ S_lt, β j * row i w j =
      ∑ p ∈ W2, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p := by
    have hlt_sub : ∀ j ∈ S_lt, j ∉ (W2.image (fun p : Pair ↦ p.val.1)) → β j * row i w j = 0 := by
      intro j hj hnot
      have hlt : j < i := (Finset.mem_filter.mp hj).2
      have hnotgt : ¬ i < j := not_lt_of_gt hlt
      rw [row_apply, dite_eq_right hnotgt, dite_eq_left hlt]
      by_cases hw0 : w ⟨(j, i), hlt⟩ = 0
      · rw [hw0, neg_zero, mul_zero]
      · exfalso
        apply hnot
        exact Finset.mem_image.mpr ⟨⟨(j, i), hlt⟩,
          Finset.mem_filter.mpr ⟨Finsupp.mem_support_iff.mpr hw0, rfl⟩, rfl⟩
    have himg_sub : W2.image (fun p : Pair ↦ p.val.1) ⊆ S_lt := by
      intro j hj
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hj
      obtain ⟨hps, hpi⟩ := Finset.mem_filter.mp hp
      refine Finset.mem_filter.mpr ⟨?_, hpi ▸ p.property⟩
      exact Finset.mem_biUnion.mpr ⟨p, hps, by simp⟩
    rw [← Finset.sum_subset himg_sub hlt_sub]
    rw [Finset.sum_image (by
      intro p₁ hp₁ p₂ hp₂ heq
      have h1 : p₁.val.2 = i := (Finset.mem_filter.mp hp₁).2
      have h2 : p₂.val.2 = i := (Finset.mem_filter.mp hp₂).2
      exact Subtype.ext (Prod.ext heq (h1.trans h2.symm)))]
    refine Finset.sum_congr rfl fun p hp ↦ ?_
    have h2 : p.val.2 = i := (Finset.mem_filter.mp hp).2
    have hlt : p.val.1 < i := h2 ▸ p.property
    have hnotgt : ¬ i < p.val.1 := not_lt_of_gt hlt
    have hne : p.val.1 ≠ i := ne_of_lt hlt
    rw [row_apply, dite_eq_right hnotgt, dite_eq_left hlt]
    have hpeq : (⟨(p.val.1, i), hlt⟩ : Pair) = p := Subtype.ext (Prod.ext rfl h2.symm)
    rw [hpeq]
    simp [delta, h2, hne]
  rw [hsum1, hsum2]

/-- Four-point bilinear identity for `Q`: changing `α` at `i*` and `β` at `j*` (`i* < j*`)
extracts `w ⟨(i*, j*), _⟩` when `i*, j*` are outside the supports of `α, β`. -/
private lemma Q_four_point (α β : ℕ → ZMod 3) (w : W) (p : Pair) :
    let α1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 1 else α t
    let α0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 0 else α t
    let β1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 1 else β t
    let β0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 0 else β t
    Q α1 β1 w - Q α1 β0 w - Q α0 β1 w + Q α0 β0 w = w p := by
  intro α1 α0 β1 β0
  have hα : ∀ t, α1 t - α0 t = delta p.val.1 t := fun t ↦ by
    by_cases h : t = p.val.1 <;> simp [α1, α0, delta, h]
  have hβ : ∀ t, β1 t - β0 t = delta p.val.2 t := fun t ↦ by
    by_cases h : t = p.val.2 <;> simp [β1, β0, delta, h]
  have hcomb : Q α1 β1 w - Q α1 β0 w - Q α0 β1 w + Q α0 β0 w =
      Q (delta p.val.1) (delta p.val.2) w := by
    unfold Q Finsupp.sum
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun q _ ↦ ?_
    dsimp only
    have ha1 := hα q.val.1
    have ha2 := hα q.val.2
    have hb1 := hβ q.val.1
    have hb2 := hβ q.val.2
    rw [← ha1, ← ha2, ← hb1, ← hb2]
    ring
  rw [hcomb, Q_delta_delta]

private lemma Q_congr_on_Vsupp {α₁ α₂ β₁ β₂ : ℕ → ZMod 3} {w : W}
    (hα : ∀ t ∈ Vsupp w, α₁ t = α₂ t) (hβ : ∀ t ∈ Vsupp w, β₁ t = β₂ t) :
    Q α₁ β₁ w = Q α₂ β₂ w := by
  unfold Q Finsupp.sum
  refine Finset.sum_congr rfl fun p hp ↦ ?_
  dsimp only
  have h1 : p.val.1 ∈ Vsupp w := Finset.mem_biUnion.mpr ⟨p, hp, by simp⟩
  have h2 : p.val.2 ∈ Vsupp w := Finset.mem_biUnion.mpr ⟨p, hp, by simp⟩
  rw [hα _ h1, hα _ h2, hβ _ h1, hβ _ h2]

private structure CaseBState where
  k : ℕ
  B : Finset ℕ
  α : ℕ → ZMod 3
  β : ℕ → ZMod 3

private lemma caseB_contradiction (w : ℕ → W) (K₀ : ℕ)
    (hQ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Q α β (w k) = 0)
    (hCaseB : ∀ (B : Finset ℕ) (K : ℕ),
      ∃ k ≥ K, ∃ p ∈ (w k).support, p.val.1 ∉ B ∧ p.val.2 ∉ B) : False := by
  classical
  have hext : ∀ (B : Finset ℕ) (α β : ℕ → ZMod 3) (k : ℕ) (p : Pair),
      p ∈ (w k).support → p.val.1 ∉ B → p.val.2 ∉ B →
      ∃ α' β' : ℕ → ZMod 3,
        (∀ t ∈ B, α' t = α t) ∧ (∀ t ∈ B, β' t = β t) ∧ Q α' β' (w k) ≠ 0 := by
    intro B α β k p hp h1 h2
    let α1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 1 else α t
    let α0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 0 else α t
    let β1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 1 else β t
    let β0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 0 else β t
    have h4 := Q_four_point α β (w k) p
    have hne : w k p ≠ 0 := Finsupp.mem_support_iff.mp hp
    have hα1B : ∀ t ∈ B, α1 t = α t := fun t ht ↦ by
      simp [α1, show t ≠ p.val.1 from fun e ↦ h1 (e ▸ ht)]
    have hα0B : ∀ t ∈ B, α0 t = α t := fun t ht ↦ by
      simp [α0, show t ≠ p.val.1 from fun e ↦ h1 (e ▸ ht)]
    have hβ1B : ∀ t ∈ B, β1 t = β t := fun t ht ↦ by
      simp [β1, show t ≠ p.val.2 from fun e ↦ h2 (e ▸ ht)]
    have hβ0B : ∀ t ∈ B, β0 t = β t := fun t ht ↦ by
      simp [β0, show t ≠ p.val.2 from fun e ↦ h2 (e ▸ ht)]
    by_cases c11 : Q α1 β1 (w k) ≠ 0
    · exact ⟨α1, β1, hα1B, hβ1B, c11⟩
    · by_cases c10 : Q α1 β0 (w k) ≠ 0
      · exact ⟨α1, β0, hα1B, hβ0B, c10⟩
      · by_cases c01 : Q α0 β1 (w k) ≠ 0
        · exact ⟨α0, β1, hα0B, hβ1B, c01⟩
        · by_cases c00 : Q α0 β0 (w k) ≠ 0
          · exact ⟨α0, β0, hα0B, hβ0B, c00⟩
          · push Not at c11 c10 c01 c00
            exfalso
            apply hne
            rw [← h4, c11, c10, c01, c00]
            ring
  let nextState : CaseBState → CaseBState := fun prev ↦
    let hstep := hCaseB prev.B (prev.k + 1)
    let k' := Classical.choose hstep
    let hp' := Classical.choose_spec hstep
    let p' := Classical.choose hp'.2
    let hpp' := Classical.choose_spec hp'.2
    let hpair' := hext prev.B prev.α prev.β k' p' hpp'.1 hpp'.2.1 hpp'.2.2
    let α' := Classical.choose hpair'
    let β' := Classical.choose (Classical.choose_spec hpair')
    ⟨k', prev.B ∪ Vsupp (w k'), α', β'⟩
  have hnext : ∀ prev : CaseBState,
      prev.k < (nextState prev).k ∧
      (nextState prev).B = prev.B ∪ Vsupp (w (nextState prev).k) ∧
      (∀ t ∈ prev.B, (nextState prev).α t = prev.α t) ∧
      (∀ t ∈ prev.B, (nextState prev).β t = prev.β t) ∧
      Q (nextState prev).α (nextState prev).β (w (nextState prev).k) ≠ 0 := by
    intro prev
    set hstep := hCaseB prev.B (prev.k + 1)
    set k' := Classical.choose hstep
    set hp' := Classical.choose_spec hstep
    set p' := Classical.choose hp'.2
    set hpp' := Classical.choose_spec hp'.2
    set hpair' := hext prev.B prev.α prev.β k' p' hpp'.1 hpp'.2.1 hpp'.2.2
    have hspec := Classical.choose_spec (Classical.choose_spec hpair')
    exact ⟨hp'.1, rfl, hspec.1, hspec.2.1, hspec.2.2⟩
  let baseSpec := hCaseB ∅ K₀
  let k0 := Classical.choose baseSpec
  let p0 := Classical.choose (Classical.choose_spec baseSpec).2
  let state : ℕ → CaseBState := fun r ↦
    Nat.rec ⟨k0, Vsupp (w k0), delta p0.val.1, delta p0.val.2⟩ (fun _ prev ↦ nextState prev) r
  have hstate_succ : ∀ r, state (r + 1) = nextState (state r) := fun _ ↦ rfl
  have hVsub : ∀ r, Vsupp (w (state r).k) ⊆ (state r).B := by
    intro r
    cases r with
    | zero => exact Subset.rfl
    | succ r =>
      rw [hstate_succ, (hnext (state r)).2.1]
      exact Finset.subset_union_right
  have hBmono : ∀ {a b : ℕ}, a ≤ b → (state a).B ⊆ (state b).B := by
    intro a b hab
    induction hab with
    | refl => exact Subset.rfl
    | @step m _ ih =>
      rw [hstate_succ, (hnext (state m)).2.1]
      exact Subset.trans ih Finset.subset_union_left
  have hα_agree : ∀ {a b : ℕ}, a ≤ b → ∀ t ∈ (state a).B, (state b).α t = (state a).α t := by
    intro a b hab
    induction hab with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro t ht
      have htm : t ∈ (state m).B := hBmono hm ht
      rw [hstate_succ]
      exact ((hnext (state m)).2.2.1 t htm).trans (ih t ht)
  have hβ_agree : ∀ {a b : ℕ}, a ≤ b → ∀ t ∈ (state a).B, (state b).β t = (state a).β t := by
    intro a b hab
    induction hab with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro t ht
      have htm : t ∈ (state m).B := hBmono hm ht
      rw [hstate_succ]
      exact ((hnext (state m)).2.2.2.1 t htm).trans (ih t ht)
  have hQne : ∀ r, Q (state r).α (state r).β (w (state r).k) ≠ 0 := by
    intro r
    cases r with
    | zero =>
      change Q (delta p0.val.1) (delta p0.val.2) (w k0) ≠ 0
      rw [Q_delta_delta]
      exact Finsupp.mem_support_iff.mp
        (Classical.choose_spec (Classical.choose_spec baseSpec).2).1
    | succ r =>
      rw [hstate_succ]
      exact (hnext (state r)).2.2.2.2
  have hk_lt : ∀ r, (state r).k < (state (r + 1)).k := by
    intro r
    rw [hstate_succ]
    exact (hnext (state r)).1
  have hk_ge : ∀ r, r ≤ (state r).k := by
    intro r
    induction r with
    | zero => exact Nat.zero_le _
    | succ r ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hk_lt r))
  let α : ℕ → ZMod 3 := fun t ↦
    if h : ∃ r : ℕ, t ∈ (state r).B then (state (Classical.choose h)).α t else 0
  let β : ℕ → ZMod 3 := fun t ↦
    if h : ∃ r : ℕ, t ∈ (state r).B then (state (Classical.choose h)).β t else 0
  have hα_global : ∀ r, ∀ t ∈ (state r).B, α t = (state r).α t := by
    intro r t ht
    have hex : ∃ m : ℕ, t ∈ (state m).B := ⟨r, ht⟩
    simp only [α, dite_eq_left hex]
    set m := Classical.choose hex
    have htm : t ∈ (state m).B := Classical.choose_spec hex
    rcases le_total r m with hle | hle
    · exact hα_agree hle t ht
    · exact (hα_agree hle t htm).symm
  have hβ_global : ∀ r, ∀ t ∈ (state r).B, β t = (state r).β t := by
    intro r t ht
    have hex : ∃ m : ℕ, t ∈ (state m).B := ⟨r, ht⟩
    simp only [β, dite_eq_left hex]
    set m := Classical.choose hex
    have htm : t ∈ (state m).B := Classical.choose_spec hex
    rcases le_total r m with hle | hle
    · exact hβ_agree hle t ht
    · exact (hβ_agree hle t htm).symm
  obtain ⟨K, hK⟩ := hQ0 α β
  have hzero : Q α β (w (state K).k) = 0 := hK (state K).k (hk_ge K)
  have heq : Q α β (w (state K).k) = Q (state K).α (state K).β (w (state K).k) :=
    Q_congr_on_Vsupp
      (fun t ht ↦ hα_global K t (hVsub K ht))
      (fun t ht ↦ hβ_global K t (hVsub K ht))
  exact hQne K (heq.symm.trans hzero)

private lemma no_bohr_convergent_seq :
    ¬ ∃ (s : ℕ → G) (x : G), Injective s ∧
      ∀ (n : ℕ) (π : FinUnitaryRep G n), Tendsto (fun k ↦ π.val (s k)) atTop (𝓝 (π.val x)) := by
  rintro ⟨s, x, hsinj, hconv⟩
  let t : ℕ → G := fun k ↦ x⁻¹ * s k
  have htinj : Injective t := fun k₁ k₂ h ↦ hsinj (mul_left_cancel h)
  have hΦ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Φ α β (t k) = 1 := by
    intro α β
    obtain ⟨K, hK⟩ := eventually_eq_of_tendsto_permMat (hconv 27 (rep α β))
    refine ⟨K, fun k hk ↦ ?_⟩
    simp only [t, map_mul, map_inv, hK k hk, inv_mul_cancel]
  have hv_zero : ∃ K₀ : ℕ, ∀ k ≥ K₀, (t k).v = 0 := by
    apply dual_escape (fun k ↦ (t k).v)
    intro α
    obtain ⟨K, hK⟩ := hΦ0 α 0
    exact ⟨K, fun k hk ↦ congr_arg H3.a (hK k hk)⟩
  obtain ⟨K₀, hK₀⟩ := hv_zero
  let w : ℕ → W := fun k ↦ (t k).w
  have hw_inj : ∀ k₁ ≥ K₀, ∀ k₂ ≥ K₀, w k₁ = w k₂ → k₁ = k₂ := by
    intro k₁ hk₁ k₂ hk₂ heq
    apply htinj
    ext p
    · rw [hK₀ k₁ hk₁, hK₀ k₂ hk₂]
    · exact congr_arg (fun z : W ↦ z p) heq
  have hQ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Q α β (w k) = 0 := by
    intro α β
    obtain ⟨K, hK⟩ := hΦ0 α β
    exact ⟨K, fun k hk ↦ congr_arg H3.c (hK k hk)⟩
  by_cases hCaseA :
      ∃ B : Finset ℕ, ∃ K₁ : ℕ, K₀ ≤ K₁ ∧
        ∀ k ≥ K₁, ∀ p ∈ (w k).support, p.val.1 ∈ B ∨ p.val.2 ∈ B
  · obtain ⟨B, K₁, hK01, hhit⟩ := hCaseA
    have hrow_zero : ∀ i : ℕ, ∃ K : ℕ, ∀ k ≥ K, row i (w k) = 0 := by
      intro i
      apply dual_escape (fun k ↦ row i (w k))
      intro β
      obtain ⟨K, hK⟩ := hQ0 (delta i) β
      exact ⟨K, fun k hk ↦ by rw [L_row_eq_Q_delta]; exact hK k hk⟩
    let Kof : ℕ → ℕ := fun i ↦ Classical.choose (hrow_zero i)
    let Kstar : ℕ := max K₁ (B.sup Kof)
    have hw_all_zero : ∀ k ≥ Kstar, w k = 0 := by
      intro k hk
      ext p
      by_contra hne
      have hp : p ∈ (w k).support := Finsupp.mem_support_iff.mpr hne
      rcases hhit k (le_trans (le_max_left _ _) hk) p hp with h1 | h2
      · have hrow : row p.val.1 (w k) = 0 :=
          Classical.choose_spec (hrow_zero p.val.1) k
            (le_trans (Finset.le_sup (f := Kof) h1) (le_trans (le_max_right _ _) hk))
        have hv : row p.val.1 (w k) p.val.2 = 0 := by rw [hrow]; rfl
        rw [row_apply, dite_eq_left p.property] at hv
        exact hne hv
      · have hrow : row p.val.2 (w k) = 0 :=
          Classical.choose_spec (hrow_zero p.val.2) k
            (le_trans (Finset.le_sup (f := Kof) h2) (le_trans (le_max_right _ _) hk))
        have hv : row p.val.2 (w k) p.val.1 = 0 := by rw [hrow]; rfl
        rw [row_apply, dite_eq_right (not_lt_of_gt p.property),
          dite_eq_left p.property, neg_eq_zero] at hv
        exact hne hv
    have heq : w Kstar = w (Kstar + 1) := by
      rw [hw_all_zero Kstar le_rfl, hw_all_zero (Kstar + 1) (Nat.le_succ _)]
    have hcontra := hw_inj Kstar (le_trans hK01 (le_max_left _ _))
      (Kstar + 1) (le_trans hK01 (le_trans (le_max_left _ _) (Nat.le_succ _))) heq
    omega
  · apply caseB_contradiction w K₀ hQ0
    intro B K
    by_contra hno
    push Not at hno
    apply hCaseA
    refine ⟨B, max K₀ K, le_max_left _ _, fun k hk p hp ↦ ?_⟩
    have h1 := hno k (le_trans (le_max_right _ _) hk) p hp
    tauto

/-- Disproof of `Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite`
(TBE-OP-0670): the discrete free 2-step nilpotent group of exponent 3 on `ℕ` is MAP and has no
nontrivial Bohr-convergent sequence, yet has no finite-index abelian subgroup. -/
theorem disproved : ¬ Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite := by
  intro h
  exact no_finite_index_abelian_subgroup (h G inferInstance isMAPGroup_G no_bohr_convergent_seq)

end TopologyByExample.OpenProblems.Solutions.TbeOp0670
