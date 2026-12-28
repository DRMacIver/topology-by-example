/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineLimit
public import TopologyByExample.OpenProblems.Resolved.MidpointLine

/-!
# A good function for a nontrivial quasi-component

Let `X` be a rim-finite Lindelöf metric space with the weak unique midset property and let `Q` be a
quasi-component with at least two points. There is a continuous function `f` which embeds `Q` in the
line. Outside of `Q` we change it to a function with isolated values: the set `X \ Q` is split into
two sets, near the left and near the right end of `Q` (if these ends exist), and the points of these
sets are sent to values `u - 1 / (n + 1)` and `v + 1 / (n + 1)`, where `u` and `v` are the bounds of
`f` on `Q`, so that the values tend to `u` and `v` at the ends. The result is a good continuous
function which separates every point of `Q` from the complements of its neighbourhoods
(`exists_chart`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RimCompactLine

variable {X : Type*} [TopologicalSpace X]

/-- In a rim-finite space every point has arbitrarily small open neighbourhoods whose boundary lies
in its quasi-component. -/
theorem exists_frontier_subset_quasi (hr : RimFinite X) {e : X} {W : Set X} (hW : W ∈ 𝓝 e) :
    ∃ N, IsOpen N ∧ e ∈ N ∧ N ⊆ W ∧ frontier N ⊆ quasi e := by
  obtain ⟨W', hW', hWo, heW⟩ := mem_nhds_iff.1 hW
  obtain ⟨V, hV, heV, hVW, hfin⟩ := hr e W' hWo heW
  have h1 (b : X) : ∃ K : Set X, IsClopen K ∧ e ∈ K ∧ (b ∉ quasi e → b ∉ K) := by
    by_cases hb : b ∈ quasi e
    · exact ⟨univ, isClopen_univ, mem_univ _, fun h ↦ absurd hb h⟩
    · simp only [quasi, mem_ofPred_eq, not_forall] at hb
      obtain ⟨K, hK, he, hbK⟩ := hb
      exact ⟨K, hK, he, fun _ ↦ hbK⟩
  choose K hK heK hbK using h1
  have h2 : IsClopen (⋂ b ∈ frontier V, K b) := hfin.isClopen_biInter fun b _ ↦ hK b
  refine ⟨V ∩ ⋂ b ∈ frontier V, K b, hV.inter h2.isOpen, ⟨heV, mem_iInter₂.2 fun b _ ↦ heK b⟩,
    inter_subset_left.trans (hVW.trans hW'), fun w hw ↦ ?_⟩
  have h3 := frontier_inter_subset _ _ hw
  rw [h2.frontier_eq, inter_empty, union_empty, h2.isClosed.closure_eq] at h3
  by_contra h4
  exact hbK w h4 (mem_iInter₂.1 h3.2 w h3.1)

/-- A set whose boundary lies in the closed set `Q` is locally constant outside of `Q`. -/
theorem eventually_mem_iff {N Q : Set X} (hN : IsOpen N) (hQ : frontier N ⊆ Q) {x : X}
    (hx : x ∉ Q) : ∀ᶠ y in 𝓝 x, y ∈ N ↔ x ∈ N := by
  by_cases h : x ∈ N
  · filter_upwards [hN.mem_nhds h] with y hy
    exact ⟨fun _ ↦ h, fun _ ↦ hy⟩
  · have h1 : x ∉ closure N := fun h1 ↦ hx (hQ (by
      rw [hN.frontier_eq]
      exact ⟨h1, h⟩))
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds h1] with y hy
    exact ⟨fun h2 ↦ absurd (subset_closure h2) hy, fun h2 ↦ absurd h2 h⟩

/-- What is required of a function outside of the closed set `Q`. -/
def Off (Q : Set X) (ψ : X → ℝ) : Prop :=
  ∀ x ∉ Q, 0 < ψ x ∧ Isolated ψ x ∧ ∀ᶠ y in 𝓝 x, ψ y = ψ x

/-- What is required of a function at an end `e`. -/
def AtEnd (ψ : X → ℝ) (e : X) : Prop :=
  ψ e = 0 ∧ ContinuousAt ψ e ∧ ∀ W ∈ 𝓝 e, Sep ψ e W

section Level

open Classical in
/-- The value `1 / (n + 1)` for the first `n` with `x ∉ N n`, and `0` if there is no such `n`. -/
noncomputable def level (N : ℕ → Set X) (x : X) : ℝ :=
  if h : ∃ n, x ∉ N n then 1 / ((Nat.find h : ℝ) + 1) else 0

omit [TopologicalSpace X] in
theorem level_eq {N : ℕ → Set X} {x : X} {n : ℕ} (h1 : x ∉ N n) (h2 : ∀ i < n, x ∈ N i) :
    level N x = 1 / ((n : ℝ) + 1) := by
  classical
  have h : ∃ n, x ∉ N n := ⟨n, h1⟩
  have h3 : Nat.find h = n := (Nat.find_eq_iff h).2 ⟨h1, fun i hi ↦ not_not.2 (h2 i hi)⟩
  rw [level, dite_eq_left h, h3]

omit [TopologicalSpace X] in
theorem level_cases (N : ℕ → Set X) (x : X) :
    ((∀ n, x ∈ N n) ∧ level N x = 0) ∨
      ∃ n, x ∉ N n ∧ (∀ i < n, x ∈ N i) ∧ level N x = 1 / ((n : ℝ) + 1) := by
  classical
  by_cases h : ∃ n, x ∉ N n
  · have h2 (i : ℕ) (hi : i < Nat.find h) : x ∈ N i := not_not.1 (Nat.find_min h hi)
    exact Or.inr ⟨Nat.find h, Nat.find_spec h, h2, level_eq (Nat.find_spec h) h2⟩
  · refine Or.inl ⟨fun n ↦ not_not.1 fun h1 ↦ h ⟨n, h1⟩, ?_⟩
    rw [level, dite_eq_right h]

omit [TopologicalSpace X] in
theorem mem_of_level_lt {N : ℕ → Set X} {x : X} {n : ℕ} (h : level N x < 1 / ((n : ℝ) + 1)) :
    x ∈ N n := by
  rcases level_cases N x with h1 | ⟨m, -, h2, h3⟩
  · exact h1.1 n
  · refine h2 n ?_
    rw [h3] at h
    have h4 := lt_of_one_div_lt_one_div (by positivity) h
    exact_mod_cast (add_lt_add_iff_right (1 : ℝ)).1 h4

omit [TopologicalSpace X] in
/-- The positive values of the level function are isolated. -/
theorem isolated_level {N : ℕ → Set X} {x : X} (hx : 0 < level N x) : Isolated (level N) x := by
  rcases level_cases N x with h1 | ⟨n, -, -, h1⟩
  · exact absurd h1.2 hx.ne'
  have hn : (0 : ℝ) < n + 1 := by positivity
  refine ⟨1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2), ?_, fun y hy ↦ ?_⟩
  · exact sub_pos.2 (one_div_lt_one_div_of_lt hn (by linarith))
  · rw [h1] at hy
    change level N y = level N x
    rw [h1]
    rcases level_cases N y with h2 | ⟨m, -, -, h2⟩
    · rw [h2.2, zero_sub, abs_neg, abs_of_pos (by positivity)] at hy
      have h3 : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    · rw [h2] at hy ⊢
      have h3 := abs_lt.1 hy
      rcases lt_trichotomy m n with h | h | h
      · have h4 : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
        have h5 : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) ≤ 1 / (m + 1) - 1 / ((n : ℝ) + 1) := by
          have h6 : 1 / (n : ℝ) ≤ 1 / (m + 1) := one_div_le_one_div_of_le (by positivity) h4
          have h7 : (0 : ℝ) < n := lt_of_lt_of_le (by positivity) h4
          have h8 : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) ≤ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
            rw [div_sub_div _ _ hn.ne' (by positivity), div_sub_div _ _ h7.ne' hn.ne',
              div_le_div_iff₀ (by positivity) (by positivity)]
            nlinarith
          linarith
        linarith [h3.2]
      · rw [h]
      · have h4 : (n : ℝ) + 2 ≤ m + 1 := by
          have : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
          linarith
        have h5 : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
          one_div_le_one_div_of_le (by positivity) h4
        linarith [h3.1]

