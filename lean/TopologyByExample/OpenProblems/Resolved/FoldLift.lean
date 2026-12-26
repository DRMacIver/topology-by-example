/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CrookedCover
public import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.LocallyFinite
import Mathlib.Tactic

/-!
# Lifting maps through a fold

The fold `fold p q` runs over an interval `[2 p - q, p]` forwards, backwards and forwards, and is a
translation on the rest of the line. Let `X` be a compact Hausdorff space in which any two
subcontinua which meet are nested. Then each map of `X` to an interval is close to the composition
of a map `h` and the fold. Moreover `h` can be prescribed on a subcontinuum whose image is the
whole interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.FoldLift

open CrookedCover

/-! ### Real functions -/

/-- The map which is increasing up to `p`, decreasing from `p` to `q`, and then increasing. -/
@[expose] def fold (p q t : ℝ) : ℝ := min t (max (2 * p - t) (t - 2 * (q - p)))

@[fun_prop]
theorem continuous_fold (p q : ℝ) : Continuous (fold p q) := by
  unfold fold
  fun_prop

theorem fold_cases {p q : ℝ} (h : p ≤ q) (t : ℝ) : (t ≤ p ∧ fold p q t = t) ∨
    (p ≤ t ∧ t ≤ q ∧ fold p q t = 2 * p - t) ∨ (q ≤ t ∧ fold p q t = t - 2 * (q - p)) := by
  unfold fold
  rcases le_total t p with h1 | h1
  · exact .inl ⟨h1, min_eq_left (le_max_of_le_left (by linarith))⟩
  · rcases le_total t q with h2 | h2
    · refine .inr (.inl ⟨h1, h2, ?_⟩)
      rw [max_eq_left (by linarith), min_eq_right (by linarith)]
    · refine .inr (.inr ⟨h2, ?_⟩)
      rw [max_eq_right (by linarith), min_eq_right (by linarith)]

theorem fold_low {p q t : ℝ} (h : p ≤ q) (ht : t ≤ p) : fold p q t = t := by
  rcases fold_cases h t with h1 | h1 | h1 <;> linarith

theorem fold_mid {p q t : ℝ} (h1 : p ≤ t) (h2 : t ≤ q) : fold p q t = 2 * p - t := by
  rcases fold_cases (h1.trans h2) t with h3 | h3 | h3 <;> linarith

theorem fold_high {p q t : ℝ} (h : p ≤ q) (ht : q ≤ t) : fold p q t = t - 2 * (q - p) := by
  rcases fold_cases h t with h1 | h1 | h1 <;> linarith

theorem eq_of_fold_low {p q t : ℝ} (h : p ≤ q) (ht : fold p q t < 2 * p - q) :
    t = fold p q t := by
  rcases fold_cases h t with h1 | h1 | h1 <;> linarith

theorem eq_of_fold_high {p q t : ℝ} (h : p ≤ q) (ht : p < fold p q t) :
    t = fold p q t + 2 * (q - p) := by
  rcases fold_cases h t with h1 | h1 | h1 <;> linarith

/-- A function close to the identity which is constant near the end of an interval. -/
theorem exists_right {a b η : ℝ} (hη : 0 < η) (h : a + 2 * η ≤ b) : ∃ c : ℝ → ℝ, Continuous c ∧
    c a = a ∧ (∀ t, b - η ≤ t → c t = b) ∧ ∀ t, a ≤ t → t ≤ b → a ≤ c t ∧ c t ≤ b ∧
      |c t - t| ≤ η := by
  refine ⟨fun t ↦ min b (t + min η (t - a)), by fun_prop, ?_, fun t ht ↦ ?_, fun t h1 h2 ↦ ?_⟩
  · change min b (a + min η (a - a)) = a
    rw [sub_self, min_eq_right hη.le, add_zero, min_eq_right (by linarith)]
  · change min b (t + min η (t - a)) = b
    rw [min_eq_left (show η ≤ t - a by linarith), min_eq_left (by linarith)]
  · change a ≤ min b (t + min η (t - a)) ∧ min b (t + min η (t - a)) ≤ b ∧
      |min b (t + min η (t - a)) - t| ≤ η
    refine ⟨le_min (by linarith) ?_, min_le_left _ _, ?_⟩
    · have : 0 ≤ min η (t - a) := le_min hη.le (by linarith)
      linarith
    · have h3 : 0 ≤ min η (t - a) := le_min hη.le (by linarith)
      have h4 := min_le_left η (t - a)
      rw [abs_le]
      constructor
      · have : t ≤ min b (t + min η (t - a)) := le_min h2 (by linarith)
        linarith
      · have := min_le_right b (t + min η (t - a))
        linarith

