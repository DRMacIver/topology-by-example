/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AffineMaps
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Tactic.FinCases

/-!
# Continuous families of tripods

Let `W` be a path connected topological group containing an arc which starts at zero. In the fifth
power of `W` any three points are the ends of a continuous family of tripods, indexed by the unit
interval, such that every point lies on only finitely many legs of the family. A leg first writes
its index into a coordinate, copies it to a second one, and then clears the first, while a third
coordinate serves as a clock at each stage. The same follows for products with path connected
spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval NNReal

namespace TopologyByExample.SharpGraphs

/-- The parameter of a leg: it runs from three to zero. -/
noncomputable def legTime (τ : ℝ≥0) : ℝ := 3 / (1 + τ)

theorem continuous_legTime : Continuous legTime := by
  unfold legTime
  refine continuous_const.div (by fun_prop) fun τ ↦ ?_
  positivity

theorem legTime_zero : legTime 0 = 3 := by simp [legTime]

theorem legTime_pos (τ : ℝ≥0) : 0 < legTime τ := by unfold legTime; positivity

theorem legTime_le (τ : ℝ≥0) : legTime τ ≤ 3 := by
  unfold legTime
  exact div_le_self (by norm_num) (by linarith [τ.coe_nonneg])

theorem legTime_injective : Injective legTime := by
  intro a b h
  have ha : (1 + (a : ℝ)) ≠ 0 := by positivity
  have hb : (1 + (b : ℝ)) ≠ 0 := by positivity
  unfold legTime at h
  rw [div_eq_div_iff ha hb] at h
  exact NNReal.coe_injective (by linarith)

theorem tendsto_legTime : Tendsto legTime atTop (𝓝 0) := by
  refine tendsto_const_nhds.div_atTop ?_
  exact tendsto_atTop_add_const_left _ _ (NNReal.tendsto_coe_atTop.mpr tendsto_id)

/-- In a path connected space all points can be moved to one point simultaneously. -/
theorem exists_legs {Z : Type} [TopologicalSpace Z] [PathConnectedSpace Z] (x : Fin 3 → Z) :
    ∃ leg : Fin 3 × I × ℝ≥0 → Z, Continuous leg ∧
      (∀ i s, Tendsto (fun τ ↦ leg (i, s, τ)) atTop (𝓝 (x i))) ∧
      ∀ i j s, leg (i, s, 0) = leg (j, s, 0) := by
  let c (i : Fin 3) : Path (x i) (x 0) := (PathConnectedSpace.joined (x i) (x 0)).somePath
  refine ⟨fun π ↦ (c π.1).extend (legTime π.2.2), ?_, fun i s ↦ ?_, fun i j s ↦ ?_⟩
  · refine continuous_prod_of_discrete_left.mpr fun i ↦ ?_
    exact (c i).continuous_extend.comp (continuous_legTime.comp continuous_snd)
  · have := ((c i).continuous_extend.tendsto 0).comp tendsto_legTime
    rwa [(c i).extend_zero] at this
  · simp only [legTime_zero]
    rw [(c i).extend_of_one_le (by norm_num), (c j).extend_of_one_le (by norm_num)]

section Five

variable {W : Type} [AddCommGroup W] [TopologicalSpace W] [IsTopologicalAddGroup W]

/-- The three successive clocks. -/
noncomputable def clock (n : ℝ) (v : ℝ) : ℝ := max 0 (min (v - n) 1)

theorem continuous_clock (n : ℝ) : Continuous (clock n) := by unfold clock; fun_prop

theorem clock_mem (n v : ℝ) : clock n v ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩

theorem clock_of_le {n v : ℝ} (h : v ≤ n) : clock n v = 0 :=
  max_eq_left ((min_le_left _ _).trans (by linarith))

theorem clock_of_ge {n v : ℝ} (h : n + 1 ≤ v) : clock n v = 1 := by
  unfold clock
  rw [min_eq_right (by linarith), max_eq_right zero_le_one]

theorem clock_of_mem {n v : ℝ} (h : v ∈ Icc n (n + 1)) : clock n v = v - n := by
  unfold clock
  rw [min_eq_left (by linarith [h.2]), max_eq_right (by linarith [h.1])]

