/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Analysis.Real.Cardinality
import Mathlib.NumberTheory.Real.Irrational

/-!
# A `C`-embedded set whose product with the rationals is not `C`-embedded

The space `S` consists of rows, indexed by pairs `(k, m)`, and of limit points `lim α`. A row is an
uncountable discrete set with a point `∞` added whose neighbourhoods are cocountable, and `lim α` is
a limit of the points with index `α` in the rows `(k, m)` and `(k + 1, m)`, where `k` is a function
of `α` with uncountable fibres. For each continuous real function on `S` the values at the points
`∞` of the rows `(k, m)` converge as `m` tends to infinity, and the limit does not depend on `k`.
These limits define an extension of `S` by a point `p` in which `S` is `C`-embedded. The product of
the rows with open and closed subsets `I k m` of `ℚ` that approach `0` as `k` increases gives a
clopen subset of `S × ℚ` whose characteristic function has no continuous extension at `(p, 0)`.

This answers a question of L. I. Sennott (Problem O9 in *Problems from Topology Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RationalProduct

open PearlTopologyProceedings1

/-! ### Subsets of the rationals -/

/-- The end points of the sets of rationals. -/
private noncomputable def e (k m : ℕ) : ℝ := √2 * ((1 / ((k : ℝ) + 1)) * (1 + 1 / ((m : ℝ) + 1)))

private theorem irrational_e (k m : ℕ) : Irrational (e k m) := by
  have h : ((1 / ((k : ℚ) + 1)) * (1 + 1 / ((m : ℚ) + 1)) : ℚ) ≠ 0 := by positivity
  have := irrational_sqrt_two.mul_ratCast h
  push_cast at this
  exact this

/-- The rationals between two consecutive end points. -/
private def I (k m : ℕ) : Set ℚ := {q | e k (m + 1) < q ∧ (q : ℝ) < e k m}

private theorem isOpen_I (k m : ℕ) : IsOpen (I k m) :=
  (isOpen_lt continuous_const Rat.continuous_coe_real).inter
    (isOpen_lt Rat.continuous_coe_real continuous_const)

private theorem isClosed_I (k m : ℕ) : IsClosed (I k m) := by
  have : I k m = {q : ℚ | e k (m + 1) ≤ q ∧ (q : ℝ) ≤ e k m} := by
    ext q
    refine and_congr ⟨le_of_lt, fun h ↦ h.lt_of_ne fun h' ↦ ?_⟩
      ⟨le_of_lt, fun h ↦ h.lt_of_ne fun h' ↦ ?_⟩
    · exact irrational_e k (m + 1) ⟨q, h'.symm⟩
    · exact irrational_e k m ⟨q, h'⟩
  rw [this]
  exact (isClosed_le continuous_const Rat.continuous_coe_real).inter
    (isClosed_le Rat.continuous_coe_real continuous_const)

private theorem nonempty_I (k m : ℕ) : (I k m).Nonempty := by
  refine exists_rat_btwn (mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_left ?_ (by positivity))
    (by positivity))
  have : (1 : ℝ) / (((m + 1 : ℕ) : ℝ) + 1) < 1 / ((m : ℝ) + 1) :=
    one_div_lt_one_div_of_lt (by positivity) (by push_cast; linarith)
  linarith

/-- The limit of the end points. -/
private noncomputable def l (k : ℕ) : ℝ := √2 * (1 / ((k : ℝ) + 1))

private theorem l_lt (k m : ℕ) : l k < e k m := by
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  have h1 : 0 < 1 / ((k : ℝ) + 1) := by positivity
  have h2 : 0 < 1 / ((m : ℝ) + 1) := by positivity
  nlinarith

private theorem e_le (k m : ℕ) : e k m ≤ 2 * l k := by
  have h2 : 1 / ((m : ℝ) + 1) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) m]
  have h3 : 0 ≤ l k := by unfold l; positivity
  have h4 : e k m = l k * (1 + 1 / ((m : ℝ) + 1)) := by simp only [e, l]; ring
  rw [h4]
  nlinarith

private theorem tendsto_e (k : ℕ) : Tendsto (e k) atTop (𝓝 (l k)) := by
  have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_add 1
  have := (this.const_mul (1 / ((k : ℝ) + 1))).const_mul √2
  rw [add_zero, mul_one] at this
  exact this

