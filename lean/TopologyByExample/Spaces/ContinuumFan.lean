/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin085

/-!
# A fan of continuum many convergent sequences

The fan `Fan` has a vertex and points `pt α n` for `α : ℝ` and `n : ℕ`. The points `pt α n` are
isolated, and the neighbourhoods of the vertex are the sets containing the vertex and, for some
`g : ℝ → ℕ`, every `pt α n` with `g α ≤ n`. Thus the vertex is the limit of each spoke, with
independently chosen tails.

* The fan has cardinality `𝔠`.
* Its weight exceeds `𝔠`: given at most `𝔠` basic neighbourhoods of the vertex, assign each a
  different spoke and remove one more point of that spoke; the resulting neighbourhood contains
  none of them.
* It is realcompact. Evaluation at the real functions on the points vanishing on a
  neighbourhood of the vertex (extended by `0` at the vertex) is a closed embedding into a power
  of the reals. A limit of evaluations that vanishes on every indicator of a complement of a
  basic neighbourhood is the vertex. Otherwise it is concentrated on such a complement `F`;
  choosing an injection `e` of the points into `ℝ`, the coordinates `e` and `1 / |e - r|` on `F`
  force the limit to be the evaluation at the unique point with `e = r`.

The declarations are in the namespace `TopologyByExample.ContinuumFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.ContinuumFan

/-- The fan of `𝔠` convergent sequences. -/
inductive Fan : Type where
  /-- The common limit. -/
  | vertex : Fan
  /-- The `n`-th point of the spoke `α`. -/
  | pt (α : ℝ) (n : ℕ) : Fan

/-- The fan as an option type. -/
def equivOption : Fan ≃ Option (ℝ × ℕ) where
  toFun
    | .vertex => none
    | .pt α n => some (α, n)
  invFun
    | none => .vertex
    | some p => .pt p.1 p.2
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with _ | ⟨α, n⟩ <;> rfl

theorem mkFan : #Fan = 𝔠 := by
  rw [mk_congr equivOption, mk_option, mk_prod, mk_real, mk_nat, lift_continuum, lift_aleph0,
    continuum_mul_aleph0]
  exact_mod_cast continuum_add_nat 1

/-- A set containing the vertex contains tails of all spokes. -/
def Tails (O : Set Fan) : Prop := ∃ g : ℝ → ℕ, ∀ α n, g α ≤ n → Fan.pt α n ∈ O

instance : TopologicalSpace Fan where
  IsOpen O := Fan.vertex ∈ O → Tails O
  isOpen_univ _ := ⟨fun _ ↦ 0, fun _ _ _ ↦ trivial⟩
  isOpen_inter O₁ O₂ h₁ h₂ hv := by
    obtain ⟨g₁, hg₁⟩ := h₁ hv.1
    obtain ⟨g₂, hg₂⟩ := h₂ hv.2
    exact ⟨fun α ↦ max (g₁ α) (g₂ α), fun α n hn ↦
      ⟨hg₁ α n (le_of_max_le_left hn), hg₂ α n (le_of_max_le_right hn)⟩⟩
  isOpen_sUnion S hS hv := by
    obtain ⟨O, hO, hvO⟩ := mem_sUnion.1 hv
    obtain ⟨g, hg⟩ := hS O hO hvO
    exact ⟨g, fun α n hn ↦ subset_sUnion_of_mem hO (hg α n hn)⟩

theorem isOpenIff (O : Set Fan) : IsOpen O ↔ (Fan.vertex ∈ O → Tails O) := Iff.rfl

/-! ### Weight -/

theorem notWeightAtMostContinuum : ¬ WeightAtMostContinuum Fan := by
  classical
  rintro ⟨B, hB, hcard⟩
  let B₀ : Set (Set Fan) := {b | b ∈ B ∧ Fan.vertex ∈ b}
  have h₀ : #B₀ ≤ #ℝ := by
    rw [mk_real]
    exact (mk_le_mk_of_subset (show B₀ ⊆ B from fun b hb ↦ hb.1)).trans hcard
  obtain ⟨ι⟩ := Cardinal.le_def _ _ |>.1 h₀
  have hG : ∀ b : B₀, Tails (b : Set Fan) := fun b ↦
    have hb : (b : Set Fan) ∈ B ∧ Fan.vertex ∈ (b : Set Fan) := b.property
    (hB.isOpen hb.1) hb.2
  choose G hG using hG
  let good : Fan → Prop
    | .vertex => True
    | .pt α n => ∀ b : B₀, ι b = α → G b α < n
  have hO : IsOpen {x | good x} := by
    intro _
    refine ⟨fun α ↦ if h : ∃ b, ι b = α then G h.choose α + 1 else 0, fun α n hn b hb ↦ ?_⟩
    have h : ∃ b, ι b = α := ⟨b, hb⟩
    have hc : h.choose = b := ι.injective (h.choose_spec.trans hb.symm)
    simp only [h, dite_true, hc] at hn
    omega
  obtain ⟨b, hbB, hvb, hbO⟩ := hB.exists_subset_of_mem_open (a := Fan.vertex) trivial hO
  let b' : B₀ := ⟨b, hbB, hvb⟩
  have := hbO (hG b' (ι b') (G b' (ι b')) le_rfl)
  exact lt_irrefl _ (this b' rfl)

/-! ### Realcompactness -/

/-- Real functions on the points vanishing on the tails of all spokes. -/
abbrev Coord : Type := {φ : ℝ × ℕ → ℝ // ∃ g : ℝ → ℕ, ∀ α n, g α ≤ n → φ (α, n) = 0}

/-- A coordinate as a function on the fan. -/
def ext (φ : ℝ × ℕ → ℝ) : Fan → ℝ
  | .vertex => 0
  | .pt α n => φ (α, n)

theorem continuousExt (φ : Coord) : Continuous (ext φ.val) := by
  refine continuous_def.2 fun V hV hv ↦ ?_
  obtain ⟨g, hg⟩ := φ.property
  refine ⟨g, fun α n hn ↦ ?_⟩
  change φ.val (α, n) ∈ V
  rw [hg α n hn]
  exact hv

/-- The evaluation map. -/
def eval (x : Fan) (φ : Coord) : ℝ := ext φ.val x

theorem continuousEval : Continuous eval := continuous_pi fun φ ↦ continuousExt φ

/-- The indicator of the complement of the `g`-tails. -/
noncomputable def heads (g : ℝ → ℕ) : Coord :=
  ⟨fun p ↦ if p.2 < g p.1 then 1 else 0, g, fun α n hn ↦ by simp [not_lt.2 hn]⟩

/-- The indicator of a single point. -/
noncomputable def single (q : ℝ × ℕ) : Coord := by
  classical
  exact ⟨fun p ↦ if p = q then 1 else 0, fun β ↦ if β = q.1 then q.2 + 1 else 0,
    fun α n hn ↦ by
      by_cases h : (α, n) = q
      · subst h
        simp at hn
      · simp [h]⟩

theorem evalSingleSelf (α : ℝ) (n : ℕ) : eval (Fan.pt α n) (single (α, n)) = 1 := by
  simp [eval, ext, single]

theorem evalSingleNe {α : ℝ} {n : ℕ} {x : Fan} (h : x ≠ Fan.pt α n) :
    eval x (single (α, n)) = 0 := by
  cases x with
  | vertex => rfl
  | pt β m =>
    simp only [eval, ext, single]
    refine ite_eq_right_iff.2 fun hq ↦ ?_
    simp only [Prod.mk.injEq] at hq
    obtain ⟨rfl, rfl⟩ := hq
    exact absurd rfl h

theorem injectiveEval : Function.Injective eval := by
  intro x y hxy
  cases x with
  | vertex =>
    cases y with
    | vertex => rfl
    | pt β m =>
      have := congrFun hxy (single (β, m))
      rw [evalSingleSelf, evalSingleNe (by simp)] at this
      norm_num at this
  | pt α n =>
    by_contra h
    have := congrFun hxy (single (α, n))
    rw [evalSingleSelf, evalSingleNe (Ne.symm h)] at this
    norm_num at this

theorem isInducingEval : IsInducing eval := by
  rw [isInducing_iff_nhds]
  intro x
  refine le_antisymm (continuousEval.tendsto x).le_comap (fun O hO ↦ ?_)
  rw [mem_comap]
  obtain ⟨O', hO'O, hO', hxO'⟩ := mem_nhds_iff.1 hO
  cases x with
  | vertex =>
    obtain ⟨g, hg⟩ := hO' hxO'
    refine ⟨{w | w (heads g) < 1 / 2}, (isOpen_lt (continuous_apply _) continuous_const).mem_nhds
      (by simp [eval, ext]), fun y hy ↦ hO'O ?_⟩
    cases y with
    | vertex => exact hxO'
    | pt α n =>
      refine hg α n (not_lt.1 fun h ↦ ?_)
      simp only [mem_preimage, mem_ofPred_eq, eval, ext, heads, h] at hy
      norm_num at hy
  | pt α n =>
    refine ⟨{w | 1 / 2 < w (single (α, n))},
      (isOpen_lt continuous_const (continuous_apply _)).mem_nhds
        (by simp only [mem_ofPred_eq, evalSingleSelf]; norm_num),
      fun y hy ↦ hO'O ?_⟩
    by_cases h : y = Fan.pt α n
    · rw [h]; exact hxO'
    · simp only [mem_preimage, mem_ofPred_eq, evalSingleNe h] at hy
      norm_num at hy

/-- Points of the closure of the range are approximated on finitely many coordinates. -/
theorem approx {v : Coord → ℝ} (hv : v ∈ closure (range eval)) (s : Finset Coord) {ε : ℝ}
    (hε : 0 < ε) : ∃ x, ∀ φ ∈ s, |eval x φ - v φ| < ε := by
  have hW : IsOpen {w : Coord → ℝ | ∀ φ ∈ s, |w φ - v φ| < ε} := by
    simp only [ofPred_forall]
    exact isOpen_biInter_finset fun φ _ ↦
      isOpen_lt (continuous_abs.comp ((continuous_apply φ).sub continuous_const)) continuous_const
  obtain ⟨_, hw, x, rfl⟩ := mem_closure_iff.1 hv _ hW (fun φ _ ↦ by simpa using hε)
  exact ⟨x, hw⟩

theorem eqOfApprox {v : Coord → ℝ} {x : Fan}
    (h : ∀ φ : Coord, ∀ ε > 0, ∃ y, |eval y φ - v φ| < ε ∧ y = x) : v = eval x := by
  funext φ
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  obtain ⟨y, hy, rfl⟩ := h φ ε hε
  rw [Real.dist_eq, abs_sub_comm]
  exact hy.le

theorem isClosedRange : IsClosed (range eval) := by
  classical
  refine closure_subset_iff_isClosed.1 fun v hv ↦ ?_
  by_cases hA : ∀ g, v (heads g) = 0
  · refine ⟨Fan.vertex, (eqOfApprox fun φ ε hε ↦ ?_).symm⟩
    obtain ⟨g, hg⟩ := φ.property
    obtain ⟨x, hx⟩ := approx hv {heads g, φ} (lt_min hε (by norm_num : (0 : ℝ) < 1 / 2))
    have h1 := hx (heads g) (by simp)
    have h2 := hx φ (by simp)
    rw [hA g, sub_zero] at h1
    have hx0 : eval x φ = 0 := by
      cases x with
      | vertex => rfl
      | pt α n =>
        refine hg α n (not_lt.1 fun h ↦ ?_)
        simp only [eval, ext, heads, h, ite_true] at h1
        have := lt_of_lt_of_le h1 (min_le_right _ _)
        norm_num at this
    refine ⟨Fan.vertex, ?_, rfl⟩
    rw [hx0] at h2
    simpa [eval, ext] using lt_of_lt_of_le h2 (min_le_left _ _)
  · push Not at hA
    obtain ⟨g, hc⟩ := hA
    set c := v (heads g)
    obtain ⟨e⟩ : Nonempty (ℝ × ℕ ↪ ℝ) := by
      rw [← Cardinal.le_def, mk_prod, mk_real, mk_nat, lift_continuum, lift_aleph0,
        continuum_mul_aleph0]
    let ψ : Coord := ⟨fun p ↦ if p.2 < g p.1 then e p else 0, g, fun α n hn ↦ by
      simp [not_lt.2 hn]⟩
    set r := v ψ
    let χ : Coord := ⟨fun p ↦ if p.2 < g p.1 ∧ e p ≠ r then 1 / |e p - r| else 0, g,
      fun α n hn ↦ by simp [not_lt.2 hn]⟩
    set M := v χ
    set δ : ℝ := min (|c| / 2) (1 / (|M| + 1))
    have hδ : 0 < δ := lt_min (by positivity) (by positivity)
    -- Every good approximation is at the point `e⁻¹ r`.
    have key : ∀ ε > 0, ε ≤ δ → ∀ x, |eval x (heads g) - c| < ε → |eval x ψ - r| < ε →
        |eval x χ - M| < ε → ∃ α n, x = Fan.pt α n ∧ n < g α ∧ e (α, n) = r := by
      intro ε hε hεδ x h1 h2 h3
      cases x with
      | vertex =>
        simp only [eval, ext, zero_sub, abs_neg] at h1
        have : |c| / 2 < |c| := by linarith [abs_pos.2 hc]
        linarith [min_le_left (|c| / 2) (1 / (|M| + 1))]
      | pt α n =>
        have hn : n < g α := by
          by_contra hn
          simp only [eval, ext, heads, hn, ite_false, zero_sub, abs_neg] at h1
          linarith [abs_pos.2 hc, min_le_left (|c| / 2) (1 / (|M| + 1))]
        refine ⟨α, n, rfl, hn, ?_⟩
        by_contra hne
        simp only [eval, ext, ψ, hn, ite_true] at h2
        simp only [eval, ext, χ, hn, hne, ne_eq, not_false_eq_true, and_self, ite_true] at h3
        have hpos : 0 < |e (α, n) - r| := abs_pos.2 (sub_ne_zero.2 hne)
        have hle : |e (α, n) - r| < 1 / (|M| + 1) :=
          lt_of_lt_of_le h2 (hεδ.trans (min_le_right _ _))
        have hbig : |M| + 1 < 1 / |e (α, n) - r| := by
          rw [lt_one_div (by positivity) hpos]
          exact hle
        have : 1 / |e (α, n) - r| - M < 1 := lt_of_le_of_lt (le_abs_self _)
          (lt_of_lt_of_le h3 (hεδ.trans ((min_le_right _ _).trans (by
            rw [div_le_one (by positivity)]; linarith [abs_nonneg M]))))
        linarith [le_abs_self M]
    have hgood : ∀ ε > 0, ε ≤ δ → ∀ φ : Coord, ∃ x, |eval x φ - v φ| < ε ∧
        ∃ α n, x = Fan.pt α n ∧ n < g α ∧ e (α, n) = r := by
      intro ε hε hεδ φ
      obtain ⟨x, hx⟩ := approx hv {heads g, ψ, χ, φ} hε
      exact ⟨x, hx φ (by simp), key ε hε hεδ x (hx _ (by simp)) (hx _ (by simp))
        (hx _ (by simp))⟩
    obtain ⟨-, -, α₀, n₀, -, -, he₀⟩ := hgood δ hδ le_rfl ψ
    refine ⟨Fan.pt α₀ n₀, (eqOfApprox fun φ ε hε ↦ ?_).symm⟩
    obtain ⟨x, hx, α, n, rfl, -, he⟩ := hgood (min ε δ) (lt_min hε hδ) (min_le_right _ _) φ
    have : (α, n) = (α₀, n₀) := e.injective (he.trans he₀.symm)
    simp only [Prod.mk.injEq] at this
    obtain ⟨rfl, rfl⟩ := this
    exact ⟨_, lt_of_lt_of_le hx (min_le_left _ _), rfl⟩

theorem realcompactSpace : RealcompactSpace Fan :=
  RealcompactSpace.of_isClosedEmbedding
    ⟨⟨isInducingEval, injectiveEval⟩, isClosedRange⟩

end TopologyByExample.ContinuumFan
