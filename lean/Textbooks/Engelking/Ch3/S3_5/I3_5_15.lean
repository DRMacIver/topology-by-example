import Engelking.Glossary.Ch3

open Set Filter Topology

namespace Engelking

/-! ## Local constructions for Example 3.5.15

The example works in the plane `ℝ × ℝ` (product topology, which is the topology of `ℝ²`).
The arc `X₃` is not fixed by the book, so it is given as a map `g` from the unit interval, and
the arc is the range of `g`. -/

-- LOCAL DEF: the segment `X₁ = {0} × [-1, 1]` of Example 3.5.15.
def exampleX1 : Set (ℝ × ℝ) := {p | p.1 = 0 ∧ p.2 ∈ Icc (-1 : ℝ) 1}

-- LOCAL DEF: the graph `X₂ = {(x, sin (1/x)) : 0 < x ≤ 2/(3π)}` of Example 3.5.15.
def exampleX2 : Set (ℝ × ℝ) :=
  {p | 0 < p.1 ∧ p.1 ≤ 2 / (3 * Real.pi) ∧ p.2 = Real.sin (1 / p.1)}

-- LOCAL DEF: the standing hypotheses on the arc `X₃` of Example 3.5.15. `g` is a homeomorphic
-- embedding of `I` (so its range is an arc), with end-points `(0,-1)` and `(2/(3π), -1)`, and
-- with interior (the images of `0 < t < 1`) disjoint from `X₁ ∪ X₂`.
def IsExampleArc (g : unitInterval → ℝ × ℝ) : Prop :=
  IsEmbedding g ∧ g 0 = (0, -1) ∧ g 1 = (2 / (3 * Real.pi), -1) ∧
    ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → g t ∉ exampleX1 ∪ exampleX2

-- LOCAL DEF: the subspace `X = X₁ ∪ X₂ ∪ X₃` of the plane.
def exampleX (g : unitInterval → ℝ × ℝ) : Set (ℝ × ℝ) :=
  exampleX1 ∪ exampleX2 ∪ Set.range g

-- LOCAL DEF: the map `ℝ → X` obtained from a homeomorphism `h` of `ℝ` onto `X \ X₁`,
-- followed by the inclusion of `X \ X₁` into `X`.
def exampleRealEmbedding {g : unitInterval → ℝ × ℝ} (h : ℝ ≃ₜ ↥(exampleX g \ exampleX1)) :
    ℝ → ↥(exampleX g) :=
  fun t => Set.inclusion (show exampleX g \ exampleX1 ⊆ exampleX g from fun _ hx => hx.1) (h t)

/-! ## Claims about `X` -/


/-! ## Membership and basic facts -/

private lemma mem_X1 {p : ℝ × ℝ} : p ∈ exampleX1 ↔ p.1 = 0 ∧ p.2 ∈ Icc (-1 : ℝ) 1 := Iff.rfl

private lemma mem_X2 {p : ℝ × ℝ} :
    p ∈ exampleX2 ↔ 0 < p.1 ∧ p.1 ≤ 2 / (3 * Real.pi) ∧ p.2 = Real.sin (1 / p.1) := Iff.rfl

private lemma mem_X {g : unitInterval → ℝ × ℝ} {p : ℝ × ℝ} :
    p ∈ exampleX g ↔ p ∈ exampleX1 ∨ p ∈ exampleX2 ∨ p ∈ Set.range g := by
  simp [exampleX, or_assoc]

private lemma b_pos : (0 : ℝ) < 2 / (3 * Real.pi) := by positivity

private lemma b_le_one : (2 : ℝ) / (3 * Real.pi) ≤ 1 := by
  have := Real.pi_gt_three
  rw [div_le_one (by positivity)]
  linarith

private lemma sin_one_div_b : Real.sin (1 / (2 / (3 * Real.pi))) = -1 := by
  have h : 1 / (2 / (3 * Real.pi)) = Real.pi / 2 + Real.pi := by
    field_simp
    ring
  rw [h, Real.sin_add_pi, Real.sin_pi_div_two]

