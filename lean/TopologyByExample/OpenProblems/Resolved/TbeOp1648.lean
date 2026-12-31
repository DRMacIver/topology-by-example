/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Theorems.SuslinTreeCompletion
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma

/-!
# A separable Suslinian continuum which is not hereditarily separable

TBE-OP-1648 asks whether every separable Suslinian continuum is hereditarily separable. If there
is a Souslin tree, then the answer is no.

The completion `S` of the lexicographically ordered nodes of a Souslin tree is a compact, densely
ordered, nonseparable line with the countable chain condition and a dense set `D` of size at most
`ℵ₁`. Choose sequences `a d` for `d ∈ D` with `n * (a e n - a d n) → ∞` whenever `d < e`, and use
them as moving thresholds along a ray which oscillates between the two ends. The limit points of
the ray are cuts of `D`, so the ray has a compactification with remainder `S`. A subcontinuum
which meets the ray contains an interval of the ray, and a nondegenerate subcontinuum of the
remainder contains an interval of `S`; hence the compactification is Suslinian.

The example is Example 3 of D. Daniel, J. Nikiel, L. B. Treybig, H. M. Tuncali and
E. D. Tymchatyn, *On Suslinian continua*, Canad. Math. Bull. 48 (2005), 195–202.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1648

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample TopologyByExample.SuslinLine
open TopologyByExample.OpenProblems.Opit2Ch57To70
open scoped unitInterval NNReal

/-! ### A strongly increasing family of sequences -/

/-- `v` runs ahead of `u` by much more than `1 / n`. -/
private def Ahead (u v : ℕ → ℝ) : Prop :=
  Tendsto (fun n : ℕ => (n : ℝ) * (v n - u n)) atTop atTop

private theorem ahead_zero_one : Ahead (fun _ => 0) (fun _ => 1) := by
  unfold Ahead
  simpa using tendsto_natCast_atTop_atTop

private theorem step {S : Type} [LinearOrder S] [BoundedOrder S] (d : S) (C : Set S)
    (hC : C.Countable) (hbot : ⊥ ∈ C) (htop : ⊤ ∈ C) (hd : d ∉ C) (A : S → ℕ → ℝ)
    (hA : ∀ x ∈ C, ∀ n, A x n ∈ Icc (0 : ℝ) 1)
    (hAA : ∀ x ∈ C, ∀ y ∈ C, x < y → Ahead (A x) (A y)) :
    ∃ b : ℕ → ℝ, (∀ n, b n ∈ Icc (0 : ℝ) 1) ∧
      ∀ x ∈ C, (x < d → Ahead (A x) b) ∧ (d < x → Ahead b (A x)) := by
  classical
  obtain ⟨c, hc⟩ := hC.exists_eq_range ⟨⊥, hbot⟩
  let F (k : ℕ) : Finset S := insert ⊥ (insert ⊤ ((Finset.range (k + 1)).image c))
  have hF (k : ℕ) : ∀ x ∈ F k, x ∈ C := by
    intro x hx
    simp only [F, Finset.mem_insert, Finset.mem_image] at hx
    rcases hx with rfl | rfl | ⟨i, -, rfl⟩
    · exact hbot
    · exact htop
    · rw [hc]; exact mem_range_self i
  have hbd : ⊥ < d := bot_lt_iff_ne_bot.mpr fun h => hd (h ▸ hbot)
  have hdt : d < ⊤ := lt_top_iff_ne_top.mpr fun h => hd (h ▸ htop)
  let L (k : ℕ) : Finset S := (F k).filter (· < d)
  let U (k : ℕ) : Finset S := (F k).filter (d < ·)
  have hL (k : ℕ) : (L k).Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨Finset.mem_insert_self _ _, hbd⟩⟩
  have hU (k : ℕ) : (U k).Nonempty :=
    ⟨⊤, Finset.mem_filter.mpr
      ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), hdt⟩⟩
  have hN (k : ℕ) : ∃ N : ℕ, ∀ n ≥ N, ∀ x ∈ F k, ∀ y ∈ F k, x < y →
      2 * (k : ℝ) ≤ (n : ℝ) * (A y n - A x n) := by
    have h : ∀ᶠ n : ℕ in atTop, ∀ x ∈ F k, ∀ y ∈ F k, x < y →
        2 * (k : ℝ) ≤ (n : ℝ) * (A y n - A x n) := by
      rw [eventually_all_finset]
      intro x hx
      rw [eventually_all_finset]
      intro y hy
      by_cases hxy : x < y
      · exact ((hAA x (hF k x hx) y (hF k y hy) hxy).eventually_ge_atTop _).mono
          fun n hn _ => hn
      · exact Eventually.of_forall fun n h => absurd h hxy
    exact eventually_atTop.mp h
  choose N hN using hN
  let κ (n : ℕ) : ℕ := Nat.findGreatest (fun k => N k ≤ n) n
  let lo (n : ℕ) : ℝ := (L (κ n)).sup' (hL _) fun x => A x n
  let hi (n : ℕ) : ℝ := (U (κ n)).inf' (hU _) fun x => A x n
  have hlo (n : ℕ) : ∃ x ∈ L (κ n), lo n = A x n := Finset.exists_mem_eq_sup' (hL _) _
  have hhi (n : ℕ) : ∃ y ∈ U (κ n), hi n = A y n := Finset.exists_mem_eq_inf' (hU _) _
  refine ⟨fun n => (lo n + hi n) / 2, fun n => ?_, fun x hx => ?_⟩
  · obtain ⟨x, hx, hxe⟩ := hlo n
    obtain ⟨y, hy, hye⟩ := hhi n
    have h1 := hA x (hF _ x (Finset.mem_filter.mp hx).1) n
    have h2 := hA y (hF _ y (Finset.mem_filter.mp hy).1) n
    simp only [hxe, hye, mem_Icc] at h1 h2 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  · rw [hc] at hx
    obtain ⟨j, rfl⟩ := hx
    have key (M : ℝ) : ∀ᶠ n : ℕ in atTop, c j ∈ F (κ n) ∧ M ≤ (κ n : ℝ) ∧
        ∀ x ∈ L (κ n), ∀ y ∈ U (κ n), 2 * (κ n : ℝ) ≤ (n : ℝ) * (A y n - A x n) := by
      obtain ⟨m, hm⟩ := exists_nat_ge M
      set k0 := max j m with hk0
      refine eventually_atTop.mpr ⟨max (N k0) k0, fun n hn => ?_⟩
      have h1 : N k0 ≤ n := (le_max_left _ _).trans hn
      have h2 : k0 ≤ n := (le_max_right _ _).trans hn
      have h3 : k0 ≤ κ n := Nat.le_findGreatest h2 h1
      have h4 : N (κ n) ≤ n := Nat.findGreatest_spec (P := fun k => N k ≤ n) h2 h1
      refine ⟨?_, ?_, ?_⟩
      · refine Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
          (Finset.mem_image_of_mem c (Finset.mem_range.mpr ?_)))
        omega
      · exact hm.trans (by exact_mod_cast (le_max_right j m).trans h3)
      · intro x hx y hy
        obtain ⟨hx1, hx2⟩ := Finset.mem_filter.mp hx
        obtain ⟨hy1, hy2⟩ := Finset.mem_filter.mp hy
        exact hN _ n h4 x hx1 y hy1 (hx2.trans hy2)
    constructor
    · intro hjd
      refine tendsto_atTop.mpr fun M => (key M).mono fun n ⟨hj, hM, hgap⟩ => ?_
      obtain ⟨x, hx, hxe⟩ := hlo n
      obtain ⟨y, hy, hye⟩ := hhi n
      have h1 : A (c j) n ≤ lo n :=
        Finset.le_sup' (fun x => A x n) (Finset.mem_filter.mpr ⟨hj, hjd⟩)
      have h2 := hgap x hx y hy
      rw [← hxe, ← hye] at h2
      have h3 : (hi n - lo n) / 2 ≤ (lo n + hi n) / 2 - A (c j) n := by linarith
      have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := ℝ) n)
      linarith
    · intro hdj
      refine tendsto_atTop.mpr fun M => (key M).mono fun n ⟨hj, hM, hgap⟩ => ?_
      obtain ⟨x, hx, hxe⟩ := hlo n
      obtain ⟨y, hy, hye⟩ := hhi n
      have h1 : hi n ≤ A (c j) n :=
        Finset.inf'_le (fun x => A x n) (Finset.mem_filter.mpr ⟨hj, hdj⟩)
      have h2 := hgap x hx y hy
      rw [← hxe, ← hye] at h2
      have h3 : (hi n - lo n) / 2 ≤ A (c j) n - (lo n + hi n) / 2 := by linarith
      have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := ℝ) n)
      linarith