end Level

/-- A function which tends to `0` at the point `e` of the closed set `Q`, and is locally constant
with isolated values outside of `Q`. -/
theorem exists_level [FirstCountableTopology X] {Q : Set X} {e : X}
    (hQ : ∀ W ∈ 𝓝 e, ∃ N, IsOpen N ∧ e ∈ N ∧ N ⊆ W ∧ frontier N ⊆ Q)
    (h0 : ∀ x ∉ Q, ∃ W ∈ 𝓝 e, x ∉ W) : ∃ ψ : X → ℝ, Off Q ψ ∧ AtEnd ψ e := by
  obtain ⟨B, hB⟩ := (𝓝 e).exists_antitone_basis
  choose N hN heN hNB hNQ using fun n ↦ hQ (B n) (hB.mem n)
  have hzero : level N e = 0 := by
    rcases level_cases N e with h | ⟨n, h, -⟩
    · exact h.2
    · exact absurd (heN n) h
  have hlt (n : ℕ) : ∀ᶠ y in 𝓝 e, level N y < 1 / ((n : ℝ) + 1) := by
    have h1 : ∀ᶠ y in 𝓝 e, ∀ i ∈ Finset.range (n + 1), y ∈ N i :=
      (Finset.eventually_all _).2 fun i _ ↦ (hN i).mem_nhds (heN i)
    filter_upwards [h1] with y hy
    rcases level_cases N y with h | ⟨m, h, -, h2⟩
    · rw [h.2]
      positivity
    · rw [h2]
      have h3 : n < m := by
        by_contra h3
        exact h (hy m (Finset.mem_range.2 (by lia)))
      exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ h3)
  have hnn (y : X) : 0 ≤ level N y := by
    rcases level_cases N y with h | ⟨m, -, -, h⟩
    · exact h.2.ge
    · rw [h]
      positivity
  refine ⟨level N, fun x hx ↦ ?_, hzero, ?_, fun W hW ↦ ?_⟩
  · have h1 : ∃ n, x ∉ N n ∧ (∀ i < n, x ∈ N i) ∧ level N x = 1 / ((n : ℝ) + 1) := by
      refine (level_cases N x).resolve_left fun h ↦ ?_
      obtain ⟨W, hW, hxW⟩ := h0 x hx
      obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.1 hW
      exact hxW (hn (hNB n (h.1 n)))
    obtain ⟨n, h1, h2, h3⟩ := h1
    have hpos : 0 < level N x := by
      rw [h3]
      positivity
    refine ⟨hpos, isolated_level hpos, ?_⟩
    have h4 : ∀ᶠ y in 𝓝 x, ∀ i ∈ Finset.range (n + 1), y ∈ N i ↔ x ∈ N i :=
      (Finset.eventually_all _).2 fun i _ ↦ eventually_mem_iff (hN i) (hNQ i) hx
    filter_upwards [h4] with y hy
    rw [h3]
    refine level_eq (fun h ↦ h1 ((hy n (Finset.mem_range.2 n.lt_succ_self)).1 h)) fun i hi ↦ ?_
    exact (hy i (Finset.mem_range.2 (by lia))).2 (h2 i hi)
  · rw [ContinuousAt, hzero, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    filter_upwards [hlt n] with y hy
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn y)]
    exact hy.trans hn
  · obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.1 hW
    refine ⟨1 / ((n : ℝ) + 1), by positivity, fun y hy ↦ hn (hNB n (mem_of_level_lt ?_))⟩
    rw [hzero, sub_zero, abs_of_nonneg (hnn y)] at hy
    exact hy

