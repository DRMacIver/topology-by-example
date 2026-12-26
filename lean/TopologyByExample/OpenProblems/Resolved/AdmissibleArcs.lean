/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MaximalLimits
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic

/-!
# Admissible continua in semi-Kelley continua

Let `X` be a semi-Kelley continuum with a metric. A continuum `K` is admissible at `p` if for `x`
near `p` there are continua near `K` which contain `x`. We show that the set of admissible continua
depends on the point in a lower semicontinuous way, and that there are admissible continua between
any two nested admissible continua.

By compactness it is enough to find continua which are limits along finitely many given ultrafilters
`g i` which converge to the point. For each `i` there is a path `τ i` of continua which are limits
along `g i`. The paths have the same initial point. By the result of `MaximalLimits`, the union
of the sets `τ i (s i)` is a limit along some `g j` with `s j ≠ 0`. So the theorem of Knaster,
Kuratowski and Mazurkiewicz, which we deduce from Brouwer's fixed point theorem, gives parameters
`s i` for which this union is a limit along all `g i`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SemiKelley

/-- The theorem of Knaster, Kuratowski and Mazurkiewicz, for the zero sets of functions. -/
private theorem kkm {k : ℕ} (hk : 0 < k) (d : Fin k → (Fin k → I) → ℝ)
    (hd : ∀ i, Continuous (d i)) (h0 : ∀ i s, 0 ≤ d i s)
    (h : ∀ s : Fin k → I, ∑ i, (s i : ℝ) = 1 → ∃ j, s j ≠ 0 ∧ d j s = 0) :
    ∃ s : Fin k → I, ∑ i, (s i : ℝ) = 1 ∧ ∀ i, d i s = 0 := by
  by_contra! hcon
  have hk' : (0 : ℝ) < k := Nat.cast_pos.2 hk
  let e (s : Fin k → I) : ℝ := |∑ i, (s i : ℝ) - 1|
  let D (s : Fin k → I) : ℝ := ∑ i, d i s + e s
  have he : Continuous e := by fun_prop
  have hD : Continuous D := by fun_prop
  have hDpos (s) : 0 < D s := by
    have h1 : 0 ≤ ∑ i, d i s := Finset.sum_nonneg fun i _ ↦ h0 i s
    have h2 : 0 ≤ e s := abs_nonneg _
    by_cases hs : ∑ i, (s i : ℝ) = 1
    · obtain ⟨i, hi⟩ := hcon s hs
      have h3 : 0 < ∑ i, d i s := Finset.sum_pos' (fun i _ ↦ h0 i s)
        ⟨i, Finset.mem_univ i, lt_of_le_of_ne (h0 i s) hi.symm⟩
      exact add_pos_of_pos_of_nonneg h3 h2
    · exact add_pos_of_nonneg_of_pos h1 (abs_pos.2 (sub_ne_zero.2 hs))
  have hle (i) (s) : d i s + e s / k ≤ D s := by
    have h1 : d i s ≤ ∑ i, d i s := Finset.single_le_sum (fun i _ ↦ h0 i s) (Finset.mem_univ i)
    have h2 : e s / k ≤ e s := div_le_self (abs_nonneg _) (by exact_mod_cast hk)
    exact add_le_add h1 h2
  let G (s : Fin k → I) (i : Fin k) : I := ⟨(d i s + e s / k) / D s,
    div_nonneg (add_nonneg (h0 i s) (div_nonneg (abs_nonneg _) hk'.le)) (hDpos s).le,
    (div_le_one (hDpos s)).2 (hle i s)⟩
  have hG : Continuous G := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    exact Continuous.div (by fun_prop) hD fun s ↦ (hDpos s).ne'
  obtain ⟨s, hs⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval k).out G hG
  have hs' (i) : (s i : ℝ) = (d i s + e s / k) / D s := congrArg Subtype.val (congrFun hs i).symm
  have hsum : ∑ i, (s i : ℝ) = 1 := by
    simp only [hs']
    rw [← Finset.sum_div, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, mul_div_cancel₀ _ hk'.ne']
    exact div_self (hDpos s).ne'
  obtain ⟨j, hj, hj'⟩ := h s hsum
  refine hj (Subtype.ext ?_)
  have h1 : e s = 0 := by simp only [e, hsum, sub_self, abs_zero]
  rw [hs', hj', h1]
  simp

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-! ### Arms -/

/-- A path in the hyperspace which is a limit along an ultrafilter of order arcs, the arc with
index `x` starting at a continuum which contains `x`. -/
private def IsArm (g : Ultrafilter X) (τ : I → NonemptyCompacts X) : Prop :=
  Continuous τ ∧ ∃ φ : X → I → NonemptyCompacts X,
    (∀ᶠ x in g, Monotone (φ x) ∧ (∀ s, φ x s ∈ Continua X) ∧ x ∈ φ x 0) ∧
      ∀ s, Tendsto (fun x ↦ φ x s) g (𝓝 (τ s))

omit [CompactSpace X] in
private theorem IsArm.monotone {g : Ultrafilter X} {τ : I → NonemptyCompacts X} (h : IsArm g τ) :
    Monotone τ := by
  obtain ⟨-, φ, h1, h2⟩ := h
  exact fun s t hst ↦ le_of_tendsto_of_tendsto (h2 s) (h2 t) (h1.mono fun x hx ↦ hx.1 hst)

omit [CompactSpace X] in
private theorem IsArm.mem {g : Ultrafilter X} {τ : I → NonemptyCompacts X} (h : IsArm g τ)
    (s : I) : τ s ∈ Continua X := by
  obtain ⟨-, φ, h1, h2⟩ := h
  exact isClosed_continua.mem_of_tendsto (h2 s) (h1.mono fun x hx ↦ hx.2.1 s)

private theorem exists_isArm {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ) (hm : StrictMono μ)
    {g : Ultrafilter X} {A B : X → NonemptyCompacts X}
    (h : ∀ᶠ x in g, A x ∈ At x ∧ B x ∈ Continua X ∧ A x ≤ B x) :
    ∃ τ, IsArm g τ ∧ Tendsto A g (𝓝 (τ 0)) ∧ Tendsto B g (𝓝 (τ 1)) := by
  have h1 (x : X) : ∃ φ : I → NonemptyCompacts X, A x ∈ At x ∧ B x ∈ Continua X ∧ A x ≤ B x →
      Monotone φ ∧ (∀ s, φ s ∈ Continua X) ∧ φ 0 = A x ∧ φ 1 = B x ∧
        ∀ s : I, μ (φ s) = (1 - (s : ℝ)) * μ (A x) + s * μ (B x) := by
    by_cases hx : A x ∈ At x ∧ B x ∈ Continua X ∧ A x ≤ B x
    · obtain ⟨φ, -, hφ⟩ := exists_orderArc hμ hm isClosed_continua
        (fun A hA B hB ↦ exists_between hA hB) hx.1.1 hx.2.1 hx.2.2
      exact ⟨φ, fun _ ↦ hφ⟩
    · exact ⟨fun _ ↦ A x, fun h ↦ (hx h).elim⟩
  choose φ hφ using h1
  have hφ := h.mono fun x hx ↦ hφ x hx
  let τ (s : I) : NonemptyCompacts X := (g.map fun x ↦ φ x s).lim
  have hτ (s) : Tendsto (fun x ↦ φ x s) g (𝓝 (τ s)) := (g.map fun x ↦ φ x s).le_nhds_lim
  have h0 : Tendsto A g (𝓝 (τ 0)) := (hτ 0).congr' (hφ.mono fun x hx ↦ hx.2.2.1)
  have h1 : Tendsto B g (𝓝 (τ 1)) := (hτ 1).congr' (hφ.mono fun x hx ↦ hx.2.2.2.1)
  have hmono : Monotone τ := fun s t hst ↦
    le_of_tendsto_of_tendsto (hτ s) (hτ t) (hφ.mono fun x hx ↦ hx.1 hst)
  have hμτ (s : I) : μ (τ s) = (1 - (s : ℝ)) * μ (τ 0) + s * μ (τ 1) := by
    refine tendsto_nhds_unique ((hμ.tendsto _).comp (hτ s)) ?_
    exact ((((hμ.tendsto _).comp h0).const_mul _).add
      (((hμ.tendsto _).comp h1).const_mul _)).congr' (hφ.mono fun x hx ↦ (hx.2.2.2.2 s).symm)
  refine ⟨τ, ⟨continuous_of_monotone hμ hm hmono ?_, φ, ?_, hτ⟩, h0, h1⟩
  · exact Continuous.congr (f := fun s : I ↦ (1 - (s : ℝ)) * μ (τ 0) + s * μ (τ 1)) (by fun_prop)
      fun s ↦ (hμτ s).symm
  · filter_upwards [hφ, h] with x hx hx'
    exact ⟨hx.1, hx.2.1, hx.2.2.1 ▸ hx'.1.2⟩

omit [CompactSpace X] in
public theorem exists_of_mem_sup' {ι : Type*} {u : Finset ι} {hu : u.Nonempty}
    {f : ι → NonemptyCompacts X} {x : X} (h : x ∈ u.sup' hu f) : ∃ i ∈ u, x ∈ f i := by
  induction hu using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, Finset.mem_singleton_self a, h⟩
  | cons a u ha hu ih =>
    rw [Finset.sup'_cons hu] at h
    rcases h with h | h
    · exact ⟨a, Finset.mem_cons_self a u, h⟩
    · obtain ⟨i, hi, hx⟩ := ih h
      exact ⟨i, Finset.mem_cons_of_mem hi, hx⟩

section Union

variable {k : ℕ} {g : Fin k → Ultrafilter X} {τ : Fin k → I → NonemptyCompacts X}

/-- The union of points of the arms. -/
private def armUnion (hk : 0 < k) (τ : Fin k → I → NonemptyCompacts X) (s : Fin k → I) :
    NonemptyCompacts X :=
  Finset.univ.sup' ⟨⟨0, hk⟩, Finset.mem_univ _⟩ fun i ↦ τ i (s i)

omit [CompactSpace X] in
private theorem le_armUnion (hk : 0 < k) (s : Fin k → I) (i : Fin k) :
    τ i (s i) ≤ armUnion hk τ s := Finset.le_sup' (fun i ↦ τ i (s i)) (Finset.mem_univ i)

omit [CompactSpace X] in
private theorem mem_armUnion {hk : 0 < k} {s : Fin k → I} {x : X} (h : x ∈ armUnion hk τ s) :
    ∃ i, x ∈ τ i (s i) := by
  obtain ⟨i, -, hi⟩ := exists_of_mem_sup' h
  exact ⟨i, hi⟩

omit [CompactSpace X] in
private theorem continuous_armUnion (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i)) :
    Continuous (armUnion hk τ) :=
  Continuous.finset_sup'_apply _ fun i _ ↦ (hτ i).1.comp (continuous_apply i)

omit [CompactSpace X] in
private theorem armUnion_mem (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i)) {K' : NonemptyCompacts X}
    (h0 : ∀ i, τ i 0 = K') (s : Fin k → I) : armUnion hk τ s ∈ Continua X := by
  obtain ⟨x, hx⟩ := K'.nonempty
  have hx' (i : Fin k) : x ∈ τ i (s i) := (hτ i).monotone (s i).property.1 (h0 i ▸ hx)
  refine isPreconnected_of_forall x fun y hy ↦ ?_
  obtain ⟨i, hi⟩ := mem_armUnion hy
  exact ⟨τ i (s i), le_armUnion hk s i, hx' i, hi, (hτ i).mem _⟩

/-- The union is a limit along one of the ultrafilters. -/
private theorem exists_armUnion_mem {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i))
    {K' : NonemptyCompacts X} (h0 : ∀ i, τ i 0 = K') {s : Fin k → I} (hs : ∃ i, s i ≠ 0) :
    ∃ j, s j ≠ 0 ∧ armUnion hk τ s ∈ LimSet (g j : Filter X) At := by
  obtain ⟨i₀, hi₀⟩ := hs
  have : Nonempty {i // s i ≠ 0} := ⟨⟨i₀, hi₀⟩⟩
  choose φ hφ hφτ using fun i ↦ (hτ i).2
  obtain ⟨⟨j, hj⟩, h⟩ := exists_mem_limSet hμ hm hX (J := {i // s i ≠ 0}) (g := fun i ↦ g i)
    (B := fun i x ↦ φ i x (s i)) (fun i ↦ (hφ i).mono fun x hx ↦
      ⟨hx.2.1 _, hx.1 (s i.val).property.1 hx.2.2⟩) (N := fun i ↦ τ i (s i)) (fun i ↦ hφτ i _)
    (armUnion_mem hk hτ h0 s) (fun i ↦ le_armUnion hk s i) fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_armUnion hx
      by_cases h1 : s i = 0
      · rw [h1, h0 i, ← h0 i₀] at hi
        exact ⟨⟨i₀, hi₀⟩, (hτ i₀).monotone (s i₀).property.1 hi⟩
      · exact ⟨⟨i, h1⟩, hi⟩
  exact ⟨j, hj, h⟩

variable [ConnectedSpace X]

/-- For suitable parameters the union is a limit along all ultrafilters. -/
private theorem exists_common {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i))
    {K' : NonemptyCompacts X} (h0 : ∀ i, τ i 0 = K') {T : (Fin k → I) → Fin k → I}
    (hT : Continuous T) (hT0 : ∀ s i, T s i ≠ 0 → s i ≠ 0)
    (hT1 : ∀ s : Fin k → I, ∑ i, (s i : ℝ) = 1 → ∃ i, T s i ≠ 0) :
    ∃ s : Fin k → I, ∑ i, (s i : ℝ) = 1 ∧
      ∀ i, armUnion hk τ (T s) ∈ LimSet (g i : Filter X) At := by
  have hne (i) : (LimSet (g i : Filter X) (At (X := X))).Nonempty :=
    ⟨⊤, mem_limSet_of_tendsto (S := At) (B := fun _ ↦ ⊤)
      (.of_forall fun x ↦ ⟨isPreconnected_univ, mem_univ x⟩) tendsto_const_nhds⟩
  have hz {i} {K : NonemptyCompacts X} : Metric.infDist K (LimSet (g i : Filter X) At) = 0 ↔
      K ∈ LimSet (g i : Filter X) At :=
    ((isClosed_limSet _ _).mem_iff_infDist_zero (hne i)).symm
  obtain ⟨s, hs, h⟩ := kkm hk
    (fun i s ↦ Metric.infDist (armUnion hk τ (T s)) (LimSet (g i : Filter X) At))
    (fun i ↦ (Metric.continuous_infDist_pt _).comp ((continuous_armUnion hk hτ).comp hT))
    (fun i s ↦ Metric.infDist_nonneg) fun s hs ↦ by
      obtain ⟨j, hj, h⟩ := exists_armUnion_mem hμ hm hX hk hτ h0 (hT1 s hs)
      exact ⟨j, hT0 s j hj, hz.2 h⟩
  exact ⟨s, hs, fun i ↦ hz.1 (h i)⟩

private theorem exists_large (hk : 0 < k) {s : Fin k → I} (hs : ∑ i, (s i : ℝ) = 1) :
    ∃ i, 1 ≤ k * (s i : ℝ) := by
  by_contra! h
  have h1 : ∑ i : Fin k, (k * (s i : ℝ)) < ∑ _i : Fin k, (1 : ℝ) :=
    Finset.sum_lt_sum_of_nonempty ⟨⟨0, hk⟩, Finset.mem_univ _⟩ fun i _ ↦ h i
  rw [← Finset.mul_sum, hs] at h1
  simp at h1

/-- There are parameters one of which is `1`. -/
private theorem exists_common_one {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i))
    {K' : NonemptyCompacts X} (h0 : ∀ i, τ i 0 = K') :
    ∃ t : Fin k → I, (∃ i, t i = 1) ∧ ∀ i, armUnion hk τ t ∈ LimSet (g i : Filter X) At := by
  have key {s : Fin k → I} (hs : ∑ i, (s i : ℝ) = 1) :
      ∃ i, projIcc (0 : ℝ) 1 zero_le_one (k * (s i : ℝ)) = 1 :=
    (exists_large hk hs).imp fun i hi ↦ projIcc_of_right_le _ hi
  obtain ⟨s, hs, h⟩ := exists_common hμ hm hX hk hτ h0
    (T := fun s i ↦ projIcc (0 : ℝ) 1 zero_le_one (k * (s i : ℝ)))
    (continuous_pi fun i ↦ continuous_projIcc.comp (by fun_prop)) (fun s i h1 h2 ↦ h1 (by
      rw [h2, Icc.coe_zero, mul_zero]
      exact projIcc_left _)) fun s hs ↦ (key hs).imp fun i hi ↦ by
        rw [hi]
        exact one_ne_zero
  exact ⟨_, key hs, h⟩

/-- There are parameters for which the union has a given size, up to a small error. -/
private theorem exists_common_size {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) (hk : 0 < k) (hτ : ∀ i, IsArm (g i) (τ i))
    {K' : NonemptyCompacts X} (h0 : ∀ i, τ i 0 = K') {t : ℝ} (ht : μ K' < t)
    (ht' : ∀ i, t ≤ μ (τ i 1)) {η : ℝ} (hη : 0 < η) :
    ∃ s : Fin k → I, |μ (armUnion hk τ s) - t| ≤ η * k ∧
      ∀ i, armUnion hk τ s ∈ LimSet (g i : Filter X) At := by
  let R : ℝ := (t - μ K') / η
  have hR : 0 < R := div_pos (sub_pos.2 ht) hη
  let P (r : ℝ) (s : Fin k → I) (i : Fin k) : I := projIcc (0 : ℝ) 1 zero_le_one (r * (s i : ℝ))
  have hP : Continuous fun q : ℝ × (Fin k → I) ↦ P q.1 q.2 :=
    continuous_pi fun i ↦ continuous_projIcc.comp (by fun_prop)
  let G (r : ℝ) (s : Fin k → I) : ℝ := μ (armUnion hk τ (P r s)) + η * r
  have hG : Continuous fun q : ℝ × (Fin k → I) ↦ G q.1 q.2 :=
    ((hμ.comp (continuous_armUnion hk hτ)).comp hP).add (by fun_prop)
  have hmono {r r' : ℝ} (s : Fin k → I) (h : r < r') : G r s < G r' s := by
    refine add_lt_add_of_le_of_lt (hm.monotone (Finset.sup'_mono_fun fun i _ ↦
      (hτ i).monotone (monotone_projIcc _ (mul_le_mul_of_nonneg_right h.le (s i).property.1))))
      (mul_lt_mul_of_pos_left h hη)
  have hK' (s : Fin k → I) : K' ≤ armUnion hk τ s := by
    rw [← h0 ⟨0, hk⟩]
    exact ((hτ _).monotone (s _).property.1).trans (le_armUnion hk s _)
  have hG0 (s) : G 0 s < t := by
    have h1 : armUnion hk τ (P 0 s) = K' := by
      refine le_antisymm (Finset.sup'_le _ _ fun i _ ↦ ?_) (hK' _)
      have h2 : P 0 s i = 0 := by
        change projIcc (0 : ℝ) 1 zero_le_one (0 * (s i : ℝ)) = 0
        rw [zero_mul]
        exact projIcc_left _
      rw [h2, h0]
    simp only [G, h1, mul_zero, add_zero, ht]
  have hGR (s) : t ≤ G R s := by
    have h1 : η * R = t - μ K' := mul_div_cancel₀ _ hη.ne'
    have h2 := hm.monotone (hK' (P R s))
    simp only [G, h1]
    linarith
  have hex (s) : ∃ r : Icc (0 : ℝ) R, G r s = t := by
    have h1 : ContinuousOn (fun r ↦ G r s) (Icc 0 R) :=
      (hG.comp (continuous_id.prodMk continuous_const)).continuousOn
    obtain ⟨r, hr, h⟩ := intermediate_value_Icc hR.le h1 ⟨(hG0 s).le, hGR s⟩
    exact ⟨⟨r, hr⟩, h⟩
  choose r hr using hex
  have hrc : Continuous r := by
    refine continuous_of_isClosed_graph ?_
    have h1 : r.graph = {q : (Fin k → I) × Icc (0 : ℝ) R | G q.2 q.1 = t} := by
      ext ⟨s, r'⟩
      constructor
      · intro h
        have h : r s = r' := h
        change G r' s = t
        rw [← h, hr]
      · intro h
        have h : G r' s = t := h
        refine Subtype.ext ?_
        rcases lt_trichotomy (r s).val r'.val with h2 | h2 | h2
        · exact ((hmono s h2).ne ((hr s).trans h.symm)).elim
        · exact h2
        · exact ((hmono s h2).ne (h.trans (hr s).symm)).elim
    rw [h1]
    exact isClosed_eq (hG.comp ((continuous_subtypeVal.comp continuous_snd).prodMk continuous_fst))
      continuous_const
  have hr0 (s) : 0 < (r s).val := lt_of_le_of_ne (r s).property.1 fun h ↦ by
    have h1 := hr s
    rw [← h] at h1
    exact (hG0 s).ne h1
  have hrk {s : Fin k → I} (hs : ∑ i, (s i : ℝ) = 1) : (r s).val ≤ k := by
    by_contra! h
    obtain ⟨i, hi⟩ := exists_large hk hs
    have h1 : P k s i = 1 := projIcc_of_right_le _ hi
    have h2 : t ≤ μ (armUnion hk τ (P k s)) :=
      (ht' i).trans (hm.monotone (h1 ▸ le_armUnion hk (P k s) i))
    have h3 := (hmono s h).trans_eq (hr s)
    have h4 : 0 ≤ η * k := by positivity
    simp only [G] at h3
    linarith
  obtain ⟨s, hs, h⟩ := exists_common hμ hm hX hk hτ h0 (T := fun s ↦ P (r s) s)
    (hP.comp ((continuous_subtypeVal.comp hrc).prodMk continuous_id)) (fun s i h1 h2 ↦ h1 (by
      change projIcc (0 : ℝ) 1 zero_le_one ((r s).val * (s i : ℝ)) = 0
      rw [h2, Icc.coe_zero, mul_zero]
      exact projIcc_left _)) fun s hs ↦ by
        obtain ⟨i, hi⟩ := exists_large hk hs
        have h1 : 0 < (s i : ℝ) := by
          by_contra! h2
          nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) k) (s i).property.1,
            mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg (α := ℝ) k) h2]
        refine ⟨i, fun h2 ↦ ?_⟩
        have h3 := (projIcc_eq_left (zero_lt_one (α := ℝ))).1 h2
        exact h3.not_gt (mul_pos (hr0 s) h1)
  refine ⟨_, ?_, h⟩
  have h1 := hr s
  have h2 := mul_le_mul_of_nonneg_left (hrk hs) hη.le
  have h3 := mul_pos hη (hr0 s)
  simp only [G] at h1
  rw [abs_le]
  constructor <;> linarith

end Union

/-! ### Admissible continua -/

/-- The continua which are admissible at a point. -/
@[expose] public def Adm (p : X) : Set (NonemptyCompacts X) := LimSet (𝓝 p) At

omit [CompactSpace X] in
/-- By compactness, a set contains an admissible continuum if it contains continua which are limits
along finitely many given ultrafilters. -/
private theorem exists_mem_adm {p : X} {S : Set (NonemptyCompacts X)} (hS : IsCompact S)
    (h : ∀ k, 0 < k → ∀ g : Fin k → Ultrafilter X, (∀ i, (g i : Filter X) ≤ 𝓝 p) →
      ∃ L ∈ S, ∀ i, L ∈ LimSet (g i : Filter X) At) : ∃ L ∈ S, L ∈ Adm p := by
  classical
  obtain ⟨L, hLS, hL⟩ := hS.inter_iInter_nonempty
    (fun g : {g : Ultrafilter X // (g : Filter X) ≤ 𝓝 p} ↦ LimSet (g.val : Filter X) At)
    (fun g ↦ isClosed_limSet _ _) fun u ↦ by
      let u' := insert ⟨pure p, pure_le_nhds p⟩ u
      have hu : 0 < u'.card := Finset.card_pos.2 (Finset.insert_nonempty _ _)
      obtain ⟨L, hL, h1⟩ := h u'.card hu (fun i ↦ (u'.equivFin.symm i).val.val)
        fun i ↦ (u'.equivFin.symm i).val.property
      refine ⟨L, hL, mem_iInter₂.2 fun g hg ↦ ?_⟩
      have h2 := h1 (u'.equivFin ⟨g, Finset.mem_insert_of_mem hg⟩)
      rwa [Equiv.symm_apply_apply] at h2
  refine ⟨L, hLS, fun ε hε ↦ mem_iff_ultrafilter.2 fun g hg ↦ ?_⟩
  exact mem_iInter.1 hL ⟨g, hg⟩ ε hε

variable [ConnectedSpace X]

/-- The admissible continua depend on the point in a lower semicontinuous way. -/
public theorem exists_adm_near {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) {p : X} {K : NonemptyCompacts X} (hK : K ∈ Adm p)
    {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ y in 𝓝 p, ∃ L ∈ Adm y, dist L K ≤ δ := by
  refine (hK δ hδ).eventually_nhds.mono fun y hy ↦ ?_
  obtain ⟨L, hL, hLy⟩ := exists_mem_adm (p := y) (isCompact_closedBall K δ) fun k hk g hg ↦ by
    have h1 (i : Fin k) : ∃ τ, IsArm (g i) τ ∧ τ 0 = {y} ∧ dist (τ 1) K ≤ δ := by
      have h2 (x : X) : ∃ N, (∃ N ∈ At x, dist N K < δ) → N ∈ At x ∧ dist N K < δ := by
        by_cases h : ∃ N ∈ At x, dist N K < δ
        · obtain ⟨N, hN⟩ := h
          exact ⟨N, fun _ ↦ hN⟩
        · exact ⟨{x}, fun h' ↦ (h h').elim⟩
      choose B hB using h2
      have h3 : ∀ᶠ x in g i, B x ∈ At x ∧ dist (B x) K < δ := by
        filter_upwards [hg i hy] with x hx using hB x hx
      obtain ⟨τ, h4, h5, h6⟩ := exists_isArm hμ hm (g := g i) (A := fun x ↦ {x}) (B := B)
        (h3.mono fun x hx ↦ ⟨singleton_mem_at x, hx.1.1, fun y hy ↦ by
          obtain rfl : y = x := hy
          exact hx.1.2⟩)
      refine ⟨τ, h4, tendsto_nhds_unique h5
        ((NonemptyCompacts.continuous_singleton.tendsto y).mono_left (hg i)), ?_⟩
      exact le_of_tendsto (h6.dist tendsto_const_nhds) (h3.mono fun x hx ↦ hx.2.le)
    choose τ hτ hτ0 hτ1 using h1
    obtain ⟨t, ⟨j, hj⟩, h⟩ := exists_common_one hμ hm hX hk hτ hτ0
    refine ⟨_, (dist_le_iff hδ.le).2 ⟨fun x hx ↦ ?_, ?_⟩, h⟩
    · obtain ⟨i, hi⟩ := mem_armUnion hx
      exact ((dist_le_iff hδ.le).1 (hτ1 i)).1 x ((hτ i).monotone (t i).property.2 hi)
    · exact ((dist_le_iff hδ.le).1 (hτ1 j)).2.mono le_rfl (hj ▸ le_armUnion hk t j) le_rfl
  exact ⟨L, hLy, hL⟩

/-- There are admissible continua between any two nested ones. -/
public theorem exists_adm_between {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) {p : X} {K' K'' : NonemptyCompacts X}
    (h' : K' ∈ Adm p) (h'' : K'' ∈ Adm p) (hlt : K' < K'') : ∃ L ∈ Adm p, K' < L ∧ L < K'' := by
  let t : ℝ := (μ K' + μ K'') / 2
  have ht : μ K' < t := by
    have := hm hlt
    simp only [t]
    linarith
  have ht' : t < μ K'' := by
    have := hm hlt
    simp only [t]
    linarith
  have hne (x : X) : (At x).Nonempty := ⟨_, singleton_mem_at x⟩
  obtain ⟨L, ⟨⟨h1, h2⟩, hLt⟩, hL⟩ := exists_mem_adm (p := p)
    (S := Icc K' K'' ∩ {L | μ L = t})
    (isClosed_Icc.inter (isClosed_eq hμ continuous_const)).isCompact fun k hk g hg ↦ by
      have h1 (i : Fin k) : ∃ τ, IsArm (g i) τ ∧ τ 0 = K' ∧ τ 1 = K'' := by
        obtain ⟨A, hA, hAK⟩ := exists_tendsto_of_mem_limSet isClosed_at hne h'
        obtain ⟨B, hB, hBK⟩ := exists_tendsto_of_mem_limSet isClosed_at hne h''
        obtain ⟨τ, h4, h5, h6⟩ := exists_isArm hμ hm (g := g i) (A := A) (B := fun x ↦ A x ⊔ B x)
          (.of_forall fun x ↦ ⟨hA x, IsPreconnected.union x (hA x).2 (hB x).2 (hA x).1 (hB x).1,
            le_sup_left⟩)
        refine ⟨τ, h4, tendsto_nhds_unique h5 (hAK.mono_left (hg i)), ?_⟩
        have h7 := tendsto_nhds_unique h6 ((hAK.sup_nhds hBK).mono_left (hg i))
        rw [h7, sup_eq_right.2 hlt.le]
      choose τ hτ hτ0 hτ1 using h1
      -- continua whose size is nearly the right one
      let Z : Set (NonemptyCompacts X) := Icc K' K'' ∩ ⋂ i, LimSet (g i : Filter X) At
      have hZ : IsCompact Z :=
        (isClosed_Icc.inter (isClosed_iInter fun i ↦ isClosed_limSet _ _)).isCompact
      have h2 : t ∈ closure (μ '' Z) := by
        refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
        have hk' : (0 : ℝ) < k := Nat.cast_pos.2 hk
        obtain ⟨s, hs, h3⟩ := exists_common_size hμ hm hX hk hτ hτ0 ht
          (fun i ↦ (hτ1 i).symm ▸ ht'.le) (η := ε / (2 * k)) (by positivity)
        refine ⟨_, ⟨armUnion hk τ s, ⟨⟨?_, Finset.sup'_le _ _ fun i _ ↦ ?_⟩, mem_iInter.2 h3⟩, rfl⟩,
          ?_⟩
        · exact (hτ0 ⟨0, hk⟩ ▸ (hτ _).monotone (s _).property.1 : K' ≤ τ ⟨0, hk⟩ (s _)).trans
            (le_armUnion hk s _)
        · exact hτ1 i ▸ (hτ i).monotone (s i).property.2
        · rw [dist_comm, Real.dist_eq]
          refine hs.trans_lt ?_
          have : ε / (2 * k) * k = ε / 2 := by field_simp
          rw [this]
          exact half_lt_self hε
      rw [(hZ.image hμ).isClosed.closure_eq] at h2
      obtain ⟨L, ⟨hL, hL'⟩, hLt⟩ := h2
      exact ⟨L, ⟨hL, hLt⟩, mem_iInter.1 hL'⟩
  have hLt : μ L = t := hLt
  exact ⟨L, hL, lt_of_le_of_ne h1 fun h ↦ ht.ne (h ▸ hLt), lt_of_le_of_ne h2 fun h ↦
    ht'.ne (h ▸ hLt).symm⟩

end TopologyByExample.OpenProblems.Resolved.SemiKelley
