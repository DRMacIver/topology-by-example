/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.CoverTower
import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Separation.Connected

/-!
# Open maps do not preserve additivity or symmetry of Jones's function `T`

For a subset `A` of a continuum `X`, the set `T(A)` consists of all points of which every
neighbourhood that is a subcontinuum meets `A`. We show that open maps between metrizable continua
preserve neither the additivity nor the symmetry of `T`.

The image `Y` is the suspension of a convergent sequence: countably many arcs from `v` to `w` which
converge to an arc through a point `x`. A neighbourhood of `x` which is a subcontinuum contains `v`
or `w`, but neither of the two is needed. So `x` lies in `T({v, w})`, but neither in `T({v})` nor
in `T({w})`. Moreover, neither `v` nor `w` lies in `T({x})`, and `T` is not symmetric. On the other
hand, `Y` contains sufficiently many circles to be an open image of a continuum `X` in which every
subcontinuum with interior points is the whole space, by `CoverTower`. There `T(A)` is `X` for
all nonempty sets `A`, and `T` is both additive and symmetric.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.JonesFunction

open PearlTopologyProceedings2 OpenImagesOfIndecomposables

/-! ### The space -/

/-- The slopes of the arcs. -/
private def Slopes : Set ℝ := {s | s = 0 ∨ ∃ n : ℕ, s = 1 / ((n : ℝ) + 1)}

/-- The point with first coordinate `t` on the arc with slope `s`. -/
private def arc (t s : ℝ) : ℝ × ℝ := (t, s * (t * (1 - t)))

/-- The suspension of a convergent sequence. -/
private def Susp : Set (ℝ × ℝ) := {p | ∃ t ∈ Icc (0 : ℝ) 1, ∃ s ∈ Slopes, p = arc t s}

private theorem continuous_arc : Continuous fun q : ℝ × ℝ ↦ arc q.1 q.2 := by
  unfold arc
  fun_prop

private theorem slopes_eq : Slopes = insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
  ext s
  simp only [Slopes, mem_ofPred_eq, mem_insert_iff, mem_range, eq_comm]

private theorem isCompact_slopes : IsCompact Slopes := by
  rw [slopes_eq]
  exact tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

private theorem countable_slopes : Slopes.Countable := by
  rw [slopes_eq]
  exact (countable_range _).insert _

private theorem nonneg_of_mem {s : ℝ} (hs : s ∈ Slopes) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact le_rfl
  · positivity

private theorem isCompact_susp : IsCompact Susp := by
  have h : Susp = (fun q : ℝ × ℝ ↦ arc q.1 q.2) '' (Icc 0 1 ×ˢ Slopes) := by
    ext p
    constructor
    · rintro ⟨t, ht, s, hs, rfl⟩
      exact ⟨(t, s), ⟨ht, hs⟩, rfl⟩
    · rintro ⟨q, ⟨ht, hs⟩, rfl⟩
      exact ⟨_, ht, _, hs, rfl⟩
  rw [h]
  exact (isCompact_Icc.prod isCompact_slopes).image continuous_arc

private instance : CompactSpace Susp := isCompact_iff_compactSpace.1 isCompact_susp

/-- The map from the unit interval onto one of the arcs. -/
private noncomputable def leg (s : Slopes) (t : ℝ) : Susp :=
  ⟨arc (projIcc 0 1 zero_le_one t) s, _, (projIcc 0 1 zero_le_one t).property, _, s.property, rfl⟩

private theorem continuous_proj :
    Continuous fun t : ℝ ↦ (projIcc (0 : ℝ) 1 zero_le_one t).val :=
  continuous_subtypeVal.comp continuous_projIcc

private theorem continuous_leg (s : Slopes) : Continuous (leg s) := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_arc.comp (continuous_proj.prodMk continuous_const)

private theorem leg_val (s : Slopes) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (leg s t).val = arc t s := by
  simp only [leg, projIcc_of_mem zero_le_one ht]

private theorem exists_leg (p : Susp) : ∃ (s : Slopes), ∃ t ∈ Icc (0 : ℝ) 1, p = leg s t := by
  obtain ⟨_, t, ht, s, hs, rfl⟩ := p
  exact ⟨⟨s, hs⟩, t, ht, Subtype.ext (leg_val ⟨s, hs⟩ ht).symm⟩

