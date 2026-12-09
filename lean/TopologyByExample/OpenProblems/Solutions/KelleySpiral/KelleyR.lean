/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Cut

/-!
# Kelley's condition at points of the circle `R`

Let `K` be a subcontinuum of the doubled spiral continuum `X` and `x ∈ K` a point of the circle
`R = {s = 0}`. We show that points `y` near `x` lie in closed connected sets `L ⊆ X` that are
`ε`-close to `K`, following the proof of the property of Kelley of Charatonik and Charatonik
(*Property of Kelley for the Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136
(2008)), as adapted to the doubled continuum by Castañeda-Alvarado and Vidal-Escobar (*Property of
being semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58
(2017), Example 2.1). There are two cases.

* `R ⊆ K`. A point `y` with `|s(y)|` small lies on `R`, on a circle `R_n`, or on one of the two
  spirals. Adding to `K` the closure of the spiral tail beyond `y` (together with `R_n` when
  `y ∈ R_n`) gives `L`: every added point is within `|s(y)|` of the point of `R ⊆ K` at the same
  angle.
* `R ⊄ K`. By the cut lemma `K ⊆ R`, and `K` is an arc `{(t, 0) : t ∈ [a, b]}` with `b - a < 1`
  (we lift the angles of `K` to an interval of length one avoiding a point of `R ∖ K`). A point
  `y` near `x` lies on a sheet `φ ↦ (φ, h φ)` (with `h` constant, `h = 1/φ` or `h = -1/φ`), and
  `L` is the image under the sheet of the interval `[a, b]` shifted by an integer and stretched to
  reach `y`.

The description of `K ⊊ R` as an arc and the explicit interval in the second case are our own
(the papers argue with a component of a preimage); none of this is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace KelleyR

open Cut

/-- The projection `ℝ → ℝ/ℤ` is continuous. -/
lemma continuous_coe : Continuous (fun t : ℝ => (t : UnitAddCircle)) := continuous_quotient_mk'

/-- The spiral `φ ↦ (φ, c/φ)`. -/
def spiral (c φ : ℝ) : E := ((φ : UnitAddCircle), c / φ)

/-- The spiral is continuous for positive parameters. -/
lemma continuousOn_spiral (c : ℝ) : ContinuousOn (spiral c) (Ioi 0) :=
  continuous_coe.continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun _ hφ => ne_of_gt hφ)

/-- The circle `R` lies in the closure of every tail of a spiral. -/
lemma mem_closure_spiral (c φ₀ t : ℝ) :
    ((t : UnitAddCircle), (0 : ℝ)) ∈ closure (spiral c '' Ici φ₀) := by
  have hlim : Tendsto (fun n : ℕ => spiral c (t + n)) atTop
      (𝓝 ((t : UnitAddCircle), (0 : ℝ))) := by
    have h1 : Tendsto (fun n : ℕ => t + (n : ℝ)) atTop atTop :=
      tendsto_atTop_add_const_left _ t tendsto_natCast_atTop_atTop
    refine Tendsto.prodMk_nhds ?_ (tendsto_const_nhds.div_atTop h1)
    have : (fun n : ℕ => ((t + (n : ℝ) : ℝ) : UnitAddCircle)) = fun _ => (t : UnitAddCircle) := by
      funext n
      have := coe_add_int t n
      rwa [Int.cast_natCast] at this
    exact this ▸ tendsto_const_nhds
  refine mem_closure_of_tendsto hlim ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (φ₀ - t)
  filter_upwards [eventually_ge_atTop N] with n hn
  refine mem_image_of_mem _ (show φ₀ ≤ t + n from ?_)
  have : (N : ℝ) ≤ n := by exact_mod_cast hn
  linarith