private theorem exists_family {S : Type} [LinearOrder S] [BoundedOrder S] (D : Set S)
    (hD : #D ≤ ℵ₁) (hbot : ⊥ ∉ D) (htop : ⊤ ∉ D) (hbt : (⊥ : S) ≠ ⊤) :
    ∃ a : D → ℕ → ℝ, (∀ d n, a d n ∈ Icc (0 : ℝ) 1) ∧
      ∀ d e : D, (d : S) < e → Ahead (a d) (a e) := by
  classical
  obtain ⟨r, hr, hord⟩ := Cardinal.exists_ord_eq D
  have hcount (d : D) : {c : D | r c d}.Countable := by
    have h : #{c : D // r c d} < #D := Cardinal.card_typein_lt (r := r) d hord
    exact Cardinal.le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (h.trans_le hD))
  let Fits (d : D) (prev : ∀ c, r c d → ℕ → ℝ) (b : ℕ → ℝ) : Prop :=
    (∀ n, b n ∈ Icc (0 : ℝ) 1) ∧ Ahead (fun _ => 0) b ∧ Ahead b (fun _ => 1) ∧
      ∀ c (h : r c d), ((c : S) < d → Ahead (prev c h) b) ∧ ((d : S) < c → Ahead b (prev c h))
  let F : ∀ d, (∀ c, r c d → ℕ → ℝ) → ℕ → ℝ := fun d prev =>
    if h : ∃ b, Fits d prev b then h.choose else 0
  have hwf : WellFounded r := hr.wf
  let a : D → ℕ → ℝ := hwf.fix F
  have ha (d : D) : Fits d (fun c _ => a c) (a d) := by
    induction d using hwf.induction with
    | _ d ih =>
      have hex : ∃ b, Fits d (fun c _ => a c) b := by
        let C : Set S := insert ⊥ (insert ⊤ (Subtype.val '' {c : D | r c d}))
        let A : S → ℕ → ℝ := fun x =>
          if x = ⊥ then fun _ => 0 else if x = ⊤ then fun _ => 1 else
            if h : x ∈ D then a ⟨x, h⟩ else 0
        have hAb : A ⊥ = fun _ => 0 := ite_eq_left rfl
        have hAt : A ⊤ = fun _ => 1 := by simp [A, hbt.symm]
        have hAD (c : D) : A c = a c := by
          have h1 : (c : S) ≠ ⊥ := fun h => hbot (h ▸ c.property)
          have h2 : (c : S) ≠ ⊤ := fun h => htop (h ▸ c.property)
          simp [A, h1, h2, c.property]
        have hmem : ∀ x ∈ C, x = ⊥ ∨ x = ⊤ ∨ ∃ c : D, r c d ∧ (c : S) = x := by
          intro x hx
          rcases hx with h | h | ⟨c, hc, h⟩
          · exact Or.inl h
          · exact Or.inr (Or.inl h)
          · exact Or.inr (Or.inr ⟨c, hc, h⟩)
        have hdC : (d : S) ∉ C := by
          intro h
          rcases hmem _ h with h | h | ⟨c, hc, h⟩
          · exact hbot (h ▸ d.property)
          · exact htop (h ▸ d.property)
          · obtain rfl := Subtype.ext h
            exact irrefl_of r c hc
        have h1 : ∀ x ∈ C, ∀ n, A x n ∈ Icc (0 : ℝ) 1 := by
          intro x hx n
          rcases hmem x hx with rfl | rfl | ⟨c, hc, rfl⟩
          · simp [hAb]
          · simp [hAt]
          · rw [hAD]; exact (ih c hc).1 n
        have h2 : ∀ x ∈ C, ∀ y ∈ C, x < y → Ahead (A x) (A y) := by
          intro x hx y hy hxy
          rcases hmem x hx with rfl | rfl | ⟨c, hc, rfl⟩
          · rcases hmem y hy with rfl | rfl | ⟨e, he, rfl⟩
            · exact absurd hxy (lt_irrefl _)
            · rw [hAb, hAt]; exact ahead_zero_one
            · rw [hAb, hAD]; exact (ih e he).2.1
          · exact absurd hxy not_top_lt
          · rcases hmem y hy with rfl | rfl | ⟨e, he, rfl⟩
            · exact absurd hxy not_lt_bot
            · rw [hAt, hAD]; exact (ih c hc).2.2.1
            · rw [hAD, hAD]
              rcases trichotomous_of r c e with h | h | h
              · exact ((ih e he).2.2.2 c h).1 hxy
              · exact absurd hxy (h ▸ lt_irrefl _)
              · exact ((ih c hc).2.2.2 e h).2 hxy
        obtain ⟨b, hb, hbx⟩ := step (d : S) C
          ((((hcount d).image _).insert _).insert _) (mem_insert _ _)
          (mem_insert_of_mem _ (mem_insert _ _)) hdC A h1 h2
        have hbC : (⊥ : S) ∈ C := mem_insert _ _
        have htC : (⊤ : S) ∈ C := mem_insert_of_mem _ (mem_insert _ _)
        refine ⟨b, hb, ?_, ?_, fun c hc => ?_⟩
        · rw [← hAb]
          exact (hbx _ hbC).1 (bot_lt_iff_ne_bot.mpr fun h => hbot (h ▸ d.property))
        · rw [← hAt]
          exact (hbx _ htC).2 (lt_top_iff_ne_top.mpr fun h => htop (h ▸ d.property))
        · have hcC : (c : S) ∈ C :=
            mem_insert_of_mem _ (mem_insert_of_mem _ (mem_image_of_mem _ hc))
          have h := hbx _ hcC
          rwa [hAD] at h
      have he : a d = hex.choose := by
        have h : a d = F d (fun c _ => a c) := hwf.fix_eq F d
        rw [h]
        exact dite_eq_left hex
      rw [he]
      exact hex.choose_spec
  refine ⟨a, fun d => (ha d).1, fun d e hde => ?_⟩
  rcases trichotomous_of r d e with h | h | h
  · exact ((ha e).2.2.2 d h).1 hde
  · exact absurd hde (h ▸ lt_irrefl _)
  · exact ((ha d).2.2.2 e h).2 hde

/-! ### Piecewise linear interpolation -/