/-! ### Gluing -/

section Glue

variable (Q S : Set X) (f ψ₀ ψ₁ : X → ℝ) (u v : ℝ)

open Classical in
/-- The function `f` on `Q`, continued by `u - ψ₀` on `S` and by `v + ψ₁` on the rest. -/
noncomputable def glue (x : X) : ℝ :=
  if x ∈ Q then f x else if x ∈ S then u - ψ₀ x else v + ψ₁ x

variable {Q S f ψ₀ ψ₁ u v}

theorem glue_cases (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) (y : X) :
    (y ∈ Q ∧ glue Q S f ψ₀ ψ₁ u v y = f y) ∨
      (y ∉ Q ∧ y ∈ S ∧ glue Q S f ψ₀ ψ₁ u v y = u - ψ₀ y ∧ 0 < ψ₀ y) ∨
      (y ∉ Q ∧ y ∉ S ∧ glue Q S f ψ₀ ψ₁ u v y = v + ψ₁ y ∧ 0 < ψ₁ y) := by
  by_cases h1 : y ∈ Q
  · exact Or.inl ⟨h1, by simp [glue, h1]⟩
  by_cases h2 : y ∈ S
  · exact Or.inr (Or.inl ⟨h1, h2, by simp [glue, h1, h2], (hψ₀ y h1).1⟩)
  · exact Or.inr (Or.inr ⟨h1, h2, by simp [glue, h1, h2], (hψ₁ y h1).1⟩)