/-- The programme of one leg: `c` clears the coordinates, `g` is an arc, `s` is the index of the
leg and `v` is the time. -/
noncomputable def programme (g : ℝ → W) (c : Fin 5 → ℝ → W) (s v : ℝ) : Fin 5 → W :=
  ![c 0 (clock 2 v) + g (clock 0 v * (1 - clock 2 v)),
    c 1 (clock 2 v) + g (s * (clock 0 v * (1 - clock 2 v))),
    c 2 (clock 1 v) + g (s * clock 1 v),
    c 3 (clock 2 v) + g (clock 1 v * (1 - clock 2 v)),
    c 4 (clock 1 v) + g (clock 2 v)]

theorem continuous_programme {g : ℝ → W} (hg : Continuous g) {c : Fin 5 → ℝ → W}
    (hc : ∀ n, Continuous (c n)) : Continuous fun q : ℝ × ℝ ↦ programme g c q.1 q.2 := by
  have h := continuous_clock
  have h0 : Continuous fun q : ℝ × ℝ ↦ clock 0 q.2 := (h 0).comp continuous_snd
  have h1 : Continuous fun q : ℝ × ℝ ↦ clock 1 q.2 := (h 1).comp continuous_snd
  have h2 : Continuous fun q : ℝ × ℝ ↦ clock 2 q.2 := (h 2).comp continuous_snd
  refine continuous_pi fun n ↦ ?_
  fin_cases n
  · exact ((hc 0).comp h2).add (hg.comp (h0.mul (continuous_const.sub h2)))
  · exact ((hc 1).comp h2).add
      (hg.comp (continuous_fst.mul (h0.mul (continuous_const.sub h2))))
  · exact ((hc 2).comp h1).add (hg.comp (continuous_fst.mul h1))
  · exact ((hc 3).comp h2).add (hg.comp (h1.mul (continuous_const.sub h2)))
  · exact ((hc 4).comp h1).add (hg.comp h2)

omit [TopologicalSpace W] [IsTopologicalAddGroup W] in
theorem programme_zero {g : ℝ → W} (h0 : g 0 = 0) (c : Fin 5 → ℝ → W) (s : ℝ) :
    programme g c s 0 = fun n ↦ c n 0 := by
  unfold programme
  rw [clock_of_le (n := 0) le_rfl, clock_of_le (n := 1) zero_le_one,
    clock_of_le (n := 2) zero_le_two]
  simp only [zero_mul, mul_zero, h0, add_zero]
  funext n
  fin_cases n <;> rfl

omit [TopologicalSpace W] [IsTopologicalAddGroup W] in
theorem programme_three {g : ℝ → W} (h0 : g 0 = 0) {c : Fin 5 → ℝ → W} (hc : ∀ n, c n 1 = 0)
    (s : ℝ) : programme g c s 3 = ![0, 0, g s, 0, g 1] := by
  unfold programme
  rw [clock_of_ge (n := 0) (by norm_num), clock_of_ge (n := 1) (by norm_num),
    clock_of_ge (n := 2) (by norm_num)]
  simp only [sub_self, mul_zero, mul_one, h0, hc, add_zero, zero_add]

