/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerQSet.Poset

/-!
# Avoiding an ideal adds no unsplit set

Consider a name for an infinite set of natural numbers in the forcing with finite sequences and
assignments of small sets. For a finite sequence `t`, let `F(t)` be the set of numbers that no
condition with first coordinate `t` can exclude. Let `K(t)` be the set of `k` such that
`F(t ⌢ k) \ F(t)` is not empty, and let `m(t, k)` be the least element of this difference. If `K(t)`
is not small then it has an infinite subset `D(t)` with finite intersection with each small set,
and `k ↦ m(t, k)` is finite-to-one on `D(t)`. The sets `F(t)` and `m(t, D(t))` belong to the ground
model. If a set `a` of natural numbers meets each infinite set among them in an infinite set, then
it meets the named set in an infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling

namespace Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B S F e : ZFSet.{u}}

/-- An uncaught infinite set has finite intersection with each small set. -/
theorem not_often_of_not_caught {D φ u : ZFSet.{u}} (hD : D ∈ N) (hDw : D ⊆ ZFSet.omega)
    (hc : ¬ Caught B S D) (hφ : φ ∈ small N B S) (hu : u ∈ FS.{u}) :
    ¬ Often fun k ↦ k ∈ D ∧ ZFSet.pair u k ∈ φ := by
  intro ho
  obtain ⟨hφN, -, hφ⟩ := mem_small.mp hφ
  have hD' : ZFSet.sep (fun k ↦ ZFSet.pair u k ∈ φ) D ∈ N := sep_mem_of_definable
    (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [u, φ]
      (by simp [TransitiveModel.trans FS_mem hu, hφN])).of_iff fun _ _ ↦ Iff.rfl) hD
  exact hc ((hφ u hu _ hD' (fun _ h ↦ hDw (ZFSet.mem_sep.mp h).1) (fun m hm ↦
    let ⟨j, hj, hmj, h⟩ := ho m hm; ⟨j, hj, hmj, ZFSet.mem_sep.mpr h⟩)
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2).mono fun k hk ↦ (ZFSet.mem_sep.mp hk).1)

/-- No condition with first coordinate `t` puts `j` in the relation `Neg`. -/
private def Open (F O e Neg t j : ZFSet.{u}) : Prop :=
  j ∈ ZFSet.omega.{u} ∧ ∀ ξ ∈ O, ∀ φ ∈ F,
    ZFSet.pair ξ (ZFSet.pair t φ) ∈ e → ZFSet.pair j ξ ∉ Neg

/-- The number `j` belongs to the section of `V` at `t ⌢ k` and not to the section at `t`. -/
private def Gap (V t k j : ZFSet.{u}) : Prop :=
  ZFSet.pair (snoc t k) j ∈ V ∧ ZFSet.pair t j ∉ V

private theorem delta0_gap (p V t k j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ s ∈ ρ p, s = snoc (ρ t) (ρ k) ∧ ZFSet.pair s (ρ j) ∈ ρ V ∧ ZFSet.pair (ρ t) (ρ j) ∉ ρ V) :=
  PureDelta0.bex p ((PureDelta0.isSnoc (t + 1) (k + 1) 0).and
    ((PureDelta0.pair_mem 0 (j + 1) (V + 1)).and (PureDelta0.pair_mem (t + 1) (j + 1) (V + 1)).not))