private theorem tendsto_l : Tendsto l atTop (𝓝 0) := by
  have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul √2
  rw [mul_zero] at this
  exact this

private theorem l_anti : Antitone l := fun j k h ↦ by
  refine mul_le_mul_of_nonneg_left (one_div_le_one_div_of_le (by positivity) ?_) (by positivity)
  have : (j : ℝ) ≤ k := by exact_mod_cast h
  linarith

private theorem I_subset {k m : ℕ} {q : ℚ} (h : q ∈ I k m) : l k < q ∧ (q : ℝ) < 2 * l k :=
  ⟨(l_lt k (m + 1)).trans h.1, h.2.trans_le (e_le k m)⟩

/-- The sets are locally finite away from `0`. -/
private theorem finite_I {q : ℚ} (hq : q ≠ 0) :
    ∃ U ∈ 𝓝 q, {i : ℕ × ℕ | (U ∩ I i.1 i.2).Nonempty}.Finite := by
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq
  -- each group is locally finite
  have hgroup (k : ℕ) : ∃ U ∈ 𝓝 q, {m : ℕ | (U ∩ I k m).Nonempty}.Finite := by
    have hlk : (q : ℝ) ≠ l k := by
      intro h
      have h1 : ((1 / ((k : ℚ) + 1)) : ℚ) ≠ 0 := by positivity
      have := irrational_sqrt_two.mul_ratCast h1
      push_cast at this
      exact this ⟨q, h⟩
    rcases lt_or_gt_of_ne hlk with h | h
    · refine ⟨{r : ℚ | (r : ℝ) < l k}, (isOpen_lt Rat.continuous_coe_real
        continuous_const).mem_nhds h, finite_empty.subset ?_⟩
      rintro m ⟨r, hr, hrm⟩
      exact (lt_asymm hr (I_subset hrm).1).elim
    · obtain ⟨c, hc1, hc2⟩ := exists_between h
      obtain ⟨N, hN⟩ := eventually_atTop.mp ((tendsto_e k).eventually (gt_mem_nhds hc1))
      refine ⟨{r : ℚ | c < (r : ℝ)}, (isOpen_lt continuous_const
        Rat.continuous_coe_real).mem_nhds hc2, (finite_Iio N).subset ?_⟩
      rintro m ⟨r, hr, hrm⟩
      exact not_le.mp fun hm ↦ lt_asymm (hN m hm) (lt_trans hr hrm.2)
  choose U hU hfin using hgroup
  rcases lt_or_gt_of_ne hq' with h | h
  · refine ⟨{r : ℚ | (r : ℝ) < 0}, (isOpen_lt Rat.continuous_coe_real
      continuous_const).mem_nhds h, finite_empty.subset ?_⟩
    rintro ⟨k, m⟩ ⟨r, hr, hrm⟩
    have : 0 < l k := by unfold l; positivity
    exact (lt_asymm hr (this.trans (I_subset hrm).1)).elim
  · obtain ⟨N, hN⟩ := eventually_atTop.mp
      (tendsto_l.eventually (gt_mem_nhds (show (0 : ℝ) < q / 4 by positivity)))
    refine ⟨{r : ℚ | (q : ℝ) / 2 < r} ∩ ⋂ k ∈ Iio N, U k, inter_mem ((isOpen_lt continuous_const
      Rat.continuous_coe_real).mem_nhds (show (q : ℝ) / 2 < q by linarith))
      ((biInter_mem (finite_Iio N)).mpr fun k _ ↦ hU k), ?_⟩
    refine ((finite_Iio N).biUnion fun k _ ↦ (hfin k).image (Prod.mk k)).subset ?_
    rintro ⟨k, m⟩ ⟨r, ⟨hr, hrU⟩, hrm⟩
    have hk : k < N := by
      refine not_le.mp fun hk ↦ ?_
      have h1 := hN k hk
      have h2 := (I_subset hrm).2
      have hr : (q : ℝ) / 2 < r := hr
      linarith
    exact mem_iUnion₂.mpr ⟨k, hk, m, ⟨r, mem_iInter₂.mp hrU k hk, hrm⟩, rfl⟩

