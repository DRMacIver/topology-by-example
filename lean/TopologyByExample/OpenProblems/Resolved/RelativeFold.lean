/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FoldLift
import Mathlib.Tactic

/-!
# Lifting maps through a fold relative to a closed set

This is a version of the lifting theorem `FoldLift.exists_lift`. The lift is prescribed on a closed
set `C`, which need not be connected. We assume that a subcontinuum of the folded part of the space
is contained in `C` if it meets `C`. The lift is known exactly outside the folded part.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.RelativeFold

open CrookedCover FoldLift

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Maps can be lifted approximately through a fold, relative to a closed set which contains the
subcontinua of the folded part which it meets. -/
public theorem exists_lift_rel (hN : HasNestedSubcontinua X) {C : Set X} (hC : IsClosed C)
    {p q N ε a' b' : ℝ} (hpq : p < q) (ha0 : 0 ≤ a') (haq : a' < 2 * p - q) (hpb : p < b')
    (hbN : b' ≤ N) (hε : 0 < ε) {f π : X → ℝ} (hf : Continuous f) (hfN : ∀ x, f x ∈ Icc 0 N)
    (hK : ∀ K : Set X, (∀ x ∈ K, a' ≤ f x ∧ f x ≤ b') → IsCompact K → IsPreconnected K →
      (K ∩ C).Nonempty → K ⊆ C)
    (hπ : ContinuousOn π C) (hπM : ∀ x ∈ C, π x ∈ Icc 0 (N + 2 * (q - p)))
    (hfπ : ∀ x ∈ C, fold p q (π x) = f x) :
    ∃ h : X → ℝ, Continuous h ∧ (∀ x, h x ∈ Icc 0 (N + 2 * (q - p))) ∧ (∀ x ∈ C, h x = π x) ∧
      (∀ x, |fold p q (h x) - f x| ≤ ε) ∧ (∀ x, f x ≤ a' → h x = f x) ∧
      ∀ x, b' ≤ f x → h x = f x + 2 * (q - p) := by
  obtain ⟨a, ha⟩ : ∃ a, a = 2 * p - q := ⟨_, rfl⟩
  obtain ⟨η, hη, hηε, hη1⟩ : ∃ η : ℝ, 0 < η ∧ η ≤ ε ∧ a + 4 * η ≤ p :=
    ⟨min ε ((q - p) / 4), lt_min hε (by linarith), min_le_left _ _, by
      linarith [min_le_right ε ((q - p) / 4)]⟩
  obtain ⟨g, hg, hgM, hgC, hgl, hgr, hgf⟩ := exists_start hC hpq ha0 haq hpb hbN hf hfN hπ hπM hfπ
  -- a neighbourhood of the subcontinuum in the middle part
  let A : Set X := {x | a' ≤ f x ∧ f x ≤ b'}
  have hA : IsClosed A := (isClosed_le continuous_const hf).inter (isClosed_le hf continuous_const)
  let O : Set X := {x | |fold p q (g x) - f x| < ε}
  have hO : IsOpen O := isOpen_lt (by fun_prop) continuous_const
  have hSO : C ∪ ({x | f x ≤ a'} ∪ {x | b' ≤ f x}) ⊆ O := fun x hx ↦ by
    change |fold p q (g x) - f x| < ε
    rw [hgf x hx, sub_self, abs_zero]
    exact hε
  obtain ⟨G, hGA, hG, hG', hCG, hGO⟩ := exists_isClosed hA (hC.inter hA)
    (hA.inter hO.isClosed_compl) inter_subset_right (by
      rintro K hKA hKo hKc ⟨x, hxK, hxC, -⟩ ⟨y, hyK, -, hyO⟩
      exact hyO (hSO (.inl (hK K hKA hKo hKc ⟨x, hxK, hxC⟩ hyK))))
  -- the crooked cover of the rest
  let Y : Set X := A \ G
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hG'.isCompact
  have hfY : Continuous fun y : Y ↦ f y := hf.comp continuous_subtypeVal
  obtain ⟨X₀, X₁, X₂, h₀, h₁, h₂, hcov, hD, hE, h01, h12, h02⟩ := exists_cover
    (hN.of_injective (continuous_subtypeVal (p := (· ∈ Y))) Subtype.val_injective)
    (D := {y | f y ≤ a}) (E := {y | p ≤ f y}) (U := {y | f y < a + η}) (V := {y | p - η < f y})
    (isClosed_le hfY continuous_const) (isClosed_le continuous_const hfY)
    (isOpen_lt hfY continuous_const) (isOpen_lt continuous_const hfY)
    (fun y (hy : f y ≤ a) ↦ show f y < a + η by linarith)
    (fun y (hy : p ≤ f y) ↦ show p - η < f y by linarith)
    (Set.disjoint_left.2 fun y (h1 : f y < a + η) (h2 : p - η < f y) ↦ by linarith)
  have hY0 : ∀ y ∈ X₀, f y < p := fun y hy ↦ by
    by_contra! h
    exact Set.disjoint_left.1 h02 hy (hE h)
  have hY2 : ∀ y ∈ X₂, a < f y := fun y hy ↦ by
    by_contra! h
    exact Set.disjoint_left.1 h02 (hD h) hy
  have hY1 : ∀ y ∈ X₁, a < f y ∧ f y < p := fun y hy ↦ by
    constructor
    · by_contra! h
      have : p - η < f y := h01 ⟨hD h, hy⟩
      linarith
    · by_contra! h
      have : f y < a + η := h12 ⟨hy, hE h⟩
      linarith
  obtain ⟨c₀, hc₀, hc₀a, hc₀b, hc₀'⟩ := exists_right (a := a') (b := p) hη (by linarith)
  obtain ⟨c₁, hc₁, hc₁a, hc₁b, hc₁'⟩ := exists_mid (a := a) (b := p) hη (by linarith)
  obtain ⟨c₂, hc₂, hc₂b, hc₂a, hc₂'⟩ := exists_left (a := a) (b := b') hη (by linarith)
  let W : Set X := G ∪ ({x | f x ≤ a'} ∪ {x | b' ≤ f x})
  have hWY : ∀ y : Y, y.val ∈ W → (f y = a' ∧ g y = a') ∨ (f y = b' ∧ g y = b' + 2 * (q - p)) := by
    rintro ⟨y, hyA, hyG⟩ (hy | hy | hy)
    · exact (hyG hy).elim
    · have h1 : f y = a' := le_antisymm hy hyA.1
      exact .inl ⟨h1, (hgl y hy).trans h1⟩
    · have h1 : f y = b' := le_antisymm hyA.2 hy
      exact .inr ⟨h1, (hgr y hy).trans (by rw [h1])⟩
  let S' : Fin 4 → Set X := ![W, Subtype.val '' X₀, Subtype.val '' X₁, Subtype.val '' X₂]
  let φ' : Fin 4 → X → ℝ :=
    ![g, fun x ↦ c₀ (f x), fun x ↦ 2 * p - c₁ (f x), fun x ↦ c₂ (f x) + 2 * (q - p)]
  have hS' : ∀ i, IsClosed (S' i) := by
    intro i
    fin_cases i
    · exact hG.union ((isClosed_le hf continuous_const).union (isClosed_le continuous_const hf))
    · exact (h₀.isCompact.image continuous_subtypeVal).isClosed
    · exact (h₁.isCompact.image continuous_subtypeVal).isClosed
    · exact (h₂.isCompact.image continuous_subtypeVal).isClosed
  have hφ' : ∀ i, Continuous (φ' i) := by
    intro i
    fin_cases i
    · exact hg
    · exact hc₀.comp hf
    · exact continuous_const.sub (hc₁.comp hf)
    · exact (hc₂.comp hf).add continuous_const
  have hW0 : ∀ y ∈ X₀, y.val ∈ W → g y = c₀ (f y) := fun y hy hyW ↦ by
    rcases hWY y hyW with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2, hc₀a]
    · linarith [hY0 y hy]
  have hW1 : ∀ y ∈ X₁, y.val ∉ W := fun y hy hyW ↦ by
    have := hY1 y hy
    rcases hWY y hyW with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith [this.1, this.2]
  have hW2 : ∀ y ∈ X₂, y.val ∈ W → g y = c₂ (f y) + 2 * (q - p) := fun y hy hyW ↦ by
    rcases hWY y hyW with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · linarith [hY2 y hy]
    · rw [h1, h2, hc₂b]
  have h01' : ∀ y ∈ X₀, y ∈ X₁ → c₀ (f y) = 2 * p - c₁ (f y) := fun y h1 h2 ↦ by
    have h3 : p - η < f y := h01 ⟨h1, h2⟩
    rw [hc₀b _ h3.le, hc₁b _ h3.le]
    ring
  have h12' : ∀ y ∈ X₁, y ∈ X₂ → 2 * p - c₁ (f y) = c₂ (f y) + 2 * (q - p) := fun y h1 h2 ↦ by
    have h3 : f y < a + η := h12 ⟨h1, h2⟩
    rw [hc₁a _ h3.le, hc₂a _ h3.le, ha]
    ring
  have hagree' : ∀ i j, i < j → ∀ x ∈ S' i, x ∈ S' j → φ' i x = φ' j x := by
    intro i j hij x hi hj
    fin_cases i <;> fin_cases j <;> try exact absurd hij (by decide)
    · obtain ⟨y, hy, rfl⟩ := hj
      exact hW0 y hy hi
    · obtain ⟨y, hy, rfl⟩ := hj
      exact (hW1 y hy hi).elim
    · obtain ⟨y, hy, rfl⟩ := hj
      exact hW2 y hy hi
    · obtain ⟨y, hy, rfl⟩ := hi
      obtain ⟨z, hz, hzy⟩ := hj
      exact h01' y hy (Subtype.ext hzy ▸ hz)
    · obtain ⟨y, hy, rfl⟩ := hi
      obtain ⟨z, hz, hzy⟩ := hj
      exact (Set.disjoint_left.1 h02 hy (Subtype.ext hzy ▸ hz)).elim
    · obtain ⟨y, hy, rfl⟩ := hi
      obtain ⟨z, hz, hzy⟩ := hj
      exact h12' y hy (Subtype.ext hzy ▸ hz)
  obtain ⟨h, hh, hhc⟩ := exists_glue hS' (fun i ↦ (hφ' i).continuousOn) fun i j x hi hj ↦ by
    rcases lt_trichotomy i j with h | rfl | h
    · exact hagree' i j h x hi hj
    · rfl
    · exact (hagree' j i h x hj hi).symm
  have hcov' : ∀ x, ∃ i, x ∈ S' i := by
    intro x
    by_cases hx : x ∈ W
    · exact ⟨0, hx⟩
    · have hxY : x ∈ Y := by
        refine ⟨⟨?_, ?_⟩, fun h ↦ hx (.inl h)⟩ <;> by_contra! h
        · exact hx (.inr (.inl h.le))
        · exact hx (.inr (.inr h.le))
      rcases (hcov ▸ mem_univ (⟨x, hxY⟩ : Y) : _ ∈ X₀ ∪ X₁ ∪ X₂) with (h | h) | h
      · exact ⟨1, _, h, rfl⟩
      · exact ⟨2, _, h, rfl⟩
      · exact ⟨3, _, h, rfl⟩
  have hgood : ∀ i, ∀ x ∈ S' i, φ' i x ∈ Icc 0 (N + 2 * (q - p)) ∧
      |fold p q (φ' i x) - f x| ≤ ε := by
    intro i x hx
    fin_cases i
    · refine ⟨hgM x, ?_⟩
      rcases hx with hx | hx | hx
      · by_contra h
        exact Set.disjoint_left.1 hGO hx ⟨hGA hx, fun h' ↦ h (le_of_lt h')⟩
      · exact (hSO (.inr (.inl hx))).le
      · exact (hSO (.inr (.inr hx))).le
    · obtain ⟨y, hy, rfl⟩ := hx
      obtain ⟨h1, h2, h3⟩ := hc₀' (f y) y.property.1.1 (hY0 y hy).le
      refine ⟨⟨show 0 ≤ c₀ (f y) by linarith, show c₀ (f y) ≤ _ by linarith⟩, ?_⟩
      change |fold p q (c₀ (f y)) - f y| ≤ ε
      rw [fold_low hpq.le h2]
      exact h3.trans hηε
    · obtain ⟨y, hy, rfl⟩ := hx
      obtain ⟨h1, h2, h3⟩ := hc₁' (f y) (hY1 y hy).1.le (hY1 y hy).2.le
      refine ⟨⟨show 0 ≤ 2 * p - c₁ (f y) by linarith, show 2 * p - c₁ (f y) ≤ _ by linarith⟩, ?_⟩
      change |fold p q (2 * p - c₁ (f y)) - f y| ≤ ε
      rw [fold_mid (by linarith) (by linarith), sub_sub_cancel]
      exact h3.trans hηε
    · obtain ⟨y, hy, rfl⟩ := hx
      obtain ⟨h1, h2, h3⟩ := hc₂' (f y) (hY2 y hy).le y.property.1.2
      refine ⟨⟨show 0 ≤ c₂ (f y) + 2 * (q - p) by linarith,
        show c₂ (f y) + 2 * (q - p) ≤ _ by linarith⟩, ?_⟩
      change |fold p q (c₂ (f y) + 2 * (q - p)) - f y| ≤ ε
      rw [fold_high hpq.le (by linarith), add_sub_cancel_right]
      exact h3.trans hηε
  refine ⟨h, ?_, fun x ↦ ?_, fun x hx ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rwa [eq_univ_of_forall fun x ↦ mem_iUnion.2 (hcov' x), continuousOn_univ] at hhc
  · obtain ⟨i, hi⟩ := hcov' x
    rw [hh i x hi]
    exact (hgood i x hi).1
  · have hxW : x ∈ W := by
      by_cases h1 : f x ≤ a'
      · exact .inr (.inl h1)
      · by_cases h2 : b' ≤ f x
        · exact .inr (.inr h2)
        · exact .inl (hCG ⟨hx, (not_le.1 h1).le, (not_le.1 h2).le⟩)
    rw [hh 0 x hxW]
    exact hgC x hx
  · obtain ⟨i, hi⟩ := hcov' x
    rw [hh i x hi]
    exact (hgood i x hi).2
  · rw [hh 0 x (.inr (.inl hx))]
    exact hgl x hx
  · rw [hh 0 x (.inr (.inr hx))]
    exact hgr x hx

end TopologyByExample.OpenProblems.Resolved.RelativeFold
