/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreeLimit
import all TopologyByExample.Forcing.HereditaryRows.FreeLimit
public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Unrelated
import TopologyByExample.Forcing.HereditaryRows.Limits

/-!
# Limits of finite free sets below a given condition

Let `(a ξ, b ξ)` be conditions of the poset of finite free sets with finitely many bounded sets to
be avoided, for unboundedly many countable ordinals `ξ`. In `Thin.exists_limit` a limit of these
conditions forces that a set of natural questions is answered by the generic conditions among them.
Here the limit condition is, in addition, stronger than some given condition `(a ξ₀, b ξ₀)`, and the
set which is covered may depend on `ξ₀`.

* `Thin.exists_limit_below`: the limit condition.

For the proof one uses the limits of the given bounded sets for each single question. There are
countably many of them, and all are countable, so the new elements of `a ξ₀` lie above all of them
if `ξ₀` is large. The limit condition contains limits of these limits, and hence no new element of
`a ξ₀` is in any of its bounded sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S A a b r I : ZFSet.{u}}

/-- The ordinals which are in the given sets for almost all indices, for a single question. -/
private theorem row_mem {U X Q i l : ZFSet.{u}} (hU : U ∈ N) (hX : X ∈ N) (hQ : Q ∈ N)
    (hi : i ∈ N) (hl : l ∈ N) : ZFSet.sep (fun α ↦ ∃ Z ∈ U, ∀ ζ ∈ Z, ∃ ξ ∈ aleph1In N,
      ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X ∧ ZFSet.pair (ZFSet.pair ξ l) α ∈ Q) (aleph1In N) ∈ N := by
  have h1 := aleph1In_mem (M := N)
  exact sep_mem_of_definable (by zfdef) h1

