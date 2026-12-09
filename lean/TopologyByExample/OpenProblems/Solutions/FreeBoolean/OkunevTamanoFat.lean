/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Fat sets of points of `ℝⁿ`

A set `F` of points of `ι → ℝ` is *fat* (`IsFat F`) if, for every set `U` of fewer than continuum
many reals, some point of `F` has no coordinate in `U`. Fat closed sets are the test sets in the
Okunev–Tamano criterion for the finite powers of a space of Michael-line type to be Lindelöf.

The main result, `IsSplitting.isFat`, gives a sufficient condition. Call `F` *splitting* if every
nonempty relatively open piece of `F` contains, for every point `p`, a point all of whose
coordinates differ from those of `p`. A nonempty closed splitting set is fat: a binary tree of
closed balls with centres in `F`, whose two children have disjoint coordinate intervals, induces a
map from the Cantor space `ℕ → Bool` into `F` all of whose coordinate maps are injective, and fewer
than continuum many branches can have a coordinate in a set of fewer than continuum many reals.

This is the Cantor-set step in the proof of Theorem 1.12 of Okunev and Tamano. There the
injective maps from the Cantor set come from a theorem of Przymusiński, applied to the closure of
an uncountable closed discrete set given by Baturov's theorem; here they are built directly from
the splitting property.

## References

* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916 (Theorem 1.12).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Metric Cardinal PiNat
open scoped Topology

namespace TopologyByExample.FreeBoolean

variable {ι : Type}

/-- A set `F` of points of `ι → ℝ` is *fat* if, for every set `U` of fewer than continuum many
reals, some point of `F` has no coordinate in `U`. -/
def IsFat (F : Set (ι → ℝ)) : Prop :=
  ∀ U : Set ℝ, #U < 𝔠 → ∃ p ∈ F, ∀ i, p i ∉ U

/-- A set `F` of points of `ι → ℝ` is *splitting* if every nonempty relatively open piece of `F`
contains, for every point `p`, a point all of whose coordinates differ from those of `p`. -/
def IsSplitting (F : Set (ι → ℝ)) : Prop :=
  ∀ V : Set (ι → ℝ), IsOpen V → (V ∩ F).Nonempty → ∀ p : ι → ℝ, ∃ q ∈ V ∩ F, ∀ i, q i ≠ p i

