/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyFaces
public import TopologyByExample.Theorems.KanHomotopyGroup

/-!
# Homotopies of simplices, simplex by simplex

A homotopy of an `l`-simplex `τ` of a simplicial set is recorded, following the combinatorial
description of homotopies of simplicial maps, as the `l + 1` nondegenerate `(l + 1)`-simplices
`h 0, …, h l` of a prism: `h 0` starts at `τ` (its face `0`), consecutive ones share a face,
and the other faces are the homotopies of the faces of `τ`
(`TopologyByExample.KanHomotopy.Ext`). In a Kan complex, homotopies of the faces of `τ` extend
to a homotopy of `τ` (`TopologyByExample.KanHomotopy.exists_ext`): this is the homotopy
extension property, proved by filling `l + 1` horns in turn.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}}

/-- The identities satisfied by the first `J + 1` simplices `h 0, …, h J` of a homotopy of
an `(l + 1)`-simplex `τ`, given homotopies `A` of the `l`-simplices. -/
structure Ext {l : ℕ} (A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (τ : X _⦋l + 1⦌) (J : ℕ)
    (h : ℕ → X _⦋l + 1 + 1⦌) : Prop where
  g1 : fc 0 (h 0) = τ
  g2 (j : ℕ) : 1 ≤ j → j ≤ J → fc j (h j) = fc j (h (j - 1))
  g3 (i j : ℕ) : i < j → j ≤ J → fc i (h j) = A (fc i τ) (j - 1)
  g4 (i j : ℕ) : j + 1 < i → i ≤ l + 2 → j ≤ J → fc i (h j) = A (fc (i - 1) τ) j

/-- A family of homotopies of all `(l + 1)`-simplices, compatible with the homotopies `A` of
the `l`-simplices. -/
def LevelGood {l : ℕ} (A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (B : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌) :
    Prop :=
  ∀ τ, Ext A τ (l + 1) (B τ)

section

variable {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌} {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌}

lemma LevelGood.g1 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) : fc 0 (A τ 0) = τ := (hA τ).g1

lemma LevelGood.g2 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (j : ℕ) (h₁ : 1 ≤ j)
    (h₂ : j ≤ l + 1) : fc j (A τ j) = fc j (A τ (j - 1)) := (hA τ).g2 j h₁ h₂

lemma LevelGood.g3 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (i j : ℕ) (h₁ : i < j)
    (h₂ : j ≤ l + 1) : fc i (A τ j) = A' (fc i τ) (j - 1) := (hA τ).g3 i j h₁ h₂

lemma LevelGood.g4 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (i j : ℕ) (h₁ : j + 1 < i)
    (h₂ : i ≤ l + 2) : fc i (A τ j) = A' (fc (i - 1) τ) j := (hA τ).g4 i j h₁ h₂ (by omega)

end

/-- One step of the homotopy extension: the simplex `h (J + 1)`. -/
lemma Ext.step [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) {τ : X _⦋l + 1 + 1⦌}
    {J : ℕ} (hJ : J + 1 ≤ l + 2) {h : ℕ → X _⦋l + 1 + 1 + 1⦌} (hh : Ext A τ J h) :
    ∃ h' : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ (J + 1) h' := by
  obtain ⟨w, hw⟩ := exists_fill (d := l + 1) (J + 2) (by omega)
    (fun i ↦ if i < J + 1 then A (fc i τ) J else if i = J + 1 then fc (J + 1) (h J) else
      A (fc (i - 1) τ) (J + 1)) (by
    intro i j hij hj hic hjc
    split_ifs <;> subst_vars <;> (try (exfalso; omega))
    · rw [hA.g3 _ _ _ (by omega) (by omega), hA.g3 _ _ _ (by omega) (by omega),
        fc_fc _ hij (by omega)]
    · rw [Nat.add_sub_cancel, fc_fc _ (by omega) (by omega), Nat.add_sub_cancel]
      rcases Nat.lt_or_ge i J with hiJ | hiJ
      · rw [hh.g3 _ _ hiJ le_rfl]
        obtain ⟨J, rfl⟩ : ∃ J', J = J' + 1 := ⟨J - 1, by omega⟩
        rw [hA.g2 _ _ (by omega) (by omega)]
      · obtain rfl : i = J := by omega
        rcases Nat.eq_zero_or_pos i with rfl | hi
        · rw [hh.g1, hA.g1]
        · obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
          have e := fc_fc (h i) (i := i + 1) (j := i + 1 + 1) (by omega) (by omega)
          simp only [Nat.add_sub_cancel] at e
          rw [hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← e,
            hh.g4 _ _ (by omega) (by omega) (by omega), hA.g2 _ _ (by omega) (by omega)]
          rfl
    · rw [hA.g3 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i < j - 1 by omega) (by omega), Nat.add_sub_cancel]
    · rw [hA.g2 _ _ (by omega) (by omega), Nat.add_sub_cancel,
        ← fc_fc _ (show J + 1 < j by omega) (by omega), hh.g4 _ _ (by omega) (by omega) le_rfl]
    · rw [hA.g4 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i - 1 < j - 1 by omega) (by omega)])
  refine ⟨fun j ↦ if j = J + 1 then w else h j, ?_, ?_, ?_, ?_⟩
  · simpa using hh.g1
  · intro j h₁ h₂
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, show j - 1 ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g2 j h₁ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel]
      rw [hw _ (by omega) (by omega)]
      simp
  · intro i j h₁ h₂
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g3 i j h₁ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel]
      rw [hw _ (by omega) (by omega)]
      simp [h₁]
  · intro i j h₁ h₂ h₃
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g4 i j h₁ h₂ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte]
      rw [hw _ (by omega) (by omega)]
      simp [show ¬ i < J + 1 by omega, show i ≠ J + 1 by omega]