private theorem leg_fst (s : Slopes) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (leg s t).val.1 = t := by
  rw [leg_val s ht]
  rfl

private theorem leg_snd (s : Slopes) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (leg s t).val.2 = s.val * (t * (1 - t)) := by
  rw [leg_val s ht]
  rfl

private def zero : Slopes := ⟨0, Or.inl rfl⟩

private theorem leg_zero (s : Slopes) : leg s 0 = leg zero 0 := by
  refine Subtype.ext ?_
  rw [leg_val _ (left_mem_Icc.2 zero_le_one), leg_val _ (left_mem_Icc.2 zero_le_one)]
  simp [arc]

private theorem leg_one (s : Slopes) : leg s 1 = leg zero 1 := by
  refine Subtype.ext ?_
  rw [leg_val _ (right_mem_Icc.2 zero_le_one), leg_val _ (right_mem_Icc.2 zero_le_one)]
  simp [arc]

private theorem isConnected_left {c : ℝ} (hc : 0 ≤ c) : IsConnected {p : Susp | p.val.1 ≤ c} := by
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := left_mem_Icc.2 zero_le_one
  have hm : leg zero 0 ∈ {p : Susp | p.val.1 ≤ c} := by
    change (leg zero 0).val.1 ≤ c
    rwa [leg_fst _ h0]
  refine ⟨⟨_, hm⟩, isPreconnected_of_forall (leg zero 0) fun p hp ↦ ?_⟩
  obtain ⟨s, t, ht, rfl⟩ := exists_leg p
  have hp : (leg s t).val.1 ≤ c := hp
  rw [leg_fst s ht] at hp
  refine ⟨leg s '' Icc 0 t, ?_, ⟨0, left_mem_Icc.2 ht.1, leg_zero s⟩,
    ⟨t, right_mem_Icc.2 ht.1, rfl⟩, isPreconnected_Icc.image _ (continuous_leg s).continuousOn⟩
  rintro _ ⟨t', ht', rfl⟩
  change (leg s t').val.1 ≤ c
  rw [leg_fst s ⟨ht'.1, ht'.2.trans ht.2⟩]
  exact ht'.2.trans hp

private theorem isConnected_right {c : ℝ} (hc : c ≤ 1) : IsConnected {p : Susp | c ≤ p.val.1} := by
  have h0 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := right_mem_Icc.2 zero_le_one
  have hm : leg zero 1 ∈ {p : Susp | c ≤ p.val.1} := by
    change c ≤ (leg zero 1).val.1
    rwa [leg_fst _ h0]
  refine ⟨⟨_, hm⟩, isPreconnected_of_forall (leg zero 1) fun p hp ↦ ?_⟩
  obtain ⟨s, t, ht, rfl⟩ := exists_leg p
  have hp : c ≤ (leg s t).val.1 := hp
  rw [leg_fst s ht] at hp
  refine ⟨leg s '' Icc t 1, ?_, ⟨1, right_mem_Icc.2 ht.2, leg_one s⟩,
    ⟨t, left_mem_Icc.2 ht.2, rfl⟩, isPreconnected_Icc.image _ (continuous_leg s).continuousOn⟩
  rintro _ ⟨t', ht', rfl⟩
  change c ≤ (leg s t').val.1
  rw [leg_fst s ⟨ht.1.trans ht'.1, ht'.2⟩]
  exact hp.trans ht'.1

private instance : ConnectedSpace Susp := by
  refine connectedSpace_iff_univ.2 ?_
  convert! isConnected_left zero_le_one using 1
  refine (eq_univ_of_forall fun p ↦ ?_).symm
  obtain ⟨s, t, ht, rfl⟩ := exists_leg p
  change (leg s t).val.1 ≤ 1
  rw [leg_fst s ht]
  exact ht.2

/-! ### Jones's function on the space -/

private theorem not_mem_left {A : Set Susp} {p : Susp} {c : ℝ} (hc : 0 ≤ c) (hp : p.val.1 < c)
    (hA : ∀ a ∈ A, c < a.val.1) : p ∉ JonesT A := by
  intro h
  have h1 : IsClosed {p : Susp | p.val.1 ≤ c} := isClosed_le (by fun_prop) continuous_const
  have h2 : IsOpen {p : Susp | p.val.1 < c} := isOpen_lt (by fun_prop) continuous_const
  obtain ⟨a, ha, haA⟩ := h _ h1.isCompact (isConnected_left hc)
    (interior_maximal (fun q hq ↦ le_of_lt (show q.val.1 < c from hq)) h2 hp)
  exact (hA a haA).not_ge ha

private theorem not_mem_right {A : Set Susp} {p : Susp} {c : ℝ} (hc : c ≤ 1) (hp : c < p.val.1)
    (hA : ∀ a ∈ A, a.val.1 < c) : p ∉ JonesT A := by
  intro h
  have h1 : IsClosed {p : Susp | c ≤ p.val.1} := isClosed_le continuous_const (by fun_prop)
  have h2 : IsOpen {p : Susp | c < p.val.1} := isOpen_lt continuous_const (by fun_prop)
  obtain ⟨a, ha, haA⟩ := h _ h1.isCompact (isConnected_right hc)
    (interior_maximal (fun q hq ↦ le_of_lt (show c < q.val.1 from hq)) h2 hp)
  exact (hA a haA).not_ge ha

private theorem half_mem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num

private theorem mid_mem : leg zero (1 / 2) ∈ JonesT ({leg zero 0} ∪ {leg zero 1}) := by
  intro K hK hKc hx
  by_contra h
  have h0 (p) (hp : p ∈ K) : p.val.1 * (1 - p.val.1) ≠ 0 := by
    intro h1
    obtain ⟨s, t, ht, rfl⟩ := exists_leg p
    rw [leg_fst s ht] at h1
    rcases mul_eq_zero.1 h1 with h1 | h1
    · subst h1
      exact h ⟨_, hp, Or.inl (leg_zero s)⟩
    · obtain rfl : t = 1 := by linarith
      exact h ⟨_, hp, Or.inr (leg_one s)⟩
  have h1 : ContinuousOn (fun p : Susp ↦ p.val.2 / (p.val.1 * (1 - p.val.1))) K :=
    ContinuousOn.div (by fun_prop) (by fun_prop) h0
  have h2 := hKc.isPreconnected.image _ h1
  have h3 (s : Slopes) (hs : leg s (1 / 2) ∈ K) :
      s.val ∈ (fun p : Susp ↦ p.val.2 / (p.val.1 * (1 - p.val.1))) '' K := by
    refine ⟨_, hs, ?_⟩
    simp only [leg_fst s half_mem, leg_snd s half_mem]
    norm_num
  have h4 : (fun p : Susp ↦ p.val.2 / (p.val.1 * (1 - p.val.1))) '' K ⊆ Slopes := by
    rintro _ ⟨p, hp, rfl⟩
    have h5 := h0 p hp
    obtain ⟨s, t, ht, rfl⟩ := exists_leg p
    rw [leg_fst s ht] at h5
    simp only [leg_fst s ht, leg_snd s ht, mul_div_cancel_right₀ _ h5]
    exact s.property
  obtain ⟨n, hn⟩ : ∃ n : ℕ, leg ⟨1 / ((n : ℝ) + 1), Or.inr ⟨n, rfl⟩⟩ (1 / 2) ∈ K := by
    have h5 : Filter.Tendsto (fun n : ℕ ↦ leg ⟨1 / ((n : ℝ) + 1), Or.inr ⟨n, rfl⟩⟩ (1 / 2))
        Filter.atTop (𝓝 (leg zero (1 / 2))) := by
      refine tendsto_subtype_rng.2 ?_
      simp only [leg_val _ half_mem]
      exact (continuous_arc.tendsto (1 / 2, 0)).comp
        (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat)
    exact (h5.eventually (mem_interior_iff_mem_nhds.1 hx)).exists
  have h5 := h3 _ hn
  have h6 := h3 zero (interior_subset hx)
  have h7 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  exact (Cardinal.Real.Ioo_countable_iff.1
    (countable_slopes.mono (Ioo_subset_Icc_self.trans ((h2.ordConnected.out h6 h5).trans h4)))
    ).not_gt h7

private theorem not_additive : ¬ IsTAdditive Susp := by
  intro h
  have h1 := mid_mem
  rw [h _ _ isClosed_singleton isClosed_singleton] at h1
  have h3 := leg_fst zero half_mem
  have h4 := leg_fst zero (left_mem_Icc.2 zero_le_one)
  have h5 := leg_fst zero (right_mem_Icc.2 zero_le_one)
  rcases h1 with h1 | h1
  · refine not_mem_right (c := 1 / 4) (by norm_num) (by rw [h3]; norm_num) ?_ h1
    rintro _ rfl
    rw [h4]
    norm_num
  · refine not_mem_left (c := 3 / 4) (by norm_num) (by rw [h3]; norm_num) ?_ h1
    rintro _ rfl
    rw [h5]
    norm_num

private theorem not_symmetric : ¬ IsTSymmetric Susp := by
  intro h
  have h3 := leg_fst zero half_mem
  have h4 := leg_fst zero (left_mem_Icc.2 zero_le_one)
  have h5 := leg_fst zero (right_mem_Icc.2 zero_le_one)
  refine disjoint_singleton_left.1 (h ({leg zero 0} ∪ {leg zero 1}) {leg zero (1 / 2)}
    (isClosed_singleton.union isClosed_singleton) isClosed_singleton
    (disjoint_left.2 ?_)) mid_mem
  rintro _ (rfl | rfl)
  · refine not_mem_left (c := 1 / 4) (by norm_num) (by rw [h4]; norm_num) ?_
    rintro _ rfl
    rw [h3]
    norm_num
  · refine not_mem_right (c := 3 / 4) (by norm_num) (by rw [h5]; norm_num) ?_
    rintro _ rfl
    rw [h3]
    norm_num

/-! ### Maps to the circle -/

private theorem eq_of_sq_eq_one {β : ℝ → Circle} (hβ : Continuous β) (h : ∀ t, β t ^ 2 = 1) :
    β 0 = β 1 := by
  by_contra h0
  refine IsPreconnected.infinite_of_nontrivial (isPreconnected_range hβ)
    ⟨_, mem_range_self 0, _, mem_range_self 1, h0⟩ ?_
  refine (toFinite ({1, -1} : Set Circle)).subset ?_
  rintro _ ⟨t, rfl⟩
  exact eq_or_eq_neg (by rw [h, one_pow])

/-- The slopes are isolated. -/
private theorem exists_isolated (n : ℕ) : ∃ c d : ℝ, 0 < c ∧ c < 1 / ((n : ℝ) + 1) ∧
    1 / ((n : ℝ) + 1) < d ∧ ∀ s ∈ Slopes, s < c ∨ s = 1 / ((n : ℝ) + 1) ∨ d < s := by
  refine ⟨1 / (n + 3 / 2), 1 / (n + 1 / 2), by positivity, ?_, ?_, ?_⟩
  · exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  · exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  · rintro s (rfl | ⟨m, rfl⟩)
    · exact Or.inl (by positivity)
    · rcases lt_trichotomy m n with h | rfl | h
      · have h1 : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
        exact Or.inr (Or.inr (one_div_lt_one_div_of_lt (by positivity) (by linarith)))
      · exact Or.inr (Or.inl rfl)
      · have h1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
        exact Or.inl (one_div_lt_one_div_of_lt (by positivity) (by linarith))

private theorem flexible : Flexible Susp := by
  intro O hO hne
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  -- an interval on one of the isolated arcs
  obtain ⟨n, t₀, t₁, h0, h01, h1, hI⟩ : ∃ (n : ℕ) (t₀ t₁ : ℝ), 0 < t₀ ∧ t₀ < t₁ ∧ t₁ < 1 ∧
      ∀ t ∈ Icc t₀ t₁, arc t (1 / ((n : ℝ) + 1)) ∈ O' := by
    obtain ⟨⟨_, t, ht, s, hs, rfl⟩, hp⟩ := hne
    have hp : arc t s ∈ O' := hp
    have h1 : (t, s) ∈ closure (Ioo (0 : ℝ) 1 ×ˢ range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
      rw [closure_prod_eq, closure_Ioo zero_ne_one]
      refine ⟨ht, ?_⟩
      rcases hs with rfl | ⟨n, rfl⟩
      · exact mem_closure_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat
          (.of_forall fun n ↦ mem_range_self n)
      · exact subset_closure (mem_range_self n)
    obtain ⟨⟨t', s'⟩, h2, h3, ⟨n, rfl⟩⟩ :=
      mem_closure_iff.1 h1 _ (hO'.preimage continuous_arc) hp
    have h4 : IsOpen {t | arc t (1 / ((n : ℝ) + 1)) ∈ O'} :=
      hO'.preimage (continuous_arc.comp (continuous_id.prodMk continuous_const))
    obtain ⟨ε, hε, hεI⟩ := Metric.isOpen_iff.1 (h4.inter isOpen_Ioo) t' ⟨h2, h3⟩
    have h5 {u : ℝ} (hu : u ∈ Icc (t' - ε / 2) (t' + ε / 2)) : u ∈ Metric.ball t' ε := by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hu.1, hu.2]
    refine ⟨n, t' - ε / 2, t' + ε / 2, ?_, by linarith, ?_, fun u hu ↦ (hεI (h5 hu)).1⟩
    · exact (hεI (h5 (left_mem_Icc.2 (by linarith)))).2.1
    · exact (hεI (h5 (right_mem_Icc.2 (by linarith)))).2.2
  obtain ⟨c, d, hc0, hc, hd, hcd⟩ := exists_isolated n
  let s₀ : Slopes := ⟨1 / ((n : ℝ) + 1), Or.inr ⟨n, rfl⟩⟩
  let h (t : ℝ) : ℝ := max 0 (min 1 ((t - t₀) / (t₁ - t₀)))
  have hh : Continuous h := by fun_prop
  have hpos : 0 < t₁ - t₀ := by linarith
  have h_left {t : ℝ} (ht : t ≤ t₀) : h t = 0 := by
    refine max_eq_left ((min_le_right _ _).trans ?_)
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) hpos.le
  have h_right {t : ℝ} (ht : t₁ ≤ t) : h t = 1 := by
    have h2 : 1 ≤ (t - t₀) / (t₁ - t₀) := (one_le_div hpos).2 (by linarith)
    change max 0 (min 1 ((t - t₀) / (t₁ - t₀))) = 1
    rw [min_eq_left h2, max_eq_right zero_le_one]
  let e (t : ℝ) : Circle := Circle.exp (2 * Real.pi * h t)
  have he : Continuous e := by fun_prop
  have he_left {t : ℝ} (ht : t ≤ t₀) : e t = 1 := by
    simp only [e, h_left ht, mul_zero, Circle.exp_zero]
  have he_right {t : ℝ} (ht : t₁ ≤ t) : e t = 1 := by
    simp only [e, h_right ht, mul_one, Circle.exp_two_pi]
  let m (p : Susp) : ℝ := p.val.1 * (1 - p.val.1)
  have hm : Continuous m := by fun_prop
  let g (p : Susp) : Circle := if d * m p ≤ p.val.2 then 1 else e p.val.1
  have hends (p : Susp) (r : ℝ) (hr : r ∉ Slopes) (hp : p.val.2 = r * m p) : e p.val.1 = 1 := by
    obtain ⟨s, t, ht, rfl⟩ := exists_leg p
    simp only [m] at hp
    rw [leg_fst s ht, leg_snd s ht] at hp
    rw [leg_fst s ht]
    by_cases h2 : t * (1 - t) = 0
    · rcases mul_eq_zero.1 h2 with h2 | h2
      · exact he_left (by linarith)
      · exact he_right (by linarith)
    · exact (hr (mul_right_cancel₀ h2 hp ▸ s.property)).elim
  have hcS : c ∉ Slopes := fun h ↦ by
    rcases hcd c h with h | h | h <;> linarith
  have hdS : d ∉ Slopes := fun h ↦ by
    rcases hcd d h with h | h | h <;> linarith
  have hg : Continuous g := Continuous.if_le continuous_const (by fun_prop) (by fun_prop)
    (by fun_prop) fun p hp ↦ (hends p d hdS hp.symm).symm
  let a (p : Susp) : Circle := if p.val.2 ≤ c * m p then 1 else g p
  have ha : Continuous a := by
    refine Continuous.if_le continuous_const hg (by fun_prop) (by fun_prop) fun p hp ↦ ?_
    have h2 := hends p c hcS hp
    simp only [g, h2, ite_self]
  have hm0 {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : 0 ≤ t * (1 - t) :=
    mul_nonneg ht.1 (by linarith [ht.2])
  -- the values on the arcs
  have ha0 (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : a (leg zero t) = 1 := by
    refine ite_eq_left ?_
    simp only [m, leg_fst zero ht, leg_snd zero ht]
    exact mul_le_mul_of_nonneg_right hc0.le (hm0 ht)
  have ha1 (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : a (leg s₀ t) = e t := by
    rcases (hm0 ht).eq_or_lt with h2 | h2
    · have h3 : e t = 1 := by
        rcases mul_eq_zero.1 h2.symm with h2 | h2
        · exact he_left (by linarith)
        · exact he_right (by linarith)
      rw [h3]
      refine ite_eq_left ?_
      simp only [m, leg_fst s₀ ht, leg_snd s₀ ht, ← h2, mul_zero, le_refl]
    · have h3 : ¬ (leg s₀ t).val.2 ≤ c * m (leg s₀ t) := by
        simp only [m, leg_fst s₀ ht, leg_snd s₀ ht, not_le]
        exact mul_lt_mul_of_pos_right hc h2
      have h4 : ¬ d * m (leg s₀ t) ≤ (leg s₀ t).val.2 := by
        simp only [m, leg_fst s₀ ht, leg_snd s₀ ht, not_le]
        exact mul_lt_mul_of_pos_right hd h2
      refine (ite_eq_right h3).trans ((ite_eq_right h4).trans ?_)
      rw [leg_fst s₀ ht]
  refine ⟨⟨a, ha⟩, fun p hp ↦ ?_, ?_⟩
  · change a p = 1
    obtain ⟨s, t, ht, rfl⟩ := exists_leg p
    rcases hcd s.val s.property with h2 | h2 | h2
    · refine ite_eq_left ?_
      simp only [m, leg_fst s ht, leg_snd s ht]
      exact mul_le_mul_of_nonneg_right h2.le (hm0 ht)
    · obtain rfl : s = s₀ := Subtype.ext h2
      rw [ha1 t ht]
      rcases le_total t t₀ with h3 | h3
      · exact he_left h3
      · rcases le_total t₁ t with h4 | h4
        · exact he_right h4
        · refine (hp ?_).elim
          change (leg s₀ t).val ∈ O'
          rw [leg_val s₀ ht]
          exact hI t ⟨h3, h4⟩
    · have h3 : g (leg s t) = 1 := by
        refine ite_eq_left ?_
        simp only [m, leg_fst s ht, leg_snd s ht]
        exact mul_le_mul_of_nonneg_right h2.le (hm0 ht)
      exact (congrArg _ h3).trans (ite_self _)
  · rintro ⟨b, hb⟩
    have hb (p) : b p ^ 2 = a p := hb p
    have hproj (s : Slopes) (t : ℝ) : leg s t = leg s (projIcc 0 1 zero_le_one t).val := by
      simp only [leg, projIcc_val]
    have h2 : b (leg zero 0) = b (leg zero 1) := by
      refine eq_of_sq_eq_one (β := fun t ↦ b (leg zero t))
        (b.continuous.comp (continuous_leg zero)) fun t ↦ ?_
      rw [hb, hproj, ha0 _ (projIcc 0 1 zero_le_one t).property]
    have h3 : b (leg s₀ 0) * Circle.exp (-(Real.pi * h (projIcc (0 : ℝ) 1 zero_le_one 0))) =
        b (leg s₀ 1) * Circle.exp (-(Real.pi * h (projIcc (0 : ℝ) 1 zero_le_one 1))) := by
      refine eq_of_sq_eq_one
        (β := fun t ↦ b (leg s₀ t) *
          Circle.exp (-(Real.pi * h (projIcc (0 : ℝ) 1 zero_le_one t)))) ?_ fun t ↦ ?_
      · have h4 := continuous_leg s₀
        have h5 := continuous_proj
        fun_prop
      · rw [mul_pow, hb, hproj, ha1 _ (projIcc 0 1 zero_le_one t).property, sq (Circle.exp _),
          ← Circle.exp_add, ← Circle.exp_add]
        convert! Circle.exp_zero using 2
        ring
    rw [projIcc_left, projIcc_right] at h3
    simp only [h_left h0.le, h_right h1.le] at h3
    rw [leg_zero, leg_one, h2, mul_zero, neg_zero, Circle.exp_zero, mul_right_inj, mul_one] at h3
    have h4 : (1 : ℂ) = -1 := by
      have h5 := congrArg (fun z : Circle ↦ (z : ℂ)) h3
      simpa [Circle.coe_exp, Complex.exp_neg, Complex.exp_pi_mul_I] using h5
    norm_num at h4

/-! ### The results -/

private theorem isMetricContinuum : IsMetricContinuum Susp := by
  have h : leg zero 0 ≠ leg zero 1 := by
    intro h
    have h1 := congrArg (fun p : Susp ↦ p.val.1) h
    simp only [leg_fst zero (left_mem_Icc.2 zero_le_one),
      leg_fst zero (right_mem_Icc.2 zero_le_one)] at h1
    exact zero_ne_one h1
  exact ⟨⟨⟨_, _, h⟩, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- The suspension is an open image of a continuum on which `T` is trivial. -/
private theorem exists_source : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Susp),
    IsMetricContinuum X ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
    ∀ A : Set X, A.Nonempty → JonesT A = univ := by
  obtain ⟨X, hX, hXc, hs, ho, hi⟩ := exists_cover flexible
  have hc : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  have hn : Nontrivial X := by
    have := isMetricContinuum.1.1
    exact hs.nontrivial
  refine ⟨X, inferInstance, _, ⟨⟨hn, hc, hXc, inferInstance⟩, inferInstance⟩, by fun_prop, ho, hs,
    fun A hA ↦ eq_univ_of_forall fun x K hK hKc hx ↦ ?_⟩
  rw [hi K hK hKc.isPreconnected ⟨x, hx⟩, univ_inter]
  exact hA

private theorem jonesT_empty {X : Type} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] :
    JonesT (∅ : Set X) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have h := hx univ isCompact_univ isConnected_univ (by rw [interior_univ]; exact mem_univ x)
  rw [inter_empty] at h
  exact not_nonempty_empty h

/-- TBE-OP-4230: open maps between metrizable continua do not preserve the additivity of Jones's
function `T`. -/
public theorem op4230 : ¬ Lewis160BellamyOpenMapsPreserveTAdditivity := by
  intro H
  obtain ⟨X, _, f, hX, hf, ho, hs, hT⟩ := exists_source
  obtain ⟨⟨-, _, _, -⟩, -⟩ := id hX
  refine not_additive (H X Susp f hX isMetricContinuum (fun A B _ _ ↦ ?_) hf ho hs)
  rcases A.eq_empty_or_nonempty with rfl | hA
  · rw [jonesT_empty, empty_union, empty_union]
  · rw [hT _ hA, hT _ (hA.mono subset_union_left), univ_union]

/-- TBE-OP-4231: open maps between metrizable continua do not preserve the symmetry of Jones's
function `T`. -/
public theorem op4231 : ¬ Lewis160BellamyOpenMapsPreserveTSymmetry := by
  intro H
  obtain ⟨X, _, f, hX, hf, ho, hs, hT⟩ := exists_source
  obtain ⟨⟨-, _, _, -⟩, -⟩ := id hX
  refine not_symmetric (H X Susp f hX isMetricContinuum (fun A B _ _ h ↦ ?_) hf ho hs)
  rcases B.eq_empty_or_nonempty with rfl | hB
  · exact empty_disjoint _
  · rw [hT _ hB, disjoint_univ] at h
    rw [h, jonesT_empty]
    exact disjoint_empty _

end TopologyByExample.OpenProblems.Resolved.JonesFunction