private theorem disjoint_I (k : ℕ) : ∃ U ∈ 𝓝 (0 : ℚ), ∀ j ≤ k, ∀ m, Disjoint U (I j m) := by
  have : (0 : ℝ) < l k := by unfold l; positivity
  refine ⟨{r : ℚ | (r : ℝ) < l k}, (isOpen_lt Rat.continuous_coe_real
    continuous_const).mem_nhds (by simpa using this),
    fun j hj m ↦ disjoint_left.mpr fun r hr hrm ↦ ?_⟩
  exact ((l_anti hj).trans_lt (I_subset hrm).1).not_gt hr

private theorem exists_subset_I {U : Set ℚ} (hU : U ∈ 𝓝 (0 : ℚ)) : ∃ k, ∀ m, I k m ⊆ U := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨k, hk⟩ := (tendsto_l.eventually (gt_mem_nhds (half_pos hε))).exists
  refine ⟨k, fun m r hr ↦ h ?_⟩
  have h1 := I_subset hr
  have h2 : 0 < l k := by unfold l; positivity
  rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero, abs_lt]
  constructor <;> linarith

/-! ### The space of rows -/

/-- The index set. -/
private abbrev W : Type := ℕ × ℝ

/-- The points of the rows and the limit points. -/
private inductive S
  | pt (a : Option W) (k m : ℕ)
  | lim (α : W)

private instance : TopologicalSpace S where
  IsOpen U := (∀ k m, S.pt none k m ∈ U → {α | S.pt (some α) k m ∉ U}.Countable) ∧
    ∀ α, S.lim α ∈ U → ∀ᶠ m in atTop, S.pt (some α) α.1 m ∈ U ∧ S.pt (some α) (α.1 + 1) m ∈ U
  isOpen_univ := ⟨fun _ _ _ ↦ by simp, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun k m h ↦ ((hU.1 k m h.1).union (hV.1 k m h.2)).mono fun α hα ↦ ?_, fun α h ↦ ?_⟩
    · by_contra hn
      rw [mem_union, not_or] at hn
      exact hα ⟨not_not.mp hn.1, not_not.mp hn.2⟩
    · filter_upwards [hU.2 α h.1, hV.2 α h.2] with m h1 h2
      exact ⟨⟨h1.1, h2.1⟩, h1.2, h2.2⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, fun α ⟨U, hU, h⟩ ↦
      ((hF U hU).2 α h).mono fun m hm ↦ ⟨⟨U, hU, hm.1⟩, U, hU, hm.2⟩⟩
    rintro k m ⟨U, hU, h⟩
    refine ((hF U hU).1 k m h).mono ?_
    intro α hα h'
    exact hα ⟨U, hU, h'⟩

private theorem isOpen_iff {U : Set S} : IsOpen U ↔
    (∀ k m, S.pt none k m ∈ U → {α | S.pt (some α) k m ∉ U}.Countable) ∧
    ∀ α, S.lim α ∈ U → ∀ᶠ m in atTop, S.pt (some α) α.1 m ∈ U ∧ S.pt (some α) (α.1 + 1) m ∈ U :=
  Iff.rfl