/-- The first simplex `h 0` of a homotopy extension. -/
lemma Ext.zero [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) (τ : X _⦋l + 1 + 1⦌) :
    ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ 0 h := by
  obtain ⟨w, hw⟩ := exists_fill (d := l + 1) 1 (by omega)
    (fun i ↦ if i = 0 then τ else A (fc (i - 1) τ) 0) (by
    intro i j hij hj hic hjc
    split_ifs <;> subst_vars <;> (try (exfalso; omega))
    · rw [hA.g1]
    · rw [hA.g4 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i - 1 < j - 1 by omega) (by omega)])
  refine ⟨fun _ ↦ w, ?_, fun j h₁ h₂ ↦ by omega, fun i j h₁ h₂ ↦ by omega, ?_⟩
  · rw [hw 0 (by omega) (by omega)]
    simp
  · intro i j h₁ h₂ h₃
    obtain rfl : j = 0 := by omega
    rw [hw i (by omega) (by omega)]
    simp [show i ≠ 0 by omega]

/-- **Homotopy extension**, one simplex at a time: homotopies of the faces of a simplex extend
to a homotopy of the simplex. -/
lemma exists_ext [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) (τ : X _⦋l + 1 + 1⦌) :
    ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ (l + 2) h := by
  suffices ∀ J ≤ l + 2, ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ J h from this _ le_rfl
  intro J hJ
  induction J with
  | zero => exact Ext.zero hA τ
  | succ J ih =>
    obtain ⟨h, hh⟩ := ih (by omega)
    exact hh.step hA hJ

lemma fc_yonedaEquiv {d : ℕ} (i : ℕ) (hi : i ≤ d + 1) (g : Δ[d + 1] ⟶ X) :
    fc i (yonedaEquiv g) = yonedaEquiv (stdSimplex.δ ⟨i, by omega⟩ ≫ g) := by
  have := fc_eq (⟨i, by omega⟩ : Fin (d + 2)) (yonedaEquiv g)
  simp only at this
  rw [this, stdSimplex.yonedaEquiv_δ_comp]

lemma yonedaEquiv_const (x : X _⦋0⦌) (d : ℕ) :
    yonedaEquiv (SSet.const x : Δ[d] ⟶ X) = pt x d := rfl

/-- The pointed simplex given by a simplex all of whose faces are degenerate at `x`. -/
noncomputable def ptSimplexOf {n : ℕ} (x : X _⦋0⦌) (e : X _⦋n + 1⦌)
    (he : ∀ i, i ≤ n + 1 → fc i e = pt x n) : X.PtSimplex (n + 1) x where
  map := yonedaEquiv.symm e
  comm := by
    ext j : 1
    simp only [boundary.ι_ι_assoc, Subcomplex.ofSimplex_ι, comp_const]
    rw [stdSimplex.δ_comp_yonedaEquiv_symm, ← fc_eq, he j (by omega), pt,
      Equiv.symm_apply_apply]

