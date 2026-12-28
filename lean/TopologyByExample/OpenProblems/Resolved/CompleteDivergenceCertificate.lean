/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceInterpret
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Consistency of the internal principle

Following A. Dow's *Compact C-closed spaces need not be sequential*, use a
deciding list to prove local determination in the final model. This completes
the model for the internal table principle.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel Vote Split

namespace Run

variable (W : Run.{u}) {i j r : ZFSet.{u}}

private abbrev tagRow (k : ℕ) := ZFSet.pair W.O (zfNat k)

private def Near (r i : ZFSet.{u}) (P : ℕ → Prop) :=
  ∃ E : Finset ZFSet.{u}, (∀ l ∈ E, l ∈ i) ∧ ∃ n : ℕ, ∀ k, n < k →
    i ∈ W.miss r (W.tagRow k) → (∀ l ∈ E, l ∉ W.miss r (W.tagRow k)) → P k

private theorem near_list {s : Stem ZFSet.{u}} (P : Symbol.{u} → ℕ → Prop)
    (h : ∀ x ∈ s, W.Near r i (P x)) : W.Near r i (fun k ↦ ∀ x ∈ s, P x k) := by
  classical
  induction s with
  | nil => exact ⟨∅, by simp, 0, by simp⟩
  | cons x s ih =>
    obtain ⟨E, he, m, hm⟩ := h _ List.mem_cons_self
    obtain ⟨F, hf, n, hn⟩ := ih (fun _ hx ↦ h _ (List.mem_cons_of_mem _ hx))
    refine ⟨E ∪ F, fun l hl ↦ (Finset.mem_union.mp hl).elim (he l) (hf l), max m n, ?_⟩
    intro k hk hi ht y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hm k (max_lt_iff.mp hk).1 hi fun l hl ↦ ht l (Finset.mem_union_left _ hl)
    · exact hn k (max_lt_iff.mp hk).2 hi (fun l hl ↦ ht l (Finset.mem_union_right _ hl)) y hy

private theorem near (hr : W.Branch r) (hj : j ∈ W.O) (hi : i ∈ j) :
    W.Near r i (fun k ↦ j ∈ W.miss r (W.tagRow k) ↔ j ∈ W.miss r i) := by
  classical
  induction j using ZFSet.inductionOn with
  | h j ih =>
    have hi' := isOrdinal_aleph1In.isTransitive _ hj hi
    have ho := isOrdinal_aleph1In.mem hi'
    obtain ⟨s, hs, hd⟩ := W.deciding hr (.inl hi') hj (.inl hi)
    let P (x : Symbol.{u}) (k : ℕ) := W.hit r (W.tagRow k) x.1 ↔ W.hit r i x.1
    have hp (x) (hx : x ∈ stem W.O W.D.A j s) : W.Near r i (P x) := by
      have hl := legal W.decoder hj hx
      obtain ⟨t, b⟩ := x
      have he (k) : P (t, b) k ↔
          (natural k (· ∈ W.miss r (W.tagRow k)) t ↔ exit (· ∈ ·) i (· ∈ W.miss r i) t) := by
        unfold P hit tagRow
        rw [matches_exit ho, matches_row isOrdinal_aleph1In hj k hl]
      cases t with
      | inl m =>
        refine ⟨∅, by simp, m, fun k hk _ _ ↦ (he k).mpr ?_⟩
        exact iff_false_intro hk.ne
      | inr l =>
        have hl' : l ∈ j := hl
        rcases ZFSet.IsOrdinal.mem_trichotomous ho ((isOrdinal_aleph1In.mem hj).mem hl') with
          hil | rfl | hli
        · obtain ⟨E, hE, n, hn⟩ := ih l hl'
            (isOrdinal_aleph1In.isTransitive _ hj hl') hil
          refine ⟨E, hE, n, fun k hk hf ha ↦ (he k).mpr ?_⟩
          have hne : i ≠ l := fun he ↦ ZFSet.mem_irrefl l (he ▸ hil)
          rw [natural, exit, or_iff_right hne, and_iff_right hil]
          exact hn k hk hf ha
        · exact ⟨∅, by simp, 0, fun k _ hf _ ↦ (he k).mpr
            ⟨fun _ ↦ .inl rfl, fun _ ↦ hf⟩⟩
        · refine ⟨{l}, by simpa using hli, 0, fun k _ _ ha ↦ (he k).mpr ?_⟩
          exact iff_of_false (ha _ (Finset.mem_singleton_self _)) (fun h ↦
            h.elim (fun he ↦ ZFSet.mem_irrefl l (he ▸ hli)) (fun h ↦ ZFSet.mem_asymm hli h.1))
    obtain ⟨E, hE, n, hn⟩ := W.near_list P hp
    refine ⟨E, hE, n, fun k hk hf ha ↦ ?_⟩
    have hv : W.value r i j = W.value r (W.tagRow k) j :=
      W.decides hr (.inr ⟨k, rfl⟩) hj (.inr (not_ord_pair _ _)) (W.first hr j) hs
        ((read_congr (hn k hk hf ha)).trans hd)
    simp only [W.mismatch, hv]

/-- The finite neighbourhood condition in the internal chart. -/
theorem chart_local (hr : W.Branch r) : W.chart.Local r := by
  intro j hj i hi
  have hi' := isOrdinal_aleph1In.isTransitive _ hj hi
  obtain ⟨E, he, n, hn⟩ := W.near hr hj hi
  obtain ⟨F, hm, hf, ha⟩ := exists_isFiniteIn_of_finite E.finite_toSet (M := W.N.carrier)
    (fun l hl ↦ trans (trans W.height_mem hi') (he l hl))
  have hs : F ⊆ i := fun l hl ↦ he l ((ha l).mp hl)
  refine ⟨F, (mem_finSubsetsIn W.height_mem).mpr
    ⟨hm, fun _ h ↦ isOrdinal_aleph1In.isTransitive _ hi' (hs h), hf⟩, hs,
    _, zfNat_mem_omega n, fun k hk hnk h1 h2 ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  rw [W.row_miss hk hi', not_not] at h1
  rw [W.row_miss hk hj, W.exit_miss hj]
  exact not_congr (hn k (zfNat_mem_iff.mp hnk) h1 (fun l hl ↦
    (W.row_miss hk (isOrdinal_aleph1In.isTransitive _ hi' (he l hl))).mp
      (h2 l ((ha l).mpr hl))))

/-- The extension satisfies the entire internal principle. -/
theorem principle : Principle W.N.carrier := by
  have hs : W.M.carrier ⊆ W.N.carrier := subset_genericExtension _ W.generic.one_mem
  refine ⟨_, omega_mem, _, W.height_mem, _, finSubsetsIn_mem W.height_mem,
    _, hs W.D.S.mem, _, hs W.D.layout_mem, _, hs W.D.list_mem, _, hs W.D.extra_mem,
    _, genericSet_mem_genericExtension _ W.generic.toIsFilter, W.base, ?_⟩
  intro r hm hr
  have h : W.Branch r := ⟨hm, hr⟩
  exact ⟨W.coherent h, W.first_exit h, W.chart_local h, W.chart_rejects h, W.chart_selects h⟩

end Run

/-- Consistency certificate for the precise table principle in the universe. -/
def consistent : ConsistentWithZFC DowHypothesis := Classical.choice <| by
  obtain ⟨W⟩ := exists_run.{0}
  obtain ⟨φ, hφ, he⟩ := exists_sentence
  exact ⟨⟨φ, hφ, he Set.univ, W.N, (he W.N.carrier).mpr W.principle⟩⟩

end TopologyByExample.OpenProblems.Resolved.Dow