/-- The piecewise linear function through the values of `f` at the natural numbers. -/
private noncomputable def interp (f : ℕ → ℝ) (t : ℝ) : ℝ :=
  ∑ᶠ n : ℕ, f n * max 0 (1 - |t - n|)

private theorem continuous_interp (f : ℕ → ℝ) : Continuous (interp f) := by
  refine continuous_finsum (fun n => by fun_prop) fun x => ?_
  refine ⟨Ioo (x - 1) (x + 1), Ioo_mem_nhds (by linarith) (by linarith), ?_⟩
  refine (finite_Iic ⌈x + 2⌉₊).subset fun n ⟨t, ht, hx⟩ => ?_
  have h1 : |t - n| < 1 := by
    by_contra h
    exact ht (by simp [max_eq_left (by linarith : 1 - |t - n| ≤ 0)])
  have h2 : (n : ℝ) ≤ x + 2 := by linarith [(abs_lt.mp h1).1, hx.2]
  exact_mod_cast h2.trans (Nat.le_ceil _)

private theorem interp_eq (f : ℕ → ℝ) (n : ℕ) {t : ℝ} (h1 : n ≤ t) (h2 : t ≤ n + 1) :
    interp f t = f n * (n + 1 - t) + f (n + 1) * (t - n) := by
  have hs : Function.support (fun m : ℕ => f m * max 0 (1 - |t - m|)) ⊆
      ({n, n + 1} : Finset ℕ) := by
    intro m hm
    by_contra h
    simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff, mem_singleton_iff,
      not_or] at h
    have h3 : 1 ≤ |t - m| := by
      rcases (by omega : m + 1 ≤ n ∨ n + 2 ≤ m) with h4 | h4
      · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast h4
        exact le_abs.mpr (Or.inl (by linarith))
      · have : (n : ℝ) + 2 ≤ m := by exact_mod_cast h4
        exact le_abs.mpr (Or.inr (by linarith))
    exact hm (by simp [max_eq_left (by linarith : 1 - |t - m| ≤ 0)])
  have e1 : max 0 (1 - |t - n|) = n + 1 - t := by
    rw [abs_of_nonneg (by linarith), max_eq_right (by linarith)]
    ring
  have e2 : max 0 (1 - |t - (n + 1 : ℕ)|) = t - n := by
    push_cast
    rw [abs_of_nonpos (by linarith), max_eq_right (by linarith)]
    ring
  rw [interp, finsum_eq_sum_of_support_subset _ hs, Finset.sum_pair (by omega), e1, e2]

private theorem interp_mem (f : ℕ → ℝ) (hf : ∀ n, f n ∈ Icc (0 : ℝ) 1) {t : ℝ} (ht : 0 ≤ t) :
    interp f t ∈ Icc (0 : ℝ) 1 := by
  have h1 := Nat.floor_le ht
  have h2 := (Nat.lt_floor_add_one t).le
  rw [interp_eq f _ h1 h2]
  have h := convex_Icc (0 : ℝ) 1 (hf ⌊t⌋₊) (hf (⌊t⌋₊ + 1))
    (sub_nonneg.mpr h2) (sub_nonneg.mpr h1) (by ring)
  simpa only [smul_eq_mul, mul_comm] using h

private theorem interp_gap {f g : ℕ → ℝ} (h : Ahead f g) :
    ∃ M : ℝ, ∀ t ≥ M, 2 ≤ t * (interp g t - interp f t) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Tendsto.eventually_ge_atTop h 4)
  refine ⟨N + 2, fun t ht => ?_⟩
  have ht0 : 0 ≤ t := le_trans (by positivity) ht
  set n := ⌊t⌋₊ with hn
  have h1 : (n : ℝ) ≤ t := Nat.floor_le ht0
  have h2 : t ≤ n + 1 := (Nat.lt_floor_add_one t).le
  have hNn : N + 1 ≤ n := by
    apply Nat.le_floor
    push_cast
    linarith
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have key (m : ℕ) (hm : N ≤ m) (hm' : m ≤ n + 1) : 4 / ((n : ℝ) + 1) ≤ g m - f m := by
    have h3 := hN m hm
    have h4 : (m : ℝ) ≤ n + 1 := by exact_mod_cast hm'
    rw [div_le_iff₀ (by positivity)]
    have h5 : 0 ≤ g m - f m := by
      by_contra h6
      have : (m : ℝ) * (g m - f m) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by positivity) (le_of_not_ge h6)
      linarith
    nlinarith [mul_le_mul_of_nonneg_right h4 h5]
  have k1 := key n (by omega) (by omega)
  have k2 := key (n + 1) (by omega) le_rfl
  have h3 : 4 / ((n : ℝ) + 1) ≤ interp g t - interp f t := by
    rw [interp_eq f n h1 h2, interp_eq g n h1 h2]
    nlinarith [mul_le_mul_of_nonneg_right k1 (sub_nonneg.mpr h2),
      mul_le_mul_of_nonneg_right k2 (sub_nonneg.mpr h1)]
  have h4 : 2 ≤ t * (4 / ((n : ℝ) + 1)) := by
    rw [mul_div_assoc', le_div_iff₀ (by positivity)]
    linarith
  exact h4.trans (mul_le_mul_of_nonneg_left h3 ht0)

/-! ### The compactification of the ray -/

/-- The oscillation between the two ends. -/
private noncomputable def osc (t : ℝ) : ℝ := (1 - Real.cos (Real.pi * t)) / 2

section Path

variable {S : Type} {D : Set S} (a : D → ℕ → ℝ)

/-- The coordinate of the ray which compares the oscillation with the threshold `a d`. -/
private noncomputable def height (d : D) (t : ℝ≥0) : I :=
  projIcc 0 1 zero_le_one (t * (osc t - interp (a d) t))

private theorem mem_unit (t : ℝ≥0) : (1 + (t : ℝ))⁻¹ ∈ I :=
  ⟨by positivity, inv_le_one_of_one_le₀ (le_add_of_nonneg_right t.coe_nonneg)⟩

/-- The ray. Its first coordinate tends to zero. -/
private noncomputable def path (t : ℝ≥0) : I × (D → I) :=
  (⟨(1 + (t : ℝ))⁻¹, mem_unit t⟩, fun d => height a d t)

private theorem continuous_path : Continuous (path a) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_pi fun d => ?_)
  · exact (continuous_const.add NNReal.continuous_coe).inv₀ fun t =>
      (add_pos_of_pos_of_nonneg one_pos t.coe_nonneg).ne'
  · have hi : Continuous fun t : ℝ≥0 => interp (a d) t :=
      (continuous_interp _).comp NNReal.continuous_coe
    have ho : Continuous osc := by
      unfold osc
      fun_prop
    exact continuous_projIcc.comp (NNReal.continuous_coe.mul
      ((ho.comp NNReal.continuous_coe).sub hi))

private theorem path_inv (t : ℝ≥0) : ((path a t).1 : ℝ)⁻¹ - 1 = t := by
  simp [path]

private theorem path_ne (t : ℝ≥0) : ((path a t).1 : ℝ) ≠ 0 :=
  inv_ne_zero (add_pos_of_pos_of_nonneg one_pos t.coe_nonneg).ne'