/-- A function close to the identity which is constant near the beginning of an interval. -/
theorem exists_left {a b η : ℝ} (hη : 0 < η) (h : a + 2 * η ≤ b) : ∃ c : ℝ → ℝ, Continuous c ∧
    c b = b ∧ (∀ t, t ≤ a + η → c t = a) ∧ ∀ t, a ≤ t → t ≤ b → a ≤ c t ∧ c t ≤ b ∧
      |c t - t| ≤ η := by
  obtain ⟨c, h1, h2, h3, h4⟩ := exists_right (a := -b) (b := -a) hη (by linarith)
  refine ⟨fun t ↦ -c (-t), by fun_prop, ?_, fun t ht ↦ ?_, fun t ha hb ↦ ?_⟩
  · change -c (-b) = b
    rw [h2, neg_neg]
  · change -c (-t) = a
    rw [h3 _ (by linarith), neg_neg]
  · obtain ⟨h5, h6, h7⟩ := h4 (-t) (by linarith) (by linarith)
    refine ⟨by linarith, by linarith, ?_⟩
    rw [abs_le] at h7 ⊢
    constructor <;> linarith [h7.1, h7.2]

/-- A function close to the identity which is constant near both ends of an interval. -/
theorem exists_mid {a b η : ℝ} (hη : 0 < η) (h : a + 4 * η ≤ b) : ∃ c : ℝ → ℝ, Continuous c ∧
    (∀ t, t ≤ a + η → c t = a) ∧ (∀ t, b - η ≤ t → c t = b) ∧ ∀ t, a ≤ t → t ≤ b →
      a ≤ c t ∧ c t ≤ b ∧ |c t - t| ≤ η := by
  let m := (a + b) / 2
  have hm : m = (a + b) / 2 := rfl
  let d : ℝ → ℝ := fun t ↦ max (-η) (min η (t - m))
  have hd : ∀ t, -η ≤ d t ∧ d t ≤ η := fun t ↦
    ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
  have hd1 : ∀ t, b - η ≤ t → d t = η := fun t ht ↦ by
    change max (-η) (min η (t - m)) = η
    rw [min_eq_left (by linarith), max_eq_right (by linarith)]
  have hd2 : ∀ t, t ≤ a + η → d t = -η := fun t ht ↦ by
    change max (-η) (min η (t - m)) = -η
    rw [min_eq_right (by linarith), max_eq_left (by linarith)]
  refine ⟨fun t ↦ max a (min b (t + d t)), by fun_prop, fun t ht ↦ ?_, fun t ht ↦ ?_,
    fun t h1 h2 ↦ ?_⟩
  · change max a (min b (t + d t)) = a
    exact max_eq_left ((min_le_right _ _).trans (by linarith [hd2 t ht]))
  · change max a (min b (t + d t)) = b
    rw [min_eq_left (by linarith [hd1 t ht]), max_eq_right (by linarith)]
  · obtain ⟨h3, h4⟩ := hd t
    refine ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _), abs_le.2 ⟨?_, ?_⟩⟩
    · have : t - η ≤ max a (min b (t + d t)) :=
        le_max_of_le_right (le_min (by linarith) (by linarith))
      linarith
    · have : max a (min b (t + d t)) ≤ t + η :=
        max_le (by linarith) ((min_le_right _ _).trans (by linarith))
      linarith

/-! ### Gluing and extension -/

variable {X : Type*} [TopologicalSpace X]