theorem isolated_glue (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) (huv : u < v)
    (hf : ∀ y ∈ Q, u ≤ f y ∧ f y ≤ v) {x : X} (hx : x ∉ Q) :
    Isolated (glue Q S f ψ₀ ψ₁ u v) x := by
  rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ x with
    h | ⟨-, h1, h2, h3⟩ | ⟨-, h1, h2, h3⟩
  · exact absurd h.1 hx
  · obtain ⟨η, hη, H⟩ := (hψ₀ x hx).2.1
    refine ⟨min η (ψ₀ x), lt_min hη h3, fun y hy ↦ ?_⟩
    have hy1 := abs_lt.1 (hy.trans_le (min_le_right _ _))
    have hy2 := hy.trans_le (min_le_left _ _)
    change _ = _
    rw [h2] at hy1 hy2 ⊢
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨h4, h5⟩ | ⟨-, h4, h5, h6⟩ | ⟨-, h4, h5, h6⟩
    · linarith [(hf y h4).1, hy1.2]
    · rw [h5] at hy2 ⊢
      have h7 : ψ₀ y = ψ₀ x := H y (by
        rw [abs_sub_comm]
        convert hy2 using 2
        ring)
      rw [h7]
    · linarith [hy1.2]
  · obtain ⟨η, hη, H⟩ := (hψ₁ x hx).2.1
    refine ⟨min η (ψ₁ x), lt_min hη h3, fun y hy ↦ ?_⟩
    have hy1 := abs_lt.1 (hy.trans_le (min_le_right _ _))
    have hy2 := hy.trans_le (min_le_left _ _)
    change _ = _
    rw [h2] at hy1 hy2 ⊢
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨h4, h5⟩ | ⟨-, h4, h5, h6⟩ | ⟨-, h4, h5, h6⟩
    · linarith [(hf y h4).2, hy1.1]
    · linarith [hy1.1]
    · rw [h5] at hy2 ⊢
      have h7 : ψ₁ y = ψ₁ x := H y (by
        convert hy2 using 2
        ring)
      rw [h7]

