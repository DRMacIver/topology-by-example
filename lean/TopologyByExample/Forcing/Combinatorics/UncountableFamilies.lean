/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Combinatorics.PressingDown
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Thinning uncountable families

Let `A` be an uncountable set of a transitive model `M`. If `A` is divided into countably many
classes, then one of them is uncountable (`exists_uncountable_class`). If each member of `A` is
related to finitely many members of a countable set, then uncountably many of them are related to
the same members (`exists_uncountable_constant`).

Let each member `q` of `A` have a finite set `E(q)`, definable in `M` from `q`. Some uncountable
subset of `A` lies in `M` and has the property that `E(q) ∩ E(q')` is the same set for any two
members of it (`exists_delta_subset_of_definable`). If the `E(q)` are sets of countable ordinals,
then for each countable ordinal `ν` the ordinals of `E(q)` outside the common intersection lie above
`ν` for uncountably many `q` (`not_isCountableIn_sep_above`).

Finitely many clubs contain a common club (`exists_club_subset_of_finite`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An uncountable set sorted by a definable relation into countably many classes has an
uncountable class. -/
theorem exists_uncountable_class {A I : ZFSet.{u}} (hA : A ∈ M) (hI : I ∈ M)
    (hc : IsCountableIn M I) (hu : ¬ IsCountableIn M A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (h : ∀ a ∈ A, ∃ i ∈ I, R a i) :
    ∃ i ∈ I, ¬ IsCountableIn M (ZFSet.sep (fun a ↦ R a i) A) := by
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hA hI hR h
  obtain ⟨i, hi, hiu⟩ := pigeonhole_uncountable_to_countable hA hI hF hu hc hFf
  have hiM := trans hI hi
  refine ⟨i, hi, fun hc ↦ hiu (isCountableIn_of_subset
    (sep_mem_of_definable (by zfdef) hA) (sep_mem_of_definable (by zfdef [hR]) hA)
    (fun a ha ↦ ?_) hc)⟩
  obtain ⟨ha, hai⟩ := ZFSet.mem_sep.mp ha
  exact ZFSet.mem_sep.mpr ⟨ha, apply_eq_of_mem (isFunction_of_isFunc hFf) hai ▸ hFR a ha⟩

/-- An uncountable family of finite sets which depend definably on an index has an uncountable
subfamily which is a `Δ`-system. -/
theorem exists_delta_subset_of_definable {A U : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u}} (hA : A ∈ M)
    (hU : U ∈ M) (hu : ¬ IsCountableIn M A) (hE : Definable2 M fun d q ↦ d = E q)
    (h : ∀ q ∈ A, E q ∈ finSubsetsIn M U) :
    ∃ A' ∈ M, A' ⊆ A ∧ ¬ IsCountableIn M A' ∧ ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ U ∧
      ∀ q₁ ∈ A', ∀ q₂ ∈ A', q₁ ≠ q₂ → E q₁ ∩ E q₂ = R := by
  obtain ⟨F, hF, hFf, hFE⟩ := exists_selector_of_definable hA (finSubsetsIn_mem hU)
    (P := fun q d ↦ d = E q) (by zfdef [hE]) fun q hq ↦ ⟨_, h q hq, rfl⟩
  obtain ⟨A', hA', hs, hu', R, hR, hRf, hRU, hd⟩ := exists_uncountable_delta_subset hA hU hF hu hFf
  exact ⟨A', hA', hs, hu', R, hR, hRf, hRU, fun q₁ h₁ q₂ h₂ hne ↦ by
    rw [← hFE q₁ (hs h₁), ← hFE q₂ (hs h₂), hd q₁ h₁ q₂ h₂ hne]⟩

/-- Let `E(q)`, for `q ∈ A`, be sets of countable ordinals whose pairwise intersections are
contained in `Δ`, and let `ν` be a countable ordinal. If `A` is uncountable, then the sets
`E(q) \ Δ` lie above `ν` for uncountably many `q`. -/
theorem not_isCountableIn_sep_above {A Δ ν : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u}} (hA : A ∈ M)
    (hΔ : Δ ∈ M) (hν : ν ∈ aleph1In M) (hu : ¬ IsCountableIn M A)
    (hE : Definable2 M fun d q ↦ d = E q) (hEM : ∀ q ∈ M, E q ∈ M)
    (hE1 : ∀ q ∈ A, E q ⊆ aleph1In M)
    (hd : ∀ q₁ ∈ A, ∀ q₂ ∈ A, q₁ ≠ q₂ → E q₁ ∩ E q₂ ⊆ Δ) :
    ZFSet.sep (fun q ↦ ∀ η ∈ E q, η ∉ Δ → ν ∈ η) A ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun q ↦ ∀ η ∈ E q, η ∉ Δ → ν ∈ η) A) := by
  have hνM := trans aleph1In_mem hν
  have hA' : ZFSet.sep (fun q ↦ ∀ η ∈ E q, η ∉ Δ → ν ∈ η) A ∈ M :=
    sep_mem_of_definable (by zfdef [hE, hEM]) hA
  set A' := ZFSet.sep (fun q ↦ ∀ η ∈ E q, η ∉ Δ → ν ∈ η) A with hAdef
  have hB := sdiff_mem hA hA'
  refine ⟨hA', fun hc ↦ hu (isCountableIn_of_subset hA (union_mem hA' hB) (fun q hq ↦ ?_)
    (isCountableIn_union hA' hB hc (by_contra fun hBu ↦ ?_)))⟩
  · by_cases h : q ∈ A'
    exacts [ZFSet.mem_union.mpr (.inl h), ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hq, h⟩))]
  have ho := isOrdinal_aleph1In (M := M)
  have hνs : insert ν ν ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 ν hν
  obtain ⟨η, hη, hηu⟩ := exists_uncountable_class hB (trans aleph1In_mem hνs)
    (isCountableIn_of_mem_aleph1In hνs) hBu (R := fun q η ↦ η ∈ E q ∧ η ∉ Δ) (by zfdef [hE, hEM])
    fun q hq ↦ by
      obtain ⟨hqA, hq⟩ := ZFSet.mem_sdiff.mp hq
      by_contra! hno
      refine hq (ZFSet.mem_sep.mpr ⟨hqA, fun η hη hηΔ ↦ ?_⟩)
      have hη1 := ho.mem (hE1 q hqA hη)
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hν) hη1 with h | rfl | h
      exacts [h, (hηΔ (hno _ (ZFSet.mem_insert _ _) hη)).elim,
        (hηΔ (hno _ (ZFSet.mem_insert_of_mem _ h) hη)).elim]
  have hηM := trans (trans aleph1In_mem hνs) hη
  have hC : ZFSet.sep (fun q ↦ η ∈ E q ∧ η ∉ Δ) (A \ A') ∈ M :=
    sep_mem_of_definable (by zfdef [hE, hEM]) hB
  obtain ⟨q₁, h₁, q₂, h₂, hne⟩ := (show Set.Infinite {q | q ∈ ZFSet.sep _ _} from fun hf ↦
    hηu (isCountableIn_of_isFiniteIn hC (isFiniteIn_of_finite hC hf))).nontrivial
  obtain ⟨h₁, h₁E, hηΔ⟩ := ZFSet.mem_sep.mp h₁
  obtain ⟨h₂, h₂E, -⟩ := ZFSet.mem_sep.mp h₂
  exact hηΔ (hd q₁ (ZFSet.mem_sdiff.mp h₁).1 q₂ (ZFSet.mem_sdiff.mp h₂).1 hne
    (ZFSet.mem_inter.mpr ⟨h₁E, h₂E⟩))

/-- Let `A` be uncountable and `Y` countable, and suppose that each `q ∈ A` is related to finitely
many members of `Y`. Then uncountably many `q ∈ A` are related to the same members of `Y`. -/
theorem exists_uncountable_constant {A Y : ZFSet.{u}} (hA : A ∈ M) (hY : Y ∈ M)
    (hYc : IsCountableIn M Y) (hu : ¬ IsCountableIn M A) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Definable2 M Φ) (hf : ∀ q ∈ A, Set.Finite {y | y ∈ Y ∧ Φ q y}) :
    ∃ A' ∈ M, A' ⊆ A ∧ ¬ IsCountableIn M A' ∧
      ∀ q₁ ∈ A', ∀ q₂ ∈ A', ∀ y ∈ Y, Φ q₁ y → Φ q₂ y := by
  have hF := finSubsetsIn_mem hY
  obtain ⟨c, hc, hcu⟩ := exists_uncountable_class hA hF (isCountableIn_finSubsetsIn hY hYc) hu
    (R := fun q c ↦ ∀ y ∈ Y, y ∈ c ↔ Φ q y) (by zfdef [hΦ]) fun q hq ↦ by
      obtain ⟨c, hc, hcf, h⟩ := exists_isFiniteIn_of_finite (hf q hq) fun y hy ↦ trans hY hy.1
      exact ⟨c, (mem_finSubsetsIn hY).mpr ⟨hc, fun y hy ↦ ((h y).mp hy).1, hcf⟩,
        fun y hy ↦ (h y).trans (and_iff_right hy)⟩
  have hcM := trans hF hc
  refine ⟨_, sep_mem_of_definable (by zfdef [hΦ]) hA, ZFSet.sep_subset, hcu,
    fun q₁ h₁ q₂ h₂ y hy h ↦ ?_⟩
  exact ((ZFSet.mem_sep.mp h₂).2 y hy).mp (((ZFSet.mem_sep.mp h₁).2 y hy).mpr h)

/-- Finitely many clubs contain a common club. -/
theorem exists_club_subset_of_finite {K : Set ZFSet.{u}} (hK : K.Finite)
    (h : ∀ C ∈ K, C ∈ M ∧ IsClubIn M C) : ∃ D ∈ M, IsClubIn M D ∧ ∀ C ∈ K, D ⊆ C := by
  induction K, hK using Set.Finite.induction_on with
  | empty =>
    obtain ⟨h1, h2⟩ := isClubIn_above (M := M) zero_mem_aleph1
    exact ⟨_, h1, h2, fun _ h ↦ h.elim⟩
  | insert _ _ ih =>
    obtain ⟨D, hD, hDc, hDs⟩ := ih fun C hC ↦ h C (.inr hC)
    obtain ⟨hC, hCc⟩ := h _ (.inl rfl)
    refine ⟨_, inter_mem hC hD, isClubIn_inter hC hD hCc hDc, fun C' hC' x hx ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hx
    exact hC'.elim (fun e ↦ e ▸ h1) fun h ↦ hDs C' h h2

end TopologyByExample.Forcing