omit [TopologicalSpace W] [IsTopologicalAddGroup W] in
/-- During each stage the programme determines the index and the time. -/
theorem programme_inj {g : ℝ → W} (hg : InjOn g (Icc 0 1)) {c : Fin 5 → ℝ → W}
    {n : ℝ} (hn : n = 0 ∨ n = 1 ∨ n = 2)
    {s s' v v' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (hv0 : 0 < v) (hv : v ∈ Icc n (n + 1)) (hv' : v' ∈ Icc n (n + 1))
    (h : programme g c s v = programme g c s' v') : s = s' ∧ v = v' := by
  have key {a b : ℝ} {x : W} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
      (h : x + g a = x + g b) : a = b := hg ha hb (add_left_cancel h)
  have e0 := congrFun h 0
  have e1 := congrFun h 1
  have e2 := congrFun h 2
  have e3 := congrFun h 3
  have e4 := congrFun h 4
  simp only [programme, Matrix.cons_val] at e0 e1 e2 e3 e4
  rcases hn with rfl | rfl | rfl
  · have a1 : clock 2 v = 0 := clock_of_le (by linarith [hv.2])
    have a2 : clock 2 v' = 0 := clock_of_le (by linarith [hv'.2])
    rw [a1, a2, clock_of_mem hv, clock_of_mem hv'] at e0 e1
    simp only [sub_zero, mul_one] at e0 e1
    have b1 : v ∈ Icc (0 : ℝ) 1 := by simpa using hv
    have b2 : v' ∈ Icc (0 : ℝ) 1 := by simpa using hv'
    obtain rfl := key b1 b2 e0
    exact ⟨mul_right_cancel₀ hv0.ne' (key (unitInterval.mul_mem hs b1)
      (unitInterval.mul_mem hs' b1) e1), rfl⟩
  · have a1 : clock 2 v = 0 := clock_of_le (by linarith [hv.2])
    have a2 : clock 2 v' = 0 := clock_of_le (by linarith [hv'.2])
    have a3 : clock 0 v = 1 := clock_of_ge (by linarith [hv.1])
    have a4 : clock 0 v' = 1 := clock_of_ge (by linarith [hv'.1])
    rw [a1, a2, clock_of_mem hv, clock_of_mem hv'] at e3
    rw [a1, a2, a3, a4] at e1
    simp only [sub_zero, mul_one] at e1 e3
    refine ⟨key hs hs' e1, ?_⟩
    have := key ⟨by linarith [hv.1], by linarith [hv.2]⟩
      ⟨by linarith [hv'.1], by linarith [hv'.2]⟩ e3
    linarith
  · have a1 : clock 1 v = 1 := clock_of_ge (by linarith [hv.1])
    have a2 : clock 1 v' = 1 := clock_of_ge (by linarith [hv'.1])
    rw [a1, a2, clock_of_mem hv, clock_of_mem hv'] at e4
    rw [a1, a2] at e2
    simp only [mul_one] at e2
    refine ⟨key hs hs' e2, ?_⟩
    have := key ⟨by linarith [hv.1], by linarith [hv.2]⟩
      ⟨by linarith [hv'.1], by linarith [hv'.2]⟩ e4
    linarith

/-- Any three points of the fifth power are the ends of a family of tripods with countable
fibres. -/
theorem exists_legs_five [PathConnectedSpace W] {g : ℝ → W} (hg : Continuous g)
    (hinj : InjOn g (Icc 0 1)) (h0 : g 0 = 0) (x : Fin 3 → Fin 5 → W) :
    ∃ leg : Fin 3 × I × ℝ≥0 → Fin 5 → W, Continuous leg ∧
      (∀ i s, Tendsto (fun τ ↦ leg (i, s, τ)) atTop (𝓝 (x i))) ∧
      (∀ i j s, leg (i, s, 0) = leg (j, s, 0)) ∧ ∀ y, {π | leg π = y}.Countable := by
  let c (i : Fin 3) (n : Fin 5) : Path (x i n) 0 :=
    (PathConnectedSpace.joined (x i n) 0).somePath
  obtain ⟨L, hLd⟩ : ∃ L : Fin 3 → ℝ → ℝ → Fin 5 → W,
      ∀ i s v, L i s v = programme g (fun n ↦ (c i n).extend) s v := ⟨_, fun _ _ _ ↦ rfl⟩
  have hL (i) : Continuous fun q : ℝ × ℝ ↦ L i q.1 q.2 := by
    simp only [hLd]
    exact continuous_programme hg fun n ↦ (c i n).continuous_extend
  refine ⟨fun π ↦ L π.1 π.2.1 (legTime π.2.2), ?_, fun i s ↦ ?_, fun i j s ↦ ?_, fun y ↦ ?_⟩
  · refine continuous_prod_of_discrete_left.mpr fun i ↦ ?_
    have h1 : Continuous fun ρ : I × ℝ≥0 ↦ ((ρ.1 : ℝ), legTime ρ.2) :=
      (continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_legTime.comp continuous_snd)
    exact (hL i).comp h1
  · have h1 : Tendsto (fun τ ↦ ((s : ℝ), legTime τ)) atTop (𝓝 ((s : ℝ), 0)) :=
      tendsto_const_nhds.prodMk_nhds tendsto_legTime
    have := ((hL i).tendsto _).comp h1
    have e : L i s 0 = x i :=
      (hLd _ _ _).trans <| (programme_zero h0 _ _).trans (funext fun n ↦ (c i n).extend_zero)
    rwa [e] at this
  · have e (i) : L i s 3 = ![0, 0, g s, 0, g 1] :=
      (hLd _ _ _).trans <| programme_three h0 (fun n ↦ (c i n).extend_one) _
    simp only [legTime_zero, e]
  · let S (i : Fin 3) (n : Fin 3) : Set (Fin 3 × I × ℝ≥0) :=
      {π | π.1 = i ∧ legTime π.2.2 ∈ Icc (n.val : ℝ) (n.val + 1) ∧
        L π.1 π.2.1 (legTime π.2.2) = y}
    have hS (i n) : (S i n).Subsingleton := by
      rintro ⟨i, s, τ⟩ ⟨rfl, h1, h2⟩ ⟨j, s', τ'⟩ ⟨h, h1', h2'⟩
      obtain rfl : j = i := h
      have hn : ((n.val : ℕ) : ℝ) = 0 ∨ ((n.val : ℕ) : ℝ) = 1 ∨ ((n.val : ℕ) : ℝ) = 2 := by
        fin_cases n <;> simp
      obtain ⟨e1, e2⟩ := programme_inj hinj hn s.property s'.property (legTime_pos τ) h1 h1'
        (by rw [← hLd j, ← hLd j]; exact h2.trans h2'.symm)
      rw [Subtype.ext e1, legTime_injective e2]
    refine (countable_iUnion fun i ↦ countable_iUnion fun n ↦
      (hS i n).countable).mono fun π hπ ↦ ?_
    refine mem_iUnion₂.mpr ⟨π.1, ?_⟩
    have h1 := legTime_pos π.2.2
    have h2 := legTime_le π.2.2
    rcases le_total (legTime π.2.2) 1 with h | h
    · exact ⟨0, rfl, ⟨by simpa using h1.le, by simpa using h⟩, hπ⟩
    rcases le_total (legTime π.2.2) 2 with h' | h'
    · exact ⟨1, rfl, ⟨by simpa using h, by norm_num; exact h'⟩, hπ⟩
    · exact ⟨2, rfl, ⟨by simpa using h', by norm_num; exact h2⟩, hπ⟩

end Five

/-- Families of tripods in a product. Each visible factor consists of a fifth power and of a
path connected factor; the remaining factor is path connected and invisible. -/
theorem nonempty_tripod {K : Type} {W : K → Type} [∀ k, AddCommGroup (W k)]
    [∀ k, TopologicalSpace (W k)] [∀ k, IsTopologicalAddGroup (W k)]
    [∀ k, PathConnectedSpace (W k)] {g : ∀ k, ℝ → W k} (hg : ∀ k, Continuous (g k))
    (hinj : ∀ k, InjOn (g k) (Icc 0 1)) (h0 : ∀ k, g k 0 = 0)
    {M : K → Type} [∀ k, TopologicalSpace (M k)] [∀ k, PathConnectedSpace (M k)]
    {U : Type} [TopologicalSpace U] [PathConnectedSpace U] {V : K → Type}
    (vis : ∀ k, (∀ k, (Fin 5 → W k) × M k) × U → V k) (hvis : ∀ k e e', vis k e = vis k e' →
      (e.1 k).1 = (e'.1 k).1) (x : Fin 3 → (∀ k, (Fin 5 → W k) × M k) × U) :
    Nonempty (Tripod vis x) := by
  choose l hl1 hl2 hl3 hl4 using fun k ↦
    exists_legs_five (hg k) (hinj k) (h0 k) fun i ↦ ((x i).1 k).1
  choose m hm1 hm2 hm3 using fun k ↦ exists_legs fun i ↦ ((x i).1 k).2
  obtain ⟨u, hu1, hu2, hu3⟩ := exists_legs fun i ↦ (x i).2
  refine ⟨⟨fun π ↦ (fun k ↦ (l k π, m k π), u π), ?_, fun i s ↦ ?_, fun i j s ↦ ?_,
    fun k y ↦ ?_⟩⟩
  · exact (continuous_pi fun k ↦ (hl1 k).prodMk (hm1 k)).prodMk hu1
  · exact (tendsto_pi_nhds.mpr fun k ↦ (hl2 k i s).prodMk_nhds (hm2 k i s)).prodMk_nhds (hu2 i s)
  · exact Prod.ext (funext fun k ↦ Prod.ext (hl3 k i j s) (hm3 k i j s)) (hu3 i j s)
  · rcases ({π | vis k (fun k ↦ (l k π, m k π), u π) = y}).eq_empty_or_nonempty with h | ⟨π₀, h₀⟩
    · exact h ▸ countable_empty
    · exact (hl4 k (l k π₀)).mono fun π hπ ↦ hvis k _ _ (Eq.trans hπ (Eq.symm h₀))

end TopologyByExample.SharpGraphs