theorem continuousAt_glue_of_notMem (hQ : IsClosed Q) (hS : IsOpen S) (hSQ : frontier S ⊆ Q)
    (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) {x : X} (hx : x ∉ Q) :
    ContinuousAt (glue Q S f ψ₀ ψ₁ u v) x := by
  have h1 : ∀ᶠ y in 𝓝 x, glue Q S f ψ₀ ψ₁ u v y = glue Q S f ψ₀ ψ₁ u v x := by
    filter_upwards [hQ.isOpen_compl.mem_nhds hx, eventually_mem_iff hS hSQ hx, (hψ₀ x hx).2.2,
      (hψ₁ x hx).2.2] with y h1 h2 h3 h4
    have h5 : y ∉ Q := h1
    by_cases hxS : x ∈ S
    · simp [glue, h5, hx, h2.2 hxS, hxS, h3]
    · simp [glue, h5, hx, mt h2.1 hxS, hxS, h4]
  exact continuousAt_const.congr (h1.mono fun y hy ↦ hy.symm)

/-- The glued function at an end of `Q`. -/
theorem glue_at_left (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) (huv : u < v) (hf : Continuous f)
    {c : X} (hc : c ∈ Q) (hcu : f c = u) (hS : S ∈ 𝓝 c) (hend : AtEnd ψ₀ c) :
    ContinuousAt (glue Q S f ψ₀ ψ₁ u v) c ∧ ∀ W ∈ 𝓝 c,
      (∃ η > 0, ∀ w ∈ Q, |f w - f c| < η → w ∈ W) → Sep (glue Q S f ψ₀ ψ₁ u v) c W := by
  have hgc : glue Q S f ψ₀ ψ₁ u v c = u := by simp [glue, hc, hcu]
  constructor
  · rw [ContinuousAt, hgc, Metric.tendsto_nhds]
    intro ε hε
    have h1 := Metric.tendsto_nhds.1 (hf.tendsto c) ε hε
    have h2 := Metric.tendsto_nhds.1 hend.2.1 ε hε
    filter_upwards [hS, h1, h2] with y hy h1 h2
    rw [hcu] at h1
    rw [hend.1, Real.dist_eq, sub_zero] at h2
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨-, h5⟩ | ⟨-, -, h5, -⟩ | ⟨-, h4, -⟩
    · rwa [h5]
    · rwa [h5, Real.dist_eq, sub_sub_cancel_left, abs_neg]
    · exact absurd hy h4
  · rintro W hW ⟨η₁, hη₁, H₁⟩
    obtain ⟨η₂, hη₂, H₂⟩ := hend.2.2 W hW
    refine ⟨min (min η₁ η₂) (v - u), lt_min (lt_min hη₁ hη₂) (sub_pos.2 huv), fun y hy ↦ ?_⟩
    rw [hgc] at hy
    have hy1 := hy.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have hy2 := hy.trans_le ((min_le_left _ _).trans (min_le_right _ _))
    have hy3 := abs_lt.1 (hy.trans_le (min_le_right _ _))
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨h4, h5⟩ | ⟨-, -, h5, -⟩ | ⟨-, -, h5, h6⟩
    · refine H₁ y h4 ?_
      rwa [h5, ← hcu] at hy1
    · refine H₂ y ?_
      rwa [h5, sub_sub_cancel_left, abs_neg, ← sub_zero (ψ₀ y), ← hend.1] at hy2
    · linarith [hy3.2]