/-- One splitting step: near a point `c` of a splitting set there is a second point `q` of the set,
and a radius `s`, such that the closed balls of radius `s` about `c` and `q` lie in the ball of
radius `r` about `c` and have disjoint coordinate intervals. -/
theorem IsSplitting.exists_split [Fintype ι] {F : Set (ι → ℝ)} (hF : IsSplitting F)
    {c : ι → ℝ} (hc : c ∈ F) {r : ℝ} (hr : 0 < r) :
    ∃ q ∈ F, ∃ s : ℝ, 0 < s ∧ s ≤ r / 4 ∧ dist q c < r / 2 ∧ ∀ i, 2 * s < |q i - c i| := by
  obtain ⟨q, ⟨hqV, hqF⟩, hq⟩ :=
    hF (ball c (r / 2)) isOpen_ball ⟨c, mem_ball_self (by positivity), hc⟩ c
  have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), ∀ i, 2 * s < |q i - c i| := by
    rw [Filter.eventually_all]
    intro i
    have hpos : 0 < |q i - c i| := abs_pos.2 (sub_ne_zero.2 (hq i))
    have ht : Tendsto (fun s : ℝ => 2 * s) (𝓝[>] 0) (𝓝 0) := by
      have := ((continuous_const_mul (2 : ℝ)).tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
      simpa using this
    exact ht.eventually (gt_mem_nhds hpos)
  have h2 : ∀ᶠ s in 𝓝[>] (0 : ℝ), s ≤ r / 4 :=
    nhdsWithin_le_nhds (ge_mem_nhds (by positivity : (0 : ℝ) < r / 4))
  have h3 : ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < s := self_mem_nhdsWithin
  obtain ⟨s, hs1, hs2, hs3⟩ := (h1.and (h2.and h3)).exists
  exact ⟨q, hqF, s, hs3, hs2, hqV, hs1⟩

/-- A nonempty closed splitting set admits a map from the Cantor space `ℕ → Bool` into it all of
whose coordinate maps are injective. -/
theorem IsSplitting.exists_cantor_map [Finite ι] {F : Set (ι → ℝ)} (hF : IsSplitting F)
    (hFc : IsClosed F) (hne : F.Nonempty) :
    ∃ f : (ℕ → Bool) → ι → ℝ, (∀ x, f x ∈ F) ∧
      ∀ i, Function.Injective fun x => f x i := by
  classical
  have := Fintype.ofFinite ι
  obtain ⟨c₀, hc₀⟩ := hne
  have step : ∀ (c : ι → ℝ) (r : ℝ), ∃ q : ι → ℝ, ∃ s : ℝ, c ∈ F → 0 < r →
      (q ∈ F ∧ 0 < s ∧ s ≤ r / 4 ∧ dist q c < r / 2 ∧ ∀ i, 2 * s < |q i - c i|) := by
    intro c r
    by_cases h : c ∈ F ∧ 0 < r
    · obtain ⟨q, hq, s, hs⟩ := hF.exists_split h.1 h.2
      exact ⟨q, s, fun _ _ => ⟨hq, hs⟩⟩
    · exact ⟨c, r, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose qf sf hqs using step
  let child : Bool → (ι → ℝ) × ℝ → (ι → ℝ) × ℝ :=
    fun b x => (if b then qf x.1 x.2 else x.1, sf x.1 x.2)
  let node : List Bool → (ι → ℝ) × ℝ := fun l => l.foldr child (c₀, 1)
  have node_cons : ∀ b l, node (b :: l) = child b (node l) := fun _ _ => rfl
  have hinv : ∀ l, (node l).1 ∈ F ∧ 0 < (node l).2 ∧ (node l).2 ≤ (1 / 4 : ℝ) ^ l.length := by
    intro l
    induction l with
    | nil => exact ⟨hc₀, one_pos, by simp [node]⟩
    | cons b l ih =>
      obtain ⟨h1, h2, h3, -, -⟩ := hqs _ _ ih.1 ih.2.1
      rw [node_cons]
      refine ⟨?_, h2, ?_⟩
      · cases b
        · exact ih.1
        · exact h1
      · simp only [child, List.length_cons, pow_succ]
        nlinarith [ih.2.2]
  have hnest : ∀ l b, closedBall (node (b :: l)).1 (node (b :: l)).2 ⊆
      closedBall (node l).1 (node l).2 := by
    intro l b
    obtain ⟨-, h2, h3, h4, -⟩ := hqs _ _ (hinv l).1 (hinv l).2.1
    have hr := (hinv l).2.1
    rw [node_cons]
    cases b
    · exact closedBall_subset_closedBall (by simp only [child]; linarith)
    · refine closedBall_subset_closedBall' ?_
      simp only [child, ↓reduceIte]
      linarith
  have hsep : ∀ l (y z : ι → ℝ), y ∈ closedBall (node (false :: l)).1 (node (false :: l)).2 →
      z ∈ closedBall (node (true :: l)).1 (node (true :: l)).2 → ∀ i, y i ≠ z i := by
    intro l y z hy hz i hyz
    obtain ⟨-, -, -, -, h5⟩ := hqs _ _ (hinv l).1 (hinv l).2.1
    rw [node_cons] at hy hz
    simp only [child, mem_closedBall, ↓reduceIte, Bool.false_eq_true] at hy hz
    have hy' : |y i - (node l).1 i| ≤ sf (node l).1 (node l).2 :=
      (Real.dist_eq _ _ ▸ dist_le_pi_dist y (node l).1 i).trans hy
    have hz' : |z i - qf (node l).1 (node l).2 i| ≤ sf (node l).1 (node l).2 :=
      (Real.dist_eq _ _ ▸ dist_le_pi_dist z _ i).trans hz
    have h5 := h5 i
    rw [hyz] at hy'
    have : |qf (node l).1 (node l).2 i - (node l).1 i| ≤
        |z i - qf (node l).1 (node l).2 i| + |z i - (node l).1 i| := by
      calc |qf (node l).1 (node l).2 i - (node l).1 i|
          = |(z i - (node l).1 i) - (z i - qf (node l).1 (node l).2 i)| := by ring_nf
        _ ≤ |z i - (node l).1 i| + |z i - qf (node l).1 (node l).2 i| := abs_sub _ _
        _ = _ := add_comm _ _
    linarith
  let A : List Bool → Set (ι → ℝ) := fun l => closedBall (node l).1 (node l).2 ∩ F
  have hanti : CantorScheme.ClosureAntitone A := by
    intro l b
    refine (closure_inter_subset_inter_closure _ _).trans ?_
    rw [isClosed_closedBall.closure_eq, hFc.closure_eq]
    exact inter_subset_inter_left _ (hnest l b)
  have hdiam : CantorScheme.VanishingDiam A := by
    intro x
    have hbound : ∀ n, Metric.ediam (A (res x n)) ≤ ENNReal.ofReal (2 * (1 / 4 : ℝ) ^ n) := by
      intro n
      refine Metric.ediam_le fun y hy z hz => ?_
      rw [edist_dist]
      refine ENNReal.ofReal_le_ofReal ?_
      have h := (hinv (res x n)).2.2
      rw [res_length] at h
      calc dist y z ≤ dist y (node (res x n)).1 + dist z (node (res x n)).1 :=
            dist_triangle_right _ _ _
        _ ≤ (node (res x n)).2 + (node (res x n)).2 := add_le_add hy.1 hz.1
        _ ≤ 2 * (1 / 4 : ℝ) ^ n := by linarith
    have hlim : Tendsto (fun n : ℕ => ENNReal.ofReal (2 * (1 / 4 : ℝ) ^ n)) atTop (𝓝 0) := by
      have : Tendsto (fun n : ℕ => 2 * (1 / 4 : ℝ) ^ n) atTop (𝓝 0) := by
        simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
          (by norm_num)).const_mul (2 : ℝ)
      simpa using (ENNReal.tendsto_ofReal this)
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim (fun _ => bot_le)
      hbound
  have hnonempty : ∀ l, (A l).Nonempty := fun l =>
    ⟨(node l).1, mem_closedBall_self (hinv l).2.1.le, (hinv l).1⟩
  have hdom := CantorScheme.ClosureAntitone.map_of_vanishingDiam hdiam hanti hnonempty
  let f : (ℕ → Bool) → ι → ℝ := fun x => (CantorScheme.inducedMap A).2 ⟨x, hdom ▸ Set.mem_univ x⟩
  have hf : ∀ x n, f x ∈ A (res x n) := fun x n =>
    CantorScheme.map_mem (A := A) ⟨x, hdom ▸ Set.mem_univ x⟩ n
  refine ⟨f, fun x => (hf x 0).2, fun i x y hxy => ?_⟩
  by_contra hne
  have hex : ∃ n, x n ≠ y n := by
    by_contra h
    exact hne (funext fun m => not_not.1 fun hm => h ⟨m, hm⟩)
  let n := Nat.find hex
  have hres : res x n = res y n := res_eq_res.2 fun m hm => not_not.1 (Nat.find_min hex hm)
  have hn : x n ≠ y n := Nat.find_spec hex
  have hx := (hf x (n + 1)).1
  have hy := (hf y (n + 1)).1
  rw [res_succ] at hx hy
  rw [hres] at hx
  simp only at hxy
  cases hxn : x n <;> cases hyn : y n <;> rw [hxn, hyn] at hn <;> simp only [ne_eq,
    not_true_eq_false] at hn
  · rw [hxn] at hx; rw [hyn] at hy
    exact hsep _ _ _ hx hy i hxy
  · rw [hxn] at hx; rw [hyn] at hy
    exact hsep _ _ _ hy hx i hxy.symm

