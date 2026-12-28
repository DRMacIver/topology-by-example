/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePoint
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Tactic.Linarith

/-!
# Choosing deformations by adaptive open covers

Each successive deformation speeds up the time parameter and is supported on
a smaller ball. An adaptive selection from increasing open covers makes the
compositions eventually constant at every argument. This avoids any assumption
of completeness on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

universe u v

variable {X : Type u} [MetricSpace X] {a : X} {Y : Type v} [TopologicalSpace Y]
  {f : Y → X} {K : Set Y}

private def rate (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem rate_pos (n : ℕ) : 0 < rate n :=
  one_div_pos.mpr (by positivity)

private theorem rate_anti : Antitone rate := by
  intro i j hij
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij)

private def fast (n : ℕ) (t : I) : I := Set.projIcc 0 1 zero_le_one ((t : ℝ) / rate n)

private theorem continuous_fast (n : ℕ) : Continuous (fast n) :=
  continuous_projIcc.comp (continuous_subtypeVal.div_const _)

private theorem fast_zero (n : ℕ) : fast n 0 = 0 :=
  projIcc_eq_zero.mpr (by rw [Set.Icc.coe_zero, zero_div])

private theorem fast_one {n : ℕ} {t : I} (ht : rate n ≤ t) : fast n t = 1 :=
  projIcc_eq_one.mpr ((one_le_div (rate_pos n)).mpr ht)

private structure Stage (a : X) (f : Y → X) (K : Set Y) where
  n : ℕ
  cap : ℝ
  pos : 0 < cap
  inside : f ⁻¹' ball a cap ⊆ K
  F : Y × I → X
  cont : Continuous F
  start : ∀ y, F (y, 0) = f y
  off : ∀ y ∉ K, ∀ t, F (y, t) = f y
  safe : ∀ (y : Y) (t : I), rate n ≤ t → F (y, t) ≠ a

private theorem initial (h : SmallPushes a) (hf : Continuous f) {U : Set X}
    (ho : IsOpen U) (ha : a ∈ U) (hk : f ⁻¹' U ⊆ K) :
    ∃ s : Stage a f K, s.n = 0 := by
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds ha)
  obtain ⟨H, hH, hz, -, hm, hu⟩ := h.localize ho ha hr
  refine ⟨⟨0, r, hr, (preimage_mono hb).trans hk, fun p ↦ H (f p.1, fast 0 p.2),
    hH.comp ((hf.comp continuous_fst).prodMk ((continuous_fast 0).comp continuous_snd)),
    ?_, ?_, ?_⟩, rfl⟩
  · intro y
    simp only [fast_zero, hz]
  · exact fun y hy t ↦ hu _ (fun hm ↦ hy (hk hm)) _
  · intro y t ht
    simpa only [fast_one ht] using hm (f y)

private structure After (s : Stage a f K) (j : ℕ) (s' : Stage a f K) : Prop where
  succ : s'.n = s.n + 1
  smaller : s'.cap ≤ s.cap
  chosen : s'.cap ≤ rate j
  bound : s'.cap ≤ rate s.n
  move : ∀ p, s'.F p = s.F p ∨ (dist (s.F p) a < s'.cap ∧ dist (s'.F p) a < 2 * s'.cap)

private theorem advance (h : SmallPushes a) (s : Stage a f K) (j : ℕ) :
    ∃ s', After s j s' := by
  let r := min s.cap (min (rate j) (rate s.n))
  have hr : 0 < r := lt_min s.pos (lt_min (rate_pos j) (rate_pos s.n))
  have hr' : r ≤ s.cap := min_le_left _ _
  obtain ⟨H, hH, hz, hd, hm, hu⟩ := h.localize isOpen_ball (mem_ball_self hr) hr
  let G : Y × I → X := fun p ↦ H (s.F p, fast (s.n + 1) p.2)
  have hk : f ⁻¹' ball a r ⊆ K := (preimage_mono (ball_subset_ball hr')).trans s.inside
  refine ⟨⟨s.n + 1, r, hr, hk, G,
    hH.comp (s.cont.prodMk ((continuous_fast _).comp continuous_snd)), ?_, ?_, ?_⟩,
    rfl, hr', (min_le_right _ _).trans (min_le_left _ _),
    (min_le_right _ _).trans (min_le_right _ _), ?_⟩
  · intro y
    simp only [G, fast_zero, hz, s.start]
  · intro y hy t
    have hx : f y ∉ ball a r := fun hmem ↦ hy (hk hmem)
    simp only [G, s.off y hy t, hu _ hx]
  · intro y t ht
    simp only [G, fast_one ht, hm, ne_eq, not_false_eq_true]
  · intro p
    by_cases hp : s.F p ∈ ball a r
    · right
      have hdist := mem_ball.mp hp
      refine ⟨hdist, (dist_triangle _ (s.F p) _).trans_lt ?_⟩
      have hle : dist (s.F p) (G p) < r := hd _ _
      change dist (G p) (s.F p) + _ < 2 * r
      rw [dist_comm (G p), two_mul]
      exact add_lt_add hle hdist
    exact Or.inl (hu _ hp _)