private theorem gap_iff {V t k j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    (∃ s ∈ FS.{u}, s = snoc t k ∧ ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) ↔ Gap V t k j :=
  ⟨fun ⟨_, _, he, h⟩ ↦ by subst he; exact h, fun h ↦ ⟨_, snoc_mem_finSeqs ht hk, rfl, h⟩⟩

/-- An infinite uncaught set of values with new open numbers at `t`. -/
private def Cand (B S K t D : ZFSet.{u}) : Prop :=
  Often (· ∈ D) ∧ (∀ k ∈ D, ZFSet.pair t k ∈ K) ∧ ¬ Caught B S D

private theorem exists_open_set (hF : F ∈ N) (hO : O ∈ N) (he : e ∈ N) {Neg : ZFSet.{u}}
    (hn : Neg ∈ N) : ∃ V ∈ N, V ⊆ ZFSet.prod FS ZFSet.omega ∧
      ∀ t ∈ FS.{u}, ∀ j, ZFSet.pair t j ∈ V ↔ Open F O e Neg t j := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h : Definable2 N (Open F O e Neg) :=
    (((PureDelta0.mem 1 2).and (PureDelta0.ball 4 (PureDelta0.ball 4
      ((code 1 2 0 7).imp (PureDelta0.pair_mem 3 1 8).not)))).toDefinable2 (M := N)
        [ZFSet.omega, F, O, e, Neg] (by simp [hw, hF, hO, he, hn])).of_iff fun _ _ ↦ Iff.rfl
  exact ⟨_, pairSep_mem h FS_mem hw, pairSep_subset, fun t ht j ↦ pair_mem_pairSep.trans
    ⟨fun h ↦ h.2.2, fun h ↦ ⟨ht, h.1, h⟩⟩⟩

/-- The sets of values with new open numbers, and the choice of an uncaught infinite subset where
there is one. -/
private theorem exists_gap_sets (hB : B ∈ N) (hS : S ∈ N) {V : ZFSet.{u}} (hV : V ∈ N) :
    ∃ K ∈ N, (∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K ↔
        ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) ∧
      ∃ K₀ ∈ small N B S, (∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K →
        (¬ ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D) → ZFSet.pair t k ∈ K₀) ∧
      ∃ W ∈ N, ∀ t ∈ FS.{u}, (∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D) →
        ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D ∧ ∀ j ∈ ZFSet.omega.{u},
          ZFSet.pair t j ∈ W ↔ ∃ k ∈ D, Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hP := powersetIn_mem hw
  have hPw {D : ZFSet.{u}} (hD : D ∈ powersetIn N ZFSet.omega) := (mem_powersetIn hw).mp hD
  have hK : Definable2 N (fun t k ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ FS.{u}, s = snoc t k ∧
      ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) :=
    ((PureDelta0.bex 2 (delta0_gap 4 5 1 2 0)).toDefinable2 (M := N) [ZFSet.omega, FS, V]
      (by simp [hw, hFS, hV])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨K, hKN, hKm⟩ : ∃ K ∈ N, ∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K ↔
      ∃ j ∈ ZFSet.omega.{u}, Gap V t k j :=
    ⟨_, pairSep_mem hK hFS hw, fun t ht k hk ↦ pair_mem_pairSep.trans
      ⟨fun ⟨_, _, j, hj, h⟩ ↦ ⟨j, hj, (gap_iff ht hk).mp h⟩,
        fun ⟨j, hj, h⟩ ↦ ⟨ht, hk, j, hj, (gap_iff ht hk).mpr h⟩⟩⟩
  -- parameters `ω, K, B, S, Pω`
  have hc (w t D : ℕ) := (PureDelta0.ball.{u} w (PureDelta0.bex (w + 1)
    ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 (D + 2))))).and ((PureDelta0.ball D
      (PureDelta0.pair_mem (t + 1) 0 (w + 2))).and (delta0_caught w (w + 2) (w + 3) D).not)
  have hcand {t D : ZFSet.{u}} : ((∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D) ∧
      (∀ k ∈ D, ZFSet.pair t k ∈ K) ∧ ¬ ∃ z ∈ ZFSet.omega.{u}, z = ∅ ∧
        ∃ ξ ∈ ran S, ZFSet.pair z ξ ∈ S ∧ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
          j ∈ D ∧ ZFSet.pair ξ j ∈ B) ↔ Cand B S K t D := by
    rw [caught_iff]
    exact Iff.rfl
  have hl : ∀ z ∈ [ZFSet.omega, K, B, S, powersetIn N ZFSet.omega.{u}], z ∈ N := by
    simp [hw, hKN, hB, hS, hP]
  have h₀ : Definable2 N (fun t k ↦ ZFSet.pair t k ∈ K ∧
      ¬ ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D) :=
    (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 6 (hc 3 1 0)).not).toDefinable2 (M := N)
      _ hl).of_iff fun _ _ ↦ and_congr Iff.rfl (not_congr (exists_congr fun _ ↦
        and_congr Iff.rfl hcand))
  have h₁ : Definable2 N (fun t D ↦ Cand B S K t D ∨ (D ⊆ ∅ ∧
      ¬ ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D)) := by
    refine (((hc 2 0 1).or ((PureDelta0.ball 1 (PureDelta0.eq 0 0).not).and
      (PureDelta0.bex 6 (hc 3 1 0)).not)).toDefinable2 (M := N) _ hl).of_iff fun _ _ ↦
        or_congr hcand (and_congr ?_ (not_congr (exists_congr fun _ ↦ and_congr Iff.rfl hcand)))
    exact ⟨fun h x hx ↦ (h x hx rfl).elim, fun h x hx ↦ (ZFSet.notMem_empty _ (h hx)).elim⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hFS hP h₁ fun t _ ↦ by
    by_cases h : ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D
    · obtain ⟨D, hD, h⟩ := h
      exact ⟨D, hD, .inl h⟩
    · exact ⟨∅, (mem_powersetIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
        .inr ⟨fun _ h ↦ h, h⟩⟩
  have hW : Definable2 N (fun t j ↦ ∃ D ∈ powersetIn N ZFSet.omega, ZFSet.pair t D ∈ f ∧ ∃ k ∈ D,
      (∃ s ∈ FS.{u}, s = snoc t k ∧ ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) ∧
      ∀ i ∈ j, ¬ ∃ s ∈ FS.{u}, s = snoc t k ∧ ZFSet.pair s i ∈ V ∧ ZFSet.pair t i ∉ V) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 0
      ((delta0_gap 6 7 2 0 3).and (PureDelta0.ball 3 (delta0_gap 7 8 3 1 0).not))))).toDefinable2
        (M := N) [powersetIn N ZFSet.omega, f, FS, V] (by simp [hP, hf, hFS, hV])).of_iff
          fun _ _ ↦ Iff.rfl
  refine ⟨K, hKN, hKm, _, mem_small.mpr ⟨pairSep_mem h₀ hFS hw, pairSep_subset,
    fun u hu D hD hDw ho h ↦ ?_⟩, fun t ht k hk h h' ↦ pair_mem_pairSep.mpr ⟨ht, hk, h, h'⟩,
      _, pairSep_mem hW hFS hw, fun t ht hex ↦ ?_⟩
  · by_contra hcD
    obtain ⟨k, -, -, hk⟩ := ho ∅ ZFSet.omega_zero
    exact (pair_mem_pairSep.mp (h k hk)).2.2.2 ⟨D, (mem_powersetIn hw).mpr ⟨hD, hDw⟩, ho,
      fun k hk ↦ (pair_mem_pairSep.mp (h k hk)).2.2.1, hcD⟩
  · have hfi := isFunction_of_isFunc hff
    have hD := apply_mem_codomain hff ht
    refine ⟨_, hD, (hfs t ht).resolve_right fun h ↦ h.2 hex, fun j hj ↦
      pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
    · rintro ⟨-, -, D, -, htD, k, hk, h1, h2⟩
      rw [apply_eq_of_mem hfi htD]
      have hkw := (hPw (ZFSet.pair_mem_prod.mp (hff.1 htD)).2).2 hk
      exact ⟨k, hk, (gap_iff ht hkw).mp h1, fun i hi h ↦ h2 i hi ((gap_iff ht hkw).mpr h)⟩
    · rintro ⟨k, hk, h1, h2⟩
      have hkw := (hPw hD).2 hk
      exact ⟨ht, hj, _, hD, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ ht), k, hk,
        (gap_iff ht hkw).mpr h1, fun i hi h ↦ h2 i hi ((gap_iff ht hkw).mp h)⟩

