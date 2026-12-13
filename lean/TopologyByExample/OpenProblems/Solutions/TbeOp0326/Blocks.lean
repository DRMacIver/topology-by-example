/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Interface
import TopologyByExample.Spaces.MooreLSpace.Oscillation
import TopologyByExample.Spaces.MooreLSpace.Walks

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
  have hx₁L : x₁ ∈ L₁ := by simpa using List.mem_of_getLast? hx₁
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