private def good (s : Stage a f K) (j : ℕ) : Set K :=
  {y | ∀ t : I, rate s.n ≤ t → rate j < dist (s.F (y, t)) a}

private theorem open_good (s : Stage a f K) (j : ℕ) : IsOpen (good s j) := by
  let B := {p : K × I | rate s.n ≤ p.2 ∧ dist (s.F (p.1, p.2)) a ≤ rate j}
  have hb : IsClosed B :=
    (isClosed_le continuous_const (continuous_subtypeVal.comp continuous_snd)).inter
      (isClosed_le ((s.cont.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
        continuous_snd)).dist continuous_const) continuous_const)
  have he : good s j = (Prod.fst '' B)ᶜ := by
    ext y
    constructor
    · rintro hy ⟨⟨z, t⟩, ⟨ht, hd⟩, rfl⟩
      exact (hy t ht).not_ge hd
    · intro hy t ht
      exact lt_of_not_ge fun hd ↦ hy ⟨(y, t), ⟨ht, hd⟩, rfl⟩
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _ hb).isOpen_compl

private theorem cover_good (s : Stage a f K) (y : K) : ∃ j, y ∈ good s j := by
  let D := {t : I | rate s.n ≤ t}
  have hc : IsCompact D := (isClosed_le continuous_const continuous_subtypeVal).isCompact
  have hone : (1 : I) ∈ D := (rate_anti (Nat.zero_le s.n)).trans (by
    simp only [rate, Nat.cast_zero, zero_add, div_one, Set.Icc.coe_one, le_refl])
  obtain ⟨t, ht, hmin⟩ := hc.exists_isMinOn ⟨_, hone⟩
    ((s.cont.comp (continuous_const (y := y.val) |>.prodMk continuous_id)).dist
      (continuous_const (y := a))).continuousOn
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (dist_pos.mpr (s.safe y t ht))
  exact ⟨j, fun u hu ↦ hj.trans_le (hmin hu)⟩

private theorem stationary {s : ℕ → Stage a f K} {j : ℕ → ℕ}
    (hs : ∀ n, After (s n) (j n) (s (n + 1))) (p : Y × I) {n : ℕ}
    (hp : rate (j n) < dist ((s n).F p) a) :
    ∀ m ≥ n, (s m).F p = (s n).F p := by
  have hc : Antitone fun i ↦ (s i).cap := antitone_nat_of_succ_le fun i ↦ (hs i).smaller
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    suffices he : (s (m + 1)).F p = (s m).F p from he.trans ih
    apply ((hs m).move p).resolve_right
    intro hmove
    have hle : (s (m + 1)).cap ≤ rate (j n) :=
      (hc (Nat.succ_le_succ hm)).trans (hs n).chosen
    exact hp.not_ge (ih ▸ hmove.1.le.trans hle)

private theorem uniform {s : ℕ → Stage a f K} {j : ℕ → ℕ}
    (hs : ∀ n, After (s n) (j n) (s (n + 1))) (hi : ∀ n, (s n).n = n)
    {G : Y × I → X} (hG : ∀ p, ∀ᶠ m in atTop, (s m).F p = G p) :
    Continuous G := by
  have hlim : TendstoUniformly (fun n ↦ (s n).F) G atTop := by
    apply Metric.tendstoUniformly_iff.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < ε / 4 by positivity)
    refine eventually_atTop.2 ⟨N, fun n hn p ↦ ?_⟩
    obtain ⟨k, hk, he⟩ := ((eventually_ge_atTop n).and (hG p)).exists
    have haux (m : ℕ) (hm : n ≤ m) : (s m).F p = (s n).F p ∨
        (dist ((s m).F p) a < 2 * rate N ∧ dist ((s n).F p) a < 2 * rate N) := by
      induction m, hm using Nat.le_induction with
      | base => exact Or.inl rfl
      | succ m hm ih =>
        rcases (hs m).move p with heq | ⟨hprev, hnew⟩
        · rwa [heq]
        have hle : (s (m + 1)).cap ≤ rate N := (hs m).bound.trans
          (rate_anti (by rw [hi]; exact hn.trans hm))
        refine Or.inr ⟨hnew.trans_le (mul_le_mul_of_nonneg_left hle zero_le_two), ?_⟩
        rcases ih with heq | hpair
        · rw [← heq]
          exact (hprev.trans_le hle).trans_le (le_mul_of_one_le_left (rate_pos N).le one_le_two)
        exact hpair.2
    rw [← he]
    rcases haux k hk with heq | ⟨h₁, h₂⟩
    · rwa [heq, dist_self]
    have hsmall : rate N < ε / 4 := hN
    exact (dist_triangle_right _ _ a).trans_lt (by linarith)
  exact hlim.continuous (Eventually.frequently (Eventually.of_forall fun n ↦ (s n).cont))