private theorem eq_path (p : I × (D → I)) (hp : p ∈ closure (range (path a)))
    (h0 : (p.1 : ℝ) ≠ 0) : path a ((p.1 : ℝ)⁻¹ - 1).toNNReal = p := by
  have hγ := continuous_path a
  have hinv := path_inv a
  let γ := path a
  let g (q : I × (D → I)) : I × (D → I) := γ ((q.1 : ℝ)⁻¹ - 1).toNNReal
  have hg : ContinuousAt g p := by
    have h1 : ContinuousAt (fun q : I × (D → I) => (q.1 : ℝ)) p :=
      (continuous_subtypeVal.comp continuous_fst).continuousAt
    exact hγ.continuousAt.comp (continuous_real_toNNReal.continuousAt.comp
      ((h1.inv₀ h0).sub continuousAt_const))
  have : (𝓝[range γ] p).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hp
  have h2 : g =ᶠ[𝓝[range γ] p] id := by
    refine eventually_nhdsWithin_of_forall ?_
    rintro _ ⟨t, rfl⟩
    change path a (((path a t).1 : ℝ)⁻¹ - 1).toNNReal = path a t
    rw [hinv, Real.toNNReal_coe]
  exact tendsto_nhds_unique_of_eventuallyEq (hg.mono_left nhdsWithin_le_nhds)
    (tendsto_id.mono_left nhdsWithin_le_nhds) h2

private theorem continuous_fst_coe : Continuous fun q : I × (D → I) => (q.1 : ℝ) :=
  continuous_subtypeVal.comp continuous_fst

private theorem continuous_snd_coe (d : D) : Continuous fun q : I × (D → I) => (q.2 d : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply d).comp continuous_snd)

/-- The limit points of the ray. -/
private def rem : Set (I × (D → I)) := {p | p ∈ closure (range (path a)) ∧ (p.1 : ℝ) = 0}

private theorem isClosed_rem : IsClosed (rem a) :=
  isClosed_closure.inter (isClosed_eq continuous_fst_coe continuous_const)

end Path

section Cut

variable {S : Type} [CompleteLinearOrder S] {D : Set S} (a : D → ℕ → ℝ)

/-- The cut of `D` determined by a point of the cube. -/
private noncomputable def cutPoint (p : I × (D → I)) : S :=
  sSup {x | ∃ d : D, (d : S) = x ∧ 0 < (p.2 d : ℝ)}

private theorem eq_one_of_pos (haa : ∀ d e : D, (d : S) < e → Ahead (a d) (a e))
    (p : I × (D → I)) (hp : p ∈ rem a) (d e : D) (hde : (d : S) < e)
    (he : 0 < (p.2 e : ℝ)) : (p.2 d : ℝ) = 1 := by
  obtain ⟨hp, h0⟩ := hp
  have h1st : Continuous fun q : I × (D → I) => (q.1 : ℝ) := continuous_fst_coe
  have h2nd : ∀ d : D, Continuous fun q : I × (D → I) => (q.2 d : ℝ) := continuous_snd_coe
  let γ := path a
  obtain ⟨M, hM⟩ := interp_gap (haa d e hde)
  refine le_antisymm (unitInterval.le_one (p.2 d)) (le_of_not_gt fun hd => ?_)
  have hpos : (0 : ℝ) < (1 + max M 0)⁻¹ :=
    inv_pos.mpr (add_pos_of_pos_of_nonneg one_pos (le_max_right _ _))
  let W : Set (I × (D → I)) :=
    {q | (q.1 : ℝ) < (1 + max M 0)⁻¹ ∧ 0 < (q.2 e : ℝ) ∧ (q.2 d : ℝ) < 1}
  have hW : IsOpen W :=
    (isOpen_lt h1st continuous_const).inter
      ((isOpen_lt continuous_const (h2nd e)).inter (isOpen_lt (h2nd d) continuous_const))
  have hpW : p ∈ W := ⟨by rw [h0]; exact hpos, he, hd⟩
  obtain ⟨_, ⟨h1, h2, h3⟩, t, rfl⟩ := mem_closure_iff.mp hp W hW hpW
  have ht : max M 0 < t := by
    have h4 := (inv_lt_inv₀ (add_pos_of_pos_of_nonneg one_pos t.coe_nonneg)
      (add_pos_of_pos_of_nonneg one_pos (le_max_right M 0))).mp h1
    exact lt_of_add_lt_add_left h4
  have h5 := hM t ((le_max_left _ _).trans ht.le)
  have h6 : 0 < (t : ℝ) * (osc t - interp (a e) t) := by
    by_contra h
    have h7 : height a e t = 0 := projIcc_of_le_left _ (le_of_not_gt h)
    simp [path, h7] at h2
  have h8 : height a d t = 1 := projIcc_of_right_le _ (by nlinarith)
  simp [path, h8] at h3

private theorem lt_cutPoint (p : I × (D → I)) (u : S) :
    u < cutPoint p ↔ ∃ d : D, u < d ∧ 0 < (p.2 d : ℝ) := by
  simp only [cutPoint, lt_sSup_iff, mem_ofPred_eq]
  constructor
  · rintro ⟨_, ⟨d, rfl, hd⟩, hu⟩
    exact ⟨d, hu, hd⟩
  · rintro ⟨d, hu, hd⟩
    exact ⟨d, ⟨d, rfl, hd⟩, hu⟩

private theorem le_cutPoint (p : I × (D → I)) (d : D) (hd : 0 < (p.2 d : ℝ)) :
    (d : S) ≤ cutPoint p :=
  le_sSup ⟨d, rfl, hd⟩

private theorem cutPoint_le (haa : ∀ d e : D, (d : S) < e → Ahead (a d) (a e))
    (p : I × (D → I)) (hp : p ∈ rem a) (d : D) (hd : (p.2 d : ℝ) < 1) : cutPoint p ≤ d := by
  refine sSup_le ?_
  rintro _ ⟨e, rfl, he⟩
  by_contra h
  exact hd.ne (eq_one_of_pos a haa p hp d e (lt_of_not_ge h) he)

variable [TopologicalSpace S] [OrderTopology S] [DenselyOrdered S]

private theorem continuous_cutPoint (haa : ∀ d e : D, (d : S) < e → Ahead (a d) (a e))
    (hD : Dense D) : Continuous fun p : rem a => cutPoint p.val := by
  let R := rem a
  let Q (p : I × (D → I)) : S := cutPoint p
  have hltQ : ∀ (p : I × (D → I)) (u : S), u < Q p ↔ ∃ d : D, u < d ∧ 0 < (p.2 d : ℝ) :=
    lt_cutPoint
  have hleQ : ∀ (p : I × (D → I)) (d : D), 0 < (p.2 d : ℝ) → (d : S) ≤ Q p := le_cutPoint
  have hQle : ∀ p ∈ R, ∀ d : D, (p.2 d : ℝ) < 1 → Q p ≤ d := cutPoint_le a haa
  have h2nd : ∀ d : D, Continuous fun q : I × (D → I) => (q.2 d : ℝ) := continuous_snd_coe
  have hQlt : ∀ p ∈ R, ∀ u : S, Q p < u ↔ ∃ d : D, (d : S) < u ∧ (p.2 d : ℝ) < 1 := by
    intro p hp u
    constructor
    · intro h
      obtain ⟨d, hdD, hd1, hd2⟩ := hD.exists_between h
      refine ⟨⟨d, hdD⟩, hd2, ?_⟩
      have h0 : ¬ 0 < (p.2 ⟨d, hdD⟩ : ℝ) := fun h3 => (hleQ p ⟨d, hdD⟩ h3).not_gt hd1
      exact (le_of_not_gt h0).trans_lt one_pos
    · rintro ⟨d, hdu, hd⟩
      exact (hQle p hp d hd).trans_lt hdu
  have hz (d : D) : Continuous fun p : R => (p.val.2 d : ℝ) :=
    (h2nd d).comp continuous_subtypeVal
  change Continuous fun p : R => Q p.val
  refine OrderTopology.continuous_iff.mpr fun u => ⟨?_, ?_⟩
  · have h : (fun p : R => Q p.val) ⁻¹' Ioi u =
        ⋃ d : D, ⋃ _ : u < (d : S), {p : R | 0 < (p.val.2 d : ℝ)} := by
      ext p
      simp [hltQ]
    rw [h]
    exact isOpen_iUnion fun d => isOpen_iUnion fun _ => isOpen_lt continuous_const (hz d)
  · have h : (fun p : R => Q p.val) ⁻¹' Iio u =
        ⋃ d : D, ⋃ _ : (d : S) < u, {p : R | (p.val.2 d : ℝ) < 1} := by
      ext p
      simp only [mem_preimage, mem_Iio, hQlt p.val p.property, mem_iUnion, mem_ofPred_eq,
        exists_prop]
    rw [h]
    exact isOpen_iUnion fun d => isOpen_iUnion fun _ => isOpen_lt (hz d) continuous_const