theorem exists_glue {ι : Type*} [Finite ι] {S : ι → Set X} (hS : ∀ i, IsClosed (S i))
    {φ : ι → X → ℝ} (hφ : ∀ i, ContinuousOn (φ i) (S i))
    (h : ∀ i j, ∀ x ∈ S i, x ∈ S j → φ i x = φ j x) :
    ∃ τ : X → ℝ, (∀ i, ∀ x ∈ S i, τ x = φ i x) ∧ ContinuousOn τ (⋃ i, S i) := by
  classical
  let τ : X → ℝ := fun x ↦ if hx : ∃ i, x ∈ S i then φ hx.choose x else 0
  have hτ : ∀ i, ∀ x ∈ S i, τ x = φ i x := fun i x hx ↦ by
    have hx' : ∃ i, x ∈ S i := ⟨i, hx⟩
    simp only [τ, dite_eq_left hx']
    exact h _ _ x hx'.choose_spec hx
  exact ⟨τ, hτ, (locallyFinite_of_finite S).continuousOn_iUnion hS fun i ↦
    (hφ i).congr (hτ i)⟩

theorem exists_extension [NormalSpace X] {T : Set X} (hT : IsClosed T) {τ : X → ℝ}
    (hτ : ContinuousOn τ T) {M : ℝ} (hM : 0 ≤ M) (h : ∀ x ∈ T, τ x ∈ Icc 0 M) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x ∈ T, g x = τ x) ∧ ∀ x, g x ∈ Icc 0 M := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hT ⟨T.domRestrict τ, hτ.domRestrict⟩
  refine ⟨fun x ↦ max 0 (min M (g x)), by fun_prop, fun x hx ↦ ?_, fun x ↦
    ⟨le_max_left _ _, max_le hM (min_le_left _ _)⟩⟩
  have : g x = τ x := congrArg (fun f ↦ f ⟨x, hx⟩) hg
  change max 0 (min M (g x)) = τ x
  rw [this, min_eq_right (h x hx).2, max_eq_right (h x hx).1]

/-! ### The lifting theorem -/

/-- A map which has the prescribed values on `C`, and which lifts `f` over the ends. -/
theorem exists_start [NormalSpace X] {C : Set X} (hC : IsClosed C) {p q N a' b' : ℝ} (hpq : p < q)
    (ha0 : 0 ≤ a') (ha' : a' < 2 * p - q) (hb' : p < b') (hbN : b' ≤ N) {f π : X → ℝ}
    (hf : Continuous f) (hfN : ∀ x, f x ∈ Icc 0 N) (hπ : ContinuousOn π C)
    (hπM : ∀ x ∈ C, π x ∈ Icc 0 (N + 2 * (q - p))) (hfπ : ∀ x ∈ C, fold p q (π x) = f x) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, g x ∈ Icc 0 (N + 2 * (q - p))) ∧ (∀ x ∈ C, g x = π x) ∧
      (∀ x, f x ≤ a' → g x = f x) ∧ (∀ x, b' ≤ f x → g x = f x + 2 * (q - p)) ∧
      ∀ x ∈ C ∪ ({x | f x ≤ a'} ∪ {x | b' ≤ f x}), fold p q (g x) = f x := by
  let S : Fin 3 → Set X := ![C, {x | f x ≤ a'}, {x | b' ≤ f x}]
  let φ : Fin 3 → X → ℝ := ![π, f, fun x ↦ f x + 2 * (q - p)]
  have hS : ∀ i, IsClosed (S i) := by
    intro i
    fin_cases i
    · exact hC
    · exact isClosed_le hf continuous_const
    · exact isClosed_le continuous_const hf
  have hφ : ∀ i, ContinuousOn (φ i) (S i) := by
    intro i
    fin_cases i
    · exact hπ
    · exact hf.continuousOn
    · exact (hf.add continuous_const).continuousOn
  have hlow : ∀ x ∈ C, f x ≤ a' → π x = f x := fun x hx h ↦ by
    have := eq_of_fold_low hpq.le (t := π x) (by rw [hfπ x hx]; linarith)
    rwa [hfπ x hx] at this
  have hhigh : ∀ x ∈ C, b' ≤ f x → π x = f x + 2 * (q - p) := fun x hx h ↦ by
    have := eq_of_fold_high hpq.le (t := π x) (by rw [hfπ x hx]; linarith)
    rwa [hfπ x hx] at this
  have hagree : ∀ i j, ∀ x ∈ S i, x ∈ S j → φ i x = φ j x := by
    intro i j x hi hj
    fin_cases i <;> fin_cases j
    · rfl
    · exact hlow x hi hj
    · exact hhigh x hi hj
    · exact (hlow x hj hi).symm
    · rfl
    · have h1 : f x ≤ a' := hi
      have h2 : b' ≤ f x := hj
      linarith
    · exact (hhigh x hj hi).symm
    · have h1 : f x ≤ a' := hj
      have h2 : b' ≤ f x := hi
      linarith
    · rfl
  obtain ⟨τ, hτ, hτc⟩ := exists_glue hS hφ hagree
  have hfold : ∀ i, ∀ x ∈ S i, fold p q (φ i x) = f x ∧ φ i x ∈ Icc 0 (N + 2 * (q - p)) := by
    intro i x hx
    obtain ⟨h1, h2⟩ := hfN x
    fin_cases i
    · exact ⟨hfπ x hx, hπM x hx⟩
    · have h3 : f x ≤ a' := hx
      exact ⟨fold_low hpq.le (show f x ≤ p by linarith), h1, show f x ≤ _ by linarith⟩
    · have h3 : b' ≤ f x := hx
      refine ⟨(fold_high hpq.le (show q ≤ f x + 2 * (q - p) by linarith)).trans (by ring),
        show 0 ≤ f x + 2 * (q - p) by linarith, show f x + 2 * (q - p) ≤ _ by linarith⟩
  obtain ⟨g, hg, hgτ, hgM⟩ := exists_extension (isClosed_iUnion_of_finite hS) hτc
    (M := N + 2 * (q - p)) (by linarith) fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      rw [hτ i x hi]
      exact (hfold i x hi).2
  have hgS : ∀ i, ∀ x ∈ S i, g x = φ i x := fun i x hx ↦
    (hgτ x (mem_iUnion.2 ⟨i, hx⟩)).trans (hτ i x hx)
  have hgf : ∀ i, ∀ x ∈ S i, fold p q (g x) = f x := fun i x hx ↦ by
    rw [hgS i x hx, (hfold i x hx).1]
  refine ⟨g, hg, hgM, hgS 0, hgS 1, hgS 2, ?_⟩
  rintro x (hx | hx | hx)
  · exact hgf 0 x hx
  · exact hgf 1 x hx
  · exact hgf 2 x hx