/-- The set of points whose angle is a continuous function `f` of the height where the height
lies in an open set `U` is closed. -/
lemma isClosed_angle_eq {U : Set ℝ} (hU : IsOpen U) {f : ℝ → ℝ} (hf : ContinuousOn f U) :
    IsClosed {q : E | q.2 ∉ U ∨ q.1 = ((f q.2 : ℝ) : UnitAddCircle)} := by
  have hF : ContinuousOn (fun q : E => (q.1, ((f q.2 : ℝ) : UnitAddCircle)))
      (Prod.snd ⁻¹' U) :=
    continuous_fst.continuousOn.prodMk
      (continuous_coe.comp_continuousOn (hf.comp continuous_snd.continuousOn fun _ hq => hq))
  have ho := hF.isOpen_inter_preimage (hU.preimage continuous_snd) isClosed_diagonal.isOpen_compl
  rw [← isOpen_compl_iff]
  convert ho using 1
  ext q
  simp [Set.diagonal]

/-- The closed tail of the spiral `φ ↦ (φ, c/φ)` from `φ₀`. -/
def tail (c φ₀ : ℝ) : Set E := closure (spiral c '' Ici φ₀)

/-- Tails of a spiral are connected. -/
lemma isConnected_tail (c : ℝ) {φ₀ : ℝ} (h : 0 < φ₀) : IsConnected (tail c φ₀) :=
  ((isConnected_Ici).image _ ((continuousOn_spiral c).mono fun _ hφ =>
    lt_of_lt_of_le h hφ)).closure

/-- Tails of a spiral are closed. -/
lemma isClosed_tail (c φ₀ : ℝ) : IsClosed (tail c φ₀) := isClosed_closure

/-- Points of the tail from `φ₀` have height at most `|c|/φ₀` in absolute value. -/
lemma abs_le_of_mem_tail {c φ₀ : ℝ} (h : 0 < φ₀) {q : E} (hq : q ∈ tail c φ₀) :
    |q.2| ≤ |c| / φ₀ := by
  have hcl : IsClosed {q : E | |q.2| ≤ |c| / φ₀} :=
    isClosed_le (continuous_abs.comp continuous_snd) continuous_const
  refine closure_minimal ?_ hcl hq
  rintro _ ⟨φ, hφ, rfl⟩
  have hφ0 : 0 < φ := lt_of_lt_of_le h hφ
  simp only [spiral, mem_ofPred_eq, abs_div, abs_of_pos hφ0]
  exact div_le_div_of_nonneg_left (abs_nonneg c) h hφ

/-- Tails of the outer spiral from `φ₀ ≥ 1` lie in `X`. -/
lemma tail_one_subset {φ₀ : ℝ} (h : 1 ≤ φ₀) : tail 1 φ₀ ⊆ XSet := by
  have h0 : (0 : ℝ) < φ₀ := by linarith
  have hD : tail 1 φ₀ ⊆ {q : E | q.2 ∉ Ioi 0 ∨ q.1 = (((fun s => 1 / s) q.2 : ℝ) :
      UnitAddCircle)} := by
    refine closure_minimal ?_ (isClosed_angle_eq isOpen_Ioi
      (continuousOn_const.div continuousOn_id fun _ hs => ne_of_gt hs))
    rintro _ ⟨φ, hφ, rfl⟩
    right
    simp [spiral]
  have hS : tail 1 φ₀ ⊆ {q : E | 0 ≤ q.2} := by
    refine closure_minimal ?_ (isClosed_le continuous_const continuous_snd)
    rintro _ ⟨φ, hφ, rfl⟩
    have : 0 < φ := lt_of_lt_of_le h0 hφ
    simp only [spiral, mem_ofPred_eq]
    positivity
  intro q hq
  have hb := abs_le_of_mem_tail h0 hq
  rw [abs_one] at hb
  have hb1 : q.2 ≤ 1 := by
    have : 1 / φ₀ ≤ 1 := by rw [div_le_one h0]; exact h
    linarith [le_abs_self q.2]
  rcases (show 0 ≤ q.2 from hS hq).eq_or_lt with h2 | h2
  · exact Or.inl (Or.inl h2.symm)
  · rcases hD hq with h3 | h3
    · exact absurd h2 h3
    · exact Or.inl (Or.inr (Or.inl ⟨h2, hb1, Or.inl h3⟩))

/-- Tails of the inner spiral from `φ₀ ≥ 1` lie in `X`. -/
lemma tail_neg_one_subset {φ₀ : ℝ} (h : 1 ≤ φ₀) : tail (-1) φ₀ ⊆ XSet := by
  have h0 : (0 : ℝ) < φ₀ := by linarith
  have hD : tail (-1) φ₀ ⊆ {q : E | q.2 ∉ Iio 0 ∨ q.1 = (((fun s => -1 / s) q.2 : ℝ) :
      UnitAddCircle)} := by
    refine closure_minimal ?_ (isClosed_angle_eq isOpen_Iio
      (continuousOn_const.div continuousOn_id fun _ hs => ne_of_lt hs))
    rintro _ ⟨φ, hφ, rfl⟩
    right
    have : φ ≠ 0 := by linarith [mem_Ici.mp hφ]
    simp only [spiral]
    congr 1
    field_simp
  have hS : tail (-1) φ₀ ⊆ {q : E | q.2 ≤ 0} := by
    refine closure_minimal ?_ (isClosed_le continuous_snd continuous_const)
    rintro _ ⟨φ, hφ, rfl⟩
    have : 0 < φ := lt_of_lt_of_le h0 hφ
    simp only [spiral, mem_ofPred_eq]
    rw [div_nonpos_iff]
    right
    exact ⟨by norm_num, this.le⟩
  intro q hq
  have hb := abs_le_of_mem_tail h0 hq
  rw [abs_neg, abs_one] at hb
  have hb1 : -1 ≤ q.2 := by
    have : 1 / φ₀ ≤ 1 := by rw [div_le_one h0]; exact h
    linarith [neg_abs_le q.2]
  rcases (show q.2 ≤ 0 from hS hq).eq_or_lt with h2 | h2
  · exact Or.inl (Or.inl h2)
  · rcases hD hq with h3 | h3
    · exact absurd h2 h3
    · exact Or.inl (Or.inr (Or.inr ⟨hb1, h2, h3⟩))

/-- The horizontal circle at height `c`. -/
def hcirc (c : ℝ) : Set E := {q : E | q.2 = c}

/-- Horizontal circles are closed. -/
lemma isClosed_hcirc (c : ℝ) : IsClosed (hcirc c) := isClosed_eq continuous_snd continuous_const

/-- Horizontal circles are connected. -/
lemma isConnected_hcirc (c : ℝ) : IsConnected (hcirc c) := by
  have : hcirc c = range (circ c) := by
    ext q
    constructor
    · intro hq
      obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective q.1
      exact ⟨t, Prod.ext ht (hq : q.2 = c).symm⟩
    · rintro ⟨t, rfl⟩
      rfl
  rw [this]
  exact isConnected_range (continuous_coe.prodMk continuous_const)

/-- A subset of `E` inside `X`, pulled back to `X`, keeps connectedness. -/
lemma isConnected_preimage {T : Set E} (hT : IsConnected T) (hTX : T ⊆ XSet) :
    IsConnected ((Subtype.val : X → E) ⁻¹' T) := by
  have himg : (Subtype.val : X → E) '' ((Subtype.val : X → E) ⁻¹' T) = T := by
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hTX]
  refine ⟨?_, ?_⟩
  · obtain ⟨q, hq⟩ := hT.nonempty
    exact ⟨⟨q, hTX hq⟩, hq⟩
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
    exact hT.isPreconnected

/-- The point of `R` at angle `θ`, as a point of `X`. -/
def rpt (θ : UnitAddCircle) : X := ⟨(θ, 0), Or.inl (Or.inl rfl)⟩

/-- Case `R ⊆ K`, reduced to the choice of a set `T` through `x` and `y`. -/
lemma caseB_of_set {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X} (hx : x ∈ K)
    (hRK : {p : X | sc p = 0} ⊆ K) {ε : ℝ} (y : X) {T : Set E} (hTc : IsClosed T)
    (hTconn : IsConnected T) (hTX : T ⊆ XSet) (hxT : x.val ∈ T) (hyT : y.val ∈ T)
    (hTb : ∀ q ∈ T, |q.2| < ε) :
    ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
  have hε : 0 < ε := lt_of_le_of_lt (abs_nonneg _) (hTb _ hxT)
  refine ⟨K ∪ Subtype.val ⁻¹' T, hKc.union (hTc.preimage continuous_subtypeVal),
    IsConnected.union ⟨x, hx, hxT⟩ hK (isConnected_preimage hTconn hTX), Or.inr hyT, ?_,
    fun z hz => self_subset_thickening hε _ (Or.inl hz)⟩
  rintro z (hz | hz)
  · exact self_subset_thickening hε _ hz
  · refine mem_thickening_iff.mpr ⟨rpt z.val.1, hRK rfl, ?_⟩
    rw [dist_X_eq]
    simp only [rpt, dist_self, Real.dist_eq, sub_zero]
    exact max_lt hε (hTb _ hz)

/-- Kelley's condition at a point of `R` when `R ⊆ K`. -/
lemma caseB {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X} (hx : x ∈ K)
    (hx0 : sc x = 0) (hRK : {p : X | sc p = 0} ⊆ K) : MetricKelleyAt x K := by
  intro ε hε
  refine ⟨min ε 1, by positivity, fun y hy => ?_⟩
  have hsy : |sc y| < min ε 1 := by
    have := abs_sc_sub_le_dist x y
    rw [hx0, zero_sub, abs_neg] at this
    linarith
  have hsε : |sc y| < ε := lt_of_lt_of_le hsy (min_le_left _ _)
  have hs1 : |sc y| < 1 := lt_of_lt_of_le hsy (min_le_right _ _)
  have hxR : x.val ∈ hcirc 0 := hx0
  have hxt : ∀ c φ₀, x.val ∈ tail c φ₀ := fun c φ₀ => by
    obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective x.val.1
    have : x.val = ((t : UnitAddCircle), (0 : ℝ)) := Prod.ext ht.symm hx0
    rw [this]
    exact mem_closure_spiral c φ₀ t
  replace hsε : |y.val.2| < ε := hsε
  rcases inY_of_abs_lt hs1 with h0 | ⟨hpos, hle, hθ | ⟨n, hn⟩⟩ | ⟨hge, hneg, hθ⟩
  · -- `y ∈ R`
    refine caseB_of_set hKc hK hx hRK y (isClosed_hcirc 0) (isConnected_hcirc 0)
      (fun q hq => Or.inl (Or.inl hq)) hxR h0 fun q hq => ?_
    rw [show q.2 = 0 from hq, abs_zero]
    exact hε
  · -- `y` on the outer spiral
    have hφ : 1 ≤ 1 / y.val.2 := by rw [le_div_iff₀ hpos]; linarith
    have hφ0 : 0 < 1 / y.val.2 := by positivity
    refine caseB_of_set hKc hK hx hRK y (isClosed_tail 1 _) (isConnected_tail 1 hφ0)
      (tail_one_subset hφ) (hxt _ _) (subset_closure ⟨1 / y.val.2, le_refl _, ?_⟩)
      fun q hq => ?_
    · simp only [spiral]
      rw [← hθ]
      ext <;> simp
    · have := abs_le_of_mem_tail hφ0 hq
      rw [abs_one, one_div_one_div] at this
      rw [abs_of_pos hpos] at hsε
      linarith
  · -- `y` on a circle `R_n`
    have hn0 : (0 : ℝ) < n := by rw [← hn]; positivity
    have hn1 : (1 : ℝ) ≤ n := by
      have : (1 : ℕ) ≤ n := by exact_mod_cast hn0
      exact_mod_cast this
    have hyn : y.val.2 = 1 / n := by rw [← hn, one_div_one_div]
    refine caseB_of_set hKc hK hx hRK y ((isClosed_tail 1 n).union (isClosed_hcirc _))
      ((isConnected_tail 1 hn0).union ⟨spiral 1 n, subset_closure ⟨n, le_refl _, rfl⟩, ?_⟩
        (isConnected_hcirc _))
      (union_subset (tail_one_subset hn1) fun q hq => ?_) (Or.inl (hxt _ _))
      (Or.inr rfl) ?_
    · change 1 / (n : ℝ) = y.val.2
      rw [hyn]
    · have hq' : q.2 = y.val.2 := hq
      exact Or.inl (Or.inr (Or.inl ⟨hq' ▸ hpos, hq' ▸ hle, Or.inr ⟨n, hq' ▸ hn⟩⟩))
    · rintro q (hq | hq)
      · have := abs_le_of_mem_tail hn0 hq
        rw [abs_one, ← hyn] at this
        rw [abs_of_pos hpos] at hsε
        linarith
      · rw [show q.2 = y.val.2 from hq]
        exact hsε
  · -- `y` on the inner spiral
    have hφ : 1 ≤ -1 / y.val.2 := by
      rw [le_div_iff_of_neg hneg]; linarith
    have hφ0 : 0 < -1 / y.val.2 := by linarith
    refine caseB_of_set hKc hK hx hRK y (isClosed_tail (-1) _) (isConnected_tail (-1) hφ0)
      (tail_neg_one_subset hφ) (hxt _ _) (subset_closure ⟨-1 / y.val.2, le_refl _, ?_⟩)
      fun q hq => ?_
    · simp only [spiral]
      rw [← hθ]
      ext
      · rfl
      · simp only
        field_simp
    · have := abs_le_of_mem_tail hφ0 hq
      rw [abs_neg, abs_one, one_div_div] at this
      rw [abs_of_neg hneg] at hsε
      have h2 : y.val.2 / -1 = -y.val.2 := by ring
      linarith

/-- A closed connected subset of `R` missing a point of `R` is an arc `{(t, 0) : t ∈ [a, b]}`
with `b - a < 1`. -/
lemma exists_arc {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    (hKR : K ⊆ {p : X | sc p = 0}) (hR : ¬ {p : X | sc p = 0} ⊆ K) :
    ∃ a b : ℝ, b - a < 1 ∧
      (∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ))) ∧
      (∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ))) := by
  obtain ⟨p, hp0, hpK⟩ := Set.not_subset.mp hR
  obtain ⟨t₁, ht₁⟩ := QuotientAddGroup.mk_surjective (ang p)
  obtain ⟨C, hC, hCK⟩ := isClosed_induced_iff.mp hKc
  have hval : ∀ z ∈ K, z.val = (ang z, 0) := fun z hz => Prod.ext rfl (hKR hz)
  have hpt : ∀ z ∈ K, ang z ≠ (t₁ : UnitAddCircle) := by
    intro z hz h
    apply hpK
    have : z = p := Subtype.ext (by
      rw [hval z hz, h, ht₁]
      exact Prod.ext rfl (show (0 : ℝ) = sc p from hp0.symm))
    exact this ▸ hz
  have hKC : ∀ q (hq : q ∈ XSet), (⟨q, hq⟩ : X) ∈ K ↔ q ∈ C := fun q hq => by
    rw [← hCK]
    rfl
  let g : UnitAddCircle → ℝ := fun θ => (AddCircle.equivIco 1 t₁ θ : ℝ)
  have hg : ∀ θ, ((g θ : ℝ) : UnitAddCircle) = θ := fun θ => AddCircle.coe_equivIco
  have hgI : ∀ θ, g θ ∈ Ico t₁ (t₁ + 1) := fun θ => (AddCircle.equivIco 1 t₁ θ).property
  have hgt : ∀ t ∈ Ico t₁ (t₁ + 1), g t = t := fun t ht => by
    simp only [g, AddCircle.equivIco_coe_eq ht]
  have hgc : ContinuousOn g {(t₁ : UnitAddCircle)}ᶜ :=
    continuousOn_of_forall_continuousAt fun θ hθ =>
      continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco 1 t₁ hθ)
  set A := g '' (ang '' K) with hA
  have hApc : IsPreconnected A :=
    (hK.isPreconnected.image _ continuous_ang.continuousOn).image g
      (hgc.mono (by rintro _ ⟨z, hz, rfl⟩; exact hpt z hz))
  have hAmem : ∀ t, t ∈ A ↔ t ∈ Icc t₁ (t₁ + 1) ∧ ((t : UnitAddCircle), (0 : ℝ)) ∈ C := by
    intro t
    constructor
    · rintro ⟨_, ⟨z, hz, rfl⟩, rfl⟩
      refine ⟨Ico_subset_Icc_self (hgI _), ?_⟩
      rw [hg, ← hval z hz]
      exact (hKC z.val z.property).mp hz
    · rintro ⟨ht, htC⟩
      have hzK := (hKC _ (rpt (t : UnitAddCircle)).property).mpr htC
      have hne : t ≠ t₁ + 1 := by
        rintro rfl
        exact hpt _ hzK (by simp [rpt, ang])
      have htI : t ∈ Ico t₁ (t₁ + 1) := ⟨ht.1, lt_of_le_of_ne ht.2 hne⟩
      exact ⟨ang (rpt (t : UnitAddCircle)), ⟨_, hzK, rfl⟩, hgt t htI⟩
  have hAeq : A = Icc t₁ (t₁ + 1) ∩
      (fun t : ℝ => ((t : UnitAddCircle), (0 : ℝ))) ⁻¹' C := by
    ext t
    exact hAmem t
  have hAc : IsCompact A := by
    rw [hAeq]
    exact isCompact_Icc.inter_right (hC.preimage (continuous_coe.prodMk continuous_const))
  have hAne : A.Nonempty := (hK.nonempty.image ang).image g
  have haA := hAc.sInf_mem hAne
  have hbA := hAc.sSup_mem hAne
  have hAI : A = Icc (sInf A) (sSup A) := by
    apply Subset.antisymm
    · intro t ht
      exact ⟨csInf_le hAc.bddBelow ht, le_csSup hAc.bddAbove ht⟩
    · exact hApc.Icc_subset haA hbA
  have hAsub : A ⊆ Ico t₁ (t₁ + 1) := by
    rintro _ ⟨θ, _, rfl⟩
    exact hgI θ
  refine ⟨sInf A, sSup A, ?_, fun t ht => ?_, fun z hz => ?_⟩
  · have h1 := hAsub haA
    have h2 := hAsub hbA
    linarith [h1.1, h2.2]
  · rw [← hAI] at ht
    have htC := ((hAmem t).mp ht).2
    exact ⟨rpt (t : UnitAddCircle), (hKC _ (rpt (t : UnitAddCircle)).property).mpr htC, rfl⟩
  · refine ⟨g (ang z), hAI ▸ ⟨ang z, ⟨z, hz, rfl⟩, rfl⟩, ?_⟩
    rw [hg]
    exact hval z hz