private theorem exists_cutPoint_eq [Nontrivial S] (ha : ∀ d n, a d n ∈ Icc (0 : ℝ) 1)
    (haa : ∀ d e : D, (d : S) < e → Ahead (a d) (a e)) (hD : Dense D) (x : S) :
    ∃ p ∈ rem a, cutPoint p = x := by
  let γ := path a
  let K : Set (I × (D → I)) := closure (range γ)
  let R := rem a
  let Q (p : I × (D → I)) : S := cutPoint p
  have hR : IsClosed R := isClosed_rem a
  have hQc : Continuous fun p : R => Q p.val := continuous_cutPoint a haa hD
  have hleQ : ∀ (p : I × (D → I)) (d : D), 0 < (p.2 d : ℝ) → (d : S) ≤ Q p := le_cutPoint
  have hQle : ∀ p ∈ R, ∀ d : D, (p.2 d : ℝ) < 1 → Q p ≤ d := cutPoint_le a haa
  have h1st : Continuous fun q : I × (D → I) => (q.1 : ℝ) := continuous_fst_coe
  have h2nd : ∀ d : D, Continuous fun q : I × (D → I) => (q.2 d : ℝ) := continuous_snd_coe
  revert x
  have : CompactSpace R := isCompact_iff_compactSpace.mp hR.isCompact
  have hd : Dense (range fun p : R => Q p.val) := by
    refine dense_iff_inter_open.mpr fun W hW hne => ?_
    obtain ⟨l, r, hlr, hsub⟩ := hW.exists_Ioo_subset hne
    obtain ⟨d, hdD, hld, hdr⟩ := hD.exists_between hlr
    obtain ⟨e, heD, hde, her⟩ := hD.exists_between hdr
    obtain ⟨M, hM⟩ := interp_gap (haa ⟨d, hdD⟩ ⟨e, heD⟩ hde)
    let E (n : ℕ) : Set (I × (D → I)) :=
      K ∩ {p | (p.2 ⟨d, hdD⟩ : ℝ) = 1} ∩ {p | (p.2 ⟨e, heD⟩ : ℝ) = 0} ∩
        {p | (p.1 : ℝ) ≤ ((1 : ℝ) + n)⁻¹}
    have hEc (n : ℕ) : IsClosed (E n) :=
      ((isClosed_closure.inter (isClosed_eq (by fun_prop) continuous_const)).inter
        (isClosed_eq (by fun_prop) continuous_const)).inter
        (isClosed_le (by fun_prop) continuous_const)
    have hEne (n : ℕ) : (E n).Nonempty := by
      obtain ⟨m, hm⟩ := exists_nat_ge (max M n)
      set f := interp (a ⟨d, hdD⟩) with hf
      set g := interp (a ⟨e, heD⟩) with hg
      have hc : Continuous fun t : ℝ => osc t - (f t + g t) / 2 := by
        unfold osc
        have h1 : Continuous f := continuous_interp _
        have h2 : Continuous g := continuous_interp _
        fun_prop
      have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      have hmid (t : ℝ) (ht : 0 ≤ t) : (f t + g t) / 2 ∈ Icc (0 : ℝ) 1 := by
        have h1 := interp_mem (a ⟨d, hdD⟩) (ha _) ht
        have h2 := interp_mem (a ⟨e, heD⟩) (ha _) ht
        exact ⟨by linarith [h1.1, h2.1], by linarith [h1.2, h2.2]⟩
      have o1 : osc (2 * m) = 0 := by
        have : Real.cos (Real.pi * (2 * m)) = 1 := by
          rw [← Real.cos_nat_mul_two_pi m]
          congr 1
          ring
        simp [osc, this]
      have o2 : osc (2 * m + 1) = 1 := by
        have : Real.cos (Real.pi * (2 * m + 1)) = -1 := by
          rw [show Real.pi * (2 * (m : ℝ) + 1) = m * (2 * Real.pi) + Real.pi by ring,
            Real.cos_add_pi, Real.cos_nat_mul_two_pi]
        simp only [osc, this]
        norm_num
      obtain ⟨t, ht, ht0⟩ := intermediate_value_Icc (by linarith : (2 * m : ℝ) ≤ 2 * m + 1)
        hc.continuousOn (show (0 : ℝ) ∈ Icc _ _ by
          have h1 := hmid (2 * m) (by positivity)
          have h2 := hmid (2 * m + 1) (by positivity)
          rw [o1, o2]
          exact ⟨by linarith [h1.1], by linarith [h2.2]⟩)
      have htm : (m : ℝ) ≤ t := by linarith [ht.1]
      lift t to ℝ≥0 using hm0.trans htm
      have h5 := hM t (((le_max_left _ _).trans hm).trans htm)
      have h6 : osc t = (f t + g t) / 2 := sub_eq_zero.mp ht0
      refine ⟨γ t, ⟨⟨subset_closure (mem_range_self t), ?_⟩, ?_⟩, ?_⟩
      · have : height a ⟨d, hdD⟩ t = 1 := projIcc_of_right_le _ (by
          rw [← hf, h6]
          linarith)
        simp [γ, path, this]
      · have : height a ⟨e, heD⟩ t = 0 := projIcc_of_le_left _ (by
          rw [← hg, h6]
          linarith)
        simp [γ, path, this]
      · have hnt : (n : ℝ) ≤ t := ((le_max_right _ _).trans hm).trans htm
        change (1 + (t : ℝ))⁻¹ ≤ ((1 : ℝ) + n)⁻¹
        exact inv_anti₀ (by positivity) (by linarith)
    have hEm (n : ℕ) : E (n + 1) ⊆ E n := by
      refine fun p hp => ⟨hp.1, le_trans (α := ℝ) hp.2 ?_⟩
      exact inv_anti₀ (by positivity) (by push_cast; linarith)
    obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed E hEm
      hEne (hEc 0).isCompact hEc
    rw [mem_iInter] at hp
    have hp0 : (p.1 : ℝ) = 0 := by
      refine le_antisymm ?_ (unitInterval.nonneg p.1)
      refine le_of_forall_pos_le_add fun ε hε => ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      rw [one_div, add_comm] at hn
      rw [zero_add]
      exact (hp n).2.trans hn.le
    have hpR : p ∈ R := ⟨(hp 0).1.1.1, hp0⟩
    have h1 : (p.2 ⟨d, hdD⟩ : ℝ) = 1 := (hp 0).1.1.2
    have h2 : (p.2 ⟨e, heD⟩ : ℝ) = 0 := (hp 0).1.2
    refine ⟨Q p, hsub ⟨?_, ?_⟩, ⟨p, hpR⟩, rfl⟩
    · exact hld.trans_le (hleQ p ⟨d, hdD⟩ (by rw [h1]; exact one_pos))
    · exact (hQle p hpR ⟨e, heD⟩ (by rw [h2]; exact one_pos)).trans_lt her
  intro x
  have h := (isCompact_range hQc).isClosed.closure_eq
  rw [hd.closure_eq] at h
  obtain ⟨p, hp⟩ := (h ▸ mem_univ x : x ∈ range fun p : R => Q p.val)
  exact ⟨p.val, p.property, hp⟩

