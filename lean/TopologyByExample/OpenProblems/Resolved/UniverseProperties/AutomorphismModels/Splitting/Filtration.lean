/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Run
import TopologyByExample.Forcing.Miller.ReflectBound
import TopologyByExample.Forcing.OCAZFC.Books

/-!
# Filtrations of a model of length `ω₁`

A transitive model `W` is filtered by an increasing sequence of transitive models `N ε`, `ε < ω₁`,
if the sequence is definable in `W` as far as the subsets of a given set are concerned, each model
contains a Cohen real over each earlier one, and each subset of `ω₁ × ω` in `W` is captured: its
parts below `δ` belong to all models `N ε` such that `ε` is a bound for the values below `δ` of a
suitable function `ω₁ → ω₁` in `W`. In an iteration with finite supports of posets with the
countable chain condition, the stages below a limit of cofinality `ω₁` give such a filtration.

* `Filtration`: the definition.
* `Filtration.exists_bound`, `Filtration.exists_bound_real`: each part below `δ` of a subset of
  `ω₁ × ω`, and each real, belongs to all late models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.MillerReflect
  Forcing.OCAZFC

/-- The model `W` is the union of an increasing sequence of models of length `ω₁` which contain
Cohen reals over the earlier models and capture the parts of the subsets of `ω₁ × ω`. -/
structure Filtration (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u}) :
    Prop where
  /-- The models are part of `W`. -/
  sub : ∀ ε ∈ aleph1In W, N ε ⊆ W
  /-- The sequence is increasing. -/
  mono : ∀ ε ∈ aleph1In W, ∀ δ ∈ ε, N δ ⊆ N ε
  /-- The countable ordinals are the same in all models. -/
  aleph1 : ∀ ε ∈ aleph1In W, ∀ δ ∈ aleph1In W, IsCountableIn (N ε) δ
  /-- The sequence of the families of subsets of `ω` belongs to `W`. -/
  tableReal : ∃ R ∈ W, ∀ ε ∈ aleph1In W, ∀ x,
    ZFSet.pair ε x ∈ R ↔ x ∈ N ε ∧ x ⊆ ZFSet.omega
  /-- The sequence of the families of subsets of `ω₁ × ω` belongs to `W`. -/
  tableProd : ∃ R ∈ W, ∀ ε ∈ aleph1In W, ∀ x,
    ZFSet.pair ε x ∈ R ↔ x ∈ N ε ∧ x ⊆ ZFSet.prod (aleph1In W) ZFSet.omega
  /-- There are Cohen reals over each model. -/
  cohen : ∀ ε ∈ aleph1In W, ∃ x : Set ℕ, FilterMiller.Real W x ∧ CohenOver (N ε) x
  /-- The parts of the subsets of `ω₁ × ω` belong to late models. -/
  capture : ∀ S ∈ W, S ⊆ ZFSet.prod (aleph1In W) ZFSet.omega →
    ∃ h ∈ W, ZFSet.IsFunc (aleph1In W) (aleph1In W) h ∧ ∀ δ ∈ aleph1In W, ∀ ε ∈ aleph1In W,
      (∀ ξ ∈ δ, apply h ξ ∈ ε) → S ∩ ZFSet.prod δ ZFSet.omega ∈ N ε

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {S δ : ZFSet.{u}}

omit [∀ ε, TransitiveModel (N ε)] in
theorem Filtration.mono' (h : Filtration W N) {ε η : ZFSet.{u}} (hη : η ∈ aleph1In W)
    (hε : ε ∈ aleph1In W) (hs : ε ⊆ η) : N ε ⊆ N η := by
  rcases (isOrdinal_aleph1In.mem hε).mem_trichotomous (isOrdinal_aleph1In.mem hη) with h1 | rfl | h1
  · exact h.mono η hη ε h1
  · exact Subset.rfl
  · exact (ZFSet.mem_irrefl _ (hs h1)).elim