/-- In a Kan complex in which every pointed `(n + 1)`-simplex is null, the end of a homotopy of
an `(n + 1)`-simplex, when it is a pointed simplex, may be made degenerate at `x`. -/
lemma Ext.fixEnd [KanComplex X] {x : X _⦋0⦌} {n : ℕ} {A : X _⦋n⦌ → ℕ → X _⦋n + 1⦌}
    (hAend : ∀ σ, fc (n + 1) (A σ n) = pt x n) {τ : X _⦋n + 1⦌} {h : ℕ → X _⦋n + 1 + 1⦌}
    (hh : Ext A τ (n + 1) h)
    (hnull : ∀ e : X.PtSimplex (n + 1) x, Nonempty (e.RelStruct₀ .const)) :
    ∃ h' : ℕ → X _⦋n + 1 + 1⦌, Ext A τ (n + 1) h' ∧ fc (n + 2) (h' (n + 1)) = pt x (n + 1) := by
  have key := fc_fc (h n) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
  simp only [Nat.add_sub_cancel] at key
  let e := fc (n + 2) (h (n + 1))
  have he (i : ℕ) (hi : i ≤ n + 1) : fc i e = pt x n := by
    rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
    · rw [fc_fc _ (by omega) (by omega), hh.g3 _ _ hi' le_rfl, Nat.add_sub_cancel,
        show n + 2 - 1 = n + 1 by omega, hAend]
    · obtain rfl : i = n + 1 := by omega
      have key' := fc_fc (h (n + 1)) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
      simp only [Nat.add_sub_cancel] at key'
      rw [key', hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← key,
        hh.g4 _ _ (by omega) (by omega) (by omega), hAend]
  obtain ⟨r⟩ := hnull (ptSimplexOf x e he)
  let r' := r.relStruct (Fin.last (n + 1))
  let ρ : X _⦋n + 1 + 1⦌ := yonedaEquiv r'.map
  have hρ₁ (i : ℕ) (hi : i < n + 1) : fc i ρ = pt x (n + 1) := by
    rw [fc_yonedaEquiv i (by omega), r'.δ_map_of_lt _ (Fin.lt_def.2 (by simpa using hi))]
    rfl
  have hρ₂ : fc (n + 1) ρ = e := by
    rw [fc_yonedaEquiv _ (by omega),
      show (⟨n + 1, by omega⟩ : Fin (n + 1 + 2)) = (Fin.last (n + 1)).castSucc from rfl,
      r'.δ_castSucc_map]
    simp [ptSimplexOf]
  have hρ₃ : fc (n + 2) ρ = pt x (n + 1) := by
    rw [fc_yonedaEquiv _ (by omega),
      show (⟨n + 2, by omega⟩ : Fin (n + 1 + 2)) = (Fin.last (n + 1)).succ from rfl,
      r'.δ_succ_map]
    rfl
  obtain ⟨z, hz⟩ := exists_fill (d := n + 1) (n + 2) (by omega)
    (fun i ↦ if i < n + 1 then dg n (fc i (h (n + 1))) else if i = n + 1 then h (n + 1) else ρ)
    (by
      intro i j hij hj hic hjc
      split_ifs <;> subst_vars <;> (try (exfalso; omega))
      · rw [fc_dg_of_lt _ (by omega) (by omega), fc_dg_of_lt _ (by omega) (by omega),
          fc_fc _ hij (by omega)]
      · rw [Nat.add_sub_cancel, fc_dg_self _ (by omega)]
      · obtain rfl : j = n + 3 := by omega
        rw [hρ₁ _ (by omega), show n + 3 - 1 = n + 2 by omega,
          fc_dg_of_gt _ (by omega) (by omega), show n + 2 - 1 = n + 1 by omega]
        have k := fc_fc (h (n + 1)) (i := i) (j := n + 2) (by omega) (by omega)
        simp only [show n + 2 - 1 = n + 1 by omega] at k
        rw [← k, he i (by omega), dg_pt]
      · obtain rfl : j = n + 3 := by omega
        rw [hρ₂, show n + 3 - 1 = n + 2 by omega])
  refine ⟨fun j ↦ if j = n + 1 then fc (n + 2) z else h j, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · simpa using hh.g1
  · intro j h₁ h₂
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · simp only [show j ≠ n + 1 by omega, show j - 1 ≠ n + 1 by omega, ↓reduceIte]
      exact hh.g2 j h₁ (by omega)
    · obtain rfl : j = n + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel, show n ≠ n + 1 by omega]
      have k2 := fc_fc z (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
      simp only [Nat.add_sub_cancel] at k2
      rw [k2, hz _ (by omega) (by omega)]
      simpa using hh.g2 (n + 1) (by omega) le_rfl
  · intro i j h₁ h₂
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · simp only [show j ≠ n + 1 by omega, ↓reduceIte]
      exact hh.g3 i j h₁ (by omega)
    · obtain rfl : j = n + 1 := by omega
      simp only [↓reduceIte]
      rw [fc_fc _ (show i < n + 2 by omega) (by omega), hz _ (by omega) (by omega)]
      simp only [h₁, ↓reduceIte, Nat.add_sub_cancel, show n + 2 - 1 = n + 1 by omega]
      rw [fc_dg_succ _ (by omega), hh.g3 _ _ h₁ le_rfl, Nat.add_sub_cancel]
  · intro i j h₁ h₂ h₃
    simp only [show j ≠ n + 1 by omega, ↓reduceIte]
    exact hh.g4 i j h₁ h₂ h₃
  · simp only [↓reduceIte]
    have k3 := fc_fc z (i := n + 2) (j := n + 3) (by omega) (by omega)
    simp only [show n + 3 - 1 = n + 2 by omega] at k3
    rw [← k3, hz _ (by omega) (by omega)]
    simp only [show ¬ n + 3 < n + 1 by omega, show n + 3 ≠ n + 1 by omega, ↓reduceIte, hρ₃]

/-- Homotopy extension for edges. -/
lemma exists_ext_one [KanComplex X] {A : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌}
    (hA : ∀ v, fc 0 (A v 0) = v) (τ : X _⦋0 + 1⦌) :
    ∃ h : ℕ → X _⦋0 + 1 + 1⦌, Ext A τ 1 h := by
  obtain ⟨w₀, hw₀⟩ := exists_fill (d := 0) 1 (by omega)
    (fun i ↦ if i = 0 then τ else A (fc 1 τ) 0) (by
      intro i j hij hj hic hjc
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 2 := by omega
      simp [hA])
  obtain ⟨w₁, hw₁⟩ := exists_fill (d := 0) 2 (by omega)
    (fun i ↦ if i = 0 then A (fc 0 τ) 0 else fc 1 w₀) (by
      intro i j hij hj hic hjc
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 1 := by omega
      simp only [one_ne_zero, ↓reduceIte, Nat.sub_self, hA]
      rw [fc_fc _ (by omega) (by omega), hw₀ 0 (by omega) (by omega)]
      simp)
  refine ⟨fun j ↦ if j = 0 then w₀ else w₁, ?_, ?_, ?_, ?_⟩
  · simpa using hw₀ 0 (by omega) (by omega)
  · intro j h₁ h₂
    obtain rfl : j = 1 := by omega
    simpa using hw₁ 1 (by omega) (by omega)
  · intro i j h₁ h₂
    obtain rfl : i = 0 := by omega
    obtain rfl : j = 1 := by omega
    simpa using hw₁ 0 (by omega) (by omega)
  · intro i j h₁ h₂ h₃
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 2 := by omega
    simpa using hw₀ 2 (by omega) (by omega)

/-- The constant homotopy of the degenerate simplex at `x`. -/
lemma Ext.pt {x : X _⦋0⦌} {l : ℕ} {A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hA : ∀ j, A (pt x l) j = pt x (l + 1)) (J : ℕ) :
    Ext A (pt x (l + 1)) J (fun _ ↦ pt x (l + 1 + 1)) where
  g1 := fc_pt x 0
  g2 j _ _ := by simp
  g3 i j _ _ := by simp [hA]
  g4 i j _ _ _ := by simp [hA]

/-- The faces of the end of a homotopy of an `(n + 1)`-simplex whose faces have homotopies
ending at `x`. -/
lemma Ext.fc_end {n : ℕ} {A : X _⦋n⦌ → ℕ → X _⦋n + 1⦌}
    {τ : X _⦋n + 1⦌} {h : ℕ → X _⦋n + 1 + 1⦌} (hh : Ext A τ (n + 1) h) (i : ℕ)
    (hi : i ≤ n + 1) : fc i (fc (n + 2) (h (n + 1))) = fc (n + 1) (A (fc i τ) n) := by
  rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
  · rw [fc_fc _ (by omega) (by omega), hh.g3 _ _ hi' le_rfl, Nat.add_sub_cancel,
      show n + 2 - 1 = n + 1 by omega]
  · obtain rfl : i = n + 1 := by omega
    have key := fc_fc (h n) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
    have key' := fc_fc (h (n + 1)) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
    simp only [Nat.add_sub_cancel] at key key'
    rw [key', hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← key,
      hh.g4 _ _ (by omega) (by omega) (by omega), Nat.add_sub_cancel]

end TopologyByExample.KanHomotopy