end Cut

/-- A compactification of the ray whose remainder is the line `S`. -/
private theorem exists_compactification {S : Type} [CompleteLinearOrder S] [TopologicalSpace S]
    [OrderTopology S] [DenselyOrdered S] [Nontrivial S] (D : Set S) (hD : Dense D)
    (a : D → ℕ → ℝ) (ha : ∀ d n, a d n ∈ Icc (0 : ℝ) 1)
    (haa : ∀ d e : D, (d : S) < e → Ahead (a d) (a e)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (ρ : ℝ≥0 → X) (J : S → X),
      CompactSpace X ∧ T2Space X ∧ IsOpenEmbedding ρ ∧ DenseRange ρ ∧ IsClosedEmbedding J ∧
        ∀ x : X, x ∈ range ρ ∨ x ∈ range J := by
  classical
  let γ := path a
  have hγ : Continuous γ := continuous_path a
  let K : Set (I × (D → I)) := closure (range γ)
  have hK : IsCompact K := isClosed_closure.isCompact
  have hinv : ∀ t : ℝ≥0, ((γ t).1 : ℝ)⁻¹ - 1 = t := path_inv a
  have hγ1 : ∀ t : ℝ≥0, ((γ t).1 : ℝ) ≠ 0 := path_ne a
  have hray : ∀ p ∈ K, (p.1 : ℝ) ≠ 0 → γ ((p.1 : ℝ)⁻¹ - 1).toNNReal = p := eq_path a
  let R := rem a
  have hR : IsClosed R := isClosed_rem a
  let Q (p : I × (D → I)) : S := cutPoint p
  have hQc : Continuous fun p : R => Q p.val := continuous_cutPoint a haa hD
  have hsurj : ∀ x : S, ∃ p ∈ R, Q p = x := exists_cutPoint_eq a ha haa hD
  have htietze (φ : C(S, ℝ)) : ∃ G : C(I × (D → I), ℝ),
      G.restrict R = φ.comp ⟨fun p : R => Q p.val, hQc⟩ :=
    ContinuousMap.exists_restrict_eq hR _
  choose G hG using htietze
  have hGR (φ : C(S, ℝ)) (p : I × (D → I)) (hp : p ∈ R) : G φ p = φ (Q p) :=
    DFunLike.congr_fun (hG φ) ⟨p, hp⟩
  let Φ (p : I × (D → I)) : I × (D → I) × (C(S, ℝ) → ℝ) :=
    (p.1, fun d => p.1 * p.2 d, fun φ => G φ p)
  have hΦ : Continuous Φ := by
    refine continuous_fst.prodMk (Continuous.prodMk (continuous_pi fun d => ?_)
      (continuous_pi fun φ => (G φ).continuous))
    exact Continuous.subtype_mk ((continuous_fst_coe.mul (continuous_snd_coe d))) _
  let X : Set (I × (D → I) × (C(S, ℝ) → ℝ)) := Φ '' K
  have : CompactSpace X := isCompact_iff_compactSpace.mp (hK.image hΦ)
  let ρ (t : ℝ≥0) : X := ⟨Φ (γ t), mem_image_of_mem _ (subset_closure (mem_range_self t))⟩
  have hρ : Continuous ρ := Continuous.subtype_mk (hΦ.comp hγ) _
  let j (x : S) : I × (D → I) × (C(S, ℝ) → ℝ) := (0, fun _ => 0, fun φ => φ x)
  have hΦR : ∀ p ∈ R, Φ p = j (Q p) := by
    intro p hp
    have h0 : p.1 = 0 := Subtype.ext hp.2
    refine Prod.ext h0 (Prod.ext (funext fun d => ?_) (funext fun φ => hGR φ p hp))
    change p.1 * p.2 d = 0
    rw [h0, zero_mul]
  have hjX (x : S) : j x ∈ X := by
    obtain ⟨p, hp, rfl⟩ := hsurj x
    exact ⟨p, hp.1, hΦR p hp⟩
  let J (x : S) : X := ⟨j x, hjX x⟩
  have hJc : Continuous J := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_const.prodMk (continuous_const.prodMk
      (continuous_pi fun φ => φ.continuous))
  have hJi : Function.Injective J := by
    intro x y h
    by_contra hne
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (disjoint_singleton.mpr hne)
    have h1 : f x = f y := congrFun (congrArg (fun w : X => w.val.2.2) h) f
    rw [hf0 rfl, hf1 rfl] at h1
    exact zero_ne_one h1
  have hJ : IsClosedEmbedding J := hJc.isClosedEmbedding hJi
  have hρdense : DenseRange ρ := by
    refine Subtype.dense_iff.mpr ?_
    have h : Subtype.val '' range ρ = Φ '' range γ := by
      rw [← range_comp, ← range_comp]
      rfl
    rw [h]
    exact image_closure_subset_closure_image hΦ
  have hρ1 (t : ℝ≥0) : ((ρ t).val.1 : ℝ) ≠ 0 := hγ1 t
  let back (x : X) : ℝ≥0 := ((x.val.1 : ℝ)⁻¹ - 1).toNNReal
  have hback (t : ℝ≥0) : back (ρ t) = t := by
    change (((γ t).1 : ℝ)⁻¹ - 1).toNNReal = t
    rw [hinv, Real.toNNReal_coe]
  have hρi : Function.Injective ρ := Function.LeftInverse.injective hback
  have hX (x : X) (hx : (x.val.1 : ℝ) ≠ 0) : ρ (back x) = x := by
    obtain ⟨p, hp, hpx⟩ := x.property
    have h1 : p.1 = x.val.1 := congrArg Prod.fst hpx
    have h2 := hray p hp (h1 ▸ hx)
    refine Subtype.ext ?_
    change Φ (γ ((x.val.1 : ℝ)⁻¹ - 1).toNNReal) = x.val
    rw [← h1, h2, hpx]
  have hρo : IsOpenEmbedding ρ := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap hρ hρi fun W hW => ?_
    have h : ρ '' W = {x : X | (x.val.1 : ℝ) ≠ 0} ∩ back ⁻¹' W := by
      ext x
      constructor
      · rintro ⟨t, ht, rfl⟩
        exact ⟨hρ1 t, by rwa [mem_preimage, hback]⟩
      · rintro ⟨h0, h1⟩
        exact ⟨back x, h1, hX x h0⟩
    rw [h]
    have h0 : Continuous fun x : X => (x.val.1 : ℝ) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
    have hb : ContinuousOn back {x : X | (x.val.1 : ℝ) ≠ 0} :=
      continuous_real_toNNReal.comp_continuousOn
        ((h0.continuousOn.inv₀ fun x hx => hx).sub continuousOn_const)
    exact hb.isOpen_inter_preimage (isOpen_ne_fun h0 continuous_const) hW
  have hsplit (x : X) : x ∈ range ρ ∨ x ∈ range J := by
    by_cases h : (x.val.1 : ℝ) = 0
    · obtain ⟨p, hp, hpx⟩ := x.property
      have h1 : p.1 = x.val.1 := congrArg Prod.fst hpx
      have hpR : p ∈ R := ⟨hp, by rw [h1]; exact h⟩
      exact Or.inr ⟨Q p, Subtype.ext ((hΦR p hpR).symm.trans hpx)⟩
    · exact Or.inl ⟨back x, hX x h⟩
  exact ⟨X, inferInstance, ρ, J, inferInstance, inferInstance, hρo, hρdense, hJ, hsplit⟩

/-- A preconnected set which meets an open ray contains an interval of the ray. -/
private theorem exists_Ioo_subset_of_isPreconnected {X : Type} [TopologicalSpace X] [T2Space X]
    (ρ : ℝ≥0 → X) (hρo : IsOpenEmbedding ρ) (C : Set X) (hC : IsPreconnected C)
    (hnt : C.Nontrivial) (t0 : ℝ≥0) (ht0 : ρ t0 ∈ C) :
    ∃ b c : ℝ≥0, b < c ∧ ρ '' Ioo b c ⊆ C := by
  have hρ := hρo.continuous
  by_contra hcon
  have hout (b c : ℝ≥0) (hbc : b < c) : ∃ t ∈ Ioo b c, ρ t ∉ C := by
    by_contra h
    refine hcon ⟨b, c, hbc, ?_⟩
    rintro _ ⟨t, ht, rfl⟩
    by_contra ht'
    exact h ⟨t, ht, ht'⟩
  obtain ⟨y, hy, hyt⟩ := hnt.exists_ne (ρ t0)
  have hop : IsOpen (ρ ⁻¹' {y}ᶜ) := isOpen_compl_singleton.preimage hρ
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hop t0 (Ne.symm hyt)
  obtain ⟨δ, hδ, hδε⟩ : ∃ δ : ℝ, 0 < δ ∧ δ < ε := ⟨ε / 2, half_pos hε, half_lt_self hε⟩
  have hfar (t : ℝ≥0) (h1 : (t0 : ℝ) - δ ≤ t) (h2 : (t : ℝ) ≤ t0 + δ) : ρ t ≠ y := by
    refine hball ?_
    rw [Metric.mem_ball, NNReal.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  obtain ⟨b, hb1, hb2, hb3⟩ : ∃ b : ℝ, (t0 : ℝ) - δ ≤ b ∧ b < t0 ∧
      ∀ t : ℝ≥0, (t : ℝ) = b → ρ t ∉ C := by
    rcases eq_or_ne t0 0 with h | h
    · subst h
      refine ⟨-δ, by simp, by simpa using hδ, fun t ht => ?_⟩
      exact absurd ht (by linarith [t.coe_nonneg])
    · have h0 : (0 : ℝ) < t0 := NNReal.coe_pos.mpr (pos_iff_ne_zero.mpr h)
      have hlt : ((t0 : ℝ) - δ).toNNReal < t0 := by
        have h1 := (Real.toNNReal_lt_toNNReal_iff h0).mpr (sub_lt_self (t0 : ℝ) hδ)
        rwa [Real.toNNReal_coe] at h1
      obtain ⟨t, ht, htC⟩ := hout _ _ hlt
      refine ⟨t, (Real.le_coe_toNNReal _).trans (NNReal.coe_le_coe.mpr ht.1.le),
        NNReal.coe_lt_coe.mpr ht.2, fun s hs => ?_⟩
      rwa [NNReal.coe_injective hs]
  obtain ⟨c, hc, hcC⟩ := hout t0 (t0 + δ.toNNReal)
    (lt_add_of_pos_right _ (Real.toNNReal_pos.mpr hδ))
  have hcδ : (c : ℝ) < t0 + δ := by
    have h := NNReal.coe_lt_coe.mpr hc.2
    rwa [NNReal.coe_add, Real.coe_toNNReal _ hδ.le] at h
  let W : Set ℝ≥0 := {t | b < (t : ℝ) ∧ t < c}
  let V : Set ℝ≥0 := Icc b.toNNReal c
  have hW : IsOpen W :=
    (isOpen_lt continuous_const NNReal.continuous_coe).inter isOpen_Iio
  have hV : IsClosed (ρ '' V) := (isCompact_Icc.image hρ).isClosed
  have hcov : C ⊆ ρ '' W ∪ (ρ '' V)ᶜ := by
    intro x hx
    by_cases h : x ∈ ρ '' V
    · obtain ⟨t, ht, rfl⟩ := h
      refine Or.inl ⟨t, ⟨?_, ?_⟩, rfl⟩
      · refine lt_of_le_of_ne (Real.toNNReal_le_iff_le_coe.mp ht.1) fun h => ?_
        exact hb3 t h.symm hx
      · exact lt_of_le_of_ne ht.2 fun h => hcC (h ▸ hx)
    · exact Or.inr h
  have h1 : (C ∩ ρ '' W).Nonempty :=
    ⟨ρ t0, ht0, t0, ⟨hb2, hc.1⟩, rfl⟩
  have h2 : (C ∩ (ρ '' V)ᶜ).Nonempty := by
    refine ⟨y, hy, ?_⟩
    rintro ⟨t, ht, rfl⟩
    refine hfar t (hb1.trans (Real.toNNReal_le_iff_le_coe.mp ht.1)) ?_ rfl
    exact (NNReal.coe_le_coe.mpr ht.2).trans hcδ.le
  obtain ⟨x, -, hxW, hxV⟩ := hC _ _ (hρo.isOpenMap _ hW) hV.isOpen_compl hcov h1 h2
  refine hxV (image_mono (fun t ht => ?_) hxW)
  exact ⟨Real.toNNReal_le_iff_le_coe.mpr ht.1.le, ht.2.le⟩

/-- Only countably many disjoint continua meet the ray. -/
private theorem countable_meeting {X : Type} [TopologicalSpace X] [T2Space X]
    (ρ : ℝ≥0 → X) (hρo : IsOpenEmbedding ρ) (𝒞 : Set (Set X))
    (h𝒞 : ∀ K ∈ 𝒞, IsCompact K ∧ IsConnected K ∧ K.Nontrivial) (hdisj : 𝒞.PairwiseDisjoint id) :
    {C ∈ 𝒞 | (C ∩ range ρ).Nonempty}.Countable := by
  have hinterval := exists_Ioo_subset_of_isPreconnected ρ hρo
  have hex : ∀ C : {C ∈ 𝒞 | (C ∩ range ρ).Nonempty}, ∃ n, ρ (denseSeq ℝ≥0 n) ∈ C.val := by
    intro C
    obtain ⟨_, hx, t0, rfl⟩ := C.property.right
    obtain ⟨b, c, hbc, hsub⟩ := hinterval C.val (h𝒞 _ C.property.left).2.1.isPreconnected
      (h𝒞 _ C.property.left).2.2 t0 hx
    obtain ⟨n, hn⟩ := (denseRange_denseSeq ℝ≥0).exists_mem_open isOpen_Ioo
      (nonempty_Ioo.mpr hbc)
    exact ⟨n, hsub (mem_image_of_mem _ hn)⟩
  choose n hn using hex
  have hni : Function.Injective n := by
    intro C E h
    refine Subtype.ext (hdisj.elim_set C.property.left E.property.left _ (hn C) ?_)
    rw [h]
    exact hn E
  exact countable_coe_iff.mp hni.countable

/-- Only countably many disjoint continua lie in the remainder. -/
private theorem countable_avoiding {X S : Type} [TopologicalSpace X] [LinearOrder S]
    [TopologicalSpace S] [OrderTopology S] [DenselyOrdered S]
    (hccc : ∀ F : Set (Set S), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) → F.PairwiseDisjoint id →
      F.Countable)
    (ρ : ℝ≥0 → X) (J : S → X) (hJ : IsClosedEmbedding J)
    (hsplit : ∀ x : X, x ∈ range ρ ∨ x ∈ range J) (𝒞 : Set (Set X))
    (h𝒞 : ∀ K ∈ 𝒞, IsCompact K ∧ IsConnected K ∧ K.Nontrivial) (hdisj : 𝒞.PairwiseDisjoint id) :
    {C ∈ 𝒞 | ¬ (C ∩ range ρ).Nonempty}.Countable := by
  have hex : ∀ C : {C ∈ 𝒞 | ¬ (C ∩ range ρ).Nonempty}, ∃ W : Set S,
      IsOpen W ∧ W.Nonempty ∧ J '' W ⊆ C.val := by
    intro C
    have hsub : C.val ⊆ range J := by
      intro x hx
      rcases hsplit x with h | h
      · exact absurd ⟨x, hx, h⟩ C.property.right
      · exact h
    have himg : J '' (J ⁻¹' C.val) = C.val := image_preimage_eq_of_subset hsub
    have hpre : IsPreconnected (J ⁻¹' C.val) := by
      rw [← hJ.isInducing.isPreconnected_image, himg]
      exact (h𝒞 _ C.property.left).2.1.isPreconnected
    have hnt : (J ⁻¹' C.val).Nontrivial := by
      have h := (h𝒞 _ C.property.left).2.2
      rw [← himg] at h
      exact nontrivial_of_image _ _ h
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt.exists_lt
    refine ⟨Ioo x y, isOpen_Ioo, nonempty_Ioo.mpr hxy, image_subset_iff.mpr ?_⟩
    exact Ioo_subset_Icc_self.trans (hpre.Icc_subset hx hy)
  choose W hWo hWn hWs using hex
  have hWd (C E) (x : S) (hC : x ∈ W C) (hE : x ∈ W E) : C = E :=
    Subtype.ext (hdisj.elim_set C.property.left E.property.left (J x)
      (hWs C (mem_image_of_mem _ hC))
      (hWs E (mem_image_of_mem _ hE)))
  have hWi : Function.Injective W := by
    intro C E h
    obtain ⟨x, hx⟩ := hWn C
    exact hWd C E x hx (h ▸ hx)
  have hrange : (range W).Countable := by
    refine hccc _ ?_ ?_
    · rintro _ ⟨C, rfl⟩
      exact ⟨hWo C, hWn C⟩
    · rintro _ ⟨C, rfl⟩ _ ⟨E, rfl⟩ hne
      refine disjoint_left.mpr fun x hC hE => hne ?_
      rw [hWd C E x hC hE]
  have : Countable (range W) := hrange.to_subtype
  exact countable_coe_iff.mp (Function.Injective.countable
    (f := rangeFactorization W) fun C E h => hWi (congrArg Subtype.val h))

private theorem main {S : Type} [CompleteLinearOrder S] [TopologicalSpace S] [OrderTopology S]
    [DenselyOrdered S] [Nontrivial S] (hns : ¬ SeparableSpace S)
    (hccc : ∀ F : Set (Set S), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) → F.PairwiseDisjoint id →
      F.Countable)
    (D : Set S) (hD : Dense D) (hcard : #D ≤ ℵ₁) (hbot : ⊥ ∉ D) (htop : ⊤ ∉ D) :
    ¬ NorthBaySeparableSuslinianContinuumHereditarilySeparable := by
  intro hP
  obtain ⟨a, ha, haa⟩ := exists_family D hcard hbot htop bot_ne_top
  obtain ⟨X, _, ρ, J, _, _, hρo, hρdense, hJ, hsplit⟩ := exists_compactification D hD a ha haa
  have hρ := hρo.continuous
  have hJi := hJ.injective
  have hsus : IsSuslinianContinuum X := by
    have hnX : Nontrivial X := hJi.nontrivial
    have hcX : ConnectedSpace X :=
      { toPreconnectedSpace := hρdense.preconnectedSpace hρ
        toNonempty := inferInstance }
    refine ⟨⟨hnX, inferInstance, hcX, inferInstance⟩, fun 𝒞 h𝒞 hdisj => ?_⟩
    refine ((countable_meeting ρ hρo 𝒞 h𝒞 hdisj).union
      (countable_avoiding hccc ρ J hJ hsplit 𝒞 h𝒞 hdisj)).mono fun C hC => ?_
    by_cases h : (C ∩ range ρ).Nonempty
    · exact Or.inl ⟨hC, h⟩
    · exact Or.inr ⟨hC, h⟩
  have hsep : SeparableSpace X := hρdense.separableSpace hρ
  have hhs := hP X hsus hsep
  have hrange : SeparableSpace (range J) := hhs.out _
  let e : S ≃ₜ range J := hJ.isEmbedding.toHomeomorph
  exact hns (e.symm.surjective.denseRange.separableSpace e.symm.continuous)

/-! ### The line obtained from a Souslin tree -/

private theorem mk_node_le (T : BinarySouslinTree) : #T.Node ≤ ℵ₁ := by
  have hlevel (b : OmegaOne) : {t : T.Node | T.height t = b}.Countable := by
    refine T.antichains _ fun s hs t ht hne hpre => hne ?_
    refine Subtype.ext (funext fun c => ?_)
    rcases lt_or_ge c (T.height s) with h | h
    · exact hpre.2 c h
    · have h' : T.height t ≤ c := by
        rw [show T.height t = b from ht, ← show T.height s = b from hs]
        exact h
      exact (T.zero s c h).trans (T.zero t c h').symm
  have hU : (⋃ b, {t : T.Node | T.height t = b}) = Set.univ :=
    eq_univ_of_forall fun t => mem_iUnion.mpr ⟨T.height t, rfl⟩
  have hω : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [← mk_univ, ← hU]
  refine (mk_iUnion_le _).trans ?_
  rw [hω]
  refine (mul_le_mul' le_rfl (ciSup_le' fun b => (hlevel b).le_aleph0)).trans ?_
  exact (mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero).le

/-- If there is a Souslin tree, then some separable Suslinian continuum is not hereditarily
separable. -/
theorem disproved (h : ExistsBinarySouslinTree) :
    ¬ NorthBaySeparableSuslinianContinuumHereditarilySeparable := by
  obtain ⟨T⟩ := h
  have hD : Dense (range (DedekindCut.principal : T.Node → T.Completion)) :=
    T.denseRange_principal
  refine main (S := T.Completion) (fun hs => ?_) T.completion_ccc _ hD
    (mk_range_le.trans (mk_node_le T)) ?_ ?_
  · exact T.interior_not_separable
      (isOpen_Ioo (a := (⊥ : T.Completion))
        (b := ⊤)).isOpenEmbedding_subtypeVal.separableSpace
  · rintro ⟨t, ht⟩
    exact (T.principal_mem_interior t).1.ne' ht
  · rintro ⟨t, ht⟩
    exact (T.principal_mem_interior t).2.ne ht

end TopologyByExample.OpenProblems.Resolved.TbeOp1648