/-- The closed set `X₁ ∪ X₂` (the points of `X₂` accumulate on `X₁`). -/
private lemma isClosed_X12 : IsClosed (exampleX1 ∪ exampleX2) := by
  refine isClosed_of_closure_subset fun p hp => ?_
  obtain ⟨x, hx, hlim⟩ := mem_closure_iff_seq_limit.mp hp
  have h1 : Tendsto (fun n => (x n).1) atTop (𝓝 p.1) := (continuous_fst.tendsto p).comp hlim
  have h2 : Tendsto (fun n => (x n).2) atTop (𝓝 p.2) := (continuous_snd.tendsto p).comp hlim
  have hbox : ∀ n, 0 ≤ (x n).1 ∧ (x n).1 ≤ 2 / (3 * Real.pi) ∧ (x n).2 ∈ Icc (-1 : ℝ) 1 := by
    intro n
    rcases hx n with h | h
    · obtain ⟨h1, h2⟩ := mem_X1.mp h
      exact ⟨by rw [h1], by rw [h1]; exact b_pos.le, h2⟩
    · obtain ⟨h1, h2, h3⟩ := mem_X2.mp h
      exact ⟨h1.le, h2, by rw [h3]; exact ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩⟩
  have hp1 : 0 ≤ p.1 := ge_of_tendsto' h1 (fun n => (hbox n).1)
  have hp1b : p.1 ≤ 2 / (3 * Real.pi) := le_of_tendsto' h1 (fun n => (hbox n).2.1)
  have hp2 : p.2 ∈ Icc (-1 : ℝ) 1 :=
    ⟨ge_of_tendsto' h2 (fun n => (hbox n).2.2.1), le_of_tendsto' h2 (fun n => (hbox n).2.2.2)⟩
  rcases hp1.eq_or_lt with h0 | hpos
  · exact Or.inl (mem_X1.mpr ⟨h0.symm, hp2⟩)
  · refine Or.inr (mem_X2.mpr ⟨hpos, hp1b, ?_⟩)
    have hev : ∀ᶠ n in atTop, 0 < (x n).1 := h1.eventually (lt_mem_nhds hpos)
    have hsin : Tendsto (fun n => Real.sin (1 / (x n).1)) atTop (𝓝 (Real.sin (1 / p.1))) :=
      (Real.continuous_sin.tendsto _).comp (tendsto_const_nhds.div h1 hpos.ne')
    have hEq : (fun n => Real.sin (1 / (x n).1)) =ᶠ[atTop] (fun n => (x n).2) := by
      filter_upwards [hev] with n hn
      rcases hx n with h | h
      · exact absurd (mem_X1.mp h).1 hn.ne'
      · exact (mem_X2.mp h).2.2.symm
    exact (tendsto_nhds_unique (hsin.congr' hEq) h2).symm

/-- The set `X₁ ∪ X₂` is bounded. -/
private lemma isBounded_X12 : Bornology.IsBounded (exampleX1 ∪ exampleX2) := by
  have hsub : exampleX1 ∪ exampleX2 ⊆ Icc (0 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1 := by
    rintro p (h | h)
    · obtain ⟨h1, h2⟩ := mem_X1.mp h
      exact Set.mem_prod.mpr ⟨⟨by rw [h1], by rw [h1]; norm_num⟩, h2⟩
    · obtain ⟨h1, h2, h3⟩ := mem_X2.mp h
      exact Set.mem_prod.mpr ⟨⟨h1.le, h2.trans b_le_one⟩,
        by rw [h3]; exact ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩⟩
  exact (isCompact_Icc.prod isCompact_Icc).isBounded.subset hsub

private lemma isClosed_exampleX_aux {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    IsClosed (exampleX g) :=
  isClosed_X12.union (isCompact_range hg.1.continuous).isClosed

/-- Engelking 3.5.15. The set `X = X₁ ∪ X₂ ∪ X₃` is a closed subset of the plane. -/
theorem isClosed_exampleX {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    IsClosed (exampleX g) := by
  exact isClosed_exampleX_aux hg

/-- Engelking 3.5.15. The set `X = X₁ ∪ X₂ ∪ X₃` is a bounded subset of the plane. -/
theorem isBounded_exampleX {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Bornology.IsBounded (exampleX g) := by
  exact isBounded_X12.union (isCompact_range hg.1.continuous).isBounded

/-- Engelking 3.5.15. The subspace `X` of the plane is compact (Hausdorff and quasi-compact). -/
theorem isCompactSpace_exampleX {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Engelking.IsCompactSpace ↥(exampleX g) := by
  refine ⟨inferInstance, ?_⟩
  exact isCompact_iff_compactSpace.mp
    (Metric.isCompact_of_isClosed_isBounded (isClosed_exampleX hg) (isBounded_exampleX hg))

/-- Every point of `X₁` is a limit of points of `X₂`: the points `(1/(θ + 2π(k+1)), y)` with
`sin θ = y` lie on the graph and converge to `(0, y)`. -/
private lemma exampleX1_sub_closure_X2 : exampleX1 ⊆ closure exampleX2 := by
  intro q hq
  obtain ⟨hq1, hq2⟩ := mem_X1.mp hq
  have hy1 : -1 ≤ q.2 := hq2.1
  have hy2 : q.2 ≤ 1 := hq2.2
  have hθlow : -(Real.pi / 2) ≤ Real.arcsin q.2 := Real.neg_pi_div_two_le_arcsin _
  have hsinθ : Real.sin (Real.arcsin q.2) = q.2 := Real.sin_arcsin hy1 hy2
  have hpi := Real.pi_gt_three
  have hpi0 := Real.pi_pos
  have hD : ∀ k : ℕ, 3 * Real.pi / 2 ≤ Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1) := by
    intro k
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    nlinarith
  have hDk : ∀ k : ℕ, (k : ℝ) ≤ Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1) := by
    intro k
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    nlinarith
  have hmem : ∀ k : ℕ, (fun k : ℕ => ((1 : ℝ) / (Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1)), q.2)) k
      ∈ exampleX2 := by
    intro k
    have hDpos : 0 < Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1) := by
      linarith [hD k]
    refine mem_X2.mpr ⟨one_div_pos.mpr hDpos, ?_, ?_⟩
    · rw [div_le_div_iff₀ hDpos (by positivity)]
      linarith [hD k]
    · show q.2 = Real.sin (1 / (1 / (Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1))))
      rw [one_div_one_div]
      have hcast : Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1)
          = Real.arcsin q.2 + ((k + 1 : ℕ) : ℝ) * (2 * Real.pi) := by
        push_cast; ring
      rw [hcast, Real.sin_add_nat_mul_two_pi, hsinθ]
  have hDtend : Tendsto (fun k : ℕ => Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1)) atTop atTop :=
    Filter.tendsto_atTop_mono hDk tendsto_natCast_atTop_atTop
  have hx : Tendsto (fun k : ℕ => (1 : ℝ) / (Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1)))
      atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hDtend
  have hlim : Tendsto (fun k : ℕ => ((1 : ℝ) / (Real.arcsin q.2 + 2 * Real.pi * ((k : ℝ) + 1)), q.2))
      atTop (𝓝 ((0 : ℝ), q.2)) :=
    hx.prodMk_nhds tendsto_const_nhds
  have hqeq : ((0 : ℝ), q.2) = q := Prod.ext hq1.symm rfl
  rw [hqeq] at hlim
  exact mem_closure_of_tendsto hlim (Filter.Eventually.of_forall hmem)

/-- `X₂` lies in `X \ X₁`. -/
private lemma exampleX2_sub_Z {g : unitInterval → ℝ × ℝ} : exampleX2 ⊆ exampleX g \ exampleX1 := by
  intro q hq
  refine ⟨mem_X.mpr (Or.inr (Or.inl hq)), fun h => ?_⟩
  have h1 : q.1 = 0 := (mem_X1.mp h).1
  have h2 : 0 < q.1 := (mem_X2.mp hq).1
  linarith

/-! ## The homeomorphism `ℝ ≃ₜ X \ X₁` -/

/-- Parametrisation of `X₂` for `t ≤ 0`: `t ↦ (b eᵗ, sin (1/(b eᵗ)))`, `b = 2/(3π)`. -/
private noncomputable def par2 (t : ℝ) : ℝ × ℝ :=
  (2 / (3 * Real.pi) * Real.exp t, Real.sin (1 / (2 / (3 * Real.pi) * Real.exp t)))

private lemma continuous_par2 : Continuous par2 := by
  unfold par2
  refine Continuous.prodMk (continuous_const.mul Real.continuous_exp) ?_
  refine Real.continuous_sin.comp
    (continuous_const.div (continuous_const.mul Real.continuous_exp) fun t => ?_)
  exact (mul_pos b_pos (Real.exp_pos t)).ne'

