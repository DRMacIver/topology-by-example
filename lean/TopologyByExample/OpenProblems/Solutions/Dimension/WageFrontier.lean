/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSup
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageNCardinality
public import Mathlib.Data.Nat.Nth

/-!
# Fat levels and large frontiers for the graph topology of the supremum

For the graph topology `rho` of `sup01` on the Cantor space:

* `exists_fat_level`: every point of positive height has, inside each of its basic
  `rho`-neighbourhoods, an uncountable Cantor-closed set of points of the same height.
* `not_countable_frontier`: a `rho`-open set `W` containing a point of height in `(0, b)` and no
  point of height `b` has uncountably many `rho`-closure points outside `W`.

For the second statement, fix the values of a point of `W` on an infinite set `P` of indices of
small rationals. If no closure point of `W` with these values lay outside `W`, a maximizing
increasing chain inside `W` would converge to a point of `W` of height `t < b`; adding one
rational just above `t` gives a point of `W` above the whole chain, contradicting maximality.
Different values on `P` give different closure points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Dimension.Wage

/-! ### Points agreeing with a given point off an infinite set -/

/-- The points agreeing with `y` outside the index set `P`. -/
def agreeOff (P : Set ℕ) (y : ℕ → Bool) : Set (ℕ → Bool) := {z | ∀ n ∉ P, z n = y n}

theorem isClosed_agreeOff (P : Set ℕ) (y : ℕ → Bool) : IsClosed (agreeOff P y) := by
  have : agreeOff P y = ⋂ n ∈ Pᶜ, {z : ℕ → Bool | z n = y n} := by
    ext z; simp [agreeOff]
  rw [this]
  exact isClosed_biInter fun n _ => isClosed_eq (continuous_apply n) continuous_const

theorem self_mem_agreeOff (P : Set ℕ) (y : ℕ → Bool) : y ∈ agreeOff P y := fun _ _ => rfl

open Classical in
/-- Fill the indices of `P` with the values of `π`, in increasing order, keeping `y` elsewhere. -/
def fillOff (P : Set ℕ) (y : ℕ → Bool) (π : ℕ → Bool) : ℕ → Bool :=
  fun n => if n ∈ P then π (Nat.count (· ∈ P) n) else y n

theorem fillOff_mem (P : Set ℕ) (y π : ℕ → Bool) : fillOff P y π ∈ agreeOff P y := by
  intro n hn
  simp [fillOff, hn]

theorem fillOff_injective {P : Set ℕ} (hP : P.Infinite) (y : ℕ → Bool) :
    Function.Injective (fillOff P y) := by
  classical
  intro π π' h
  funext k
  have hk : Nat.nth (· ∈ P) k ∈ P := Nat.nth_mem_of_infinite hP k
  have := congrFun h (Nat.nth (· ∈ P) k)
  simp only [fillOff, hk, ite_true] at this
  convert this using 2 <;> exact (Nat.count_nth_of_infinite hP k).symm

theorem not_countable_nat_bool : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  have h1 := Cardinal.mk_le_aleph0_iff.mpr (Set.countable_univ_iff.mp h)
  rw [mk_nat_bool] at h1
  exact aleph0_lt_continuum.not_ge h1

theorem not_countable_agreeOff {P : Set ℕ} (hP : P.Infinite) (y : ℕ → Bool) :
    ¬ (agreeOff P y).Countable := by
  intro h
  apply not_countable_nat_bool
  have : (univ : Set (ℕ → Bool)) ⊆ fillOff P y ⁻¹' agreeOff P y :=
    fun π _ => fillOff_mem P y π
  exact (h.preimage (fillOff_injective hP y)).mono this