/-- A map into the space can be deformed instantly off the distinguished point when
the part near the point admits frequent selections from adaptive increasing open covers.
Outside that part the map does not change. -/
theorem SmallPushes.instantOn_of_selection (h : SmallPushes a) (hf : Continuous f)
    {U : Set X} (ho : IsOpen U) (ha : a ∈ U) (hk : f ⁻¹' U ⊆ K)
    (hsel : ∀ {S : Type (max u v)} (A : S → ℕ → Set K),
      (∀ s j, IsOpen (A s j)) → (∀ s x, ∃ j, x ∈ A s j) → (∀ s, Monotone (A s)) →
      ∀ (s₀ : S) (T : S → ℕ → S), ∃ (s : ℕ → S) (j : ℕ → ℕ), s 0 = s₀ ∧
        (∀ n, s (n + 1) = T (s n) (j n)) ∧ ∀ x m, ∃ n ≥ m, x ∈ A (s n) (j n)) :
    ∃ G : Y × I → X, Continuous G ∧ (∀ y, G (y, 0) = f y) ∧
      (∀ y ∉ K, ∀ t, G (y, t) = f y) ∧ ∀ y (t : I), 0 < (t : ℝ) → G (y, t) ≠ a := by
  obtain ⟨s₀, hs₀⟩ := initial h hf ho ha hk
  choose T hT using advance (f := f) (K := K) h
  have hmono (s : Stage a f K) : Monotone (good s) :=
    fun _ _ hij _ hy t ht ↦ (rate_anti hij).trans_lt (hy t ht)
  obtain ⟨s, j, hzero, hstep, hhit⟩ := hsel good open_good cover_good hmono s₀ T
  have hs (n : ℕ) : After (s n) (j n) (s (n + 1)) := hstep n ▸ hT _ _
  have hi (n : ℕ) : (s n).n = n := by
    induction n with
    | zero => rwa [hzero]
    | succ n ih => rw [(hs n).succ, ih]
  have hlim (p : Y × I) : ∃ z, (∀ᶠ m in atTop, (s m).F p = z) ∧
      (p.2 = 0 → z = f p.1) ∧ (p.1 ∉ K → z = f p.1) ∧ (0 < (p.2 : ℝ) → z ≠ a) := by
    rcases p with ⟨y, t⟩
    by_cases hy : y ∈ K
    · by_cases ht : t = 0
      · subst t
        exact ⟨_, Eventually.of_forall (fun n ↦ (s n).start y), fun _ ↦ rfl, fun _ ↦ rfl,
          fun hp ↦ (lt_irrefl _ hp).elim⟩
      have hpos : 0 < (t : ℝ) := unitInterval.pos_iff_ne_zero.mpr ht
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
      obtain ⟨n, hn, hmem⟩ := hhit ⟨y, hy⟩ m
      have htime : rate (s n).n ≤ t := (rate_anti ((hi n).symm ▸ hn)).trans hm.le
      refine ⟨(s n).F (y, t), eventually_atTop.mpr ⟨n, stationary hs _ (hmem t htime)⟩,
        fun he ↦ (ht he).elim, fun he ↦ (he hy).elim, fun _ ↦ (s n).safe y t htime⟩
    · exact ⟨f y, Eventually.of_forall (fun n ↦ (s n).off y hy t), fun _ ↦ rfl, fun _ ↦ rfl,
        fun _ he ↦ hy (hk (show f y ∈ U from he.symm ▸ ha))⟩
  choose G hG hz hoff hm using hlim
  exact ⟨G, uniform hs hi hG, fun y ↦ hz (y, 0) rfl, fun y hy t ↦ hoff (y, t) hy,
    fun y t ↦ hm (y, t)⟩

end TopologyByExample.UnstablePoint