/-- For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. -/
theorem exists_test_sets (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N) (hO : O ∈ N)
    (he : e ∈ N) {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Meets V FS a → Meets W FS a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨V, hV, hVs, hVo⟩ := exists_open_set (N := N) (small_mem hB hS) hO he hn
  obtain ⟨K, hK, hKm, K₀, hK₀, hK₀m, W, hW, hWm⟩ := exists_gap_sets hB hS hV
  refine ⟨V, hV, W, hW, fun a haV haW ξ₁ hξ₁ m hm ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hs, φ, hφ, hc₁⟩ := h.total ξ₁ (hle hξ₁).1
  have hsn {t k : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  have hVw {t j : ZFSet.{u}} (h : ZFSet.pair t j ∈ V) : j ∈ ZFSet.omega.{u} :=
    (ZFSet.pair_mem_prod.mp (hVs h)).2
  -- numbers open at a sequence allowed by `φ` avoid `a` from `m` on
  have hA {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ)
      (hj : ZFSet.pair t j ∈ V) (hja : j ∈ a) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₁ (hle hξ₁).1 t ht s hs φ hφ φ hφ hc hc₁).mpr hal
    exact ((hVo t ht j).mp hj).2 η hη φ hφ hc (hnm _ _ _ (hcon j hja hmj) hηξ)
  -- a number which is not open at `t` is open at a small set of immediate successors
  have hN {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hj : j ∈ ZFSet.omega.{u})
      (ho : ZFSet.pair t j ∉ V) : ∃ ψ ∈ small N B S, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (snoc t k) j ∈ V → ZFSet.pair t k ∈ ψ := by
    rw [hVo t ht] at ho
    simp only [Open, not_and, not_forall, not_not] at ho
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := ho hj
    refine ⟨ψ, hψ, fun k hk hjk ↦ ?_⟩
    by_contra hψk
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hk) ψ hψ
    exact ((hVo _ (hsn ht hk) j).mp hjk).2 η hη ψ hψ hc' (hnm _ _ _ hjξ
      ((h.le_iff η hη ξ hξ _ (hsn ht hk) t ht ψ hψ ψ hψ hc' hc).mpr (.step ht hk hψk)))
  -- at sequences allowed by `φ` the set of values with new open numbers is small
  have hG {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ) :
      ¬ ∃ D ∈ powersetIn N ZFSet.omega, Cand B S K t D := fun hex ↦ by
    obtain ⟨D, hD, ⟨hDo, hDK, hDc⟩, hDW⟩ := hWm t ht hex
    obtain ⟨hDN, hDw⟩ := (mem_powersetIn hw).mp hD
    have hfin {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ n,
        ∀ k ∈ D, Gap V t k j → k ∈ b :=
      uniform (P := fun j b ↦ ∀ k ∈ D, Gap V t k j → k ∈ b)
        (fun _ _ _ hbc h k hk hg ↦ hbc (h k hk hg)) hn fun j hj ↦ by
          by_cases ho : ZFSet.pair t j ∈ V
          · exact ⟨∅, ZFSet.omega_zero, fun _ _ hg ↦ (hg.2 ho).elim⟩
          · obtain ⟨ψ, hψ, hs⟩ := hN ht (isOrdinal_omega.isTransitive _ hn hj) ho
            obtain ⟨b, hb, h⟩ := not_often (not_often_of_not_caught hDN hDw hDc hψ ht)
            exact ⟨b, hb, fun k hk hg ↦ h k (hDw hk) ⟨hk, hs k (hDw hk) hg.1⟩⟩
    have hleast {k : ZFSet.{u}} (hk : k ∈ D) :
        ∃ j ∈ ZFSet.omega.{u}, Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i := by
      obtain ⟨j, hj, hg⟩ := (hKm t ht k (hDw hk)).mp (hDK k hk)
      exact exists_least hj hg
    have hWo : Often fun j ↦ ZFSet.pair t j ∈ W := fun n hn ↦ by
      obtain ⟨b, hb, hbn⟩ := hfin (ZFSet.omega_succ hn)
      obtain ⟨k, -, hbk, hk⟩ := hDo b hb
      obtain ⟨j, hj, hg, hl⟩ := hleast hk
      refine ⟨j, hj, ?_, (hDW j hj).mpr ⟨k, hk, hg, hl⟩⟩
      by_contra hnj
      refine ZFSet.mem_asymm hbk (hbn j ?_ k hk hg)
      rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hj) with h | rfl | h
      exacts [(hnj h).elim, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h]
    obtain ⟨c, hc, hcφ⟩ := not_often (not_often_of_not_caught hDN hDw hDc hφ ht)
    obtain ⟨d, hd, hdc⟩ := uniform (P := fun k b ↦ ∀ j ∈ ZFSet.omega.{u}, Gap V t k j →
      (∀ i ∈ j, ¬ Gap V t k i) → j ⊆ b) (fun k b c hbc h j hj h1 h2 ↦
        (h j hj h1 h2).trans hbc) hc fun k hk ↦ by
      by_cases hg : ∃ j ∈ ZFSet.omega.{u}, Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i
      · obtain ⟨j, hj, h1, h2⟩ := hg
        exact ⟨j, hj, fun i hi h3 h4 ↦ omega_subset_of_not_mem hj hi fun h5 ↦ h4 j h5 h1⟩
      · exact ⟨∅, ZFSet.omega_zero, fun j hj h1 h2 ↦ (hg ⟨j, hj, h1, h2⟩).elim⟩
    obtain ⟨j, hj, hmj, hja, hjW⟩ := haW t ht hWo _ (omega_union hm hd)
    obtain ⟨k, hk, h1, h2⟩ := (hDW j hj).mp hjW
    by_cases hkφ : ZFSet.pair t k ∈ φ
    · exact ZFSet.mem_irrefl _ (hdc k (hcφ k (hDw hk) ⟨hk, hkφ⟩) j hj h1 h2 |>.trans
        (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) hmj)
    · refine hA (hsn ht (hDw hk)) ((ALe.step ht (hDw hk) hkφ).trans hal (hsn ht (hDw hk)) ht)
        h1.1 hja ?_
      exact mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) hmj
  have hψ := union_small hφ hK₀
  have hal' {t : ZFSet.{u}} (hal : ALe t (φ ∪ K₀) s (φ ∪ K₀)) : ALe t φ s φ :=
    ⟨hal.1, fun _ h ↦ h, fun u hu k hk h1 h2 h3 ↦
      hal.2.2 u hu k hk h1 h2 (ZFSet.mem_union.mpr (.inl h3))⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
      ALe t (φ ∪ K₀) s (φ ∪ K₀) → ∀ j, ZFSet.pair t j ∈ V → ZFSet.pair s j ∈ V := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hs hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : ALe r (φ ∪ K₀) s (φ ∪ K₀) := ⟨hsr, fun _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact hal.2.2 r hr k hk hsr (fun _ h ↦ h) (ZFSet.mem_union.mpr (.inr (hK₀m r hr k hk
            ((hKm r hr k hk).mpr ⟨j, hVw hj, hj, hjr⟩) (hG hr (hal' hal₂)))))
  have hfs : ¬ Often fun j ↦ ZFSet.pair s j ∈ V := fun ho ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := haV s hs ho m hm
    exact hA hs .refl hj hja hmj
  obtain ⟨c, hc, hcb⟩ := not_often hfs
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs _ hψ
  have hζ₁ : ZFSet.pair ζ ξ₁ ∈ R := (h.le_iff ζ hζ ξ₁ (hle hξ₁).1 s hs s hs _ hψ φ hφ hcζ hc₁).mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₁).1 (hle hξ₁).2 hζ₁ hξ₁) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hs χ hχ _ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ h ↦ h, h1.2.2⟩ j
    ((hVo t ht j).mpr ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩)))
  have hθ := union_small hχ hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht _ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht _ hθ χ' hχ' hcν hc').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t
      ht _ hθ χ hχ hcν hcη).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))))

end Avoid

end TopologyByExample.Forcing