variable [CompactSpace X] [T2Space X]

/-- Maps can be lifted approximately through a fold. -/
theorem exists_lift (hN : HasNestedSubcontinua X) {C : Set X} (hC : IsClosed C)
    (hCc : IsPreconnected C) {p q N ε : ℝ} (hpq : p < q) (hp : q < 2 * p) (hNp : p < N)
    (hε : 0 < ε) {f π : X → ℝ} (hf : Continuous f) (hfN : ∀ x, f x ∈ Icc 0 N)
    (hπ : ContinuousOn π C) (hπM : ∀ x ∈ C, π x ∈ Icc 0 (N + 2 * (q - p)))
    (hfπ : ∀ x ∈ C, fold p q (π x) = f x) {x₀ : X} (hx₀ : x₀ ∈ C)
    (hf₀ : f x₀ = 0) :
    ∃ h : X → ℝ, Continuous h ∧ (∀ x, h x ∈ Icc 0 (N + 2 * (q - p))) ∧ (∀ x ∈ C, h x = π x) ∧
      ∀ x, |fold p q (h x) - f x| ≤ ε := by
  obtain ⟨a, ha⟩ : ∃ a, a = 2 * p - q := ⟨_, rfl⟩
  obtain ⟨a', ha'⟩ : ∃ a', a' = a / 2 := ⟨_, rfl⟩
  obtain ⟨b', hb'⟩ : ∃ b', b' = (p + N) / 2 := ⟨_, rfl⟩
  obtain ⟨η, hη, hηε, hη1⟩ : ∃ η : ℝ, 0 < η ∧ η ≤ ε ∧ a + 4 * η ≤ p :=
    ⟨min ε ((q - p) / 4), lt_min hε (by linarith), min_le_left _ _, by
      linarith [min_le_right ε ((q - p) / 4)]⟩
  obtain ⟨g, hg, hgM, hgC, hgl, hgr, hgf⟩ := exists_start hC hpq (a' := a') (b' := b')
    (by linarith) (by linarith) (by linarith) (by linarith) hf hfN hπ hπM hfπ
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
      rintro K hKA hK hKc ⟨x, hxK, hxC, -⟩ ⟨y, hyK, -, hyO⟩
      rcases hN K C hK hKc hC.isCompact hCc ⟨x, hxK, hxC⟩ with h | h
      · exact hyO (hSO (.inl (h hyK)))
      · have := (hKA (h hx₀)).1
        linarith)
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
  refine ⟨h, ?_, fun x ↦ ?_, fun x hx ↦ ?_, fun x ↦ ?_⟩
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

end TopologyByExample.OpenProblems.Resolved.FoldLift
