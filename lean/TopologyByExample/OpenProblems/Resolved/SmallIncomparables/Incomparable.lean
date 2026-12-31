/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallIncomparables.Filters

/-!
# Separate all rows in the Rudin–Keisler order

If a map sends one row to another then on a member of the first row its
fibres are finite. Choose a function eventually majorizing both the map
and bounds on its restricted fibres. The gaps at its stage prevent the
graph of the map from meeting the two rows at sufficiently large arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.SmallIncomparables

open Filter TreePiWeights CardinalCharacteristics

/-- A sequence enumerating a dominating family. -/
def Dominates (d : W → ℕ → ℕ) : Prop := ∀ f, ∃ a, f ≤ᶠ[atTop] d a

theorem dominating (hd : dominatingNumber = ℵ₁) : ∃ d, Dominates d := by
  obtain ⟨D, hD, hcard⟩ := exists_dominating_cardinal_eq
  obtain ⟨e⟩ : Nonempty (W ≃ D) := Cardinal.eq.mp (by
    rw [hcard, hd]
    exact mk_ord_toType _)
  refine ⟨fun a ↦ e a, fun f ↦ ?_⟩
  obtain ⟨g, hg, hfg⟩ := hD f
  obtain ⟨a, ha⟩ := e.surjective ⟨g, hg⟩
  exact ⟨a, by dsimp; rw [ha]; exact hfg⟩

theorem Rows.incomparable {F : W → Set (Set ℕ)} {d : W → ℕ → ℕ}
    {T : W → ℕ → Set ℕ} (h : Rows F d T) (hd : Dominates d)
    {U : ℕ → Ultrafilter ℕ} (hu : ∀ i, Generates (fun a ↦ T a i) (U i)) :
    RKIncomparable U := by
  intro i j hij f he
  have hfree : ((U i).map f : Filter ℕ) ≤ cofinite := by
    rw [he]
    exact (hu j).free
  obtain ⟨A, ha, hfi⟩ := h.finite_fibres (hu i) hfree
  choose b hb using fun n ↦ (hfi n).bddAbove
  obtain ⟨a, ha'⟩ := hd (fun n ↦ max (f n) (b n))
  let C := {n | max (f n) (b n) ≤ d a n}
  have hc : C ∈ cofinite := by
    rw [Nat.cofinite_eq_atTop]
    exact ha'
  have h1 : A ∩ T a i ∩ C ∈ (U i : Filter ℕ) :=
    inter_mem (inter_mem ha ((hu i).mem a)) ((hu i).free hc)
  have h2 : T a j ∩ C ∈ (U i).map f := by
    rw [he]
    exact inter_mem ((hu j).mem a) ((hu j).free hc)
  obtain ⟨x, ⟨⟨hx, hi⟩, hd₁⟩, hj, hd₂⟩ :=
    Filter.nonempty_of_mem (inter_mem h1 (Ultrafilter.mem_map.mp h2))
  rcases h.spaced a i j hij x hi _ hj with hlt | hlt
  · exact hlt.not_ge ((le_max_left _ _).trans hd₁)
  · exact hlt.not_ge ((hb (f x) (show x ∈ {y ∈ A | f y = f x} from ⟨hx, rfl⟩)).trans
      ((le_max_right _ _).trans hd₂))

theorem small_incomparables (hd : dominatingNumber = ℵ₁) (hl : ∃ F, Levels F) :
    HasSmallIncomparables ℵ₁ := by
  obtain ⟨d, hd⟩ := dominating hd
  obtain ⟨F, hl⟩ := hl
  obtain ⟨T, ht⟩ := rows hl d
  choose U hU using ht.generate hl
  exact ⟨U, ht.incomparable hd hU, fun i ↦ (hU i).small⟩

end TopologyByExample.OpenProblems.Resolved.SmallIncomparables