/-- The indices beyond `N` of the rationals below `c`, for `0 < c ≤ 1`, form an infinite set. -/
theorem infinite_lowIndices {c : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (N : ℕ) :
    {n | N ≤ n ∧ rat01 n < c}.Infinite := by
  refine Set.infinite_of_forall_exists_gt fun M => ?_
  obtain ⟨n, hn, hmem⟩ := exists_rat01_mem le_rfl hc hc1 (max N (M + 1))
  exact ⟨n, ⟨(le_max_left _ _).trans hn, hmem.2⟩, by omega⟩

theorem sup01_of_mem_agreeOff {N : ℕ} {y z : ℕ → Bool} (hy : 0 < sup01 y)
    (hz : z ∈ agreeOff {n | N ≤ n ∧ rat01 n < sup01 y / 2} y) : sup01 z = sup01 y := by
  refine sup01_eq_of_eqOn hy fun n hn => ?_
  by_contra h
  exact hn (hz n fun hP => h hP.2).symm

/-- **Fat levels.** Inside every basic `rho`-neighbourhood of a point of positive height there
is an uncountable Cantor-closed set of points of the same height. -/
theorem exists_fat_level {y : ℕ → Bool} (hy : 0 < sup01 y) (N : ℕ) :
    ∃ K : Set (ℕ → Bool), IsClosed K ∧ ¬ K.Countable ∧
      ∀ z ∈ K, (∀ n < N, z n = y n) ∧ sup01 z = sup01 y := by
  refine ⟨agreeOff {n | N ≤ n ∧ rat01 n < sup01 y / 2} y, isClosed_agreeOff _ _,
    not_countable_agreeOff (infinite_lowIndices (by linarith)
      (by linarith [sup01_le_one y]) N) y, fun z hz => ⟨fun n hn => hz n ?_,
      sup01_of_mem_agreeOff hy hz⟩⟩
  intro h
  exact absurd h.1 (by omega)

/-! ### Large frontiers -/

/-- The order of the Cantor space viewed as subsets of `ℕ`. -/
def Below (y y' : ℕ → Bool) : Prop := ∀ n, y n = true → y' n = true

theorem Below.trans {y y' y'' : ℕ → Bool} (h : Below y y') (h' : Below y' y'') : Below y y'' :=
  fun n hn => h' n (h n hn)

section Chain

variable (W : Set (ℕ → Bool)) (P : Set ℕ) (z₀ : ℕ → Bool) (b : ℝ)

/-- The points of `W` with the values of `z₀` on `P` and height at most `b`. -/
def Good : Set (ℕ → Bool) := {y | y ∈ W ∧ (∀ n ∈ P, y n = z₀ n) ∧ sup01 y ≤ b}

/-- The largest height reachable from `y` by going up inside `Good`. -/
def reach (y : ℕ → Bool) : ℝ := sSup (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y y'})

theorem bddAbove_reach (y : ℕ → Bool) :
    BddAbove (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y y'}) :=
  ⟨1, by rintro _ ⟨y', -, rfl⟩; exact sup01_le_one y'⟩

theorem le_reach {y y' : ℕ → Bool} (hy' : y' ∈ Good W P z₀ b) (h : Below y y') :
    sup01 y' ≤ reach W P z₀ b y :=
  le_csSup (bddAbove_reach W P z₀ b y) ⟨y', ⟨hy', h⟩, rfl⟩

theorem exists_step (y : Good W P z₀ b) (j : ℕ) :
    ∃ y' : Good W P z₀ b, Below y.val y'.val ∧
      reach W P z₀ b y.val - 1 / (j + 1) < sup01 y'.val := by
  have hne : (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y.val y'}).Nonempty :=
    ⟨_, ⟨y.val, ⟨y.property, fun _ h => h⟩, rfl⟩⟩
  have hlt : reach W P z₀ b y.val - 1 / (j + 1) < reach W P z₀ b y.val := by
    have : (0 : ℝ) < 1 / (j + 1) := by positivity
    linarith
  obtain ⟨_, ⟨y', ⟨hy', hb⟩, rfl⟩, hlt'⟩ := exists_lt_of_lt_csSup hne hlt
  exact ⟨⟨y', hy'⟩, hb, hlt'⟩

/-- A maximizing increasing chain in `Good`, starting at a given point. -/
def chain (y₀ : Good W P z₀ b) : ℕ → Good W P z₀ b
  | 0 => y₀
  | j + 1 => (exists_step W P z₀ b (chain y₀ j) j).choose

theorem chain_succ_spec (y₀ : Good W P z₀ b) (j : ℕ) :
    Below (chain W P z₀ b y₀ j).val (chain W P z₀ b y₀ (j + 1)).val ∧
      reach W P z₀ b (chain W P z₀ b y₀ j).val - 1 / (j + 1) <
        sup01 (chain W P z₀ b y₀ (j + 1)).val :=
  (exists_step W P z₀ b (chain W P z₀ b y₀ j) j).choose_spec

theorem chain_mono (y₀ : Good W P z₀ b) {i j : ℕ} (hij : i ≤ j) :
    Below (chain W P z₀ b y₀ i).val (chain W P z₀ b y₀ j).val := by
  induction hij with
  | refl => exact fun _ h => h
  | step _ ih => exact ih.trans (chain_succ_spec W P z₀ b y₀ _).1

/-- The union of the chain. -/
def chainLim (y₀ : Good W P z₀ b) : ℕ → Bool :=
  open Classical in fun n => decide (∃ j, (chain W P z₀ b y₀ j).val n = true)

theorem chainLim_eq_true (y₀ : Good W P z₀ b) (n : ℕ) :
    chainLim W P z₀ b y₀ n = true ↔ ∃ j, (chain W P z₀ b y₀ j).val n = true := by
  classical
  simp [chainLim]

theorem below_chainLim (y₀ : Good W P z₀ b) (j : ℕ) :
    Below (chain W P z₀ b y₀ j).val (chainLim W P z₀ b y₀) :=
  fun n hn => (chainLim_eq_true W P z₀ b y₀ n).mpr ⟨j, hn⟩

theorem eventually_chain_apply (y₀ : Good W P z₀ b) (n : ℕ) :
    ∀ᶠ j in atTop, (chain W P z₀ b y₀ j).val n = chainLim W P z₀ b y₀ n := by
  by_cases h : ∃ j, (chain W P z₀ b y₀ j).val n = true
  · obtain ⟨j₀, hj₀⟩ := h
    filter_upwards [eventually_ge_atTop j₀] with j hj
    rw [chain_mono W P z₀ b y₀ hj n hj₀]
    exact ((chainLim_eq_true W P z₀ b y₀ n).mpr ⟨j₀, hj₀⟩).symm
  · refine Eventually.of_forall fun j => ?_
    have h1 : (chain W P z₀ b y₀ j).val n = false := by
      push Not at h; simpa using h j
    have h2 : chainLim W P z₀ b y₀ n = false := by
      cases hc : chainLim W P z₀ b y₀ n
      · rfl
      · exact absurd ((chainLim_eq_true W P z₀ b y₀ n).mp hc) h
    rw [h1, h2]

theorem tendsto_sup01_chain (y₀ : Good W P z₀ b) :
    Tendsto (fun j => sup01 (chain W P z₀ b y₀ j).val) atTop
      (𝓝 (sup01 (chainLim W P z₀ b y₀))) := by
  have hmono : Monotone fun j => sup01 (chain W P z₀ b y₀ j).val :=
    fun i j hij => sup01_mono (chain_mono W P z₀ b y₀ hij)
  have hbdd : BddAbove (range fun j => sup01 (chain W P z₀ b y₀ j).val) :=
    ⟨1, by rintro _ ⟨j, rfl⟩; exact sup01_le_one _⟩
  have heq : sup01 (chainLim W P z₀ b y₀) = ⨆ j, sup01 (chain W P z₀ b y₀ j).val := by
    apply le_antisymm
    · refine sup01_le ((sup01_nonneg _).trans (le_ciSup hbdd 0)) fun n hn => ?_
      obtain ⟨j, hj⟩ := (chainLim_eq_true W P z₀ b y₀ n).mp hn
      exact (le_sup01 hj).trans (le_ciSup hbdd j)
    · exact ciSup_le fun j => sup01_mono (below_chainLim W P z₀ b y₀ j)
  rw [heq]
  exact tendsto_atTop_ciSup hmono hbdd

theorem tendsto_chain_rho (y₀ : Good W P z₀ b) :
    Tendsto (fun j => (chain W P z₀ b y₀ j).val) atTop (@nhds _ rho (chainLim W P z₀ b y₀)) := by
  intro U hU
  rw [Filter.mem_map]
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp hU
  have hcoord : ∀ᶠ j in atTop, ∀ n ∈ Finset.range N,
      (chain W P z₀ b y₀ j).val n = chainLim W P z₀ b y₀ n :=
    (Finset.range N).eventually_all.mpr fun n _ => eventually_chain_apply W P z₀ b y₀ n
  have hsup : ∀ᶠ j in atTop,
      |sup01 (chain W P z₀ b y₀ j).val - sup01 (chainLim W P z₀ b y₀)| < ε := by
    have := (tendsto_sup01_chain W P z₀ b y₀).eventually (Metric.ball_mem_nhds _ hε)
    filter_upwards [this] with j hj
    rwa [Real.dist_eq] at hj
  filter_upwards [hcoord, hsup] with j hj1 hj2
  exact hsub ⟨fun n hn => hj1 n (Finset.mem_range.mpr hn), hj2⟩

end Chain

/-- The key step for large frontiers: a closure point outside `W` with prescribed values on `P`.
-/
theorem exists_frontier_point {W : Set (ℕ → Bool)} (hW : IsOpen[rho] W) {b : ℝ} (hb : b ≤ 1)
    (hWb : ∀ z ∈ W, sup01 z ≠ b) {P : Set ℕ} {z₀ : ℕ → Bool} (hz₀W : z₀ ∈ W)
    (hz₀b : sup01 z₀ < b) (hP : ∀ n ∈ P, rat01 n ≤ sup01 z₀) :
    ∃ w, w ∈ closure[rho] W ∧ w ∉ W ∧ ∀ n ∈ P, w n = z₀ n := by
  by_contra! H
  let y₀ : Good W P z₀ b := ⟨z₀, hz₀W, fun _ _ => rfl, hz₀b.le⟩
  set x := chainLim W P z₀ b y₀ with hx
  have hxP : ∀ n ∈ P, x n = z₀ n := by
    intro n hn
    cases hz : z₀ n
    · cases hc : x n
      · rfl
      obtain ⟨j, hj⟩ := (chainLim_eq_true W P z₀ b y₀ n).mp hc
      rw [(chain W P z₀ b y₀ j).property.2.1 n hn, hz] at hj
      exact (Bool.false_ne_true hj).elim
    · exact (chainLim_eq_true W P z₀ b y₀ n).mpr ⟨0, hz⟩
  have hxcl : x ∈ closure[rho] W :=
    @mem_closure_of_tendsto _ rho _ _ _ _ _ _ (tendsto_chain_rho W P z₀ b y₀)
      (Eventually.of_forall fun j => (chain W P z₀ b y₀ j).property.1)
  have hxW : x ∈ W := by
    by_contra hxW
    obtain ⟨n, hn, hne⟩ := H x hxcl hxW
    exact hne (hxP n hn)
  have htb : sup01 x ≤ b :=
    le_of_tendsto' (tendsto_sup01_chain W P z₀ b y₀) fun j => (chain W P z₀ b y₀ j).property.2.2
  have htb' : sup01 x < b := lt_of_le_of_ne htb (hWb x hxW)
  have hz₀x : sup01 z₀ ≤ sup01 x := sup01_mono (below_chainLim W P z₀ b y₀ 0)
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp (@IsOpen.mem_nhds _ rho _ _ hW hxW)
  have hlt : sup01 x < min b (sup01 x + ε) := lt_min htb' (by linarith)
  obtain ⟨n, hNn, hn⟩ := exists_rat01_mem (sup01_nonneg x) hlt
    ((min_le_left _ _).trans hb) N
  have hnb : rat01 n < b := hn.2.trans_le (min_le_left _ _)
  have hnε : rat01 n < sup01 x + ε := hn.2.trans_le (min_le_right _ _)
  have hnP : n ∉ P := fun h => by linarith [hP n h, hn.1]
  set x' := Function.update x n true with hx'
  have hsupx' : sup01 x' = rat01 n := by
    rw [hx', sup01_update_true, max_eq_right hn.1.le]
  have hx'W : x' ∈ W := by
    refine hsub ⟨fun m hm => ?_, ?_⟩
    · rw [hx', Function.update_of_ne (by omega)]
    · rw [hsupx', abs_lt]; constructor <;> linarith [hn.1]
  have hx'good : x' ∈ Good W P z₀ b := by
    refine ⟨hx'W, fun m hm => ?_, by rw [hsupx']; exact hnb.le⟩
    rw [hx', Function.update_of_ne (by rintro rfl; exact hnP hm)]
    exact hxP m hm
  have hbelow : ∀ j, Below (chain W P z₀ b y₀ j).val x' := by
    intro j m hm
    rcases eq_or_ne m n with rfl | hmn
    · simp [hx']
    · rw [hx', Function.update_of_ne hmn]
      exact below_chainLim W P z₀ b y₀ j m hm
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (sub_pos.mpr hn.1)
  have h1 := (chain_succ_spec W P z₀ b y₀ j).2
  have h2 := le_reach W P z₀ b hx'good (hbelow j)
  have h3 : sup01 (chain W P z₀ b y₀ (j + 1)).val ≤ sup01 x :=
    sup01_mono (below_chainLim W P z₀ b y₀ (j + 1))
  rw [hsupx'] at h2
  linarith

/-- **Large frontiers.** A `rho`-open set containing a point of height in `(0, b)` and no point of
height `b` has uncountably many `rho`-closure points outside itself. -/
theorem not_countable_closure_diff {W : Set (ℕ → Bool)} (hW : IsOpen[rho] W) {b : ℝ}
    (hb : b ≤ 1) (hWb : ∀ z ∈ W, sup01 z ≠ b) {x : ℕ → Bool} (hxW : x ∈ W)
    (hx0 : 0 < sup01 x) (hxb : sup01 x < b) :
    ¬ (closure[rho] W \ W).Countable := by
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp (@IsOpen.mem_nhds _ rho _ _ hW hxW)
  set P := {n | N ≤ n ∧ rat01 n < sup01 x / 2} with hPdef
  have hPinf : P.Infinite := infinite_lowIndices (by linarith) (by linarith [sup01_le_one x]) N
  have hK : ∀ z ∈ agreeOff P x, z ∈ W ∧ sup01 z = sup01 x := by
    intro z hz
    have hs := sup01_of_mem_agreeOff hx0 hz
    refine ⟨hsub ⟨fun n hn => hz n fun h => absurd h.1 (by omega), ?_⟩, hs⟩
    rw [hs, sub_self, abs_zero]; exact hε
  have hpt : ∀ z ∈ agreeOff P x, ∃ w, w ∈ closure[rho] W ∧ w ∉ W ∧ ∀ n ∈ P, w n = z n := by
    intro z hz
    obtain ⟨hzW, hzs⟩ := hK z hz
    refine exists_frontier_point hW hb hWb hzW (by rw [hzs]; exact hxb) fun n hn => ?_
    rw [hzs]; linarith [hn.2]
  choose! w hw using hpt
  intro hcount
  apply not_countable_agreeOff hPinf x
  refine MapsTo.countable_of_injOn (f := w) (t := closure[rho] W \ W)
    (fun z hz => ⟨(hw z hz).1, (hw z hz).2.1⟩) ?_ hcount
  intro z hz z' hz' he
  funext n
  by_cases hn : n ∈ P
  · rw [← (hw z hz).2.2 n hn, ← (hw z' hz').2.2 n hn, he]
  · rw [hz n hn, hz' n hn]

end TopologyByExample.Dimension.Wage