private lemma par2_mem {t : ℝ} (ht : t ≤ 0) : par2 t ∈ exampleX2 := by
  refine mem_X2.mpr ⟨?_, ?_, rfl⟩
  · show 0 < 2 / (3 * Real.pi) * Real.exp t
    positivity
  · show 2 / (3 * Real.pi) * Real.exp t ≤ 2 / (3 * Real.pi)
    exact mul_le_of_le_one_right b_pos.le (Real.exp_le_one_iff.mpr ht)

private lemma arc_mem (t : ℝ) : 1 / (1 + max t 0) ∈ Set.Icc (0 : ℝ) 1 := by
  have h0 : (0 : ℝ) ≤ max t 0 := le_max_right t 0
  refine ⟨div_nonneg zero_le_one (by linarith), ?_⟩
  rw [div_le_one (by linarith)]
  linarith

/-- The parameter of the arc: `t ↦ 1/(1 + t⁺)` in `I`, equal to `1/(1+t)` for `t > 0`. -/
private noncomputable def arcPt (t : ℝ) : unitInterval :=
  ⟨1 / (1 + max t 0), arc_mem t⟩

private lemma continuous_arcPt : Continuous arcPt := by
  refine Continuous.subtype_mk ?_ arc_mem
  exact continuous_const.div (continuous_const.add (continuous_id.max continuous_const))
    fun t => (by linarith [le_max_right t 0] : (0 : ℝ) < 1 + max t 0).ne'

private lemma arcPt_val {t : ℝ} (ht : 0 < t) : ((arcPt t : unitInterval) : ℝ) = 1 / (1 + t) := by
  show 1 / (1 + max t 0) = 1 / (1 + t)
  rw [max_eq_left ht.le]

private lemma arcPt_ne_zero {t : ℝ} (ht : 0 < t) : arcPt t ≠ 0 := by
  intro h
  have h1 := congrArg Subtype.val h
  have h0 : ((0 : unitInterval) : ℝ) = 0 := rfl
  rw [arcPt_val ht, h0] at h1
  exact (by positivity : (1 : ℝ) / (1 + t) ≠ 0) h1

private lemma arcPt_ne_one {t : ℝ} (ht : 0 < t) : arcPt t ≠ 1 := by
  intro h
  have h1 := congrArg Subtype.val h
  have h0 : ((1 : unitInterval) : ℝ) = 1 := rfl
  rw [arcPt_val ht, h0] at h1
  have : (1 : ℝ) / (1 + t) < 1 := by
    rw [div_lt_one (by linarith)]
    linarith
  linarith

/-- The map `ℝ → X \ X₁`: `t ↦ (b eᵗ, …)` for `t ≤ 0` and `t ↦ g(1/(1+t))` for `t > 0`. -/
private noncomputable def par (g : unitInterval → ℝ × ℝ) (t : ℝ) : ℝ × ℝ :=
  if t ≤ 0 then par2 t else g (arcPt t)

private lemma par_of_le {g : unitInterval → ℝ × ℝ} {t : ℝ} (ht : t ≤ 0) : par g t = par2 t := by
  simp [par, ht]

