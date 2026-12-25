/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Scale

/-!
# A colouring of the pairs of a successor cardinal

Let `μ` be the singular cardinal of `DominatingScale` and let `(f α)` be a scale of length `μ⁺`.
Two indices cross at the last coordinate at which `f α` and `f β` are in the wrong order. We show
that for every family of `μ⁺` disjoint finite sets of indices and every large `n` there are two sets
in the family all of whose elements cross at `n`. Separating even and odd `n` gives a graph on `μ⁺`
such that each family of `μ⁺` disjoint finite sets has two completely joined members, while no set
of size `μ⁺` is a clique. This is an instance of S. Shelah's strong colouring theorems, obtained
from a scale in his way.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.ScaleColouring

open SuccLine DominatingScale

variable {μ : Cardinal.{0}} (S : Scale μ)

/-- The coordinate `n` is the last one at which `f β` is below `f α`. -/
private def Cross (n : ℕ) (α β : Line μ) : Prop :=
  S.f β n < S.f α n ∧ ∀ m > n, S.f α m < S.f β m

private theorem exists_common (a : Line μ → Finset (Line μ))
    (ha : ∀ ξ η, ξ ≠ η → Disjoint (a ξ) (a η)) : ∃ N, ∀ n ≥ N, ∀ g : ∀ m, S.V m,
      (∀ m, g m < S.h m) → ∃ ξ, ∀ α ∈ a ξ, ∀ m ≥ n, g m < S.f α m := by
  classical
  by_contra! h
  choose n hn g hg hbad using h
  have hG (m : ℕ) : ∃ x < S.h m, ∀ b ∈ (fun N ↦ g N m) '' Iic m, b < x := by
    refine S.bounded m _ ?_ ?_
    · rintro _ ⟨N, -, rfl⟩
      exact hg N m
    · exact (lt_aleph0_iff_set_finite.2 ((finite_Iic m).image _)).trans_le (S.aleph0_le m)
  choose G hG hgG using hG
  obtain ⟨α₀, hα₀⟩ := S.dominating G hG
  have h1 : ∃ ξ, ∀ α ∈ a ξ, α₀ ≤ α := by
    by_contra! h
    choose u hu hu' using h
    have hinj : Function.Injective fun ξ ↦ (⟨u ξ, hu' ξ⟩ : Iio α₀) := by
      intro ξ η h
      by_contra hne
      have h2 : u ξ = u η := congrArg Subtype.val h
      exact Finset.disjoint_left.1 (ha ξ η hne) (hu ξ) (h2 ▸ hu η)
    exact ((mk_le_of_injective hinj).trans (mk_Iio_le α₀)).not_gt
      (by rw [mk_line]; exact Order.lt_succ μ)
  obtain ⟨ξ, hξ⟩ := h1
  have h2 : ∀ᶠ m in atTop, ∀ α ∈ a ξ, G m < S.f α m :=
    (Filter.eventually_all_finset _).2 fun α hα ↦ hα₀ α (hξ α hα)
  obtain ⟨t, ht⟩ := eventually_atTop.1 h2
  obtain ⟨α, hα, m, hm, hle⟩ := hbad t ξ
  have htm : t ≤ m := (hn t).trans hm
  exact (((hgG m _ ⟨t, htm, rfl⟩).trans (ht m htm α hα)).trans_le hle).false

/-- For large `n` two members of the family cross completely at `n`. -/
private theorem exists_cross (a : Line μ → Finset (Line μ))
    (ha : ∀ ξ η, ξ ≠ η → Disjoint (a ξ) (a η)) : ∃ N, ∀ n ≥ N, ∃ ξ η,
      ∀ α ∈ a ξ, ∀ β ∈ a η, Cross S n α β := by
  classical
  obtain ⟨N, hN⟩ := exists_common S a ha
  refine ⟨N, fun n hn ↦ ?_⟩
  have := SuccLine.nonempty (μ := μ)
  let o : Line μ := Classical.arbitrary _
  obtain ⟨D, hD, hDh, hDc⟩ := S.cofinal n
  have h1 (d : D) : ∃ ξ, ∀ α ∈ a ξ, d.val < S.f α n := by
    obtain ⟨ξ, hξ⟩ := hN n hn (Function.update (S.f o) n d.val) fun m ↦ by
      by_cases h : m = n
      · subst h
        simpa using hDh _ d.property
      · simpa [h] using S.lt_h o m
    exact ⟨ξ, fun α hα ↦ by simpa using hξ α hα n le_rfl⟩
  choose ξ hξ using h1
  have h2 (m : ℕ) : ∃ x < S.h m, n < m → ∀ d, ∀ α ∈ a (ξ d), S.f α m < x := by
    by_cases hm : n < m
    · obtain ⟨x, hx, h⟩ := S.bounded m (range fun p : Σ d, a (ξ d) ↦ S.f p.2.val m) (by
        rintro _ ⟨p, rfl⟩
        exact S.lt_h _ _) (by
        refine mk_range_le.trans_lt (lt_of_le_of_lt ?_ (S.strictMono hm))
        rw [mk_sigma]
        refine (Cardinal.sum_le_sum _ (fun _ ↦ ℵ₀) fun d ↦ mk_le_aleph0).trans ?_
        rw [sum_const, lift_id, lift_id]
        exact mul_le_of_le (S.aleph0_le n) hD (S.aleph0_le n))
      exact ⟨x, hx, fun _ d α hα ↦ h _ ⟨⟨d, α, hα⟩, rfl⟩⟩
    · exact ⟨S.f o m, S.lt_h o m, fun h ↦ absurd h hm⟩
  choose x hx hxb using h2
  obtain ⟨η, hη⟩ := hN n hn x hx
  obtain ⟨y, hy, hyb⟩ := S.bounded n ((fun β ↦ S.f β n) '' (a η : Set (Line μ))) (by
    rintro _ ⟨β, -, rfl⟩
    exact S.lt_h _ _)
    ((lt_aleph0_iff_set_finite.2 ((a η).finite_toSet.image _)).trans_le (S.aleph0_le n))
  obtain ⟨d, hd, hyd⟩ := hDc y hy
  refine ⟨ξ ⟨d, hd⟩, η, fun α hα β hβ ↦ ⟨?_, fun m hm ↦ ?_⟩⟩
  · exact ((hyb _ ⟨β, hβ, rfl⟩).trans_le hyd).trans (hξ ⟨d, hd⟩ α hα)
  · exact (hxb m hm ⟨d, hd⟩ α hα).trans (hη β hβ m hm.le)

/-- There is a graph on `μ⁺` such that each family of `μ⁺` disjoint nonempty finite sets has two
completely joined members, and no set of size `μ⁺` is a clique. -/
theorem exists_graph : ∃ R : Line limitCardinal → Line limitCardinal → Prop,
    (∀ α β, R α β → R β α) ∧
    (∀ a : Line limitCardinal → Finset (Line limitCardinal), (∀ ξ, (a ξ).Nonempty) →
      (∀ ξ η, ξ ≠ η → Disjoint (a ξ) (a η)) →
        ∃ ξ η, ξ ≠ η ∧ ∀ α ∈ a ξ, ∀ β ∈ a η, R α β) ∧
    ∀ u : Line limitCardinal → Line limitCardinal, Function.Injective u →
      ∃ ξ η, ξ ≠ η ∧ ¬ R (u ξ) (u η) := by
  classical
  obtain ⟨S⟩ := exists_scale
  have hself (n α) : ¬ Cross S n α α := fun h ↦ h.1.false
  have huniq {n m α β} (h : Cross S n α β) (h' : Cross S m α β ∨ Cross S m β α) : n = m := by
    rcases h' with h' | h'
    · rcases lt_trichotomy n m with h1 | h1 | h1
      · exact ((h.2 m h1).asymm h'.1).elim
      · exact h1
      · exact ((h'.2 n h1).asymm h.1).elim
    · exact ((h.2 (max n m + 1) (by omega)).asymm (h'.2 (max n m + 1) (by omega))).elim
  refine ⟨fun α β ↦ ∃ n, Even n ∧ (Cross S n α β ∨ Cross S n β α), ?_, fun a hne ha ↦ ?_,
    fun u hu ↦ ?_⟩
  · rintro α β ⟨n, hn, h⟩
    exact ⟨n, hn, h.symm⟩
  · obtain ⟨N, hN⟩ := exists_cross S a ha
    obtain ⟨ξ, η, h⟩ := hN (2 * N) (by omega)
    refine ⟨ξ, η, ?_, fun α hα β hβ ↦ ⟨2 * N, even_two_mul N, Or.inl (h α hα β hβ)⟩⟩
    rintro rfl
    obtain ⟨α, hα⟩ := hne ξ
    exact hself _ _ (h α hα α hα)
  · obtain ⟨N, hN⟩ := exists_cross S (fun ξ ↦ {u ξ}) fun ξ η h ↦ by simpa using hu.ne h
    obtain ⟨ξ, η, h⟩ := hN (2 * N + 1) (by omega)
    have h1 := h (u ξ) (by simp) (u η) (by simp)
    refine ⟨ξ, η, ?_, ?_⟩
    · rintro rfl
      exact hself _ _ h1
    · rintro ⟨n, hn, h2⟩
      have h3 := huniq h1 h2
      rw [← h3] at hn
      exact (Nat.not_even_iff_odd.2 (odd_two_mul_add_one N)) hn

end TopologyByExample.OpenProblems.Resolved.ScaleColouring
