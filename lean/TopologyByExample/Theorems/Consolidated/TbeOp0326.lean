/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0326`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0326/Interface.lean
section _Consolidated_001

/-!
# Rectangular patterns at the first uncountable ordinal

A row is assigned a finite degree. We require a prescribed pattern on a rectangle
only if the number of columns does not exceed the degree of any participating row.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open MooreLSpace

/-- Moore's simultaneous oscillation conclusion for blocks of arbitrary finite size. -/
def BlockOsc (c : Ω → Ω → ℕ) : Prop :=
  ∀ (k l : ℕ) (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    ∀ n : ℕ, ∃ a ∈ A, ∃ b : Fin (n + 1) → Fin l → Ω,
      (∀ m, b m ∈ B) ∧ (∀ i j m, a i < b m j) ∧
        ∀ i j m, c (a i) (b m j) = c (a i) (b 0 j) + (m : ℕ)

/-- Realization of color matrices on arbitrarily high blocks of distinct ordinals. -/
def RowPattern {D : Type} (d : Ω → ℕ) (c : Ω → Ω → D) : Prop :=
  (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
    ∀ (k l : ℕ), 0 < k → 0 < l →
      ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
      ∀ M : Fin k → Fin l → D, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
        ∀ i j, c (a i) (b j) = M i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end
end _Consolidated_001

-- Source: TbeOp0326/Blocks.lean
section _Consolidated_002

/-!
# Simultaneous oscillation on finite blocks

We extend the proof in `Spaces.MooreLSpace.Oscillation` to an arbitrary finite
number of columns. The reflection parameters now record one restriction and one
trace per column. A common new piece of trace for all columns allows the oscillation
counts to increase in unison, as in Moore's *A solution to the L space problem
and related ZFC constructions*, Lemma 4.1.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
Deklan Webster from code written by Claude (Anthropic's AI model) working under
the direction of Lucas Wiman.
-/

open Set Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open MooreLSpace

private abbrev Parameters (k l : ℕ) :=
  Ω × Ω × (Fin k → Ω → ℕ) × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

variable {k l : ℕ}

private def Valid (e : Ω → Ω → ℕ) (p : Parameters k l) : Prop :=
  (∀ i, p.2.2.1 i ∈ range (restr e p.1)) ∧
    (∀ j, p.2.2.2.1 j ∈ range (restr e p.1)) ∧ ∀ j, ∀ x ∈ p.2.2.2.2 j, x < p.1

private theorem reflectBlocks {e : Ω → Ω → ℕ} (he : CoherentFTO e)
    (D : Parameters k l → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, Valid e p → max p.1 p.2.1 < δ → δ ∈ D p →
        ¬BddAbove (D p) := by
  have count (ν : Ω) :
      {p : Parameters k l | Valid e p ∧ max p.1 p.2.1 ≤ ν}.Countable := by
    refine ((OmegaOne.countable_Iic ν).biUnion fun θ _ ↦
      (countable_singleton θ).prod ((OmegaOne.countable_Iic ν).prod
        ((countable_pi fun _ ↦ countable_range_restr he θ).prod
          ((countable_pi fun _ ↦ countable_range_restr he θ).prod
            (countable_pi fun _ ↦ countable_finset_lt θ))))).mono ?_
    rintro ⟨θ, γ, f, g, s⟩ ⟨⟨hf, hg, hs⟩, hr⟩
    simp only [max_le_iff] at hr
    exact mem_biUnion (x := θ) hr.1 ⟨rfl, hr.2, hf, hg, hs⟩
  obtain ⟨F, hF, h⟩ := reflect_unbounded (P := {p : Parameters k l // Valid e p})
    (fun q ↦ max q.val.1 q.val.2.1)
    (fun ν ↦ ((count ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show Valid e q.val ∧ max q.val.1 q.val.2.1 ≤ ν from ⟨q.property, hq⟩)
    (fun q ↦ D q.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p, hp⟩⟩

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω))

private def Step (R : ℕ → ℕ → Prop) (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ b ∈ B, (∀ j, δ ≤ b j) →
    ∃ a' ∈ A, (∀ i, δ ≤ a' i) ∧ ∃ b' ∈ B, (∀ j, δ ≤ b' j) ∧
      ∀ j, (∀ i, AgreeUpTo e L δ (b j) (a i) (a' i)) ∧
        AgreeUpTo e L δ (b j) (b j) (b' j) ∧
        ∃ T : Finset Ω, T.Nonempty ∧ (∀ x ∈ L δ (b j), ∀ y ∈ T, x < y) ∧
          L δ (b' j) = L δ (b j) ∪ T ∧ ∀ ξ ∈ T, ∀ i, R (e (b' j) ξ) (e (a' i) ξ)

private theorem stepEq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → Step e L A B Eq δ := by
  obtain ⟨F, hF, h⟩ := reflectBlocks he (k := k) (l := l) fun p ↦
    {δ' | ∃ a' ∈ A, (∀ i, δ' ≤ a' i) ∧ ∃ b' ∈ B, (∀ j, δ' ≤ b' j) ∧
      (∀ i, restr e p.1 (a' i) = p.2.2.1 i) ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ (∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x) ∧
      ∀ i j ξ, p.1 < ξ → ξ < δ' → e (b' j) ξ = e (a' i) ξ}
  refine ⟨F, hF, fun δ hδ hcl a ha haδ b hb hbδ ↦ ?_⟩
  have hδ0 : ⊥ < δ := hδ.bot_lt
  obtain ⟨γ₀, hγ₀δ, hγ₀⟩ := exists_gt_of_finite hδ
    (S := (⋃ i, {ξ | ξ < δ ∧ e (a i) ξ ≠ e δ ξ}) ∪
      (⋃ j, {ξ | ξ < δ ∧ e (b j) ξ ≠ e δ ξ}) ∪ ⋃ j, ↑(L δ (b j)))
    (((finite_iUnion fun i ↦ he.finite_ne' (haδ i)).union
      (finite_iUnion fun j ↦ he.finite_ne' (hbδ j))).union
        (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet))
    (by
      rintro x ((hx | hx) | hx)
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
        exact hi.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        exact hj.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        exact hL.lt_of_mem hδ0 (β := b j) hj)
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  have hLb : ∀ j, ∀ x ∈ L δ (b j), x < γ₀ :=
    fun j x hx ↦ hγ₀ x (Or.inr (mem_iUnion.2 ⟨j, hx⟩))
  have hagree : ∀ i j ξ, γ₀ < ξ → ξ < δ → e (b j) ξ = e (a i) ξ := by
    intro i j ξ h1 h2
    have h3 : e (a i) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm h1 (hγ₀ ξ (Or.inl (Or.inl (mem_iUnion.2 ⟨i, h2, hne⟩))))
    have h4 : e (b j) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm h1 (hγ₀ ξ (Or.inl (Or.inr (mem_iUnion.2 ⟨j, h2, hne⟩))))
    rw [h3, h4]
  set p : Parameters k l := (γ₀, γ, fun i ↦ restr e γ₀ (a i), fun j ↦ restr e γ₀ (b j),
    fun j ↦ L δ (b j))
  have hp : Valid e p :=
    ⟨fun i ↦ restr_mem_range e γ₀ (a i), fun j ↦ restr_mem_range e γ₀ (b j), hLb⟩
  have hunb := h δ hcl p hp (max_lt hγ₀δ hγδ)
    ⟨a, ha, haδ, b, hb, hbδ, fun i ↦ rfl, fun j ↦ rfl, fun j ↦ rfl, hγ, hagree⟩
  obtain ⟨δ', ⟨a', ha', ha'δ', b', hb', hb'δ', hra', hrb', hLb', hlim', hag'⟩, hδδ'⟩ :=
    not_bddAbove_iff.1 hunb δ
  have hLp : ∀ x ∈ L δ δ', γ₀ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγδ hδδ' x hx, hL.lt_of_mem hδ0 hx⟩
  refine ⟨a', ha', fun i ↦ hδδ'.le.trans (ha'δ' i), b', hb',
    fun j ↦ hδδ'.le.trans (hb'δ' j), fun j ↦ ?_⟩
  have hcat : L δ (b' j) = L δ (b j) ∪ L δ δ' := by
    rw [hL.concat δ δ' (b' j) hδδ'.le (hb'δ' j) (fun x hx y hy ↦ ?_),
      Finset.union_comm, hLb' j]
    rw [hLb' j] at hx
    exact (hLb j x hx).trans (hLp y hy).1
  exact ⟨fun i ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq (hra' i) (hξx.trans_lt (hLb j x hx)),
    fun ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq (hrb' j) (hξx.trans_lt (hLb j x hx)),
    L δ δ', hL.nonempty δ δ' hδ0 hδδ', fun x hx y hy ↦ (hLb j x hx).trans (hLp y hy).1, hcat,
    fun ξ hξ i ↦ hag' i j ξ (hLp ξ hξ).1 ((hLp ξ hξ).2.trans hδδ')⟩

private theorem stepGt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        Step e L A B (· < ·) δ := by
  obtain ⟨F₁, hF₁, h₁⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a₁ ∈ A, (∀ i, δ' ≤ a₁ i) ∧ (∀ i, restr e p.1 (a₁ i) = p.2.2.2.1 i) ∧
      ∀ i ξ, p.1 ≤ ξ → ξ < δ' → p.2.2.1 < e (a₁ i) ξ}
  obtain ⟨F₂, hF₂, h₂⟩ := reflectBlocks he (k := 0) (l := l) fun p ↦
    {δ' | ∃ b' ∈ B, (∀ j, δ' ≤ b' j) ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧
      ∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x}
  -- Moore's Claim 4.3: every limit `ν` closed under `F₁` has the property `E(ν)`
  have hE : ∀ ν, IsSuccLimit ν → ClosedUnder F₁ ν → ∀ a₀ ∈ A, (∀ i, ν ≤ a₀ i) →
      ∀ ν₀ < ν, ∀ ε n, ∃ a₁ ∈ A, (∀ i, ε ≤ a₁ i) ∧
        (∀ i ξ, ξ < ν₀ → e (a₁ i) ξ = e (a₀ i) ξ) ∧ ∀ i ξ, ν ≤ ξ → ξ < ε → n < e (a₁ i) ξ := by
    intro ν hν hcl a₀ ha₀ ha₀ν ν₀ hν₀ ε n
    obtain ⟨ν₁, hν₁ν, hν₁⟩ := exists_gt_of_finite hν
      (S := insert ν₀ (⋃ i, {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n}))
      ((finite_iUnion fun i ↦ (he.finite_le (a₀ i) n).subset (t := {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n})
        fun ξ hξ ↦ ⟨hξ.1.trans_le (ha₀ν i), hξ.2⟩).insert ν₀)
      (by
        rintro x (rfl | hx)
        · exact hν₀
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact hi.1)
    have hν₀₁ : ν₀ < ν₁ := hν₁ ν₀ (mem_insert _ _)
    set p : Param k := (ν₁, ⊥, n, fun i ↦ restr e ν₁ (a₀ i), restr e ν₁ ν₁, ∅)
    have hp : ParamValid e p :=
      ⟨fun i ↦ restr_mem_range e ν₁ (a₀ i), restr_mem_range e ν₁ ν₁, by simp [p]⟩
    have hunb := h₁ ν hcl p hp (max_lt hν₁ν hν.bot_lt)
      ⟨a₀, ha₀, ha₀ν, fun i ↦ rfl, fun i ξ h1 h2 ↦ by
        by_contra hle
        exact absurd h1 (not_le.2 (hν₁ ξ (mem_insert_of_mem _
          (mem_iUnion.2 ⟨i, h2, not_lt.1 hle⟩))))⟩
    obtain ⟨δ', ⟨a₁, ha₁, ha₁δ', hra₁, hgt⟩, hεδ'⟩ := not_bddAbove_iff.1 hunb ε
    exact ⟨a₁, ha₁, fun i ↦ hεδ'.le.trans (ha₁δ' i),
      fun i ξ hξ ↦ eq_of_restr_eq (hra₁ i) (hξ.trans hν₀₁),
      fun i ξ h1 h2 ↦ hgt i ξ (hν₁ν.le.trans h1) (h2.trans hεδ')⟩
  refine ⟨F₁ ⊔ F₂, fun ν ↦ (hF₁ ν).union (hF₂ ν), fun δ hδ hcl hcof a ha haδ b hb hbδ ↦ ?_⟩
  have hδ0 : ⊥ < δ := hδ.bot_lt
  obtain ⟨β₀, hβ₀δ, hβ₀⟩ := exists_gt_of_finite hδ
    (S := ⋃ j, ↑(L δ (b j))) (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet)
    (by
      intro x hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact hL.lt_of_mem hδ0 (β := b j) hj)
  obtain ⟨γ₀, hβ₀γ₀, hγ₀δ, hγ₀lim, hγ₀cl⟩ := hcof β₀ hβ₀δ
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  have hLb : ∀ j, ∀ x ∈ L δ (b j), x < γ₀ :=
    fun j x hx ↦ (hβ₀ x (mem_iUnion.2 ⟨j, hx⟩)).trans hβ₀γ₀
  set p : Parameters 0 l :=
    (γ₀, γ, Fin.elim0, fun j ↦ restr e γ₀ (b j), fun j ↦ L δ (b j))
  have hp : Valid e p := ⟨fun i ↦ Fin.elim0 i, fun j ↦ restr_mem_range e γ₀ (b j), hLb⟩
  have hunb := h₂ δ (closedUnder_union.1 hcl).2 p hp (max_lt hγ₀δ hγδ)
    ⟨b, hb, hbδ, fun _ ↦ rfl, fun _ ↦ rfl, hγ⟩
  obtain ⟨δ', ⟨b', hb', hb'δ', hrb', hLb', hlim'⟩, hδδ'⟩ := not_bddAbove_iff.1 hunb δ
  have hLp : ∀ x ∈ L δ δ', γ₀ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγδ hδδ' x hx, hL.lt_of_mem hδ0 hx⟩
  obtain ⟨a', ha', ha'δ, hag, hgt⟩ := hE γ₀ hγ₀lim (closedUnder_union.1 hγ₀cl).1 a ha
    (fun i ↦ hγ₀δ.le.trans (haδ i)) β₀ hβ₀γ₀ δ
    (Finset.univ.sup fun j ↦ (L δ δ').sup (e (b' j)))
  refine ⟨a', ha', ha'δ, b', hb', fun j ↦ hδδ'.le.trans (hb'δ' j), fun j ↦ ?_⟩
  have hcat : L δ (b' j) = L δ (b j) ∪ L δ δ' := by
    rw [hL.concat δ δ' (b' j) hδδ'.le (hb'δ' j) (fun x hx y hy ↦ ?_),
      Finset.union_comm, hLb' j]
    rw [hLb' j] at hx
    exact (hLb j x hx).trans (hLp y hy).1
  refine ⟨fun i ξ ⟨x, hx, hξx⟩ ↦ hag i ξ (hξx.trans_lt (hβ₀ x (mem_iUnion.2 ⟨j, hx⟩))),
    fun ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq (hrb' j) (hξx.trans_lt (hLb j x hx)),
    L δ δ', hL.nonempty δ δ' hδ0 hδδ', fun x hx y hy ↦ (hLb j x hx).trans (hLp y hy).1, hcat,
    fun ξ hξ i ↦ ?_⟩
  exact ((Finset.le_sup (f := e (b' j)) hξ).trans (Finset.le_sup
    (f := fun u ↦ (L δ δ').sup (e (b' u))) (Finset.mem_univ j))).trans_lt
    (hgt i ξ (hLp ξ hξ).1.le (hLp ξ hξ).2)

private def Good (δ : Ω) (a : Fin k → Ω) (b : Fin l → Ω) : Prop :=
  a ∈ A ∧ (∀ i, δ ≤ a i) ∧ b ∈ B ∧ (∀ j, δ ≤ b j) ∧
    ∀ j i, ∃ x ∈ L δ (b j), (∀ y ∈ L δ (b j), y ≤ x) ∧ e (b j) x < e (a i) x

private theorem first {δ : Ω} (hGt : Step e L A B (· < ·) δ) {a₀ : Fin k → Ω}
    (ha₀ : a₀ ∈ A) (ha₀δ : ∀ i, δ ≤ a₀ i) {b₀ : Fin l → Ω}
    (hb₀ : b₀ ∈ B) (hb₀δ : ∀ j, δ ≤ b₀ j) :
    ∃ a b, Good e L A B δ a b := by
  obtain ⟨a, ha, haδ, b, hb, hbδ, h⟩ := hGt a₀ ha₀ ha₀δ b₀ hb₀ hb₀δ
  refine ⟨a, b, ha, haδ, hb, hbδ, fun j ↦ ?_⟩
  obtain ⟨-, -, T, hne, hsep, hcat, hgt⟩ := h j
  exact exists_max_of_gt e L hne hsep hcat hgt

private theorem advance {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· < ·) δ)
    {a : Fin k → Ω} {b : Fin l → Ω} (h : Good e L A B δ a b) :
    ∃ a' b', Good e L A B δ a' b' ∧ (∀ j, ChainRel e L δ a (b j) a' (b' j)) ∧
      ∀ j i, oscList (e (a' i)) (e (b' j)) ((L δ (b' j)).sort (· ≤ ·)) =
        oscList (e (a i)) (e (b j)) ((L δ (b j)).sort (· ≤ ·)) + 1 := by
  obtain ⟨ha, haδ, hb, hbδ, hmax⟩ := h
  obtain ⟨a₁, ha₁, ha₁δ, b₁, hb₁, hb₁δ, h₁⟩ := hEq a ha haδ b hb hbδ
  obtain ⟨a₂, ha₂, ha₂δ, b₂, hb₂, hb₂δ, h₂⟩ := hGt a₁ ha₁ ha₁δ b₁ hb₁ hb₁δ
  refine ⟨a₂, b₂, ⟨ha₂, ha₂δ, hb₂, hb₂δ, fun j ↦ ?_⟩, ?_⟩
  · obtain ⟨-, -, T, hne, hsep, hcat, hgt⟩ := h₂ j
    exact exists_max_of_gt e L hne hsep hcat hgt
  apply forall_and.mp
  intro j
  obtain ⟨hag₁, hbg₁, L₁, hL₁ne, hsep₁, hcat₁, heq₁⟩ := h₁ j
  obtain ⟨hag₂, hbg₂, L₂, hL₂ne, hsep₂, hcat₂, hgt₂⟩ := h₂ j
  have hsub₁ : L δ (b j) ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_left
  have hsub₂ : L δ (b₁ j) ⊆ L δ (b₂ j) := hcat₂ ▸ Finset.subset_union_left
  have hagA : ∀ i, AgreeUpTo e L δ (b j) (a i) (a₂ i) :=
    fun i ↦ (hag₁ i).trans ((hag₂ i).mono hsub₁)
  have hagB : AgreeUpTo e L δ (b j) (b j) (b₂ j) := hbg₁.trans (hbg₂.mono hsub₁)
  have hL₁sub : L₁ ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_right
  have hL₁eq : ∀ i, ∀ x ∈ L₁, e (a₂ i) x = e (b₂ j) x := fun i x hx ↦ by
    rw [(hag₂ i).of_mem (hL₁sub hx), hbg₂.of_mem (hL₁sub hx), (heq₁ x hx i).symm]
  refine ⟨⟨hsub₁.trans hsub₂, fun x hx y hy ↦ ?_, hagA, hagB⟩, fun i ↦ ?_⟩
  · obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
    rw [hcat₂, hcat₁] at hy
    rcases Finset.mem_union.1 hy with hy | hy
    · rcases Finset.mem_union.1 hy with hy | hy
      · exact absurd hy hyn
      · exact hsep₁ x hx y hy
    · exact hsep₂ x (hsub₁ hx) y hy
  have hs₂ : ∀ x ∈ L δ (b j) ∪ L₁, ∀ y ∈ L₂, x < y := hcat₁ ▸ hsep₂
  rw [hcat₂, hcat₁, sort_union_of_lt _ _ hs₂, sort_union_of_lt _ _ hsep₁]
  obtain ⟨y₂, r₂, hr₂⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hL₂ne)
  cases hx₁ : (L₁.sort (· ≤ ·)).getLast? with
  | none => exact absurd (List.getLast?_eq_none_iff.1 hx₁) (sort_ne_nil hL₁ne)
  | some x₁ =>
  have hx₁L : x₁ ∈ L₁ := by simpa only [Finset.mem_sort] using List.mem_of_getLast? hx₁
  have hy₂L : y₂ ∈ L₂ := by
    rw [← Finset.mem_sort (· ≤ ·), hr₂]
    exact List.mem_cons_self
  rw [hr₂, oscList_append_of_last_le r₂ (x := x₁) (by simp [hx₁]) (hL₁eq i x₁ hx₁L).le
      (hgt₂ y₂ hy₂L i),
    oscList_eq_zero_of_lt (l := y₂ :: r₂) (fun x hx ↦ hgt₂ x
      (by rw [← hr₂] at hx; simpa using hx) i),
    oscList_append_of_last_gt _ (fun x hx ↦ ?_),
    oscList_eq_zero_of_le (l := L₁.sort (· ≤ ·)) (fun x hx ↦ (hL₁eq i x (by simpa using hx)).le),
    oscList_congr (s := e (a i)) (t := e (b j)) (fun x hx ↦ (hagA i).of_mem (by simpa using hx))
      (fun x hx ↦ hagB.of_mem (by simpa using hx))]
  obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
  obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax j i
  have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
  subst hxx'
  rw [(hagA i).of_mem hxL, hagB.of_mem hxL]
  exact hx'gt

private theorem chain {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· < ·) δ)
    (a₀ : Fin k → Ω) (ha₀ : a₀ ∈ A) (ha₀δ : ∀ i, δ ≤ a₀ i)
    (b₀ : Fin l → Ω) (hb₀ : b₀ ∈ B) (hb₀δ : ∀ j, δ ≤ b₀ j) (n : ℕ) :
    ∃ (a : Fin (n + 1) → Fin k → Ω) (b : Fin (n + 1) → Fin l → Ω),
      (∀ m, Good e L A B δ (a m) (b m)) ∧
      (∀ m j, ChainRel e L δ (a m) (b m j) (a (Fin.last n)) (b (Fin.last n) j)) ∧
      (∀ m j i, oscList (e (a m i)) (e (b m j)) ((L δ (b m j)).sort (· ≤ ·)) =
        oscList (e (a 0 i)) (e (b 0 j)) ((L δ (b 0 j)).sort (· ≤ ·)) + (m : ℕ)) := by
  classical
  have hstep : ∀ p : (Fin k → Ω) × (Fin l → Ω), ∃ q : (Fin k → Ω) × (Fin l → Ω),
      Good e L A B δ p.1 p.2 → Good e L A B δ q.1 q.2 ∧
        (∀ j, ChainRel e L δ p.1 (p.2 j) q.1 (q.2 j)) ∧
        ∀ j i, oscList (e (q.1 i)) (e (q.2 j)) ((L δ (q.2 j)).sort (· ≤ ·)) =
          oscList (e (p.1 i)) (e (p.2 j)) ((L δ (p.2 j)).sort (· ≤ ·)) + 1 := by
    intro p
    by_cases hp : Good e L A B δ p.1 p.2
    · obtain ⟨a', b', h⟩ := advance e L A B hEq hGt hp
      exact ⟨(a', b'), fun _ ↦ h⟩
    · exact ⟨p, fun h ↦ absurd h hp⟩
  choose f hf using hstep
  obtain ⟨a', b', hg⟩ := first e L A B hGt ha₀ ha₀δ hb₀ hb₀δ
  set seq : ℕ → (Fin k → Ω) × (Fin l → Ω) := fun m ↦ f^[m] (a', b')
  have hsucc : ∀ m, seq (m + 1) = f (seq m) := fun m ↦ Function.iterate_succ_apply' f m _
  have hgood : ∀ m, Good e L A B δ (seq m).1 (seq m).2 := by
    intro m
    induction m with
    | zero => exact hg
    | succ m ih =>
      rw [hsucc]
      exact (hf _ ih).1
  have hrel : ∀ m m', m ≤ m' → ∀ j,
      ChainRel e L δ (seq m).1 ((seq m).2 j) (seq m').1 ((seq m').2 j) := by
    intro m m' hmm' j
    induction m', hmm' using Nat.le_induction with
    | base => exact chainRel_refl e L δ _ _
    | succ m' _ ih =>
      rw [hsucc]
      exact ih.trans e L ((hf _ (hgood m')).2.1 j)
  have hcount : ∀ m j i,
      oscList (e ((seq m).1 i)) (e ((seq m).2 j)) ((L δ ((seq m).2 j)).sort (· ≤ ·)) =
        oscList (e ((seq 0).1 i)) (e ((seq 0).2 j)) ((L δ ((seq 0).2 j)).sort (· ≤ ·)) + m := by
    intro m j i
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [hsucc, (hf _ (hgood m)).2.2 j i, ih]
      omega
  exact ⟨fun m ↦ (seq m).1, fun m ↦ (seq m).2, fun m ↦ hgood m,
    fun m ↦ hrel m n (Fin.le_last m), fun m ↦ hcount m⟩

/-- Coherent finite-to-one functions and a lower trace give simultaneous oscillation
on all finite blocks. -/
public theorem blockOsc_of (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    BlockOsc (osc e L) := by
  intro k l A B hA hB n
  obtain ⟨F₁, hF₁, h₁⟩ := stepEq e L A B he hL
  obtain ⟨F₂, hF₂, h₂⟩ := stepGt e L A B he hL
  obtain ⟨F₃, hF₃, h₃⟩ := exists_pickBelow e A he
  obtain ⟨δ, -, hδ, hcl, hcof⟩ := exists_closedUnder (F₁ ⊔ F₂ ⊔ F₃)
    (fun ν ↦ ((hF₁ ν).union (hF₂ ν)).union (hF₃ ν)) ⊥
  have hcl₁₂ := (closedUnder_union.1 hcl).1
  have hEq := h₁ δ hδ (closedUnder_union.1 hcl₁₂).1
  have hGt := h₂ δ hδ (closedUnder_union.1 hcl₁₂).2 (fun β hβ ↦ by
    obtain ⟨δ', h1, h2, h3, h4⟩ := hcof β hβ
    exact ⟨δ', h1, h2, h3, (closedUnder_union.1 (closedUnder_union.1 h4).1).2⟩)
  have hPick := h₃ δ (closedUnder_union.1 hcl).2
  have hδ0 : ⊥ < δ := hδ.bot_lt
  obtain ⟨a₀, ha₀, ha₀δ⟩ := hA δ
  obtain ⟨b₀, hb₀, hb₀δ⟩ := hB δ
  obtain ⟨a, b, hmem, hrel, hcnt⟩ := chain e L A B hEq hGt a₀ ha₀
    (fun i ↦ (ha₀δ i).le) b₀ hb₀ (fun j ↦ (hb₀δ j).le) n
  have hbd (m j) : δ ≤ b m j := (hmem m).2.2.2.1 j
  obtain ⟨γ₀, hγ₀δ, hγ₀⟩ := exists_gt_of_finite hδ
    (S := (⋃ m, ⋃ j, {ξ | ξ < δ ∧ e (b m j) ξ ≠ e δ ξ}) ∪
      ⋃ j, ↑(L δ (b (Fin.last n) j)))
    ((finite_iUnion fun m ↦ finite_iUnion fun j ↦ he.finite_ne' (hbd m j)).union
      (finite_iUnion fun j ↦ (L δ (b (Fin.last n) j)).finite_toSet))
    (by
      rintro x (hx | hx)
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hx
        obtain ⟨j, hj⟩ := mem_iUnion.1 hm
        exact hj.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        exact hL.lt_of_mem hδ0 (β := b (Fin.last n) j) hj)
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  obtain ⟨a', ha', ha'δ, ha'eq⟩ :=
    hPick (a (Fin.last n)) (hmem _).1 (hmem _).2.1 γ hγδ γ₀ hγ₀δ
  refine ⟨a', ha', b, fun m ↦ (hmem m).2.2.1,
    fun i j m ↦ (ha'δ i).2.trans_le (hbd m j), fun i j ↦ ?_⟩
  have hLbm : ∀ m, ∀ x ∈ L δ (b m j), x < γ₀ := fun m x hx ↦
    hγ₀ x (Or.inr (mem_iUnion.2 ⟨j, (hrel m j).1 hx⟩))
  have hbm : ∀ m, ∀ ξ, γ₀ < ξ → ξ < δ → e (b m j) ξ = e δ ξ := fun m ξ h1 h2 ↦ by
    by_contra hne
    exact lt_asymm h1 (hγ₀ ξ (Or.inl (mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨j, h2, hne⟩⟩)))
  have key : ∀ i m, osc e L (a' i) (b m j) =
      oscList (e (a 0 i)) (e (b 0 j)) ((L δ (b 0 j)).sort (· ≤ ·)) + m +
        oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)) := by
    intro i m
    have ha'0 : ⊥ < a' i := bot_le.trans_lt (ha'δ i).1
    have hLa : ∀ y ∈ L (a' i) δ, γ₀ < y ∧ y < δ := fun y hy ↦
      ⟨hγ (a' i) (ha'δ i).1 (ha'δ i).2 y hy, (hL.lt_of_mem ha'0 hy).trans (ha'δ i).2⟩
    have hsep : ∀ x ∈ L δ (b m j), ∀ y ∈ L (a' i) δ, x < y := fun x hx y hy ↦
      (hLbm m x hx).trans (hLa y hy).1
    have hcat : L (a' i) (b m j) = L δ (b m j) ∪ L (a' i) δ := by
      rw [hL.concat (a' i) δ (b m j) (ha'δ i).2.le (hbd m j) hsep, Finset.union_comm]
    have hagm : ∀ x ∈ L δ (b m j), e (a' i) x = e (a m i) x := fun x hx ↦ by
      rw [ha'eq i x (hLbm m x hx)]
      exact ((hrel m j).2.2.1 i).of_mem hx
    unfold osc
    rw [hcat, sort_union_of_lt _ _ hsep, oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_congr (s := e (a m i)) (t := e (b m j)) (fun x hx ↦ hagm x (by simpa using hx))
        (fun _ _ ↦ rfl),
      hcnt m j i,
      oscList_congr (l := (L (a' i) δ).sort (· ≤ ·)) (s := e (a' i)) (t := e δ)
        (fun _ _ ↦ rfl)
        (fun y hy ↦ hbm m y (hLa y (by simpa using hy)).1 (hLa y (by simpa using hy)).2)]
    obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
    obtain ⟨x', hx'L, hx'max, hx'gt⟩ := (hmem m).2.2.2.2 j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [hagm x hxL]
    exact hx'gt
  intro m
  rw [key i m, key i 0, Fin.val_zero]
  omega

/-- There is a single oscillation function working for all finite block sizes. -/
public theorem exists_blockOsc : ∃ c, BlockOsc c :=
  ⟨_, blockOsc_of _ _ coherentFTO_coherentSeq lowerTraceAxioms⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end _Consolidated_002

-- Source: TbeOp0326/Color.lean
section _Consolidated_003

/-!
# A coloring with row-dependent bounds

Shani's *On Moore's partition*, Theorem 7 and Proposition 16, concern a fixed
number of columns. Here the number of columns may vary, provided it is at most
the degree of each row.

Each row has a sequence of tests, each with one circle frequency per unit of
degree. The first successful test selects a function of the column. Countably
many such functions suffice to prescribe all finite patterns. Each earlier test
can be made to fail in all columns by avoiding finitely many small balls. For
the desired test we use a different frequency for each column. Uniform Kronecker
approximation and the common increment from Moore's oscillation lemma realize
all these choices at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open MooreLSpace

namespace RowCoding

/-- Countably many functions suffice to extend any prescription on finitely
many distinct ordinals. For each pair of columns, record one bit position
distinguishing them, then use a lookup table on this finite collection of bits. -/
private theorem exists_table (D : Type) [Finite D] [Nonempty D] :
    ∃ p : ℕ → Ω → D, ∀ (l : ℕ) (b : Fin l → Ω), Function.Injective b →
      ∀ v : Fin l → D, ∃ t, ∀ j, p t (b j) = v j := by
  classical
  obtain ⟨z⟩ : Nonempty (Ω ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, ← Cardinal.power_def, Cardinal.mk_bool,
      Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact Cardinal.aleph_one_le_continuum
  let Code := Σ n : ℕ, (Fin n × Fin n → ℕ) × ((Fin n × Fin n → Bool) → D)
  obtain ⟨d⟩ := ‹Nonempty D›
  have : Nonempty Code := ⟨⟨0, fun _ ↦ 0, fun _ ↦ d⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Code
  refine ⟨fun t β ↦ (e t).2.2 (fun r ↦ z β ((e t).2.1 r)), ?_⟩
  intro l b hb v
  have sep (r : Fin l × Fin l) :
      ∃ m : ℕ, r.1 ≠ r.2 → z (b r.1) m ≠ z (b r.2) m := by
    by_cases h : r.1 = r.2
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    obtain ⟨m, hm⟩ := Function.ne_iff.mp (z.injective.ne (hb.ne h))
    exact ⟨m, fun _ ↦ hm⟩
  choose m hm using sep
  let f : Fin l → Fin l × Fin l → Bool := fun j r ↦ z (b j) (m r)
  have hf : Function.Injective f := by
    intro i j hij
    by_contra h
    exact hm (i, j) h (congrFun hij (i, j))
  obtain ⟨t, ht⟩ := he ⟨l, m, Function.extend f v (fun _ ↦ d)⟩
  refine ⟨t, fun j ↦ ?_⟩
  dsimp only
  rw [ht]
  exact hf.extend_apply v (fun _ ↦ d) j

/-- Countable pigeonhole for blocks lying above arbitrary bounds. -/
private theorem thin {l : ℕ} {A : Set (Fin l → Ω)} {I : Type} [Countable I]
    (hA : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (P : I → (Fin l → Ω) → Prop)
    (hP : ∀ a ∈ A, ∃ t, P t a) :
    ∃ t, ∀ γ, ∃ a ∈ {a ∈ A | P t a}, ∀ i, γ < a i := by
  choose a ha hgt using hA
  choose t ht using fun γ ↦ hP (a γ) (ha γ)
  obtain ⟨s, hs⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ t
  refine ⟨s, fun γ ↦ ?_⟩
  obtain ⟨δ, ⟨-, he⟩, hδ⟩ := not_bddAbove_iff.mp hs γ
  change t δ = s at he
  exact ⟨a δ, ⟨ha δ, he ▸ ht δ⟩, fun i ↦ hδ.trans (hgt δ i)⟩

/-- Split the countable ordinals into countably many unbounded levels, and
index an independent family of frequencies by row, test and position. -/
private theorem exists_data :
    ∃ (d : Ω → ℕ) (z : Ω × ℕ × ℕ → UnitAddCircle),
      (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧ LinearIndependent ℤ z := by
  obtain ⟨e⟩ : Nonempty (Ω × ℕ ≃ Ω) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mul_eq_left (Cardinal.aleph0_le_mk Ω) (Cardinal.aleph0_le_mk Ω)
        Cardinal.aleph0_ne_zero])
  let f := (Equiv.prodAssoc Ω ℕ ℕ).symm.trans ((e.prodCongr (Equiv.refl ℕ)).trans e)
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  refine ⟨fun α ↦ (e.symm α).2, z ∘ f, ?_, hz.comp f f.injective⟩
  intro n γ
  by_contra! h
  have hb (α : Ω) : e (α, n) ≤ γ := by
    by_contra! ht
    simpa only [Equiv.symm_apply_apply, lt_self_iff_false] using h (e (α, n)) ht
  have := (OmegaOne.countable_Iic γ).to_subtype
  have hinj : Function.Injective (fun α : Ω ↦ (⟨e (α, n), hb α⟩ : Iic γ)) :=
    fun _ _ he ↦ congrArg Prod.fst (e.injective (congrArg Subtype.val he))
  exact not_countable hinj.countable

/-- A positive radius allowing a translate to avoid at most `n` forbidden
points, with room for a further approximation error of the same radius. -/
private def Avoids (n : ℕ) (ε : ℝ) : Prop :=
  ∀ (l : ℕ), l ≤ n → ∀ p : Fin l → UnitAddCircle, ∃ y : UnitAddCircle,
    ∀ j x, dist x y < ε → ε ≤ dist x (p j)

/-- Choose `n + 1` distinct candidates. If the radius is sufficiently small,
each forbidden point rules out at most one of them. -/
private theorem exists_radius (n : ℕ) : ∃ ε : ℝ, 0 < ε ∧ Avoids n ε := by
  let f : Fin (n + 1) → UnitAddCircle := fun i ↦ Infinite.natEmbedding _ i
  have hf : Function.Injective f := (Infinite.natEmbedding _).injective.comp Fin.val_injective
  let r : Fin (n + 1) × Fin (n + 1) → ℝ := fun q ↦
    if q.1 = q.2 then 1 else dist (f q.1) (f q.2)
  obtain ⟨q, -, hq⟩ := Finset.exists_min_image _ r Finset.univ_nonempty
  have hpos : 0 < r q := by
    unfold r
    split
    · exact one_pos
    · exact dist_pos.mpr (hf.ne ‹_›)
  refine ⟨r q / 4, by positivity, ?_⟩
  intro l hl p
  have hsep : ∃ i, ∀ j, r q / 2 ≤ dist (f i) (p j) := by
    by_contra! h
    choose j hj using h
    obtain ⟨u, v, huv, he⟩ := Fintype.exists_ne_map_eq_of_card_lt j (by
      simpa using Nat.lt_succ_of_le hl)
    have hmin := hq (u, v) (Finset.mem_univ _)
    simp only [r, ite_eq_right huv] at hmin
    have hu := hj u
    rw [he] at hu
    have hdist : r q ≤ dist (f u) (f v) := hmin
    linarith only [hdist, hu, hj v, dist_triangle_right (f u) (f v) (p (j v))]
  obtain ⟨i, hi⟩ := hsep
  refine ⟨f i, fun j x hx ↦ ?_⟩
  linarith only [hi j, hx, dist_triangle_left (f i) (p j) x]

/-- Uniform approximation in finitely many coordinates with individual tolerances. -/
private theorem approximate {I : Type} [Finite I] {z : I → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (ε : I → ℝ) (hε : ∀ i, 0 < ε i) :
    ∃ N : ℕ, ∀ y : I → UnitAddCircle, ∃ m ≤ N, ∀ i, dist (m • z i) (y i) < ε i := by
  let := Fintype.ofFinite I
  let e := Fintype.equivFin I
  let U : Set (Fin (Fintype.card I) → UnitAddCircle) :=
    ⋂ i : I, (fun x ↦ x (e i)) ⁻¹' Metric.ball 0 (ε i)
  have hU : IsOpen U := isOpen_iInter_of_finite fun i ↦
    Metric.isOpen_ball.preimage (continuous_apply (e i))
  have h0 : (0 : Fin (Fintype.card I) → UnitAddCircle) ∈ U :=
    mem_iInter.mpr fun i ↦ Metric.mem_ball_self (hε i)
  obtain ⟨N, hN⟩ := uniformKronecker _ _ (hz.comp _ e.symm.injective) U hU ⟨0, h0⟩
  refine ⟨N, fun y ↦ ?_⟩
  obtain ⟨m, hm, hmem⟩ := hN (fun i ↦ -y (e.symm i))
  refine ⟨m, hm, fun i ↦ ?_⟩
  have h := Metric.mem_ball.mp ((mem_iInter.mp hmem) i)
  rw [← dist_add_left (-y i), neg_add_cancel]
  simpa only [dist_zero_right, gt_iff_lt, Pi.add_apply, Equiv.symm_apply_apply, Pi.smul_apply,
      Function.comp_apply] using h

variable {k l : ℕ} {d : Ω → ℕ} {ε : ℕ → ℝ} {z : Ω × ℕ × ℕ → UnitAddCircle}

/-- The finite torus needed for a block of rows has one frequency for every
row, test up to and including its prescribed test, and position in the row. -/
private theorem approximate_rows (hz : LinearIndependent ℤ z) (hε : ∀ n, 0 < ε n)
    (d : Ω → ℕ) (a : Fin k → Ω) (ha : Function.Injective a) (t : Fin k → ℕ) :
    ∃ N : ℕ, ∀ y : Fin k → ℕ → ℕ → UnitAddCircle, ∃ m ≤ N,
      ∀ i h u, h ≤ t i → u < d (a i) →
        dist (m • z (a i, h, u)) (y i h u) < ε (d (a i)) := by
  let I := Σ i : Fin k, Fin (t i + 1) × Fin (d (a i))
  let f : I → Ω × ℕ × ℕ := fun q ↦ (a q.1, q.2.1, q.2.2)
  have hf : Function.Injective f := by
    rintro ⟨i, h, u⟩ ⟨i', h', u'⟩ he
    have e : i = i' := ha (congrArg Prod.fst he)
    subst i'
    have eh : h = h' := Fin.ext (congrArg (fun q ↦ q.2.1) he)
    have eu : u = u' := Fin.ext (congrArg (fun q ↦ q.2.2) he)
    rw [eh, eu]
  obtain ⟨N, hN⟩ := approximate (hz.comp f hf) (fun q ↦ ε (d (a q.1))) (fun _ ↦ hε _)
  refine ⟨N, fun y ↦ ?_⟩
  obtain ⟨m, hm, hm'⟩ := hN (fun q ↦ y q.1 q.2.1 q.2.2)
  exact ⟨m, hm, fun i h u hh hu ↦ hm' ⟨i, ⟨h, Nat.lt_succ_of_le hh⟩, ⟨u, hu⟩⟩⟩

/-- The test selected on row `α` with oscillation value `q` is the first to
have a frequency that brings the phase near zero, defaulting to zero. -/
private noncomputable def firstTest (d : Ω → ℕ) (ε : ℕ → ℝ)
    (z : Ω × ℕ × ℕ → UnitAddCircle) (α : Ω) (q : ℕ) : ℕ :=
  sInf {h | ∃ u < d α, dist (q • z (α, h, u)) 0 < ε (d α)}

private theorem firstTest_eq {α : Ω} {q t : ℕ}
    (hit : ∃ u < d α, dist (q • z (α, t, u)) 0 < ε (d α))
    (miss : ∀ h < t, ∀ u < d α, ε (d α) ≤ dist (q • z (α, h, u)) 0) :
    firstTest d ε z α q = t := by
  let S := {h | ∃ u < d α, dist (q • z (α, h, u)) 0 < ε (d α)}
  have ht : t ∈ S := hit
  refine le_antisymm (Nat.sInf_le ht) (le_of_not_gt fun h ↦ ?_)
  obtain ⟨u, hu, hx⟩ := Nat.sInf_mem ⟨_, ht⟩
  exact hx.not_ge (miss _ h u hu)

/-- A bound uniform in the whole matrix of initial oscillation values.
Earlier tests avoid all initial phases, while the chosen test targets
column `j` in position `j` of the row. -/
private theorem exists_bound (hz : LinearIndependent ℤ z)
    (hε : ∀ n, 0 < ε n) (havoid : ∀ n, Avoids n (ε n))
    (a : Fin k → Ω) (ha : Function.Injective a) (hd : ∀ i, l ≤ d (a i)) (t : Fin k → ℕ) :
    ∃ N : ℕ, ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N,
      ∀ i j, firstTest d ε z (a i) (s i j + m) = t i := by
  obtain ⟨N, hN⟩ := approximate_rows hz hε d a ha t
  refine ⟨N, fun s ↦ ?_⟩
  let p : Fin k → ℕ → ℕ → Fin l → UnitAddCircle :=
    fun i h u j ↦ -(s i j • z (a i, h, u))
  choose y hy using fun (i : Fin k) (h u : ℕ) ↦ havoid _ l (hd i) (p i h u)
  let target : Fin k → ℕ → ℕ → UnitAddCircle := fun i h u ↦
    if h = t i then Function.extend Fin.val (p i h u) (fun _ ↦ 0) u else y i h u
  obtain ⟨m, hm, happ⟩ := hN target
  have hdist (i : Fin k) (j : Fin l) (h u : ℕ) :
      dist ((s i j + m) • z (a i, h, u)) 0 =
        dist (m • z (a i, h, u)) (p i h u j) := by
    rw [add_smul]
    simpa [p] using dist_add_left (s i j • z (a i, h, u)) (m • z (a i, h, u))
      (-(s i j • z (a i, h, u)))
  refine ⟨m, hm, fun i j ↦ firstTest_eq ?_ ?_⟩
  · have hj := j.isLt.trans_le (hd i)
    refine ⟨j, hj, ?_⟩
    rw [hdist]
    simpa only [target, ite_true, Fin.val_injective.extend_apply] using happ i (t i) j le_rfl hj
  · intro h hh u hu
    rw [hdist]
    apply hy i h u j
    simpa only [target, ite_eq_right hh.ne] using happ i h u hh.le hu

end RowCoding

open RowCoding

/-- The degree levels are unbounded. On arbitrarily high blocks with sufficiently
large row degrees, the test number can be prescribed on each row of a rectangle.
It depends only on the row and the oscillation count. -/
public theorem exists_rowTests {o : Ω → Ω → ℕ} (ho : BlockOsc o) :
    ∃ (d : Ω → ℕ) (ψ : Ω → ℕ → ℕ),
      (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
      ∀ (k l : ℕ) (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
        (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
        (∀ a ∈ A, Function.Injective a) → (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
        ∀ t : Fin k → ℕ, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
          ∀ i j, ψ (a i) (o (a i) (b j)) = t i := by
  obtain ⟨d, z, hd, hz⟩ := exists_data
  choose ε hε havoid using exists_radius
  refine ⟨d, firstTest d ε z, hd, ?_⟩
  intro k l A B hA hB hAinj hdeg t
  let P : ℕ → (Fin k → Ω) → Prop := fun N a ↦
    ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N, ∀ i j, firstTest d ε z (a i) (s i j + m) = t i
  obtain ⟨N, hA'⟩ := thin hA P fun a ha ↦
    exists_bound hz hε havoid a (hAinj a ha) (hdeg a ha) t
  obtain ⟨a, ⟨ha, hN⟩, b, hb, hlt, hosc⟩ := ho k l _ _ hA' hB N
  obtain ⟨m, hm, htest⟩ := hN (fun i j ↦ o (a i) (b 0 j))
  let r : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b r, hb r, fun i j ↦ hlt i j r, fun i j ↦ ?_⟩
  rw [hosc, show r.val = m from rfl, htest]

/-- Moore's finite block oscillation property gives colorings with a prescribed
finite pattern on any rectangle respecting the degree of each row. -/
public theorem exists_rowPattern (D : Type) [Finite D] [Nonempty D] (h : ∃ c, BlockOsc c) :
    ∃ d : Ω → ℕ, ∃ c : Ω → Ω → D, RowPattern d c := by
  obtain ⟨o, ho⟩ := h
  obtain ⟨d, z, hd, hz⟩ := exists_data
  obtain ⟨p, hp⟩ := exists_table D
  choose ε hε havoid using exists_radius
  refine ⟨d, fun α β ↦ p (firstTest d ε z α (o α β)) β, hd, ?_⟩
  intro k l _ _ A B hA hB hAinj hBinj hdeg M
  let Q : (Fin k → ℕ) → (Fin l → Ω) → Prop :=
    fun t b ↦ ∀ i j, p (t i) (b j) = M i j
  obtain ⟨t, hB'⟩ := thin hB Q fun b hb ↦
    Classical.skolem.mp fun i ↦ hp l b (hBinj b hb) (M i)
  let P : ℕ → (Fin k → Ω) → Prop := fun N a ↦
    ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N, ∀ i j, firstTest d ε z (a i) (s i j + m) = t i
  obtain ⟨N, hA'⟩ := thin hA P fun a ha ↦
    exists_bound hz hε havoid a (hAinj a ha) (hdeg a ha) t
  obtain ⟨a, ⟨ha, hN⟩, b, hb, hlt, hosc⟩ := ho k l _ _ hA' hB' N
  obtain ⟨m, hm, htest⟩ := hN (fun i j ↦ o (a i) (b 0 j))
  let r : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b r, (hb r).1, fun i j ↦ hlt i j r, fun i j ↦ ?_⟩
  change p (firstTest d ε z (a i) (o (a i) (b r j))) (b r j) = _
  rw [hosc, show r.val = m from rfl, htest]
  exact (hb r).2 i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end _Consolidated_003

-- Source: TbeOp0326/Group/Basic.lean
section _Consolidated_004

/-!
# A Boolean group with a degree filtration and linear tests

At each countable ordinal put a copy of the two-dimensional binary vector space. A test
at `β` adds the dot products of the earlier rows with their colors in column `β`. A basic
neighborhood of zero requires finitely many tests to vanish, and requires all rows of
degree below a given threshold to vanish simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

/-- A row value. -/
abbrev Row := ZMod 2 × ZMod 2

/-- The three available colors. -/
abbrev Color := {v : Row // v ≠ 0}

instance : Nonempty Color := ⟨⟨(1, 0), by decide⟩⟩

/-- Finite sums of rows, with pointwise addition. -/
abbrev Rows := Ω →₀ Row

/-- Dot product with a fixed vector, as an additive map. -/
def dot (w : Row) : Row →+ ZMod 2 where
  toFun v := v.1 * w.1 + v.2 * w.2
  map_zero' := by simp only [Prod.fst_zero, zero_mul, Prod.snd_zero, add_zero]
  map_add' x y := by simp only [Prod.fst_add, add_mul, Prod.snd_add, add_add_add_comm]

/-- A nonzero row can give either bit even when the color must be nonzero. -/
theorem exists_color : ∀ v : Row, v ≠ 0 → ∀ b : ZMod 2, ∃ w : Color, dot w.val v = b := by
  decide

variable (d : Ω → ℕ) (c : Ω → Ω → Color)

/-- A column sees only earlier rows. -/
def weight (α β : Ω) : Row := if α < β then (c α β).val else 0

/-- The linear test at a column. -/
def test (β : Ω) : Rows →+ ZMod 2 :=
  Finsupp.liftAddHom fun α ↦ dot (weight c α β)

theorem test_single (α β : Ω) (v : Row) :
    test c β (Finsupp.single α v) = dot (weight c α β) v :=
  Finsupp.liftAddHom_apply_single _ _ _

/-- Basic subgroups of the degree and test topology. -/
def basic (n : ℕ) (F : Finset Ω) : AddSubgroup Rows where
  carrier := {x | (∀ α ∈ x.support, n ≤ d α) ∧ ∀ β ∈ F, test c β x = 0}
  zero_mem' := by simp only [Finsupp.mem_support_iff, ne_eq, mem_ofPred_eq, Finsupp.coe_zero,
      Pi.zero_apply, not_true_eq_false, IsEmpty.forall_iff, implies_true, map_zero, and_self]
  add_mem' := by
    intro x y hx hy
    constructor
    · intro α hα
      rcases Finset.mem_union.mp (Finsupp.support_add hα) with h | h
      · exact hx.1 α h
      · exact hy.1 α h
    · intro β hβ
      rw [map_add, hx.2 β hβ, hy.2 β hβ, zero_add]
  neg_mem' := by
    intro x hx
    constructor
    · simpa only [Finsupp.support_neg] using hx.1
    · intro β hβ
      rw [map_neg, hx.2 β hβ, neg_zero]

theorem basic_le {n m : ℕ} {E F : Finset Ω} (hm : n ≤ m) (hF : E ⊆ F) :
    basic d c m F ≤ basic d c n E :=
  fun _ hx ↦ ⟨fun α hα ↦ hm.trans (hx.1 α hα), fun β hβ ↦ hx.2 β (hF hβ)⟩

/-- The filter basis consisting of all the basic subgroups. -/
@[instance_reducible] def rowBasis : AddGroupFilterBasis Rows := by
  refine addGroupFilterBasisOfComm
    {U | ∃ n F, U = (basic d c n F : Set Rows)}
    ⟨_, 0, ∅, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨n, E, rfl⟩ ⟨m, F, rfl⟩
    refine ⟨_, ⟨max n m, E ∪ F, rfl⟩, fun x hx ↦ ⟨?_, ?_⟩⟩
    · exact basic_le d c (le_max_left _ _) Finset.subset_union_left hx
    · exact basic_le d c (le_max_right _ _) Finset.subset_union_right hx
  · rintro _ ⟨n, F, rfl⟩
    exact (basic d c n F).zero_mem
  · rintro _ ⟨n, F, rfl⟩
    refine ⟨_, ⟨n, F, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (basic d c n F).add_mem hx hy
  · rintro _ ⟨n, F, rfl⟩
    exact ⟨_, ⟨n, F, rfl⟩, fun _ hx ↦ (basic d c n F).neg_mem hx⟩

theorem rowBasis_t2 : @T2Space Rows (rowBasis d c).topology := by
  let := (rowBasis d c).topology
  refine ((rowBasis d c).t2Space_iff_sInter_subset rfl).mpr ?_
  intro x hx
  change x = 0
  apply Finsupp.ext
  intro α
  have h : x ∈ basic d c (d α + 1) ∅ :=
    mem_sInter.mp hx _ ⟨d α + 1, ∅, rfl⟩
  exact Finsupp.notMem_support_iff.mp (fun hα ↦ Nat.not_succ_le_self _ (h.1 α hα))

theorem zero_mem_closure_iff (A : Set Rows) :
    letI := (rowBasis d c).topology
    (0 : Rows) ∈ closure A ↔ ∀ n F, ∃ x ∈ A, x ∈ basic d c n F := by
  let := (rowBasis d c).topology
  rw [mem_closure_iff_frequently, (rowBasis d c).nhds_zero_hasBasis.frequently_iff]
  constructor
  · intro h n F
    obtain ⟨x, hx, hA⟩ := h _ ⟨n, F, rfl⟩
    exact ⟨x, hA, hx⟩
  · rintro h _ ⟨n, F, rfl⟩
    obtain ⟨x, hA, hx⟩ := h n F
    exact ⟨x, hx, hA⟩

/-- The rows supported strictly below a given countable ordinal form a countable set. -/
theorem countable_below (δ : Ω) :
    {x : Rows | ∀ α ∈ x.support, α < δ}.Countable := by
  let : Countable {x : Ω // x < δ} := (OmegaOne.countable_Iio δ).to_subtype
  refine countable_of_injective_of_countable_image
    (f := Finsupp.subtypeDomain (· < δ)) ?_ (to_countable _)
  exact fun _ hx _ hy ↦ (Finsupp.subtypeDomain_eq_iff hx hy).mp

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end
end
end _Consolidated_004

-- Source: TbeOp0326/Group/Petals.lean
section _Consolidated_005

/-!
# Copying finite patterns between petals

The set at index `ξ` contains the index itself, the support of a group element and a
finite set of tests. One Δ-system for this union suffices, even when a test set occurs
uncountably often. We arrange that all ordinals in an earlier set lie below both the
later index and the later petal. The thinning and enumeration arguments adapt the
corresponding steps of `Spaces.MooreLSpace.Space`, written by Claude (Anthropic's AI
model) under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set MooreLSpace

/-- Separation of the finite data at different indices, away from a common finite root. -/
def SeparatedPetals (J : Ω → Finset Ω) (R : Finset Ω) (S : Set Ω) : Prop :=
  ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ J ξ, α < η ∧ ∀ β ∈ J η \ R, α < β

theorem SeparatedPetals.mono {J : Ω → Finset Ω} {R : Finset Ω} {S T : Set Ω}
    (h : SeparatedPetals J R S) (hT : T ⊆ S) : SeparatedPetals J R T :=
  fun ξ hξ η hη ↦ h ξ (hT hξ) η (hT hη)

/-- The presence of the index guarantees an uncountable image for the Δ-system lemma. -/
theorem exists_separatedPetals (J : Ω → Finset Ω) (hJ : ∀ ξ, ξ ∈ J ξ) :
    ∃ (R : Finset Ω) (T : Set Ω), ¬BddAbove T ∧ SeparatedPetals J R T := by
  have hunc : ¬(J '' univ).Countable := by
    intro h
    apply not_bddAbove_iff_not_countable.mp (not_bddAbove_univ (α := Ω))
    refine (h.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_
    exact fun ξ _ ↦
      mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (hJ ξ)
  obtain ⟨U, -, hU, hinj⟩ := exists_injOn_not_bddAbove J hunc
  obtain ⟨S, -, hS, R, hR⟩ := exists_indexed_deltaSystem hU J hinj
  have hone (y : Ω) : {ξ | ξ ∈ S ∧ y ∈ J ξ \ R}.Subsingleton := by
    rintro ξ ⟨hξ, hx⟩ η ⟨hη, hy⟩
    by_contra hne
    apply (Finset.mem_sdiff.mp hx).2
    rw [← hR ξ hξ η hη hne]
    exact Finset.mem_inter.mpr ⟨Finset.sdiff_subset hx, Finset.sdiff_subset hy⟩
  let P := fun (γ ξ : Ω) ↦ γ < ξ ∧ ∀ y ∈ J ξ \ R, γ < y
  have hbad (γ : Ω) : (S ∩ {ξ | ¬P γ ξ}).Countable := by
    have hc := OmegaOne.countable_Iic γ
    refine (hc.union (hc.biUnion fun y _ ↦ (hone y).countable)).mono ?_
    rintro ξ ⟨hξ, h⟩
    by_cases hle : ξ ≤ γ
    · exact Or.inl hle
    have : ¬∀ y ∈ J ξ \ R, γ < y := fun hy ↦ h ⟨lt_of_not_ge hle, hy⟩
    push Not at this
    obtain ⟨y, hy, hγ⟩ := this
    exact Or.inr (mem_biUnion (x := y) hγ ⟨hξ, hy⟩)
  obtain ⟨T, -, hT, hsep⟩ := exists_thin' hS (fun ξ ↦ (J ξ).sup id) P hbad
    (fun _ _ _ hle h ↦ ⟨hle.trans_lt h.1, fun y hy ↦ hle.trans_lt (h.2 y hy)⟩)
  refine ⟨R, T, hT, ?_⟩
  intro ξ hξ η hη hlt α hα
  have h := hsep ξ hξ η hη hlt
  have ha : α ≤ (J ξ).sup id := Finset.le_sup (f := id) hα
  exact ⟨ha.trans_lt h.1, fun β hβ ↦ ha.trans_lt (h.2 β hβ)⟩

/-- Thin so that a countable parameter is constant. -/
theorem thin_constant {ι : Type} [Countable ι] {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → ι) :
    ∃ T ⊆ S, ¬BddAbove T ∧ ∀ ξ ∈ T, ∀ η ∈ T, f ξ = f η := by
  obtain ⟨b, hb⟩ := exists_not_bddAbove_fiber hS f
  exact ⟨_, inter_subset_left, hb, fun _ hξ _ hη ↦
    (show f _ = b from hξ.2).trans (show f _ = b from hη.2).symm⟩

/-- Enumeration without repetitions of the coordinates of a petal. -/
structure ListsPetal (s : Finset Ω) {k : ℕ} (a : Fin k → Ω) : Prop where
  /-- No repetitions. -/
  inj : Function.Injective a
  /-- The range is the specified finite set. -/
  image_eq : Finset.univ.image a = s

theorem ListsPetal.mem {s : Finset Ω} {k : ℕ} {a : Fin k → Ω}
    (h : ListsPetal s a) (i : Fin k) : a i ∈ s := by
  rw [← h.image_eq]
  exact Finset.mem_image_of_mem _ (Finset.mem_univ _)

theorem ListsPetal.card {s : Finset Ω} {k : ℕ} {a : Fin k → Ω}
    (h : ListsPetal s a) : s.card = k := by
  rw [← h.image_eq, Finset.card_image_of_injective _ h.inj, Finset.card_univ, Fintype.card_fin]

/-- Thin to a fixed number of coordinates, then list them in increasing order. -/
theorem thin_list {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → Finset Ω) :
    ∃ T ⊆ S, ¬BddAbove T ∧
      ∃ (k : ℕ) (a : Ω → Fin k → Ω), ∀ ξ ∈ T, ListsPetal (f ξ) (a ξ) := by
  obtain ⟨k, hk⟩ := exists_not_bddAbove_fiber hS fun ξ ↦ (f ξ).card
  let a : Ω → Fin k → Ω := fun ξ ↦
    if h : (f ξ).card = k then (f ξ).orderEmbOfFin h else fun _ ↦ ⊥
  refine ⟨_, inter_subset_left, hk, k, a, ?_⟩
  intro ξ hξ
  have h : (f ξ).card = k := hξ.2
  have he : a ξ = (f ξ).orderEmbOfFin h := dite_eq_left h
  rw [he]
  refine ⟨(Finset.orderEmbOfFin _ _).injective, ?_⟩
  rw [← Finset.coe_inj, Finset.coe_image, Finset.coe_univ, image_univ,
    Finset.range_orderEmbOfFin]

/-- Transfer the matrix property to two different indices, with the row index earlier.
The two families need not have equal sizes or be nonempty at each index. -/
theorem match_petals {d : Ω → ℕ} {c : Ω → Ω → Color} (hc : RowPattern d c)
    {J : Ω → Finset Ω} (hJ : ∀ ξ, ξ ∈ J ξ)
    {R : Finset Ω} {S : Set Ω} (hS : ¬BddAbove S) (hs : SeparatedPetals J R S)
    {k l : ℕ} (a : Ω → Fin k → Ω) (b : Ω → Fin l → Ω)
    (ha : ∀ ξ ∈ S, Function.Injective (a ξ) ∧ ∀ i, a ξ i ∈ J ξ \ R)
    (hb : ∀ ξ ∈ S, Function.Injective (b ξ) ∧ ∀ j, b ξ j ∈ J ξ \ R)
    (hd : ∀ ξ ∈ S, ∀ i, l ≤ d (a ξ i)) (M : Fin k → Fin l → Color) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ < η ∧ ∀ i j, weight c (a ξ i) (b η j) = (M i j).val := by
  have high {m : ℕ} (f : Ω → Fin m → Ω) (hf : ∀ ξ ∈ S, ∀ i, f ξ i ∈ J ξ \ R)
      {T : Set Ω} (hTS : T ⊆ S) (hT : ¬BddAbove T) (γ : Ω) :
      ∃ t ∈ f '' T, ∀ i, γ < t i := by
    obtain ⟨ξ, hξ, hx⟩ := not_bddAbove_iff.mp hT γ
    obtain ⟨η, hη, hy⟩ := not_bddAbove_iff.mp hT ξ
    exact ⟨_, ⟨η, hη, rfl⟩, fun i ↦ hx.trans
      ((hs ξ (hTS hξ) η (hTS hη) hy ξ (hJ ξ)).2 _ (hf η (hTS hη) i))⟩
  by_cases hkl : 0 < k ∧ 0 < l
  · obtain ⟨U, hUS, V, hVS, huv, hU, hV⟩ := exists_split hS
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hval⟩ :=
      hc.2 k l hkl.1 hkl.2 (a '' U) (b '' V)
        (high a (fun ξ hξ ↦ (ha ξ hξ).2) hUS hU)
        (high b (fun ξ hξ ↦ (hb ξ hξ).2) hVS hV)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact (ha ξ (hUS hξ)).1)
        (by rintro _ ⟨η, hη, rfl⟩; exact (hb η (hVS hη)).1)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact hd ξ (hUS hξ)) M
    have hne : ξ ≠ η := fun h ↦ disjoint_left.mp huv hξ (h.symm ▸ hη)
    have hx := hUS hξ
    have hy := hVS hη
    refine ⟨ξ, hx, η, hy, hne.lt_or_gt.resolve_right ?_, fun i j ↦ ?_⟩
    · intro h
      let i : Fin k := ⟨0, hkl.1⟩
      let j : Fin l := ⟨0, hkl.2⟩
      exact (hlt i j).asymm ((hs η hy ξ hx h _ (Finset.sdiff_subset ((hb η hy).2 j))).2
        _ ((ha ξ hx).2 i))
    · rw [weight, ite_eq_left (hlt i j), hval i j]
  · obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hS ξ
    exact ⟨ξ, hξ, η, hη, hlt, fun i j ↦ (hkl ⟨i.pos, j.pos⟩).elim⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end
end _Consolidated_005

-- Source: TbeOp0326/Group/Tightness.lean
section _Consolidated_006

/-!
# Countable tightness of the group

At each countable ordinal choose a neighborhood missing all elements under consideration
supported below that ordinal. Choose an element in a smaller neighborhood whose degree
threshold also bounds the number of tests. After thinning, a matrix of colors can reproduce
the values of a later element's tests on an earlier element, contradicting the choice of
the later neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- Split a test into its contributions from the root and from the enumerated petal.
A coordinate of the root outside the support contributes zero. -/
theorem test_split (c : Ω → Ω → Color) (β : Ω) (x : Rows) (R : Finset Ω)
    {k : ℕ} (a : Fin k → Ω) (ha : ListsPetal (x.support \ R) a) :
    test c β x = (∑ α ∈ R, dot (weight c α β) (x α)) +
      ∑ i, dot (weight c (a i) β) (x (a i)) := by
  have h : x.support ⊆ R ∪ (x.support \ R) := by
    rw [Finset.union_sdiff_self_eq_union]
    exact Finset.subset_union_right
  rw [test, Finsupp.liftAddHom_apply, Finsupp.sum_of_support_subset x h _
    (fun _ _ ↦ map_zero _), Finset.sum_union Finset.disjoint_sdiff,
    ← ha.image_eq, Finset.sum_image ha.inj.injOn]

/-- Among any such choices an earlier element lies in the later neighborhood and is
supported strictly below the later index. -/
theorem exists_earlier (hc : RowPattern d c) (n : Ω → ℕ) (F : Ω → Finset Ω) (x : Ω → Rows)
    (hx : ∀ ξ, x ξ ∈ basic d c (max (n ξ) (F ξ).card) (F ξ)) :
    ∃ ξ η, ξ < η ∧ (∀ α ∈ (x ξ).support, α < η) ∧ x ξ ∈ basic d c (n η) (F η) := by
  classical
  let J : Ω → Finset Ω := fun ξ ↦ insert ξ ((x ξ).support ∪ F ξ)
  have hJ : ∀ ξ, ξ ∈ J ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hsup (ξ : Ω) : (x ξ).support ⊆ J ξ :=
    Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have htest (ξ : Ω) : F ξ ⊆ J ξ :=
    Finset.subset_union_right.trans (Finset.subset_insert _ _)
  obtain ⟨R, S₀, hS₀, hsep⟩ := exists_separatedPetals J hJ
  obtain ⟨S₁, hs₁, hS₁, k, a, ha⟩ := thin_list hS₀ fun ξ ↦ (x ξ).support \ R
  obtain ⟨S₂, hs₂, hS₂, l, b, hb⟩ := thin_list hS₁ fun ξ ↦ F ξ \ R
  -- Fix the root, the row values, and the binary output in each cell of the rectangle.
  let u := fun ξ i ↦ x ξ (a ξ i)
  let e := fun ξ i j ↦ dot (weight c (a ξ i) (b ξ j)) (u ξ i)
  obtain ⟨S, hs, hS, hconst⟩ := thin_constant hS₂ fun ξ ↦
    (n ξ, (fun r : R ↦ x ξ r), (fun r : R ↦ decide (r.val ∈ F ξ)), u ξ, e ξ)
  simp only [Prod.mk.injEq] at hconst
  have ha' (ξ) (hξ : ξ ∈ S) := ha ξ (hs₂ (hs hξ))
  have hb' (ξ) (hξ : ξ ∈ S) := hb ξ (hs hξ)
  have hsep' := hsep.mono (hs.trans (hs₂.trans hs₁))
  -- Make the matrix using one reference index. A cell may originally see the zero
  -- vector because of its order, but we can always reproduce its bit with a color.
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove hS
  have hu (i) : u ζ i ≠ 0 :=
    Finsupp.mem_support_iff.mp (Finset.sdiff_subset ((ha' ζ hζ).mem i))
  choose M hM using fun i j ↦ exists_color (u ζ i) (hu i) (e ζ i j)
  have hd (ξ) (hξ : ξ ∈ S) (i) : l ≤ d (a ξ i) := by
    have hl : l ≤ (F ξ).card := by
      rw [← (hb' ξ hξ).card]
      exact Finset.card_le_card Finset.sdiff_subset
    exact hl.trans ((le_max_right (n ξ) _).trans
      ((hx ξ).1 _ (Finset.sdiff_subset ((ha' ξ hξ).mem i))))
  obtain ⟨ξ, hξ, η, hη, hlt, hw⟩ := match_petals hc hJ hS hsep' a b
    (fun ξ hξ ↦ ⟨(ha' ξ hξ).inj, fun i ↦
      Finset.sdiff_subset_sdiff (hsup ξ) (Finset.Subset.refl _) ((ha' ξ hξ).mem i)⟩)
    (fun ξ hξ ↦ ⟨(hb' ξ hξ).inj, fun j ↦
      Finset.sdiff_subset_sdiff (htest ξ) (Finset.Subset.refl _) ((hb' ξ hξ).mem j)⟩) hd M
  obtain ⟨hn, hr, hf, -, -⟩ := hconst ξ hξ η hη
  refine ⟨ξ, η, hlt, fun α hα ↦ (hsep' ξ hξ η hη hlt α (hsup ξ hα)).1, ?_, ?_⟩
  · intro α hα
    rw [← hn]
    exact (le_max_left _ _).trans ((hx ξ).1 α hα)
  intro β hβ
  by_cases hroot : β ∈ R
  · have heq := congrFun hf ⟨β, hroot⟩
    apply (hx ξ).2 β
    simpa only [decide_eq_true_eq] using heq.trans (decide_eq_true hβ)
  -- For the remaining tests compare the complete sums with those of the later element.
  have hm : β ∈ Finset.univ.image (b η) := by
    rw [(hb' η hη).image_eq]
    exact Finset.mem_sdiff.mpr ⟨hβ, hroot⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hm
  rw [← (hx η).2 _ hβ, test_split c _ _ R _ (ha' ξ hξ), test_split c _ (x η) R _ (ha' η hη)]
  congr 1
  · refine Finset.sum_congr rfl fun α hα ↦ ?_
    exact congrArg _ (congrFun hr ⟨α, hα⟩)
  · refine Finset.sum_congr rfl fun i _ ↦ ?_
    change dot (weight c (a ξ i) (b η j)) (u ξ i) = e η i j
    rw [hw i j, (hconst ξ hξ ζ hζ).2.2.2.1, (hconst η hη ζ hζ).2.2.2.2]
    exact hM i j

theorem tight_at_zero (hc : RowPattern d c) :
    letI := (rowBasis d c).topology
    ∀ A : Set Rows, (0 : Rows) ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ (0 : Rows) ∈ closure C := by
  let := (rowBasis d c).topology
  intro A hA
  by_contra h
  have bad (δ : Ω) : ∃ n F, ∀ x ∈ A, (∀ α ∈ x.support, α < δ) → x ∉ basic d c n F := by
    by_contra! hbad
    refine h ⟨A ∩ {x | ∀ α ∈ x.support, α < δ}, inter_subset_left,
      (countable_below δ).mono inter_subset_right, (zero_mem_closure_iff d c _).mpr ?_⟩
    intro n F
    obtain ⟨x, hx, hδ, hmem⟩ := hbad n F
    exact ⟨x, ⟨hx, hδ⟩, hmem⟩
  choose n F hmiss using bad
  choose x hxA hx using fun ξ ↦ (zero_mem_closure_iff d c A).mp hA (max (n ξ) (F ξ).card) (F ξ)
  obtain ⟨ξ, η, -, hξη, hmem⟩ := exists_earlier hc n F x hx
  exact hmiss η _ (hxA ξ) hξη hmem

/-- Translation moves the countable witness from zero to the prescribed closure point. -/
theorem rows_countablyTight (hc : RowPattern d c) :
    @CountablyTightSpace Rows (rowBasis d c).topology := by
  let := (rowBasis d c).topology
  have : IsTopologicalAddGroup Rows := (rowBasis d c).isTopologicalAddGroup
  refine ⟨fun A x hx ↦ ?_⟩
  let e : Rows ≃ₜ Rows := Homeomorph.addLeft (-x)
  have he : e x = 0 := neg_add_cancel x
  have hz : 0 ∈ closure (e '' A) := by
    rw [← e.image_closure, ← he]
    exact mem_image_of_mem e hx
  obtain ⟨C, hC, hcount, hcl⟩ := tight_at_zero hc _ hz
  refine ⟨e.symm '' C, ?_, hcount.image _, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hC hy
    simpa only [e.symm_apply_apply] using hz
  · rw [← e.symm.image_closure]
    exact ⟨_, hcl, he ▸ e.symm_apply_apply x⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end
end _Consolidated_006