/-- **A nonempty closed splitting set is fat.** -/
theorem IsSplitting.isFat [Finite ι] {F : Set (ι → ℝ)} (hF : IsSplitting F) (hFc : IsClosed F)
    (hne : F.Nonempty) : IsFat F := by
  obtain ⟨f, hfF, hinj⟩ := hF.exists_cantor_map hFc hne
  intro U hU
  have hbad : #(⋃ i, {x : ℕ → Bool | f x i ∈ U}) < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt ?_
    have h1 : ⨆ i, #{x : ℕ → Bool | f x i ∈ U} ≤ #U := by
      refine ciSup_le' fun i => ?_
      refine mk_le_of_injective
        (f := fun x : {x : ℕ → Bool | f x i ∈ U} => (⟨f x i, x.property⟩ : U))
        fun a b hab => Subtype.ext (hinj i (congrArg Subtype.val hab))
    have h2 : #ι < 𝔠 := (lt_aleph0_of_finite ι).trans aleph0_lt_continuum
    exact mul_lt_of_lt aleph0_le_continuum h2 (h1.trans_lt hU)
  have hall : (⋃ i, {x : ℕ → Bool | f x i ∈ U}) ≠ Set.univ := by
    intro h
    rw [h, Cardinal.mk_univ] at hbad
    have : #(ℕ → Bool) = 𝔠 := by
      rw [← Cardinal.power_def, mk_bool, mk_nat]
      exact two_power_aleph0
    exact (lt_irrefl _ (this ▸ hbad))
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 hall
  simp only [mem_iUnion, Set.mem_ofPred_eq, not_exists] at hx
  exact ⟨f x, hfF x, hx⟩

end TopologyByExample.FreeBoolean