/-- The glued function at the other end of `Q`. -/
theorem glue_at_right (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) (huv : u < v) (hf : Continuous f)
    {c : X} (hc : c ∈ Q) (hcv : f c = v) (hS : Sᶜ ∈ 𝓝 c) (hend : AtEnd ψ₁ c) :
    ContinuousAt (glue Q S f ψ₀ ψ₁ u v) c ∧ ∀ W ∈ 𝓝 c,
      (∃ η > 0, ∀ w ∈ Q, |f w - f c| < η → w ∈ W) → Sep (glue Q S f ψ₀ ψ₁ u v) c W := by
  have hgc : glue Q S f ψ₀ ψ₁ u v c = v := by simp [glue, hc, hcv]
  constructor
  · rw [ContinuousAt, hgc, Metric.tendsto_nhds]
    intro ε hε
    have h1 := Metric.tendsto_nhds.1 (hf.tendsto c) ε hε
    have h2 := Metric.tendsto_nhds.1 hend.2.1 ε hε
    filter_upwards [hS, h1, h2] with y hy h1 h2
    rw [hcv] at h1
    rw [hend.1, Real.dist_eq, sub_zero] at h2
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨-, h5⟩ | ⟨-, h4, -⟩ | ⟨-, -, h5, -⟩
    · rwa [h5]
    · exact absurd h4 hy
    · rwa [h5, Real.dist_eq, add_sub_cancel_left]
  · rintro W hW ⟨η₁, hη₁, H₁⟩
    obtain ⟨η₂, hη₂, H₂⟩ := hend.2.2 W hW
    refine ⟨min (min η₁ η₂) (v - u), lt_min (lt_min hη₁ hη₂) (sub_pos.2 huv), fun y hy ↦ ?_⟩
    rw [hgc] at hy
    have hy1 := hy.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have hy2 := hy.trans_le ((min_le_left _ _).trans (min_le_right _ _))
    have hy3 := abs_lt.1 (hy.trans_le (min_le_right _ _))
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨h4, h5⟩ | ⟨-, -, h5, h6⟩ | ⟨-, -, h5, -⟩
    · refine H₁ y h4 ?_
      rwa [h5, ← hcv] at hy1
    · linarith [hy3.1]
    · refine H₂ y ?_
      rwa [h5, add_sub_cancel_left, ← sub_zero (ψ₁ y), ← hend.1] at hy2

/-- The glued function at a point of `Q` which is not an end. -/
theorem glue_at_between (hψ₀ : Off Q ψ₀) (hψ₁ : Off Q ψ₁) (hf : Continuous f)
    {c : X} (hQc : Q ∈ 𝓝 c) (hu : u < f c) (hv : f c < v) :
    ContinuousAt (glue Q S f ψ₀ ψ₁ u v) c ∧ ∀ W ∈ 𝓝 c,
      (∃ η > 0, ∀ w ∈ Q, |f w - f c| < η → w ∈ W) → Sep (glue Q S f ψ₀ ψ₁ u v) c W := by
  have hgc : glue Q S f ψ₀ ψ₁ u v c = f c := by simp [glue, mem_of_mem_nhds hQc]
  constructor
  · refine hf.continuousAt.congr ?_
    filter_upwards [hQc] with y hy
    simp [glue, hy]
  · rintro W hW ⟨η, hη, H⟩
    refine ⟨min η (min (f c - u) (v - f c)),
      lt_min hη (lt_min (sub_pos.2 hu) (sub_pos.2 hv)), fun y hy ↦ ?_⟩
    rw [hgc] at hy
    have hy1 := hy.trans_le (min_le_left _ _)
    have hy2 := abs_lt.1 (hy.trans_le ((min_le_right _ _).trans (min_le_left _ _)))
    have hy3 := abs_lt.1 (hy.trans_le ((min_le_right _ _).trans (min_le_right _ _)))
    rcases glue_cases (S := S) (f := f) (u := u) (v := v) hψ₀ hψ₁ y with
      ⟨h4, h5⟩ | ⟨-, -, h5, h6⟩ | ⟨-, -, h5, h6⟩
    · exact H y h4 (by rwa [h5] at hy1)
    · linarith [hy2.1]
    · linarith [hy3.2]

end Glue