omit [∀ ε, TransitiveModel (N ε)] in
/-- The part of a subset of `ω₁ × ω` below a countable ordinal belongs to all late models. -/
theorem Filtration.exists_bound (h : Filtration W N) (hS : S ∈ W)
    (hSs : S ⊆ ZFSet.prod (aleph1In W) ZFSet.omega) (hδ : δ ∈ aleph1In W) :
    ∃ η ∈ aleph1In W, ∀ ε ∈ aleph1In W, η ⊆ ε → S ∩ ZFSet.prod δ ZFSet.omega ∈ N ε := by
  obtain ⟨f, hf, hff, hc⟩ := h.capture S hS hSs
  have hO := aleph1In_mem (M := W)
  obtain ⟨η, hη, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (trans hO hδ) (isCountableIn_of_mem_aleph1In hδ)
    (P := fun x y ↦ ZFSet.pair x y ∈ f) (by zfdef) fun x hx ↦ by
      have hx := isOrdinal_aleph1In.isTransitive _ hδ hx
      exact ⟨_, apply_mem_codomain hff hx, (pair_mem_iff_apply hff hx).mpr rfl⟩
  refine ⟨η, hη, fun ε hε hs ↦ hc δ hδ ε hε fun ξ hξ ↦ ?_⟩
  obtain ⟨y, hy, h1⟩ := hb ξ hξ
  exact hs ((pair_mem_iff_apply hff (isOrdinal_aleph1In.isTransitive _ hδ hξ)).mp h1 ▸ hy)

/-- Each real of the last model belongs to all late models. -/
theorem Filtration.exists_bound_real (h : Filtration W N) {α : Type} [Coded α] {T : Set α}
    (hT : FilterMiller.Real W T) :
    ∃ η ∈ aleph1In W, ∀ ε ∈ aleph1In W, η ⊆ ε → FilterMiller.Real (N ε) T := by
  have h0 : ∅ ∈ aleph1In W := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have h1 : insert ∅ ∅ ∈ aleph1In W := isLimitOrdinal_aleph1In.2.2 _ h0
  have h2 : ({∅} : ZFSet.{u}) ∈ W := singleton_mem (empty_mem W)
  obtain ⟨η, hη, hb⟩ := h.exists_bound (S := ZFSet.prod {∅} (st T)) (prod_mem h2 hT)
    (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [ZFSet.mem_singleton] at ha
      exact ZFSet.pair_mem_prod.mpr ⟨ha ▸ h0, st_subset T hb⟩) h1
  refine ⟨η, hη, fun ε hε hs ↦ ?_⟩
  have h3 := hb ε hε hs
  have h0' : (∅ : ZFSet.{u}) ∈ N ε := empty_mem _
  have h4 : ZFSet.sep (fun x ↦ ZFSet.pair ∅ x ∈ ZFSet.prod {∅} (st T) ∩
      ZFSet.prod (insert ∅ ∅) ZFSet.omega) ZFSet.omega ∈ N ε :=
    sep_mem_of_definable (by zfdef) omega_mem
  refine (congrArg (· ∈ N ε) (ZFSet.ext fun x ↦ ?_)).mpr h4
  rw [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  constructor
  · exact fun hx ↦ ⟨st_subset T hx, ⟨ZFSet.mem_singleton.mpr rfl, hx⟩, ZFSet.mem_insert _ _,
      st_subset T hx⟩
  · exact fun hx ↦ hx.2.1.2

/-- Membership of definable sets of numbers in the models of a filtration is definable. -/
theorem Filtration.real_def (h : Filtration W N) {α : Type} [Coded α]
    {e : (ℕ → ZFSet.{u}) → ZFSet.{u}} (he : DefTerm W e) {T : (ℕ → ZFSet.{u}) → Set α}
    (hT : STerm W T) :
    DefinablePred W (fun ρ ↦ e ρ ∈ aleph1In W ∧ FilterMiller.Real (N (e ρ)) (T ρ)) := by
  obtain ⟨R, hR, hRs⟩ := h.tableReal
  have hO := aleph1In_mem (M := W)
  have hs := he.shift
  have h1 : DefinablePred W (fun ρ ↦ ∀ a : α, a ∈ rd α (ρ 0) ↔ a ∈ T (fun n ↦ ρ (n + 1))) :=
    all_coded (.iff (Term.mem (.ofDef (.var 0)) (.ofDef (.var 1)))
      (Term.mem (.ofDef (.var 0)) hT.shift.shift))
  have h2 : DefinablePred W (fun ρ ↦ e ρ ∈ aleph1In W ∧ ∃ z ∈ W, ZFSet.pair (e ρ) z ∈ R ∧
      ∀ a : α, a ∈ rd α z ↔ a ∈ T ρ) :=
    .and (by zfdef [he]) (.ex' (.and (by zfdef [hs]) h1))
  refine h2.of_iff fun ρ _ ↦ and_congr_right fun hε ↦ ?_
  constructor
  · rintro ⟨z, -, hz, h3⟩
    rw [← Set.ext h3]
    exact real_rd ((hRs _ hε _).mp hz).1
  · exact fun h3 ↦ ⟨st (T ρ), h.sub _ hε h3, (hRs _ hε _).mpr ⟨h3, st_subset _⟩, fun a ↦ by
      rw [rd_st]⟩

end TopologyByExample.TrivialAutomorphisms