/-- The limits along the rows do not depend on the group of rows. -/
private theorem exists_limit (f : C(S, ℝ)) :
    ∃ t, ∀ k, Tendsto (fun m ↦ f (.pt none k m)) atTop (𝓝 t) := by
  have hc (k m : ℕ) : {α : W | f (.pt (some α) k m) ≠ f (.pt none k m)}.Countable := by
    have : {α : W | f (.pt (some α) k m) ≠ f (.pt none k m)} ⊆ ⋃ n : ℕ,
        {α | S.pt (some α) k m ∉ f ⁻¹' Metric.ball (f (.pt none k m)) (1 / ((n : ℝ) + 1))} := by
      intro α hα
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hα)
      exact mem_iUnion.mpr ⟨n, fun h ↦ lt_asymm hn h⟩
    refine (countable_iUnion fun n ↦ ?_).mono this
    exact (isOpen_iff.mp (Metric.isOpen_ball.preimage f.continuous)).1 k m
      (Metric.mem_ball_self Nat.one_div_pos_of_nat)
  have key (k : ℕ) : ∃ t, Tendsto (fun m ↦ f (.pt none k m)) atTop (𝓝 t) ∧
      Tendsto (fun m ↦ f (.pt none (k + 1) m)) atTop (𝓝 t) := by
    obtain ⟨x, hx⟩ : ∃ x : ℝ, (k, x) ∉ ⋃ j, ⋃ m,
        {α : W | f (.pt (some α) j m) ≠ f (.pt none j m)} := by
      by_contra! hall
      have h1 : (univ : Set ℝ).Countable :=
        ((countable_iUnion fun j ↦ countable_iUnion fun m ↦ hc j m).preimage_of_injOn
          (f := fun x : ℝ ↦ ((k, x) : W)) (fun x _ y _ h ↦ congrArg Prod.snd h)).mono
            fun x _ ↦ hall x
      exact Cardinal.not_countable_real h1
    have hx (j m : ℕ) : f (.pt (some (k, x)) j m) = f (.pt none j m) := by
      by_contra h
      exact hx (mem_iUnion₂.mpr ⟨j, m, h⟩)
    have hl (V : Set ℝ) (hV : V ∈ 𝓝 (f (.lim (k, x)))) : ∀ᶠ m in atTop,
        f (.pt none k m) ∈ V ∧ f (.pt none (k + 1) m) ∈ V := by
      obtain ⟨O, hOV, hO, hxO⟩ := mem_nhds_iff.mp hV
      filter_upwards [(isOpen_iff.mp (hO.preimage f.continuous)).2 (k, x) hxO] with m hm
      rw [← hx, ← hx]
      exact ⟨hOV hm.1, hOV hm.2⟩
    exact ⟨_, fun V hV ↦ (hl V hV).mono fun _ h ↦ h.1, fun V hV ↦ (hl V hV).mono fun _ h ↦ h.2⟩
  choose t ht ht' using key
  refine ⟨t 0, fun k ↦ ?_⟩
  induction k with
  | zero => exact ht 0
  | succ k ih => exact tendsto_nhds_unique (ht k) ih ▸ ht' k

/-- The limit along the rows. -/
private noncomputable def t (f : C(S, ℝ)) : ℝ := (exists_limit f).choose

private theorem tendsto_t (f : C(S, ℝ)) (k : ℕ) :
    Tendsto (fun m ↦ f (.pt none k m)) atTop (𝓝 (t f)) := (exists_limit f).choose_spec k

/-! ### The extension by one point -/

/-- The space with the additional point `none`. -/
private def X : Type := Option S

/-- The extension of a function. -/
private noncomputable def hat (f : C(S, ℝ)) : X → ℝ
  | none => t f
  | some s => f s

private noncomputable def hats (x : X) (f : C(S, ℝ)) : ℝ := hat f x

private noncomputable instance : TopologicalSpace X := induced hats inferInstance

private theorem isInducing_hats : IsInducing hats := ⟨rfl⟩

private theorem continuous_hat (f : C(S, ℝ)) : Continuous (hat f) :=
  (continuous_apply f).comp isInducing_hats.continuous

/-- The additional point. -/
private def inf : X := none

/-- The inclusion. -/
private def ι (s : S) : X := some s

private theorem continuous_ι : Continuous ι :=
  isInducing_hats.continuous_iff.mpr (continuous_pi fun f ↦ f.continuous)

/-- Clopen sets that contain only finitely many points `∞` of each group of rows. -/
private def Thin (K : Set S) : Prop := IsClopen K ∧ ∀ k, ∀ᶠ m in atTop, S.pt none k m ∉ K