/-- The sheet step of the case `K ⊊ R`: a point `y = (φ_y, h φ_y)` on a sheet over an arc
`K = {(t, 0) : t ∈ [a, b]}`, with `φ_y` within `δ` of `t₀ + k` for some `t₀ ∈ [a, b]` and an
integer `k`, lies in the image of a shifted interval under the sheet, which is `ε`-close to `K`. -/
lemma sheet_step {K : Set X} {a b : ℝ}
    (F1 : ∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    (F2 : ∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    {t₀ : ℝ} (ht₀ : t₀ ∈ Icc a b) {ε δ μ : ℝ} (hδ : δ < ε) (hμ : μ < ε)
    {h : ℝ → ℝ} {φy : ℝ} {k : ℤ} (hk : |φy - k - t₀| < δ)
    (hcont : ContinuousOn h (Icc (min a (φy - k) + k) (max b (φy - k) + k)))
    (hmem : ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k),
      ((φ : UnitAddCircle), h φ) ∈ XSet)
    (hbd : ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k), |h φ| ≤ μ)
    (y : X) (hy : y.val = ((φy : UnitAddCircle), h φy)) :
    ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
  set I := Icc (min a (φy - k) + k) (max b (φy - k) + k) with hI
  have hab : a ≤ b := ht₀.1.trans ht₀.2
  have hyI : φy ∈ I :=
    ⟨by linarith [min_le_right a (φy - k)], by linarith [le_max_right b (φy - k)]⟩
  have hγc : ContinuousOn (fun φ : ℝ => ((φ : UnitAddCircle), h φ)) I :=
    continuous_coe.continuousOn.prodMk hcont
  set T := (fun φ : ℝ => ((φ : UnitAddCircle), h φ)) '' I with hT
  have hTc : IsClosed T := (isCompact_Icc.image_of_continuousOn hγc).isClosed
  have hTconn : IsConnected T := (isConnected_Icc (hyI.1.trans hyI.2)).image _ hγc
  have hTX : T ⊆ XSet := by
    rintro _ ⟨φ, hφ, rfl⟩
    exact hmem φ hφ
  have hε : 0 < ε := lt_of_le_of_lt ((abs_nonneg _).trans (hbd φy hyI)) hμ
  refine ⟨Subtype.val ⁻¹' T, hTc.preimage continuous_subtypeVal,
    isConnected_preimage hTconn hTX, ⟨φy, hyI, hy.symm⟩, ?_, ?_⟩
  · rintro z ⟨φ, hφ, hz⟩
    set t := max a (min b (φ - k)) with ht
    have htab : t ∈ Icc a b := ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩
    have hclose : |φ - k - t| < δ := by
      obtain ⟨h1, h2⟩ := hφ
      have hk' := abs_lt.mp hk
      rw [abs_lt]
      rw [min_def] at h1
      rw [max_def] at h2
      rw [ht, max_def, min_def]
      obtain ⟨ht1, ht2⟩ := ht₀
      split_ifs at h1 h2 ⊢ <;> constructor <;> linarith
    obtain ⟨z', hz'K, hz'⟩ := F1 t htab
    refine mem_thickening_iff.mpr ⟨z', hz'K, ?_⟩
    rw [dist_X_eq, hz', ← hz]
    have hφk : ((φ : ℝ) : UnitAddCircle) = ((φ - k : ℝ) : UnitAddCircle) := by
      rw [← coe_add_int (φ - k) k, sub_add_cancel]
    simp only
    rw [hφk, Real.dist_eq, sub_zero]
    exact max_lt (lt_of_le_of_lt (dist_coe_le _ _) (hclose.trans hδ))
      (lt_of_le_of_lt (hbd φ hφ) hμ)
  · intro z hz
    obtain ⟨t, htab, hzt⟩ := F2 z hz
    have hφI : t + k ∈ I :=
      ⟨by linarith [min_le_left a (φy - k), htab.1], by linarith [le_max_left b (φy - k), htab.2]⟩
    refine mem_thickening_iff.mpr ⟨⟨_, hmem _ hφI⟩, ⟨t + k, hφI, rfl⟩, ?_⟩
    rw [dist_X_eq, hzt]
    simp only
    rw [coe_add_int, dist_self, Real.dist_eq, zero_sub, abs_neg]
    exact max_lt hε (lt_of_le_of_lt (hbd _ hφI) hμ)

/-- Kelley's condition at a point of an arc `K = {(t, 0) : t ∈ [a, b]}` of `R`, `b - a < 1`. -/
lemma caseC {K : Set X} {a b : ℝ} (hba : b - a < 1)
    (F1 : ∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    (F2 : ∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    {x : X} {t₀ : ℝ} (ht₀ : t₀ ∈ Icc a b) (hxt : x.val = ((t₀ : UnitAddCircle), (0 : ℝ))) :
    MetricKelleyAt x K := by
  intro ε hε
  set δ := min (1 / 4) (ε / 4) with hδdef
  have hδ0 : 0 < δ := by positivity
  have hδ4 : δ ≤ 1 / 4 := min_le_left _ _
  have hδε' : δ ≤ ε / 4 := min_le_right _ _
  have hδε : δ < ε := by linarith
  refine ⟨δ, hδ0, fun y hy => ?_⟩
  have hsy : |y.val.2| < δ := by
    have h1 := abs_sc_sub_le_dist x y
    have h2 : sc x = 0 := by simp [sc, hxt]
    rw [h2, zero_sub, abs_neg] at h1
    exact lt_of_le_of_lt h1 hy
  have hang : dist y.val.1 (t₀ : UnitAddCircle) < δ := by
    have h1 : dist x.val.1 y.val.1 < δ :=
      lt_of_le_of_lt (le_max_left _ _) ((dist_X_eq x y).symm ▸ hy)
    rw [hxt, dist_comm] at h1
    exact h1
  have hs1 : |sc y| < 1 := lt_of_lt_of_le hsy (by linarith)
  -- the circle cases
  have hcircle : (∀ θ : UnitAddCircle, (θ, y.val.2) ∈ XSet) →
      ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
    intro hc
    obtain ⟨φy, hφy⟩ := QuotientAddGroup.mk_surjective y.val.1
    have hang' : dist (φy : UnitAddCircle) (t₀ : UnitAddCircle) < δ := by
      rw [show ((φy : ℝ) : UnitAddCircle) = y.val.1 from hφy]
      exact hang
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt hang'
    exact sheet_step (h := fun _ => y.val.2) (μ := |y.val.2|) F1 F2 ht₀ hδε
      (lt_trans hsy hδε) (k := k) hk
      continuousOn_const (fun φ _ => hc _) (fun _ _ => le_refl _) y
      (Prod.ext hφy.symm rfl)
  -- the spiral cases: all parameters used are at least `1/(2δ) ≥ 2`
  have hbig : ∀ φy : ℝ, 1 / δ < φy → ∀ k : ℤ, |φy - k - t₀| < δ →
      ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k), 1 / (2 * δ) ≤ φ := by
    intro φy hφy k hk φ hφ
    have h2 : 2 ≤ 1 / (2 * δ) := by rw [le_div_iff₀ (by positivity)]; linarith
    have h3 : 1 / δ = 2 * (1 / (2 * δ)) := by field_simp
    have hk' := (abs_lt.mp hk).2
    refine le_trans ?_ hφ.1
    rw [min_def]
    split_ifs <;> nlinarith [ht₀.1, ht₀.2]
  have hbig2 : (2 : ℝ) ≤ 1 / (2 * δ) := by rw [le_div_iff₀ (by positivity)]; linarith
  have hsmall : ∀ φ : ℝ, 1 / (2 * δ) ≤ φ → 1 / φ ≤ 2 * δ := by
    intro φ hφ
    have h0 : 0 < φ := by linarith
    rw [div_le_iff₀ h0]
    rw [div_le_iff₀ (by positivity)] at hφ
    linarith
  rcases inY_of_abs_lt hs1 with h0 | ⟨hpos, hle, hθ | ⟨n, hn⟩⟩ | ⟨hge, hneg, hθ⟩
  · exact hcircle fun θ => Or.inl (Or.inl h0)
  · -- outer spiral
    rw [abs_of_pos hpos] at hsy
    have hφy : 1 / δ < 1 / y.val.2 := one_div_lt_one_div_of_lt hpos hsy
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt (hθ ▸ hang)
    have hB := hbig _ hφy k hk
    refine sheet_step (h := fun φ => 1 / φ) (μ := 2 * δ) F1 F2 ht₀ hδε (by linarith) hk
      (continuousOn_const.div continuousOn_id fun φ hφ => ?_) (fun φ hφ => ?_)
      (fun φ hφ => ?_) y (Prod.ext hθ (one_div_one_div _).symm)
    · have := hB φ hφ
      exact ne_of_gt (by linarith)
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      refine Or.inl (Or.inr (Or.inl ⟨by positivity, ?_, Or.inl ?_⟩))
      · rw [div_le_one h0]; linarith
      · simp only [one_div_one_div]
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      rw [abs_of_pos (by positivity)]
      exact hsmall φ h1
  · exact hcircle fun θ => Or.inl (Or.inr (Or.inl ⟨hpos, hle, Or.inr ⟨n, hn⟩⟩))
  · -- inner spiral
    rw [abs_of_neg hneg] at hsy
    have hφy : 1 / δ < -1 / y.val.2 := by
      rw [neg_div, ← div_neg]
      exact one_div_lt_one_div_of_lt (by linarith) hsy
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt (hθ ▸ hang)
    have hB := hbig _ hφy k hk
    refine sheet_step (h := fun φ => -1 / φ) (μ := 2 * δ) F1 F2 ht₀ hδε (by linarith) hk
      (continuousOn_const.div continuousOn_id fun φ hφ => ?_) (fun φ hφ => ?_)
      (fun φ hφ => ?_) y (Prod.ext hθ ?_)
    · have := hB φ hφ
      exact ne_of_gt (by linarith)
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      have h2 := hsmall φ h1
      refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩))
      · rw [neg_div]
        have : 1 / φ ≤ 1 := by rw [div_le_one h0]; linarith
        linarith
      · rw [neg_div, neg_lt_zero]; positivity
      · simp only
        congr 1
        field_simp
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      rw [neg_div, abs_neg, abs_of_pos (by positivity)]
      exact hsmall φ h1
    · simp only
      field_simp

end KelleyR

open KelleyR in
/-- Kelley's condition (metric form) at a point of the circle `R`. -/
theorem metricKelleyAt_of_sc_eq_zero {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (hx0 : sc x = 0) : MetricKelleyAt x K := by
  by_cases hR : {p : X | sc p = 0} ⊆ K
  · exact caseB hKc hK hx hx0 hR
  · have hKR := subset_R_of_not_R_subset hKc hK.isPreconnected hx hx0 hR
    obtain ⟨a, b, hba, F1, F2⟩ := exists_arc hKc hK hKR hR
    obtain ⟨t₀, ht₀, hxt⟩ := F2 x hx
    exact caseC hba F1 F2 ht₀ hxt

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