private lemma par_of_gt {g : unitInterval → ℝ × ℝ} {t : ℝ} (ht : 0 < t) :
    par g t = g (arcPt t) :=
  by
    have h' : ¬ t ≤ 0 := not_le.mpr ht
    simp [par, h']

private lemma continuous_par {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Continuous (par g) := by
  have hfr : ∀ a ∈ frontier {x : ℝ | x ≤ 0}, par2 a = g (arcPt a) := by
    intro a ha
    rw [show {x : ℝ | x ≤ 0} = Set.Iic 0 from rfl, frontier_Iic, Set.mem_singleton_iff] at ha
    subst ha
    have hp0 : par2 0 = (2 / (3 * Real.pi), -1) := by
      simp only [par2, Real.exp_zero, mul_one, sin_one_div_b]
    have ha1 : arcPt 0 = 1 := Subtype.ext (by
      show 1 / (1 + max (0 : ℝ) 0) = 1
      simp)
    rw [hp0, ha1, hg.2.2.1]
  exact Continuous.if hfr continuous_par2 (hg.1.continuous.comp continuous_arcPt)

private lemma par_mem {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) (t : ℝ) :
    par g t ∈ exampleX g \ exampleX1 := by
  by_cases ht : t ≤ 0
  · rw [par_of_le ht]
    exact exampleX2_sub_Z (par2_mem ht)
  · have ht' : 0 < t := lt_of_not_ge ht
    rw [par_of_gt ht']
    refine ⟨mem_X.mpr (Or.inr (Or.inr ⟨_, rfl⟩)), fun h => ?_⟩
    exact hg.2.2.2 _ (arcPt_ne_zero ht') (arcPt_ne_one ht') (Or.inl h)

open Classical in
/-- The inverse map `X \ X₁ → ℝ`. -/
private noncomputable def psi (g : unitInterval → ℝ × ℝ) (p : ↥(exampleX g \ exampleX1)) : ℝ :=
  if (p : ℝ × ℝ) ∈ exampleX2 then Real.log ((p : ℝ × ℝ).1 / (2 / (3 * Real.pi)))
  else 1 / ((Function.invFun g (p : ℝ × ℝ) : unitInterval) : ℝ) - 1

private lemma psi_mk_X2 {g : unitInterval → ℝ × ℝ} {x : ℝ × ℝ} (hx : x ∈ exampleX g \ exampleX1)
    (h : x ∈ exampleX2) : psi g ⟨x, hx⟩ = Real.log (x.1 / (2 / (3 * Real.pi))) := by
  simp [psi, h]

private lemma psi_mk_arc {g : unitInterval → ℝ × ℝ} {x : ℝ × ℝ} (hx : x ∈ exampleX g \ exampleX1)
    (h : x ∉ exampleX2) :
    psi g ⟨x, hx⟩ = 1 / ((Function.invFun g x : unitInterval) : ℝ) - 1 := by
  simp [psi, h]

private lemma invFun_comp {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) (s : unitInterval) :
    Function.invFun g (g s) = s :=
  Function.leftInverse_invFun hg.1.injective s

private lemma psi_par {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) (t : ℝ) :
    psi g ⟨par g t, par_mem hg t⟩ = t := by
  by_cases ht : t ≤ 0
  · have hX2 : par g t ∈ exampleX2 := by rw [par_of_le ht]; exact par2_mem ht
    rw [psi_mk_X2 (par_mem hg t) hX2, par_of_le ht]
    simp only [par2]
    rw [mul_div_cancel_left₀ _ b_pos.ne', Real.log_exp]
  · have ht' : 0 < t := lt_of_not_ge ht
    have hnX2 : par g t ∉ exampleX2 := by
      rw [par_of_gt ht']
      exact fun h => hg.2.2.2 _ (arcPt_ne_zero ht') (arcPt_ne_one ht') (Or.inr h)
    rw [psi_mk_arc (par_mem hg t) hnX2, par_of_gt ht', invFun_comp hg, arcPt_val ht',
      one_div_one_div]
    ring

private lemma par_psi {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g)
    (p : ↥(exampleX g \ exampleX1)) : par g (psi g p) = (p : ℝ × ℝ) := by
  obtain ⟨x, hxZ⟩ := p
  by_cases hX2 : x ∈ exampleX2
  · obtain ⟨hx1, hx2, hx3⟩ := mem_X2.mp hX2
    rw [psi_mk_X2 hxZ hX2]
    have hu : Real.log (x.1 / (2 / (3 * Real.pi))) ≤ 0 :=
      Real.log_nonpos (div_pos hx1 b_pos).le ((div_le_one b_pos).mpr hx2)
    rw [par_of_le hu]
    unfold par2
    have hb : 2 / (3 * Real.pi) * (x.1 / (2 / (3 * Real.pi))) = x.1 := by
      field_simp
    rw [Real.exp_log (div_pos hx1 b_pos), hb]
    exact Prod.ext rfl hx3.symm
  · have hr : x ∈ Set.range g := by
      rcases mem_X.mp hxZ.1 with h | h | h
      · exact absurd h hxZ.2
      · exact absurd h hX2
      · exact h
    obtain ⟨s, rfl⟩ := hr
    have hs0 : s ≠ 0 := by
      intro h0
      apply hxZ.2
      rw [h0, hg.2.1]
      exact mem_X1.mpr ⟨rfl, le_refl _, by norm_num⟩
    have hs1 : s ≠ 1 := by
      intro h1
      apply hX2
      rw [h1, hg.2.2.1]
      exact mem_X2.mpr ⟨b_pos, le_refl _, sin_one_div_b.symm⟩
    have hs_pos : (0 : ℝ) < (s : ℝ) := by
      rcases lt_or_eq_of_le s.2.1 with h | h
      · exact h
      · exact absurd (Subtype.ext h.symm) hs0
    have hs_lt : (s : ℝ) < 1 := by
      rcases lt_or_eq_of_le s.2.2 with h | h
      · exact h
      · exact absurd (Subtype.ext h) hs1
    have hu : 0 < 1 / (s : ℝ) - 1 := by
      have : 1 < 1 / (s : ℝ) := (one_lt_div hs_pos).mpr hs_lt
      linarith
    have hsu : arcPt (1 / (s : ℝ) - 1) = s := Subtype.ext (by
      show 1 / (1 + max (1 / (s : ℝ) - 1) 0) = (s : ℝ)
      rw [max_eq_left hu.le, show 1 + (1 / (s : ℝ) - 1) = 1 / (s : ℝ) by ring, one_div_one_div])
    rw [psi_mk_arc hxZ hX2, invFun_comp hg s, par_of_gt hu, hsu]

/-- The inverse map is continuous on the closed set where `x ∈ X₂` or `x ∈ X₁ ∪ X₂`. -/
private lemma continuousOn_invFun {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    ContinuousOn (Function.invFun g) (Set.range g) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have h : (Set.range g).domRestrict (Function.invFun g) = (hg.1.toHomeomorph).symm := by
    funext ⟨p, hp⟩
    obtain ⟨s, rfl⟩ := hp
    have key : hg.1.toHomeomorph s = ⟨g s, ⟨s, rfl⟩⟩ := rfl
    show Function.invFun g (g s) = (hg.1.toHomeomorph).symm ⟨g s, ⟨s, rfl⟩⟩
    rw [invFun_comp hg s]
    exact ((hg.1.toHomeomorph).symm_apply_eq.mpr key.symm).symm
  rw [h]
  exact (hg.1.toHomeomorph).symm.continuous

/-- The arc-side formula is continuous on the closed set `X₁ ∪ X₂` pulled back to `X \ X₁`. -/
private lemma continuousOn_psi_S (g : unitInterval → ℝ × ℝ) :
    ContinuousOn (psi g) (Subtype.val ⁻¹' (exampleX1 ∪ exampleX2)) := by
  have hc : ContinuousOn (fun p : ↥(exampleX g \ exampleX1) =>
      Real.log ((p : ℝ × ℝ).1 / (2 / (3 * Real.pi)))) (Subtype.val ⁻¹' (exampleX1 ∪ exampleX2)) := by
    apply ContinuousOn.log
    · exact ((continuous_fst.comp continuous_subtype_val).div_const _).continuousOn
    · intro p hp
      have hX2 : (p : ℝ × ℝ) ∈ exampleX2 :=
        (show (p : ℝ × ℝ) ∈ exampleX1 ∨ (p : ℝ × ℝ) ∈ exampleX2 from hp).resolve_left p.2.2
      exact (div_pos (mem_X2.mp hX2).1 b_pos).ne'
  refine hc.congr ?_
  intro p hp
  have hX2 : (p : ℝ × ℝ) ∈ exampleX2 :=
    (show (p : ℝ × ℝ) ∈ exampleX1 ∨ (p : ℝ × ℝ) ∈ exampleX2 from hp).resolve_left p.2.2
  obtain ⟨x, hxZ⟩ := p
  exact psi_mk_X2 hxZ hX2

/-- If `x ∈ X₂` lies on the arc, then `x = g 1` (the junction point). -/
private lemma eq_g_one_of_mem {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) {x : ℝ × ℝ}
    (hxZ : x ∈ exampleX g \ exampleX1) (hX2 : x ∈ exampleX2) (hr : x ∈ Set.range g) :
    x = g 1 := by
  obtain ⟨s, rfl⟩ := hr
  by_cases h0 : s = 0
  · subst h0
    have h00 : g 0 ∈ exampleX1 := by
      rw [hg.2.1]
      exact mem_X1.mpr ⟨rfl, le_refl _, by norm_num⟩
    exact absurd h00 hxZ.2
  by_cases h1 : s = 1
  · rw [h1]
  · exact absurd (Or.inr hX2) (hg.2.2.2 s h0 h1)

private lemma continuousOn_psi_T (g : unitInterval → ℝ × ℝ) (hg : IsExampleArc g) :
    ContinuousOn (psi g) (Subtype.val ⁻¹' Set.range g) := by
  have hinv : ContinuousOn (fun p : ↥(exampleX g \ exampleX1) =>
      ((Function.invFun g (p : ℝ × ℝ) : unitInterval) : ℝ)) (Subtype.val ⁻¹' Set.range g) :=
    continuous_subtype_val.comp_continuousOn ((continuousOn_invFun hg).comp
      continuous_subtype_val.continuousOn (fun p hp => hp))
  have hne : ∀ p ∈ (Subtype.val ⁻¹' Set.range g : Set ↥(exampleX g \ exampleX1)),
      ((Function.invFun g (p : ℝ × ℝ) : unitInterval) : ℝ) ≠ 0 := by
    intro p hp hzero
    have hgp : g (Function.invFun g (p : ℝ × ℝ)) = (p : ℝ × ℝ) := Function.invFun_eq hp
    have hs0 : Function.invFun g (p : ℝ × ℝ) = 0 := Subtype.ext hzero
    apply p.2.2
    rw [← hgp, hs0, hg.2.1]
    exact mem_X1.mpr ⟨rfl, le_refl _, by norm_num⟩
  have hc : ContinuousOn (fun p : ↥(exampleX g \ exampleX1) =>
      1 / ((Function.invFun g (p : ℝ × ℝ) : unitInterval) : ℝ) - 1)
      (Subtype.val ⁻¹' Set.range g) :=
    ((continuousOn_const.div hinv hne).sub continuousOn_const)
  refine hc.congr ?_
  intro p hp
  obtain ⟨x, hxZ⟩ := p
  by_cases hX2 : x ∈ exampleX2
  · have h1 : x = g 1 := eq_g_one_of_mem hg hxZ hX2 hp
    show psi g ⟨x, hxZ⟩ = 1 / ((Function.invFun g x : unitInterval) : ℝ) - 1
    rw [psi_mk_X2 hxZ hX2, h1, invFun_comp hg 1, hg.2.2.1]
    show Real.log (2 / (3 * Real.pi) / (2 / (3 * Real.pi))) = 1 / ((1 : unitInterval) : ℝ) - 1
    rw [div_self b_pos.ne', Real.log_one]
    norm_num
  · exact psi_mk_arc hxZ hX2

/-- The inverse map `X \ X₁ → ℝ` is continuous (pasting over two closed pieces). -/
private lemma continuous_psi {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Continuous (psi g) := by
  have hS : IsClosed (Subtype.val ⁻¹' (exampleX1 ∪ exampleX2) :
      Set ↥(exampleX g \ exampleX1)) :=
    isClosed_X12.preimage continuous_subtype_val
  have hT : IsClosed (Subtype.val ⁻¹' Set.range g : Set ↥(exampleX g \ exampleX1)) :=
    (isCompact_range hg.1.continuous).isClosed.preimage continuous_subtype_val
  have hcov : (Subtype.val ⁻¹' (exampleX1 ∪ exampleX2) ∪ Subtype.val ⁻¹' Set.range g :
      Set ↥(exampleX g \ exampleX1)) = Set.univ := by
    apply Set.eq_univ_of_forall
    intro p
    rcases mem_X.mp p.2.1 with h | h | h
    · exact absurd h p.2.2
    · exact Or.inl (Or.inr h)
    · exact Or.inr h
  have h1 := ContinuousOn.union_of_isClosed (continuousOn_psi_S g) (continuousOn_psi_T g hg) hS hT
  rw [hcov] at h1
  exact continuousOn_univ.mp h1

/-- Engelking 3.5.15. The set `X \ X₁` is homeomorphic to the real line. -/
theorem nonempty_homeomorph_real_exampleX_diff {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Nonempty (ℝ ≃ₜ ↥(exampleX g \ exampleX1)) :=
  ⟨{ toFun := fun t => ⟨par g t, par_mem hg t⟩
     invFun := psi g
     left_inv := fun t => psi_par hg t
     right_inv := fun p => Subtype.ext (par_psi hg p)
     continuous_toFun := Continuous.subtype_mk (continuous_par hg) (fun t => par_mem hg t)
     continuous_invFun := continuous_psi hg }⟩

/-- Engelking 3.5.15. The set `X \ X₁` is dense in `X`. -/
theorem dense_exampleX_diff {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) :
    Dense (Subtype.val ⁻¹' (exampleX g \ exampleX1) : Set ↥(exampleX g)) := by
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, Set.inter_eq_right.mpr Set.sdiff_subset]
  intro q hq
  rcases mem_X.mp hq with h | h | h
  · exact closure_mono exampleX2_sub_Z (exampleX1_sub_closure_X2 h)
  · exact subset_closure (exampleX2_sub_Z h)
  · obtain ⟨t, rfl⟩ := h
    by_cases ht0 : t = 0
    · subst ht0
      have h0 : g 0 ∈ exampleX1 := by
        rw [hg.2.1]
        exact mem_X1.mpr ⟨rfl, le_refl _, by norm_num⟩
      exact closure_mono exampleX2_sub_Z (exampleX1_sub_closure_X2 h0)
    by_cases ht1 : t = 1
    · subst ht1
      have h1 : g 1 ∈ exampleX2 := by
        rw [hg.2.2.1]
        exact mem_X2.mpr ⟨b_pos, le_refl _, sin_one_div_b.symm⟩
      exact subset_closure (exampleX2_sub_Z h1)
    · exact subset_closure ⟨mem_X.mpr (Or.inr (Or.inr ⟨t, rfl⟩)),
        fun h => hg.2.2.2 t ht0 ht1 (Or.inl h)⟩

/-! ## The compactification of `ℝ` given by `X` -/

/-- Engelking 3.5.15. The map `ℝ → X` given by a homeomorphism onto `X \ X₁` is a homeomorphic
embedding, so `X` is a compactification of `ℝ` via this map. -/
theorem isEmbedding_exampleRealEmbedding {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g)
    (h : ℝ ≃ₜ ↥(exampleX g \ exampleX1)) :
    IsEmbedding (exampleRealEmbedding h) := by
  have _unused := hg
  exact (Topology.IsEmbedding.inclusion
    (show exampleX g \ exampleX1 ⊆ exampleX g from fun _ hx => hx.1)).comp h.isEmbedding

/-- Engelking 3.5.15. The image of the map `ℝ → X` from a homeomorphism onto `X \ X₁` is dense
in `X`. -/
theorem denseRange_exampleRealEmbedding {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g)
    (h : ℝ ≃ₜ ↥(exampleX g \ exampleX1)) :
    DenseRange (exampleRealEmbedding h) := by
  have hrange : Set.range (exampleRealEmbedding h) = Subtype.val ⁻¹' (exampleX g \ exampleX1) := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩
      exact (h t).2
    · intro hx
      refine ⟨h.symm ⟨x.1, hx⟩, Subtype.ext ?_⟩
      simp [exampleRealEmbedding]
  show Dense (Set.range (exampleRealEmbedding h))
  rw [hrange]
  exact dense_exampleX_diff hg

/-- Engelking 3.5.15. The remainder of the compactification of `ℝ` given by `X` (the points of `X`
outside the image of `ℝ`) is homeomorphic to the unit interval. -/
theorem nonempty_homeomorph_remainder_exampleRealEmbedding_unitInterval
    {g : unitInterval → ℝ × ℝ} (hg : IsExampleArc g) (h : ℝ ≃ₜ ↥(exampleX g \ exampleX1)) :
    Nonempty (↥((Set.range (exampleRealEmbedding h))ᶜ : Set ↥(exampleX g)) ≃ₜ unitInterval) := by
  have _unused := hg
  -- a point of the remainder lies on `X₁`, and conversely
  have hrem1 : ∀ x : ↥(exampleX g), x ∈ (Set.range (exampleRealEmbedding h))ᶜ → x.1 ∈ exampleX1 := by
    intro x hx
    by_contra hc
    exact hx ⟨h.symm ⟨x.1, ⟨x.2, hc⟩⟩, Subtype.ext (by simp [exampleRealEmbedding])⟩
  have hrem2 : ∀ x : ↥(exampleX g), x.1 ∈ exampleX1 → x ∈ (Set.range (exampleRealEmbedding h))ᶜ := by
    intro x hx ⟨t, ht⟩
    subst ht
    exact (h t).2.2 hx
  have memX_seg : ∀ t : unitInterval, ((0 : ℝ), 2 * (t : ℝ) - 1) ∈ exampleX g := fun t =>
    mem_X.mpr (Or.inl (mem_X1.mpr ⟨rfl, by constructor <;> linarith [t.2.1, t.2.2]⟩))
  have memSeg1 : ∀ t : unitInterval, ((0 : ℝ), 2 * (t : ℝ) - 1) ∈ exampleX1 := fun t =>
    mem_X1.mpr ⟨rfl, by constructor <;> linarith [t.2.1, t.2.2]⟩
  refine ⟨{ toFun := fun x => Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.1.2 + 1) / 2)
            invFun := fun t => ⟨⟨(0, 2 * (t : ℝ) - 1), memX_seg t⟩, hrem2 _ (memSeg1 t)⟩
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := ?_
            continuous_invFun := ?_ }⟩
  · intro x
    have hX1 : x.1.1 ∈ exampleX1 := hrem1 x.1 x.2
    have hy := mem_X1.mp hX1
    have hmem : (x.1.1.2 + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 :=
      ⟨by linarith [hy.2.1], by linarith [hy.2.2]⟩
    have hv : ((Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.1.2 + 1) / 2) : unitInterval) : ℝ)
        = (x.1.1.2 + 1) / 2 := by
      rw [Set.projIcc_of_mem zero_le_one hmem]
    apply Subtype.ext
    apply Subtype.ext
    show ((0 : ℝ), 2 * ((Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.1.2 + 1) / 2) : unitInterval) : ℝ) - 1)
      = x.1.1
    rw [hv]
    exact Prod.ext hy.1.symm (by ring)
  · intro t
    apply Subtype.ext
    show ((Set.projIcc (0 : ℝ) 1 zero_le_one ((2 * (t : ℝ) - 1 + 1) / 2) : unitInterval) : ℝ)
      = (t : ℝ)
    rw [Set.projIcc_of_mem zero_le_one
      (show (2 * (t : ℝ) - 1 + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 from
        ⟨by linarith [t.2.1], by linarith [t.2.2]⟩)]
    show (2 * (t : ℝ) - 1 + 1) / 2 = (t : ℝ)
    ring
  · exact continuous_projIcc.comp
      (((continuous_snd.comp (continuous_subtype_val.comp continuous_subtype_val)).add
        continuous_const).div_const 2)
  · exact Continuous.subtype_mk
      (Continuous.subtype_mk
        (continuous_const.prodMk ((continuous_const.mul continuous_subtype_val).sub continuous_const))
        memX_seg)
      (fun t => hrem2 _ (memSeg1 t))

/-! ## The compactification of the discrete space `D(ℵ₀)` by `Y ∪ X₁` -/

/-! ## The compactification of `D(ℵ₀)` by `Y ∪ X₁` -/

/-- The `n`-th point of `Y`: abscissa `(1/2)ⁿ` (so the points are discrete and accumulate only on
`X₁`), and ordinate `2·u(k) - 1` where `(k, j) = unpair n` and `u` is a dense sequence in `I`. Each
value `u k` is used for infinitely many `n`, which makes `X₁ ⊆ closure Y`. -/
private noncomputable def ptY (u : ℕ → unitInterval) (n : ℕ) : ℝ × ℝ :=
  ((1 / 2 : ℝ) ^ n, 2 * ((u (Nat.unpair n).1 : unitInterval) : ℝ) - 1)

private lemma half_pow_pos (n : ℕ) : (0 : ℝ) < (1 / 2 : ℝ) ^ n := by positivity

private lemma half_sep {m n : ℕ} (h : m ≠ n) :
    (1 / 2 : ℝ) ^ n / 2 ≤ |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| := by
  have hpos := half_pow_pos n
  rcases lt_or_gt_of_ne h with hmn | hnm
  · have hle : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ (m + 1) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    have e : (1 / 2 : ℝ) ^ m = 2 * (1 / 2 : ℝ) ^ (m + 1) := by
      rw [pow_succ]; ring
    have hnonneg : 0 ≤ (1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n := by
      rw [e]; linarith
    rw [abs_of_nonneg hnonneg, e]
    linarith
  · have hle : (1 / 2 : ℝ) ^ m ≤ (1 / 2 : ℝ) ^ (n + 1) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    have e : (1 / 2 : ℝ) ^ (n + 1) = (1 / 2 : ℝ) ^ n / 2 := by
      rw [pow_succ]; ring
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith

private lemma ptY_inj (u : ℕ → unitInterval) : Function.Injective (ptY u) := by
  intro m n hmn
  by_contra hne
  have h1 : (1 / 2 : ℝ) ^ m = (1 / 2 : ℝ) ^ n := congrArg Prod.fst hmn
  have hs := half_sep hne
  rw [h1, sub_self, abs_zero] at hs
  linarith [half_pow_pos n]

private lemma ptY_bounds (u : ℕ → unitInterval) (n : ℕ) :
    (0 < (ptY u n).1 ∧ (ptY u n).1 ≤ 1) ∧ (ptY u n).2 ∈ Set.Icc (-1 : ℝ) 1 := by
  refine ⟨⟨half_pow_pos n, ?_⟩, ?_, ?_⟩
  · show (1 / 2 : ℝ) ^ n ≤ 1
    exact pow_le_one₀ (by norm_num) (by norm_num)
  · have := (u (Nat.unpair n).1).2
    show -1 ≤ 2 * ((u (Nat.unpair n).1 : unitInterval) : ℝ) - 1
    linarith [this.1]
  · have := (u (Nat.unpair n).1).2
    show 2 * ((u (Nat.unpair n).1 : unitInterval) : ℝ) - 1 ≤ 1
    linarith [this.2]

private lemma discrete_range_ptY (u : ℕ → unitInterval) :
    DiscreteTopology ↥(Set.range (ptY u)) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨p, hp⟩
  obtain ⟨n, rfl⟩ := hp
  have hU : IsOpen {q : ℝ × ℝ | |q.1 - (1 / 2 : ℝ) ^ n| < (1 / 2 : ℝ) ^ n / 2} :=
    isOpen_lt ((continuous_fst.sub continuous_const).abs) continuous_const
  have hset : ({⟨ptY u n, ⟨n, rfl⟩⟩} : Set ↥(Set.range (ptY u))) =
      Subtype.val ⁻¹' {q : ℝ × ℝ | |q.1 - (1 / 2 : ℝ) ^ n| < (1 / 2 : ℝ) ^ n / 2} := by
    ext ⟨q, m, rfl⟩
    simp only [Set.mem_singleton_iff, Set.mem_preimage]
    constructor
    · intro h
      have h' : ptY u m = ptY u n := congrArg Subtype.val h
      rw [h']
      show |(1 / 2 : ℝ) ^ n - (1 / 2 : ℝ) ^ n| < (1 / 2 : ℝ) ^ n / 2
      rw [sub_self, abs_zero]
      positivity
    · intro h
      have hmn : m = n := by
        by_contra hne
        have h' : |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| < (1 / 2 : ℝ) ^ n / 2 := h
        linarith [half_sep hne]
      rw [hmn]
  rw [hset]
  exact hU.preimage continuous_subtype_val

private lemma card_range_ptY (u : ℕ → unitInterval) :
    Cardinal.mk ↥(Set.range (ptY u)) = Cardinal.aleph0.{0} := by
  rw [Cardinal.mk_range_eq _ (ptY_inj u), Cardinal.mk_nat]

private lemma isClosed_union_ptY (u : ℕ → unitInterval) :
    IsClosed (Set.range (ptY u) ∪ exampleX1) := by
  refine isClosed_of_closure_subset fun p hp => ?_
  obtain ⟨z, hz, hlim⟩ := mem_closure_iff_seq_limit.mp hp
  have h1 : Tendsto (fun m => (z m).1) atTop (𝓝 p.1) := (continuous_fst.tendsto p).comp hlim
  have h2 : Tendsto (fun m => (z m).2) atTop (𝓝 p.2) := (continuous_snd.tendsto p).comp hlim
  have hy : ∀ m, (z m).2 ∈ Set.Icc (-1 : ℝ) 1 := by
    intro m
    rcases hz m with ⟨n, hn⟩ | h
    · rw [← hn]
      exact (ptY_bounds u n).2
    · exact (mem_X1.mp h).2
  have hx0 : ∀ m, 0 ≤ (z m).1 := by
    intro m
    rcases hz m with ⟨n, hn⟩ | h
    · rw [← hn]
      exact (ptY_bounds u n).1.1.le
    · rw [(mem_X1.mp h).1]
  have hp0 : 0 ≤ p.1 := ge_of_tendsto' h1 hx0
  rcases hp0.eq_or_lt with h0 | hpos
  · exact Or.inr (mem_X1.mpr ⟨h0.symm, ⟨ge_of_tendsto' h2 (fun m => (hy m).1),
      le_of_tendsto' h2 (fun m => (hy m).2)⟩⟩)
  · obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hpos) (by norm_num : (1 / 2 : ℝ) < 1)
    have hev : ∀ᶠ m in atTop, p.1 / 2 < (z m).1 := h1.eventually (lt_mem_nhds (by linarith))
    have hfin : IsClosed (ptY u '' Set.Iio N) :=
      Set.Finite.isClosed ((Set.finite_Iio N).image (ptY u))
    have hmem : p ∈ ptY u '' Set.Iio N := by
      refine hfin.mem_of_tendsto hlim ?_
      filter_upwards [hev] with m hm
      rcases hz m with ⟨n, hn⟩ | h
      · refine ⟨n, ?_, hn⟩
        show n < N
        rw [← hn] at hm
        by_contra hnN
        have hnN' : N ≤ n := not_lt.mp hnN
        have hm' : p.1 / 2 < (1 / 2 : ℝ) ^ n := hm
        have : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hnN'
        linarith
      · exfalso
        have h0' := (mem_X1.mp h).1
        rw [h0'] at hm
        linarith
    obtain ⟨n, _, rfl⟩ := hmem
    exact Or.inl ⟨n, rfl⟩

private lemma isCompact_union_ptY (u : ℕ → unitInterval) :
    IsCompact (Set.range (ptY u) ∪ exampleX1) := by
  have hsub : Set.range (ptY u) ∪ exampleX1 ⊆ Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (-1 : ℝ) 1 := by
    rintro p (⟨n, rfl⟩ | h)
    · obtain ⟨⟨h1, h2⟩, h3⟩ := ptY_bounds u n
      exact Set.mem_prod.mpr ⟨⟨h1.le, h2⟩, h3⟩
    · obtain ⟨h1, h2⟩ := mem_X1.mp h
      exact Set.mem_prod.mpr ⟨⟨by rw [h1], by rw [h1]; norm_num⟩, h2⟩
  have hbdd : Bornology.IsBounded (Set.range (ptY u) ∪ exampleX1) :=
    (isCompact_Icc.prod isCompact_Icc).isBounded.subset hsub
  exact Metric.isCompact_of_isClosed_isBounded (isClosed_union_ptY u) hbdd

/-- `X₁ ⊆ closure Y`, using that the values of `u` are dense and each is used infinitely often. -/
private lemma exampleX1_sub_closure_ptY (u : ℕ → unitInterval) (hu : DenseRange u) :
    exampleX1 ⊆ closure (Set.range (ptY u)) := by
  intro p hp
  obtain ⟨hp1, hp2⟩ := mem_X1.mp hp
  have hw : (p.2 + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith [hp2.1], by linarith [hp2.2]⟩
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨k, hk⟩ := Metric.denseRange_iff.mp hu ⟨(p.2 + 1) / 2, hw⟩ (ε / 2) (half_pos hε)
  obtain ⟨j, hj⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨ptY u (Nat.pair k j), ⟨Nat.pair k j, rfl⟩, ?_⟩
  rw [Prod.dist_eq]
  apply max_lt
  · rw [Real.dist_eq]
    show |p.1 - (1 / 2 : ℝ) ^ (Nat.pair k j)| < ε
    rw [hp1, zero_sub, abs_neg, abs_of_pos (half_pow_pos _)]
    have hle : (1 / 2 : ℝ) ^ (Nat.pair k j) ≤ (1 / 2 : ℝ) ^ j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.right_le_pair k j)
    linarith
  · rw [Real.dist_eq]
    have hu' : (Nat.unpair (Nat.pair k j)).1 = k := by rw [Nat.unpair_pair]
    show |p.2 - (2 * ((u (Nat.unpair (Nat.pair k j)).1 : unitInterval) : ℝ) - 1)| < ε
    rw [hu']
    rw [Subtype.dist_eq, Real.dist_eq] at hk
    rw [abs_lt] at hk ⊢
    constructor <;> linarith [hk.1, hk.2]

private lemma seg_mem (t : unitInterval) : ((0 : ℝ), 2 * (t : ℝ) - 1) ∈ exampleX1 :=
  mem_X1.mpr ⟨rfl, by constructor <;> linarith [t.2.1, t.2.2]⟩

/-- The segment `X₁` is homeomorphic to the unit interval. -/
private lemma nonempty_homeomorph_X1_unitInterval : Nonempty (↥exampleX1 ≃ₜ unitInterval) := by
  refine ⟨{ toFun := fun x => Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.2 + 1) / 2)
            invFun := fun t => ⟨(0, 2 * (t : ℝ) - 1), seg_mem t⟩
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := ?_
            continuous_invFun := ?_ }⟩
  · intro x
    have hx := mem_X1.mp x.2
    have hw : (x.1.2 + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 :=
      ⟨by linarith [hx.2.1], by linarith [hx.2.2]⟩
    have hv : ((Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.2 + 1) / 2) : unitInterval) : ℝ)
        = (x.1.2 + 1) / 2 := by
      rw [Set.projIcc_of_mem zero_le_one hw]
    apply Subtype.ext
    show ((0 : ℝ), 2 * ((Set.projIcc (0 : ℝ) 1 zero_le_one ((x.1.2 + 1) / 2) : unitInterval) : ℝ) - 1)
      = x.1
    rw [hv]
    exact Prod.ext hx.1.symm (by ring)
  · intro t
    apply Subtype.ext
    show ((Set.projIcc (0 : ℝ) 1 zero_le_one ((2 * (t : ℝ) - 1 + 1) / 2) : unitInterval) : ℝ)
      = (t : ℝ)
    rw [Set.projIcc_of_mem zero_le_one
      (show (2 * (t : ℝ) - 1 + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 from
        ⟨by linarith [t.2.1], by linarith [t.2.2]⟩)]
    show (2 * (t : ℝ) - 1 + 1) / 2 = (t : ℝ)
    ring
  · exact continuous_projIcc.comp
      (((continuous_snd.comp continuous_subtype_val).add continuous_const).div_const 2)
  · exact Continuous.subtype_mk
      (continuous_const.prodMk ((continuous_const.mul continuous_subtype_val).sub continuous_const))
      seg_mem

/-- Engelking 3.5.15. Replacing `X \ X₁` by a suitably defined discrete subspace `Y` of cardinality
`ℵ₀`, the set `Y ∪ X₁` is a compactification of the discrete space `D(ℵ₀)`, realised by `Y` (which is
dense in `Y ∪ X₁`), and its remainder `(Y ∪ X₁) \ Y` is homeomorphic to the unit interval. The set `Y`
is existentially quantified, as in the book, since it is only said to be "suitably defined". -/
theorem exists_discreteSpace_aleph0_compactification_exampleX1_remainder :
    ∃ Y : Set (ℝ × ℝ),
      Y ∩ exampleX1 = ∅ ∧
      Cardinal.mk ↥Y = Cardinal.aleph0.{0} ∧
      Nonempty (DiscreteSpace Cardinal.aleph0.{0} ≃ₜ ↥Y) ∧
      IsCompact (Y ∪ exampleX1) ∧
      Y ∪ exampleX1 ⊆ closure Y ∧
      Nonempty (↥((Y ∪ exampleX1) \ Y) ≃ₜ unitInterval) := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq unitInterval
  have hdisc := discrete_range_ptY u
  have hY1 : Set.range (ptY u) ∩ exampleX1 = ∅ := by
    ext p
    constructor
    · rintro ⟨⟨n, rfl⟩, hX⟩
      have h0 := (mem_X1.mp hX).1
      have hpos := half_pow_pos n
      change (1 / 2 : ℝ) ^ n = 0 at h0
      linarith
    · intro h
      exact h.elim
  have hdiff : (Set.range (ptY u) ∪ exampleX1) \ Set.range (ptY u) = exampleX1 := by
    ext p
    constructor
    · rintro ⟨hp | hp, hnY⟩
      · exact absurd hp hnY
      · exact hp
    · intro hX
      refine ⟨Or.inr hX, fun hY => ?_⟩
      have : p ∈ Set.range (ptY u) ∩ exampleX1 := ⟨hY, hX⟩
      rw [hY1] at this
      exact this
  refine ⟨Set.range (ptY u), hY1, card_range_ptY u, ?_, isCompact_union_ptY u,
    Set.union_subset subset_closure (exampleX1_sub_closure_ptY u hu), ?_⟩
  · have hcard : Cardinal.mk (DiscreteSpace Cardinal.aleph0.{0}) =
        Cardinal.mk ↥(Set.range (ptY u)) := by
      rw [Engelking.mk_discreteSpace, card_range_ptY u]
    obtain ⟨e⟩ := Cardinal.eq.mp hcard
    exact ⟨e.toHomeomorphOfDiscrete⟩
  · obtain ⟨e⟩ := nonempty_homeomorph_X1_unitInterval
    rw [hdiff]
    exact ⟨e⟩

end Engelking