private theorem Thin.isClopen {K : Set S} (hK : Thin K) : IsClopen (ι '' K) := by
  classical
  let χ : C(S, ℝ) := ⟨K.indicator 1, (continuous_const (y := (1 : ℝ))).indicator
    (by simp [hK.1.frontier_eq])⟩
  have h0 : hat χ none = 0 := by
    refine tendsto_nhds_unique (tendsto_t χ 0) (tendsto_const_nhds.congr' ?_)
    filter_upwards [hK.2 0] with m hm
    exact (indicator_of_notMem hm _).symm
  have h1 (s : S) (hs : s ∈ K) : hat χ (some s) = 1 := indicator_of_mem hs _
  have h2 (s : S) (hs : s ∉ K) : hat χ (some s) = 0 := indicator_of_notMem hs _
  have key (x : X) : (x ∈ ι '' K ∧ hat χ x = 1) ∨ (x ∉ ι '' K ∧ hat χ x = 0) := by
    cases x with
    | none =>
      refine .inr ⟨?_, h0⟩
      rintro ⟨s, -, hs⟩
      cases hs
    | some s =>
      by_cases hs : s ∈ K
      · exact .inl ⟨⟨s, hs, rfl⟩, h1 s hs⟩
      · refine .inr ⟨?_, h2 s hs⟩
        rintro ⟨s', hs', h⟩
        exact hs (Option.some_injective _ h ▸ hs')
  constructor
  · convert isClosed_singleton (x := (1 : ℝ)).preimage (continuous_hat χ) using 1
    ext x
    rcases key x with ⟨h, h'⟩ | ⟨h, h'⟩ <;> simp [h, h']
  · convert (isOpen_ne (x := (0 : ℝ))).preimage (continuous_hat χ) using 1
    ext x
    rcases key x with ⟨h, h'⟩ | ⟨h, h'⟩ <;> simp [h, h']

/-- The rows. -/
private def R (k m : ℕ) : Set S := range fun a ↦ S.pt a k m

/-- The point `lim α` and the points of the rows with index `α` near it. -/
private def Nb (α : W) : Set S :=
  insert (.lim α) {s | ∃ k m, (k = α.1 ∨ k = α.1 + 1) ∧ s = .pt (some α) k m}

private theorem mem_R {a : Option W} {j n k m : ℕ} : S.pt a j n ∈ R k m ↔ j = k ∧ n = m := by
  constructor
  · rintro ⟨b, hb⟩
    cases hb
    exact ⟨rfl, rfl⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨a, rfl⟩

private theorem lim_notMem_R {α : W} {k m : ℕ} : S.lim α ∉ R k m := by
  rintro ⟨b, hb⟩
  cases hb

private theorem mem_Nb {a : Option W} {k m : ℕ} {α : W} :
    S.pt a k m ∈ Nb α ↔ a = some α ∧ (k = α.1 ∨ k = α.1 + 1) := by
  constructor
  · rintro (h | ⟨j, n, hj, h⟩)
    · cases h
    · cases h
      exact ⟨rfl, hj⟩
  · rintro ⟨rfl, h⟩
    exact .inr ⟨k, m, h, rfl⟩

private theorem lim_mem_Nb {α β : W} : S.lim β ∈ Nb α ↔ β = α := by
  constructor
  · rintro (h | ⟨j, n, hj, h⟩)
    · cases h
      rfl
    · cases h
  · rintro rfl
    exact .inl rfl

private theorem thin_R (k m : ℕ) : Thin (R k m) := by
  refine ⟨⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun j n h ↦ ?_, fun α _ ↦ ?_⟩),
    isOpen_iff.mpr ⟨fun j n h ↦ ?_, fun α h ↦ (lim_notMem_R h).elim⟩⟩, fun j ↦ ?_⟩
  · refine countable_empty.mono fun α hα ↦ h ?_
    exact mem_R.mpr (mem_R.mp (not_not.mp hα))
  · filter_upwards [eventually_gt_atTop m] with n hn
    exact ⟨fun h ↦ hn.ne' (mem_R.mp h).2, fun h ↦ hn.ne' (mem_R.mp h).2⟩
  · exact countable_empty.mono fun α hα ↦ hα (mem_R.mpr (mem_R.mp h))
  · filter_upwards [eventually_gt_atTop m] with n hn h
    exact hn.ne' (mem_R.mp h).2

private theorem thin_Nb (α : W) : Thin (Nb α) := by
  refine ⟨⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun j n _ ↦ ?_, fun β hβ ↦ .of_forall fun m ↦ ?_⟩),
    isOpen_iff.mpr ⟨fun j n h ↦ ?_, fun β hβ ↦ .of_forall fun m ↦ ?_⟩⟩,
    fun j ↦ .of_forall fun m h ↦ ?_⟩
  · refine (countable_singleton α).mono fun β hβ ↦ ?_
    exact Option.some_injective _ (mem_Nb.mp (not_not.mp hβ)).1
  · have : β ≠ α := fun h ↦ hβ (lim_mem_Nb.mpr h)
    exact ⟨fun h ↦ this (Option.some_injective _ (mem_Nb.mp h).1),
      fun h ↦ this (Option.some_injective _ (mem_Nb.mp h).1)⟩
  · cases (mem_Nb.mp h).1
  · obtain rfl := lim_mem_Nb.mp hβ
    exact ⟨mem_Nb.mpr ⟨rfl, .inl rfl⟩, mem_Nb.mpr ⟨rfl, .inr rfl⟩⟩
  · cases (mem_Nb.mp h).1

private theorem thin_singleton (α : W) (k m : ℕ) : Thin {S.pt (some α) k m} := by
  refine ⟨⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun j n _ ↦ ?_, fun β _ ↦ ?_⟩),
    isOpen_iff.mpr ⟨fun j n h ↦ ?_, fun β hβ ↦ ?_⟩⟩, fun j ↦ .of_forall fun m h ↦ ?_⟩
  · refine (countable_singleton α).mono fun β hβ ↦ ?_
    cases mem_singleton_iff.mp (not_not.mp hβ)
    rfl
  · filter_upwards [eventually_gt_atTop m] with n hn
    constructor <;> intro h <;> cases mem_singleton_iff.mp h <;> exact hn.false
  · cases mem_singleton_iff.mp h
  · cases mem_singleton_iff.mp hβ
  · cases mem_singleton_iff.mp h

private theorem eq_of_thin {x y : X} (h : ∀ K, Thin K → (x ∈ ι '' K ↔ y ∈ ι '' K)) : x = y := by
  have hι : Function.Injective ι := Option.some_injective _
  have hs (s s' : S) (h : ∀ K, Thin K → (s ∈ K ↔ s' ∈ K)) : s = s' := by
    cases s with
    | lim α =>
      have h1 := (h _ (thin_Nb α)).mp (lim_mem_Nb.mpr rfl)
      cases s' with
      | lim β => rw [lim_mem_Nb.mp h1]
      | pt a k m =>
        obtain ⟨rfl, -⟩ := mem_Nb.mp h1
        exact ((h _ (thin_singleton α k m)).mpr rfl)
    | pt a k m =>
      cases a with
      | some α => exact ((h _ (thin_singleton α k m)).mp rfl).symm
      | none =>
        have h1 := (h _ (thin_R k m)).mp (mem_R.mpr ⟨rfl, rfl⟩)
        cases s' with
        | lim β => exact (lim_notMem_R h1).elim
        | pt b j n =>
          obtain ⟨rfl, rfl⟩ := mem_R.mp h1
          cases b with
          | none => rfl
          | some β => exact (h _ (thin_singleton β j n)).mpr rfl
  have hn (s : S) : ∃ K, Thin K ∧ s ∈ K := by
    cases s with
    | lim α => exact ⟨_, thin_Nb α, lim_mem_Nb.mpr rfl⟩
    | pt a k m => exact ⟨_, thin_R k m, mem_R.mpr ⟨rfl, rfl⟩⟩
  have hnone (K : Set S) : (none : X) ∉ ι '' K := by
    rintro ⟨s, -, hs⟩
    cases hs
  cases x with
  | none =>
    cases y with
    | none => rfl
    | some s =>
      obtain ⟨K, hK, hsK⟩ := hn s
      exact (hnone K ((h K hK).mpr ⟨s, hsK, rfl⟩)).elim
  | some s =>
    cases y with
    | none =>
      obtain ⟨K, hK, hsK⟩ := hn s
      exact (hnone K ((h K hK).mp ⟨s, hsK, rfl⟩)).elim
    | some s' =>
      refine congrArg ι (hs s s' fun K hK ↦ ?_)
      have := h K hK
      rwa [show (some s : X) = ι s from rfl, show (some s' : X) = ι s' from rfl,
        hι.mem_set_image, hι.mem_set_image] at this

private theorem t35Space : T35Space X := by
  have hinj : Function.Injective hats := by
    intro x y hxy
    have hi : Inseparable x y := isInducing_hats.inseparable_iff.mp (hxy ▸ .refl _)
    exact eq_of_thin fun K hK ↦ hi.mem_open_iff hK.isClopen.isOpen
  exact IsEmbedding.t35Space ⟨isInducing_hats, hinj⟩

private theorem isCEmbedded : IsCEmbedded (range ι) := by
  intro f
  let f' : C(S, ℝ) := f.comp ⟨rangeFactorization ι, continuous_ι.subtype_mk _⟩
  refine ⟨⟨hat f', continuous_hat f'⟩, ?_⟩
  rintro ⟨_, s, rfl⟩
  rfl

/-! ### The function on the product -/

/-- The clopen set. -/
private def B : Set (X × ℚ) := ⋃ k, ⋃ m, (ι '' R k m) ×ˢ I k m

private theorem isOpen_B : IsOpen B := isOpen_iUnion fun k ↦ isOpen_iUnion fun m ↦
  (thin_R k m).isClopen.isOpen.prod (isOpen_I k m)

/-- The set is closed in the product of `S` with the rationals. -/
private theorem exists_open {s : S} {q : ℚ} (h : (ι s, q) ∉ B) :
    ∃ O : Set (X × ℚ), IsOpen O ∧ (ι s, q) ∈ O ∧ Disjoint O B := by
  have hι : Function.Injective ι := Option.some_injective _
  cases s with
  | pt a k m =>
    refine ⟨(ι '' R k m) ×ˢ (I k m)ᶜ, (thin_R k m).isClopen.isOpen.prod
      (isClosed_I k m).isOpen_compl, ⟨mem_image_of_mem _ (mem_R.mpr ⟨rfl, rfl⟩), fun hq ↦ h ?_⟩, ?_⟩
    · exact mem_iUnion₂.mpr ⟨k, m, mem_image_of_mem _ (mem_R.mpr ⟨rfl, rfl⟩), hq⟩
    · refine disjoint_left.mpr ?_
      rintro ⟨x, r⟩ ⟨⟨_, ⟨b, rfl⟩, rfl⟩, hr⟩ hB
      obtain ⟨j, n, hs, hr'⟩ := mem_iUnion₂.mp hB
      obtain ⟨rfl, rfl⟩ := mem_R.mp (hι.mem_set_image.mp hs)
      exact hr hr'
  | lim α =>
    by_cases hq : q = 0
    · subst hq
      obtain ⟨U, hU, hd⟩ := disjoint_I (α.1 + 1)
      obtain ⟨O, hOU, hO, h0⟩ := mem_nhds_iff.mp hU
      refine ⟨(ι '' Nb α) ×ˢ O, (thin_Nb α).isClopen.isOpen.prod hO,
        ⟨mem_image_of_mem _ (lim_mem_Nb.mpr rfl), h0⟩, disjoint_left.mpr ?_⟩
      rintro ⟨x, r⟩ ⟨⟨s, hs, rfl⟩, hr⟩ hB
      obtain ⟨j, n, hs', hr'⟩ := mem_iUnion₂.mp hB
      obtain ⟨b, rfl⟩ := hι.mem_set_image.mp hs'
      have hj := (mem_Nb.mp hs).2
      exact disjoint_left.mp (hd j (by omega) n) (hOU hr) hr'
    · obtain ⟨U, hU, hfin⟩ := finite_I hq
      obtain ⟨O, hOU, hO, h0⟩ := mem_nhds_iff.mp hU
      refine ⟨(⋂ i ∈ {i : ℕ × ℕ | (U ∩ I i.1 i.2).Nonempty}, (ι '' R i.1 i.2)ᶜ) ×ˢ O,
        (hfin.isOpen_biInter fun i _ ↦ (thin_R i.1 i.2).isClopen.isClosed.isOpen_compl).prod hO,
        ⟨mem_iInter₂.mpr fun i _ hi ↦ lim_notMem_R (hι.mem_set_image.mp hi), h0⟩,
        disjoint_left.mpr ?_⟩
      rintro ⟨x, r⟩ ⟨hx, hr⟩ hB
      obtain ⟨j, n, hs', hr'⟩ := mem_iUnion₂.mp hB
      exact mem_iInter₂.mp hx (j, n) ⟨r, hOU hr, hr'⟩ hs'

private theorem not_isCEmbedded : ¬ IsCEmbedded (range ι ×ˢ (univ : Set ℚ)) := by
  classical
  intro h
  let D : Set (range ι ×ˢ (univ : Set ℚ) : Set (X × ℚ)) := Subtype.val ⁻¹' B
  have hD : IsClopen D := by
    refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
      isOpen_B.preimage continuous_subtypeVal⟩
    rintro ⟨⟨x, q⟩, hx', hq⟩ hx
    obtain ⟨s, rfl⟩ : ∃ s, ι s = x := hx'
    obtain ⟨O, hO, hxO, hd⟩ := exists_open hx
    exact mem_of_superset ((hO.preimage continuous_subtypeVal).mem_nhds hxO)
      fun y hy hyB ↦ disjoint_left.mp hd hy hyB
  obtain ⟨Φ, hΦ⟩ := h ⟨D.indicator 1, (continuous_const (y := (1 : ℝ))).indicator
    (by simp [hD.frontier_eq])⟩
  have h1 (s : S) (q : ℚ) (hs : (ι s, q) ∈ B) : Φ (ι s, q) = 1 :=
    (hΦ ⟨(ι s, q), ⟨s, rfl⟩, mem_univ q⟩).trans (indicator_of_mem (s := D) hs _)
  have h0 (s : S) (q : ℚ) (hs : (ι s, q) ∉ B) : Φ (ι s, q) = 0 :=
    (hΦ ⟨(ι s, q), ⟨s, rfl⟩, mem_univ q⟩).trans (indicator_of_notMem (s := D) hs _)
  have hlim (k : ℕ) : Tendsto (fun m ↦ ι (.pt none k m)) atTop (𝓝 inf) := by
    rw [isInducing_hats.tendsto_nhds_iff]
    exact tendsto_pi_nhds.mpr fun f ↦ tendsto_t f k
  have hz : Φ (inf, 0) = 0 := by
    have h2 : Tendsto (fun m ↦ Φ (ι (.pt none 0 m), 0)) atTop (𝓝 (Φ (inf, 0))) :=
      (Φ.continuous.tendsto _).comp ((hlim 0).prodMk_nhds tendsto_const_nhds)
    refine tendsto_nhds_unique h2 (tendsto_const_nhds.congr fun m ↦ (h0 _ _ fun hB ↦ ?_).symm)
    obtain ⟨j, n, -, hq⟩ := mem_iUnion₂.mp hB
    have := (I_subset hq).1
    rw [Rat.cast_zero] at this
    exact this.not_ge (by unfold l; positivity)
  have hmem : Φ ⁻¹' Iio 1 ∈ 𝓝 (inf, (0 : ℚ)) :=
    (isOpen_Iio.preimage Φ.continuous).mem_nhds (by simp [hz])
  obtain ⟨V, hV, U, hU, hVU⟩ := mem_nhds_prod_iff.mp hmem
  obtain ⟨k, hk⟩ := exists_subset_I hU
  obtain ⟨m, hm⟩ := ((hlim k).eventually hV).exists
  obtain ⟨q, hq⟩ := nonempty_I k m
  have hlt : Φ (ι (.pt none k m), q) < 1 := hVU ⟨hm, hk m hq⟩
  refine hlt.ne (h1 _ _ (mem_iUnion₂.mpr ⟨k, m, ?_, hq⟩))
  exact mem_image_of_mem _ (mem_R.mpr ⟨rfl, rfl⟩)

public section

/-- TBE-OP-1050: if `S` is `C`-embedded in a Tychonoff space `X`, then `S × ℚ` need not be
`C`-embedded in `X × ℚ`. -/
theorem op1050 : ¬ PearlO09CEmbeddedProductRationalsIsCEmbedded := fun h ↦
  not_isCEmbedded (h X (range ι) t35Space isCEmbedded)

end

end TopologyByExample.OpenProblems.Resolved.RationalProduct