/-- For every quasi-component `Q` with at least two points there is a good continuous function which
separates the points of `Q` from the complements of their neighbourhoods. -/
theorem exists_chart {X : Type*} [MetricSpace X] [LindelofSpace X] (hw : Wump X) (hr : RimFinite X)
    {x : X} (hx : (quasi x).Nontrivial) :
    ∃ h : X → ℝ, Continuous h ∧ Good h ∧ ∀ c ∈ quasi x, ∀ W ∈ 𝓝 c, Sep h c W := by
  have hpre := isPreconnected_quasi hw hr x
  obtain ⟨f', hf', hi'⟩ := exists_continuous_injOn hw hpre
  let f : X → ℝ := fun w ↦ Real.sigmoid (f' w)
  have hf : Continuous f := (continuous_subtypeVal.comp isEmbedding_sigmoid.continuous).comp hf'
  have hi : InjOn f (quasi x) := fun a ha b hb h ↦ hi' ha hb (Real.sigmoid_injective h)
  have hba : BddAbove (f '' quasi x) := ⟨1, by
    rintro _ ⟨w, -, rfl⟩
    exact (Real.sigmoid_lt_one _).le⟩
  have hbb : BddBelow (f '' quasi x) := ⟨0, by
    rintro _ ⟨w, -, rfl⟩
    exact (Real.sigmoid_pos _).le⟩
  set Q := quasi x with hQdef
  have hQc : IsClosed Q := isClosed_quasi x
  obtain ⟨a, ha, b, hb, hab⟩ := hx
  set u := sInf (f '' Q) with hu
  set v := sSup (f '' Q) with hv
  have hbound (y : X) (hy : y ∈ Q) : u ≤ f y ∧ f y ≤ v :=
    ⟨csInf_le hbb (mem_image_of_mem f hy), le_csSup hba (mem_image_of_mem f hy)⟩
  have huv : u < v := by
    rcases lt_or_gt_of_ne fun h ↦ hab (hi ha hb h) with h | h
    · exact (hbound a ha).1.trans_lt (h.trans_le (hbound b hb).2)
    · exact (hbound b hb).1.trans_lt (h.trans_le (hbound a ha).2)
  have hend (t : ℝ) : ∃ ψ : X → ℝ, Off Q ψ ∧ ∀ c ∈ Q, f c = t → AtEnd ψ c := by
    by_cases h : ∃ e ∈ Q, f e = t
    · obtain ⟨e, he, het⟩ := h
      obtain ⟨ψ, h1, h2⟩ := exists_level (Q := Q) (fun W hW ↦ by
        rw [hQdef, ← quasi_eq_of_mem he]
        exact exists_frontier_subset_quasi hr hW) fun y hy ↦ by
          refine ⟨{y}ᶜ, isOpen_compl_singleton.mem_nhds ?_, by simp⟩
          rintro rfl
          exact hy he
      exact ⟨ψ, h1, fun c hc hct ↦ hi hc he (hct.trans het.symm) ▸ h2⟩
    · exact ⟨fun _ ↦ 1, fun _ _ ↦ ⟨one_pos, ⟨1, one_pos, fun _ _ ↦ rfl⟩, .of_forall fun _ ↦ rfl⟩,
        fun c hc hct ↦ absurd ⟨c, hc, hct⟩ h⟩
  obtain ⟨ψ₀, h₀, h₀'⟩ := hend u
  obtain ⟨ψ₁, h₁, h₁'⟩ := hend v
  obtain ⟨S, hS, hSQ, hSu, hSv⟩ : ∃ S : Set X, IsOpen S ∧ frontier S ⊆ Q ∧
      (∀ c ∈ Q, f c = u → S ∈ 𝓝 c) ∧ ∀ c, f c = v → Sᶜ ∈ 𝓝 c := by
    by_cases h : ∃ e ∈ Q, f e = u
    · obtain ⟨e, he, heu⟩ := h
      obtain ⟨N, hN, heN, hNW, hNQ⟩ := exists_frontier_subset_quasi hr
        (W := {w | f w < (u + v) / 2}) ((isOpen_lt hf continuous_const).mem_nhds
          (show f e < (u + v) / 2 by rw [heu]; linarith))
      rw [quasi_eq_of_mem he] at hNQ
      refine ⟨N, hN, hNQ, fun c hc hcu ↦ ?_, fun c hcv ↦ ?_⟩
      · rw [hi hc he (hcu.trans heu.symm)]
        exact hN.mem_nhds heN
      · filter_upwards [(isOpen_lt continuous_const hf).mem_nhds
          (show (u + v) / 2 < f c by rw [hcv]; linarith)] with y hy hyN
        exact lt_asymm (show f y < (u + v) / 2 from hNW hyN) hy
    · exact ⟨∅, isOpen_empty, by simp, fun c hc hcu ↦ absurd ⟨c, hc, hcu⟩ h, fun c _ ↦ by simp⟩
  have key (c : X) (hc : c ∈ Q) : ContinuousAt (glue Q S f ψ₀ ψ₁ u v) c ∧ ∀ W ∈ 𝓝 c,
      (∃ η > 0, ∀ w ∈ Q, |f w - f c| < η → w ∈ W) → Sep (glue Q S f ψ₀ ψ₁ u v) c W := by
    rcases (hbound c hc).1.eq_or_lt with h1 | h1
    · exact glue_at_left h₀ h₁ huv hf hc h1.symm (hSu c hc h1.symm) (h₀' c hc h1.symm)
    rcases (hbound c hc).2.eq_or_lt with h2 | h2
    · exact glue_at_right h₀ h₁ huv hf hc h2 (hSv c h2) (h₁' c hc h2)
    · obtain ⟨_, ⟨a', ha', rfl⟩, h3⟩ := exists_lt_of_csInf_lt ⟨_, mem_image_of_mem f ha⟩ h1
      obtain ⟨_, ⟨b', hb', rfl⟩, h4⟩ := exists_lt_of_lt_csSup ⟨_, mem_image_of_mem f ha⟩ h2
      exact glue_at_between h₀ h₁ hf (mem_nhds_of_between hw hpre hf hi ha' hb' hc h3 h4) h1 h2
  have hsep (c : X) (hc : c ∈ Q) (W : Set X) (hW : W ∈ 𝓝 c) : Sep (glue Q S f ψ₀ ψ₁ u v) c W :=
    (key c hc).2 W hW (exists_sharp hr hpre hf hi hc hW)
  refine ⟨glue Q S f ψ₀ ψ₁ u v, continuous_iff_continuousAt.2 fun y ↦ ?_, fun y ↦ ?_, hsep⟩
  · by_cases hy : y ∈ Q
    · exact (key y hy).1
    · exact continuousAt_glue_of_notMem hQc hS hSQ h₀ h₁ hy
  · by_cases hy : y ∈ Q
    · exact Or.inr (hsep y hy)
    · exact Or.inl (isolated_glue h₀ h₁ huv hbound hy)

/-- A quasi-component with at least two points has interior points. -/
theorem nonempty_interior_quasi {X : Type*} [MetricSpace X] [LindelofSpace X] (hw : Wump X)
    (hr : RimFinite X) {x : X} (hx : (quasi x).Nontrivial) : (interior (quasi x)).Nonempty := by
  have hpre := isPreconnected_quasi hw hr x
  obtain ⟨f, hf, hi⟩ := exists_continuous_injOn hw hpre
  have key {a b : X} (ha : a ∈ quasi x) (hb : b ∈ quasi x) (h : f a < f b) :
      (interior (quasi x)).Nonempty := by
    obtain ⟨t, h1, h2⟩ := exists_between h
    obtain ⟨c, hc, rfl⟩ := hpre.intermediate_value ha hb hf.continuousOn ⟨h1.le, h2.le⟩
    exact ⟨c, mem_interior_iff_mem_nhds.2 (mem_nhds_of_between hw hpre hf hi ha hb hc h1 h2)⟩
  obtain ⟨a, ha, b, hb, hab⟩ := hx
  rcases lt_or_gt_of_ne fun h ↦ hab (hi ha hb h) with h | h
  · exact key ha hb h
  · exact key hb ha h

end TopologyByExample.OpenProblems.Resolved.RimCompactLine