/-- For each question which is answered again and again, choose indices for the answers and take the
limits of the corresponding bounded sets. All these limits are included in one countable ordinal. -/
private theorem exists_row_bound (hS : Thin N S) {B Q U : ZFSet.{u}} (hB : B ∈ N)
    (hr : r ∈ N) (hI : I ∈ N) (hIc : IsCountableIn N I)
    (hU : IsUniformUltrafilterIn N U) (hUN : U ∈ N) (hQ : Q ∈ N)
    (hQb : ∀ ξ ∈ B, ∀ l, ∃ z ∈ boundedSets N S, ∀ α,
      ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q → α ∈ z) :
    ∃ X₀ ∈ N, ZFSet.IsFunc (ZFSet.prod (ZFSet.sep (fun i ↦ ∀ γ ∈ aleph1In N, ∃ ζ ∈ B, γ ∈ ζ ∧
        ZFSet.pair ζ i ∈ r) I) (aleph1In N)) B X₀ ∧
      (∀ i ∈ ZFSet.sep (fun i ↦ ∀ γ ∈ aleph1In N, ∃ ζ ∈ B, γ ∈ ζ ∧ ZFSet.pair ζ i ∈ r) I,
        ∀ ζ ∈ aleph1In N, ζ ∈ apply X₀ (ZFSet.pair i ζ) ∧
          ZFSet.pair (apply X₀ (ZFSet.pair i ζ)) i ∈ r) ∧
      ∃ δ₀ ∈ aleph1In N, ∀ {i : ZFSet.{u}}, i ∈ ZFSet.sep (fun i ↦ ∀ γ ∈ aleph1In N, ∃ ζ ∈ B,
        γ ∈ ζ ∧ ZFSet.pair ζ i ∈ r) I → ∀ (l : ℕ) {α : ZFSet.{u}}, α ∈ aleph1In N →
          (∃ Z ∈ U, ∀ ζ ∈ Z, ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀ ∧
            ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q) → α ∈ δ₀ := by
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  obtain ⟨V, hV⟩ := exists_isUltrafilterIn (N := N)
  -- the questions which are answered again and again, with indices for the answers
  let I₀ := ZFSet.sep (fun i ↦ ∀ γ ∈ aleph1In N, ∃ ζ ∈ B, γ ∈ ζ ∧ ZFSet.pair ζ i ∈ r) I
  have hI₀ : I₀ ∈ N := sep_mem_of_definable (by zfdef) hI
  obtain ⟨X₀, hX₀, hX₀f, hX₀s⟩ := exists_selector_of_definable (prod_mem hI₀ h1) hB
    (P := fun p ξ ↦ ∃ i ∈ I₀, ∃ ζ ∈ aleph1In N, p = ZFSet.pair i ζ ∧ ζ ∈ ξ ∧
      ZFSet.pair ξ i ∈ r) (by zfdef) fun p hp ↦ by
        obtain ⟨i, hi, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨ξ, hξ, hζξ, hri⟩ := (ZFSet.mem_sep.mp hi).2 ζ hζ
        exact ⟨ξ, hξ, i, hi, ζ, hζ, rfl, hζξ, hri⟩
  have hx₀ {i ζ : ZFSet.{u}} (hi : i ∈ I₀) (hζ : ζ ∈ aleph1In N) :
      apply X₀ (ZFSet.pair i ζ) ∈ B ∧
      ZFSet.pair (ZFSet.pair i ζ) (apply X₀ (ZFSet.pair i ζ)) ∈ X₀ ∧
      ζ ∈ apply X₀ (ZFSet.pair i ζ) ∧ ZFSet.pair (apply X₀ (ZFSet.pair i ζ)) i ∈ r := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨hi, hζ⟩
    obtain ⟨i', -, ζ', -, he, h2, h3⟩ := hX₀s _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨apply_mem_codomain hX₀f hp, pair_apply_mem (isFunction_of_isFunc hX₀f)
      ((dom_eq_of_isFunc hX₀f).symm ▸ hp), h2, h3⟩
  have hX₀u {i ζ ξ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀) :
      apply X₀ (ZFSet.pair i ζ) = ξ := apply_eq_of_mem (isFunction_of_isFunc hX₀f) h
  -- a common bound of the limits for the single questions
  let W (i l α : ZFSet.{u}) : Prop := ∃ Z ∈ U, ∀ ζ ∈ Z, ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀ ∧ ZFSet.pair (ZFSet.pair ξ l) α ∈ Q
  have hω : ZFSet.omega ∈ V := by
    rcases hV.ultra _ hw fun _ h ↦ h with h | h
    · exact h
    · obtain ⟨j, -, -, hj⟩ := hV.often _ h ∅ ZFSet.omega_zero
      exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim
  have hWb {i : ZFSet.{u}} (hi : i ∈ I₀) (l : ℕ) :
      ZFSet.sep (W i (zfNat l)) (aleph1In N) ∈ boundedSets N S := by
    refine mem_boundedSets.mpr ⟨row_mem hUN hX₀ hQ (TransitiveModel.trans hI₀ hi)
      (TransitiveModel.trans hw (zfNat_mem_omega l)), ZFSet.sep_subset, fun c hc hcz hcf ↦ ?_⟩
    obtain ⟨j, hj, -, ζ, hζ, -, h⟩ := (EventuallyIn.ball (N := N) hV hU hcf.toFinset
      (P := fun α _ ζ ↦ ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀ ∧
        ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q) fun α hα ↦ ⟨_, hω, fun _ _ ↦
          (ZFSet.mem_sep.mp (hcz (hcf.mem_toFinset.mp hα))).2⟩).exists_above hV hU
            ZFSet.omega_zero omega_mem_aleph1In
    obtain ⟨y, hy, hQy⟩ := hQb _ (hx₀ hi hζ).1 l
    refine (mem_boundedSets.mp hy).2.2 c hc (fun α hα ↦ ?_) hcf
    obtain ⟨ξ, -, hξ, hα⟩ := h α (hcf.mem_toFinset.mpr hα)
    exact hQy α (hX₀u hξ ▸ hα)
  obtain ⟨δ₀, hδ₀, hδ₀b⟩ := exists_countable_bound (prod_mem hI₀ hw)
    (isCountableIn_prod hI₀ hw (isCountableIn_of_subset hI₀ hI ZFSet.sep_subset hIc)
      isCountableIn_omega)
    (R := fun p β ↦ ∃ i ∈ I₀, ∃ l ∈ ZFSet.omega, p = ZFSet.pair i l ∧ ∀ α ∈ aleph1In N,
      (∃ Z ∈ U, ∀ ζ ∈ Z, ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀ ∧
        ZFSet.pair (ZFSet.pair ξ l) α ∈ Q) → α ∈ β) (by zfdef) fun p hp ↦ by
      obtain ⟨i, hi, l, hl, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨h2, h3, -⟩ := mem_boundedSets.mp (hWb hi n)
      obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 h2 h3
        (hS.bounded _ h2 h3 (ZFSet.mem_sep.mp (hWb hi n)).2)
      exact ⟨β, hβ, i, hi, _, hl, rfl, fun α hα hW ↦ h α (ZFSet.mem_sep.mpr ⟨hα, hW⟩)⟩
  replace hδ₀b {i : ZFSet.{u}} (hi : i ∈ I₀) (l : ℕ) {α : ZFSet.{u}} (hα : α ∈ aleph1In N)
      (h : W i (zfNat l) α) : α ∈ δ₀ := by
    obtain ⟨β, hβ, i', -, l', -, he, hb⟩ := hδ₀b _ (ZFSet.pair_mem_prod.mpr
      ⟨hi, zfNat_mem_omega l⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_aleph1In_trans hδ₀ (hb α hα h) hβ
  exact ⟨X₀, hX₀, hX₀f, fun i hi ζ hζ ↦ (hx₀ hi hζ).2.2, δ₀, hδ₀, hδ₀b⟩

/-- **Limits below a given condition.** Let `(a ξ, b ξ)` be conditions for all indices `ξ` in an
unbounded set `A`. Suppose that each unbounded subset of `A` contains some `ξ` with a set `e` such
that `D ξ e` holds and the rows of `r` with index in the subset cover `e` again and again. Suppose
also that such sets `e` have spines. Then there are `ξ₀ ∈ A`, a set `e` with `D ξ₀ e` and a
condition `(s, F)` stronger than `(a ξ₀, b ξ₀)` with the following property. For each `i ∈ e`, each
stronger condition is compatible with `(a ξ, b ξ)` for some arbitrarily large `ξ` such that the row
of `ξ` contains `i`. -/
theorem Thin.exists_limit_below (hS : Thin N S) (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) (ha : a ∈ N) (hb : b ∈ N)
    (haf : ZFSet.IsFunc A (freeParts N S) a) (hbf : ZFSet.IsFunc A (promises N S) b)
    (hI : I ∈ N) (hIc : IsCountableIn N I) (hr : r ∈ N) {D : ZFSet.{u} → ZFSet.{u} → Prop}
    (hD : ∀ B ∈ N, B ⊆ A → IsCofinalAleph1In N B → ∃ ξ ∈ B, ∃ e, D ξ e ∧ e ⊆ I ∧
      ∀ i ∈ e, ∀ γ ∈ aleph1In N, ∃ ζ ∈ B, γ ∈ ζ ∧ ZFSet.pair ζ i ∈ r)
    (hs : ∀ ξ ∈ A, ∀ e, D ξ e → ∃ σ ∈ N, ZFSet.IsFunc ZFSet.omega I σ ∧
      (∀ k ∈ ZFSet.omega, apply σ k ∈ e) ∧ ∀ i ∈ e, ∃ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, k ⊆ j →
        ∀ ζ ∈ A, ZFSet.pair ζ (apply σ j) ∈ r → ZFSet.pair ζ i ∈ r) :
    ∃ ξ₀ ∈ A, ∃ e, D ξ₀ e ∧ ∃ s ∈ freeParts N S, ∃ F ∈ promises N S,
      FLe s F (apply a ξ₀) (apply b ξ₀) ∧
      ∀ i ∈ e, ∀ s' ∈ freeParts N S, ∀ F' ∈ promises N S, FLe s' F' s F → ∀ γ ∈ aleph1In N,
        ∃ ξ ∈ A, γ ∈ ξ ∧ ZFSet.pair ξ i ∈ r ∧ ∃ s'' ∈ freeParts N S, ∃ F'' ∈ promises N S,
          FLe s'' F'' s' F' ∧ FLe s'' F'' (apply a ξ) (apply b ξ) := by
  classical
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hBd := boundedSets_mem hS.mem
  obtain ⟨B, hB, hBA, hBu, ρ, hρ, hρs, hlate, k, Q, hQ, hQb, hQc⟩ :=
    exists_uniform hS hA hAW hAu ha hb haf hbf
  have hBW : B ⊆ aleph1In N := fun _ h ↦ hAW (hBA h)
  have has {ξ : ZFSet.{u}} (hξ : ξ ∈ B) := mem_freeParts.mp (apply_mem_codomain haf (hBA hξ))
  obtain ⟨V, hV⟩ := exists_isUltrafilterIn (N := N)
  obtain ⟨U, hU, -⟩ := exists_isUniformUltrafilterIn (M := N) isCofinalAleph1In_aleph1In h1
    fun _ h ↦ h
  have hUN := hU.mem
  obtain ⟨X₀, hX₀, hX₀f, hX₀s, δ₀, hδ₀, hδ₀b⟩ := exists_row_bound hS hB hr hI hIc hU hUN hQ hQb
  let I₀ := ZFSet.sep (fun i ↦ ∀ γ ∈ aleph1In N, ∃ ζ ∈ B, γ ∈ ζ ∧ ZFSet.pair ζ i ∈ r) I
  have hI₀ : I₀ ∈ N := sep_mem_of_definable (by zfdef) hI
  have hx₀ {i ζ : ZFSet.{u}} (hi : i ∈ I₀) (hζ : ζ ∈ aleph1In N) :
      apply X₀ (ZFSet.pair i ζ) ∈ B ∧
      ZFSet.pair (ZFSet.pair i ζ) (apply X₀ (ZFSet.pair i ζ)) ∈ X₀ ∧
      ζ ∈ apply X₀ (ZFSet.pair i ζ) ∧ ZFSet.pair (apply X₀ (ZFSet.pair i ζ)) i ∈ r := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨hi, hζ⟩
    exact ⟨apply_mem_codomain hX₀f hp, pair_apply_mem (isFunction_of_isFunc hX₀f)
      ((dom_eq_of_isFunc hX₀f).symm ▸ hp), hX₀s i hi ζ hζ⟩
  have hX₀u {i ζ ξ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀) :
      apply X₀ (ZFSet.pair i ζ) = ξ := apply_eq_of_mem (isFunction_of_isFunc hX₀f) h
  -- the given condition which lies above the bound
  obtain ⟨δ₁, hδ₁, hδ₁b⟩ := hlate δ₀ hδ₀
  have hδ₁N := TransitiveModel.trans h1 hδ₁
  obtain ⟨ξ₀, hξ₀, e, he, heI, hcov⟩ := hD (ZFSet.sep (fun ξ ↦ δ₁ ∈ ξ) B)
    (sep_mem_of_definable (by zfdef) hB) (fun _ h ↦ hBA (ZFSet.mem_sep.mp h).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h⟩ := hBu _ (union_mem_of_isOrdinal isOrdinal_aleph1In hδ₁ hβ)
      have ho := isOrdinal_aleph1In.mem (hBW hξ)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, (isOrdinal_aleph1In.mem hδ₁).mem_of_subset_of_mem ho
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h⟩, (isOrdinal_aleph1In.mem
          hβ).mem_of_subset_of_mem ho (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h⟩
  obtain ⟨hξ₀, hδξ₀⟩ := ZFSet.mem_sep.mp hξ₀
  have heI₀ {i : ZFSet.{u}} (hi : i ∈ e) : i ∈ I₀ := ZFSet.mem_sep.mpr ⟨heI hi, fun γ hγ ↦
    let ⟨ζ, hζ, h⟩ := hcov i hi γ hγ
    ⟨ζ, (ZFSet.mem_sep.mp hζ).1, h⟩⟩
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs ξ₀ (hBA hξ₀) e he
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hj)
  -- indices for the terms of the spine
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (prod_mem hw h1) hB
    (P := fun p ξ ↦ ∃ j ∈ ZFSet.omega, ∃ ζ ∈ aleph1In N, p = ZFSet.pair j ζ ∧
      ∃ i ∈ I₀, ZFSet.pair j i ∈ σ ∧ ZFSet.pair (ZFSet.pair i ζ) ξ ∈ X₀) (by zfdef) fun p hp ↦ by
        obtain ⟨j, hj, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨h2, h3, -⟩ := hx₀ (heI₀ (hσe j hj)) hζ
        exact ⟨_, h2, j, hj, ζ, hζ, rfl, _, heI₀ (hσe j hj), hσp hj, h3⟩
  let x (j ζ : ZFSet.{u}) := apply X (ZFSet.pair j ζ)
  have hxe {j ζ : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hζ : ζ ∈ aleph1In N) :
      x j ζ = apply X₀ (ZFSet.pair (apply σ j) ζ) := by
    obtain ⟨j', -, ζ', -, he, i, -, h3, h4⟩ := hXs _ (ZFSet.pair_mem_prod.mpr ⟨hj, hζ⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [apply_eq_of_mem (isFunction_of_isFunc hσf) h3]
    exact (hX₀u h4).symm
  have hx {j ζ : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hζ : ζ ∈ aleph1In N) : x j ζ ∈ B ∧
      ZFSet.pair (ZFSet.pair j ζ) (x j ζ) ∈ X ∧ ζ ∈ x j ζ ∧
        ZFSet.pair (x j ζ) (apply σ j) ∈ r := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨hj, hζ⟩
    have he := hxe hj hζ
    obtain ⟨-, -, h2, h3⟩ := hx₀ (heI₀ (hσe j hj)) hζ
    exact ⟨apply_mem_codomain hXf hp, pair_apply_mem (isFunction_of_isFunc hXf)
      ((dom_eq_of_isFunc hXf).symm ▸ hp), he ▸ h2, he ▸ h3⟩
  have hXu {j ζ ξ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair j ζ) ξ ∈ X) : x j ζ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hXf) h
  -- the limits of the bounded sets
  let R (l : ℕ) (α j ζ : ZFSet.{u}) : Prop := ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair j ζ) ξ ∈ X ∧ ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q
  let z (l : ℕ) := ZFSet.sep (fun α ↦ EventuallyIn V U (R l α)) (aleph1In N)
  have hz (l : ℕ) : z l ∈ boundedSets N S := by
    refine mem_boundedSets.mpr ⟨limit_mem hV hU hX hQ (zfNat_mem_omega l), ZFSet.sep_subset,
      fun c hc hcz hcf ↦ ?_⟩
    obtain ⟨j, hj, -, ζ, hζ, -, h⟩ := (EventuallyIn.ball (N := N) hV hU hcf.toFinset (P := R l)
      fun α hα ↦ (ZFSet.mem_sep.mp (hcz (hcf.mem_toFinset.mp hα))).2).exists_above hV hU
        ZFSet.omega_zero omega_mem_aleph1In
    obtain ⟨y, hy, hQy⟩ := hQb _ (hx hj hζ).1 l
    refine (mem_boundedSets.mp hy).2.2 c hc (fun α hα ↦ ?_) hcf
    obtain ⟨ξ, -, hξ, hα⟩ := h α (hcf.mem_toFinset.mpr hα)
    exact hQy α (hXu hξ ▸ hα)
  have hzδ {l : ℕ} {α : ZFSet.{u}} (hα : α ∈ z l) : α ∈ δ₀ := by
    obtain ⟨hα, Y, hY, h⟩ := ZFSet.mem_sep.mp hα
    obtain ⟨j, hj, -, hjY⟩ := hV.often Y hY ∅ ZFSet.omega_zero
    obtain ⟨Z, hZ, h⟩ := h j hjY
    refine hδ₀b (heI₀ (hσe j hj)) l hα ⟨Z, hZ, fun ζ hζ ↦ ?_⟩
    obtain ⟨ξ, hξ, h2, h3⟩ := h ζ hζ
    have hζ' := hU.subset Z hZ hζ
    exact ⟨ξ, hξ, (hXu h2).symm.trans (hxe hj hζ') ▸ (hx₀ (heI₀ (hσe j hj)) hζ').2.1, h3⟩
  obtain ⟨H, hHe⟩ : ∃ H, H = apply b ξ₀ := ⟨_, rfl⟩
  have hH : H ∈ promises N S := hHe ▸ apply_mem_codomain hbf (hBA hξ₀)
  obtain ⟨hHN, hHB, hHf⟩ := (mem_promises hBd).mp hH
  obtain ⟨F, hF, hFm⟩ := CccPrecaliber.exists_finite_mem hBd
    (hHf.toFinset ∪ (Finset.range k).image z)
    fun y hy ↦ by
      rcases Finset.mem_union.mp hy with hy | hy
      · exact hHB (hHf.mem_toFinset.mp hy)
      · obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hy
        exact hz l
  replace hF := TransitiveModel.trans (b3FinSubsetsIn_mem hBd) hF
  have hHF : H ⊆ F := fun y hy ↦
    (hFm y).mpr (Finset.mem_union_left _ (hHf.mem_toFinset.mpr hy))
  have hzF {l : ℕ} (hl : l < k) : z l ∈ F :=
    (hFm _).mpr (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hl)))
  have hFP : F ∈ promises N S := by
    refine (mem_promises hBd).mpr ⟨hF, fun y hy ↦ ?_,
      (Finset.finite_toSet _).subset fun y hy ↦ Finset.mem_coe.mpr ((hFm y).mp hy)⟩
    rcases Finset.mem_union.mp ((hFm y).mp hy) with hy | hy
    · exact hHB (hHf.mem_toFinset.mp hy)
    · obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hy
      exact hz l
  refine ⟨ξ₀, hBA hξ₀, e, he, _, apply_mem_codomain haf (hBA hξ₀), F, hFP, ⟨fun _ h ↦ h,
    hHe ▸ hHF, fun α hα h ↦ (h hα).elim⟩, fun i hi s' hs' F' hF' hle' γ hγ ↦ ?_⟩
  have hρs' {α : ZFSet.{u}} (hα : α ∈ ρ) : α ∈ s' := hle'.1 (hρs _ hξ₀ hα)
  obtain ⟨hsN, hsW, hsf, hsF⟩ := mem_freeParts.mp hs'
  -- late given conditions avoid the new condition
  have hav : EventuallyIn V U fun j ζ ↦ ∀ p ∈ hsf.toFinset.filter (· ∉ ρ) ×ˢ Finset.range k,
      ¬R p.2 p.1 j ζ := by
    refine EventuallyIn.ball (N := N) hV hU _ fun p hp ↦ ?_
    obtain ⟨hp, hl⟩ := Finset.mem_product.mp hp
    obtain ⟨hp, hpρ⟩ := Finset.mem_filter.mp hp
    have hps := hsf.mem_toFinset.mp hp
    have hpN := TransitiveModel.trans hsN hps
    have hlN := TransitiveModel.trans hw (zfNat_mem_omega p.2)
    refine (EventuallyIn.or_not hV hU (P := R p.2 p.1) (by unfold R; zfdef)).resolve_left
      fun h ↦ ?_
    have hpz : p.1 ∈ z p.2 := ZFSet.mem_sep.mpr ⟨hsW hps, h⟩
    by_cases hpa : p.1 ∈ apply a ξ₀
    · exact ZFSet.mem_asymm (hzδ hpz) (hδ₁b ξ₀ hξ₀ hδξ₀ _ hpa hpρ)
    · exact hle'.2.2 _ hps hpa _ (hzF (Finset.mem_range.mp hl)) hpz
  obtain ⟨m, hm, hmr⟩ := hσs i hi
  obtain ⟨δ, hδ, hδb⟩ := hS.exists_bound hF' hs'
  obtain ⟨δ', hδ', hlate'⟩ := hlate δ hδ
  obtain ⟨j, hj, hmj, ζ, hζ, hζb, hav⟩ := hav.exists_above hV hU hm
    (union_mem_of_isOrdinal isOrdinal_aleph1In hγ hδ')
  obtain ⟨hxB, hxX, hζx, hxr⟩ := hx hj hζ
  have hxW := hBW hxB
  have hub {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) (h : β ⊆ γ ∪ δ') : β ∈ x j ζ :=
    mem_aleph1In_trans hxW ((isOrdinal_aleph1In.mem hβ).mem_of_subset_of_mem
      (isOrdinal_aleph1In.mem hζ) h hζb) hζx
  have hnew {α : ZFSet.{u}} (hα : α ∈ apply a (x j ζ)) (hαρ : α ∉ ρ) : δ ∈ α :=
    hlate' _ hxB (hub hδ' fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) α hα hαρ
  -- the elements of the new condition are not in the given bounded sets
  have hold {α : ZFSet.{u}} (hα : α ∈ s') (hαρ : α ∉ ρ) : ¬((∃ y ∈ apply b (x j ζ), α ∈ y) ∨
      ∃ β ∈ apply a (x j ζ), β ∉ ρ ∧ ZFSet.pair α β ∈ S) := fun h ↦ by
    obtain ⟨l, hl, hQ⟩ := hQc _ hxB α (hsW hα) h
    exact hav (α, l) (Finset.mem_product.mpr ⟨Finset.mem_filter.mpr
      ⟨hsf.mem_toFinset.mpr hα, hαρ⟩, Finset.mem_range.mpr hl⟩) ⟨_, hxW, hxX, hQ⟩
  obtain ⟨haN, haW, haf', haF⟩ := has hxB
  obtain ⟨hFN', hFB', hFf'⟩ := (mem_promises hBd).mp hF'
  obtain ⟨hbN, hbB, hbf'⟩ := (mem_promises hBd).mp (apply_mem_codomain hbf (hBA hxB))
  refine ⟨x j ζ, hBA hxB, hub hγ fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hmr j hj
    ((isOrdinal_omega.mem hj).isTransitive _ hmj) _ (hBA hxB) hxr, s' ∪ apply a (x j ζ), ?_,
    F' ∪ apply b (x j ζ), ?_, ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun α hα hαs y hy hαy ↦ ?_⟩,
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun α hα hαa y hy hαy ↦ ?_⟩⟩
  · refine mem_freeParts.mpr ⟨union_mem hsN haN, fun _ h ↦ (ZFSet.mem_union.mp h).elim (hsW ·)
      (haW ·), (hsf.union haf').subset fun _ h ↦ ZFSet.mem_union.mp h, fun α hα β hβ hαβ ↦ ?_⟩
    by_cases hαs : α ∈ s' <;> by_cases hβs : β ∈ s'
    · exact hsF α hαs β hβs hαβ
    · have hβa := (ZFSet.mem_union.mp hβ).resolve_left hβs
      by_cases hαρ : α ∈ ρ
      · exact haF α (hρs _ hxB hαρ) β hβa hαβ
      · exact fun h ↦ hold hαs hαρ (.inr ⟨β, hβa, fun h ↦ hβs (hρs' h), h⟩)
    · have hαa := (ZFSet.mem_union.mp hα).resolve_left hαs
      exact (ZFSet.mem_asymm (hδb β (.inl hβs)) (mem_aleph1In_trans (hsW hβs)
        (hnew hαa fun h ↦ hαs (hρs' h)) hαβ)).elim
    · exact haF α ((ZFSet.mem_union.mp hα).resolve_left hαs) β
        ((ZFSet.mem_union.mp hβ).resolve_left hβs) hαβ
  · exact (mem_promises hBd).mpr ⟨union_mem hFN' hbN, fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (hFB' ·) (hbB ·), (hFf'.union hbf').subset fun _ h ↦ ZFSet.mem_union.mp h⟩
  · have hαa := (ZFSet.mem_union.mp hα).resolve_left hαs
    exact ZFSet.mem_asymm (hδb α (.inr ⟨y, hy, hαy⟩)) (hnew hαa fun h ↦ hαs (hρs' h))
  · have hαs := (ZFSet.mem_union.mp hα).resolve_right hαa
    exact hold hαs (fun h ↦ hαa (hρs _ hxB h)) (.inl ⟨y, hy, hαy⟩)

end TopologyByExample.Forcing.FreePoset
