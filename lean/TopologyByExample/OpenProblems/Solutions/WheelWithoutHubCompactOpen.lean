/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen
public import TopologyByExample.Spaces.WheelWithoutHub

/-!
# The compact-open homeomorphism group of the wheel without its hub

TBE-OP-6016: for the wheel without its hub, composition of homeomorphisms is not continuous for
the compact-open topology.

Each open spoke `{r u : 0 < r < 1}` is open, so a reparametrisation of the radius along one spoke,
supported in a compact interval of `(0, 1)`, is a homeomorphism of the wheel
(`WheelWithoutHubCompactOpen.Data.lift`). Take `x = 1` on the rim, directions `u k → 1` with
`u k ≠ 1`, `L` the point `x` together with the points of radius `1 - 1 / (k + 4)` on the spokes
`u k`, and `U` the set of points of modulus greater than `1 / 2`. Given a compact set `K` and an
open neighbourhood `V` of `x`, which contains the points of the wheel within some Euclidean
distance `ε` of `1`, finitely many spokes cover the part of `K` of modulus at most `1 - ε / 8`.
On a spoke `u k` close to `1` and outside that finite family, a first reparametrisation, moving
only points near the rim and so inside `V`, takes the point of `L` to radius `1 - ε / 4`; a second
one, supported in radii below `1 - ε / 8` and therefore fixing `K`, takes it on to radius `1 / 2`,
out of `U` (`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.WheelWithoutHubCompactOpen

open WheelWithoutHub CompactOpenPush SineCurveCompactOpen

/-! ### Spokes -/

/-- The open spoke in direction `u`. -/
def spoke (u : Circle) : Set WheelWithoutHub := radialInterval u 0 1

theorem isOpen_spoke (u : Circle) : IsOpen (spoke u) :=
  isOpen_radialInterval (by simp) le_rfl le_rfl

theorem val_of_mem_spoke {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    val z = ‖val z‖ • (u : ℂ) := by
  have hrec : ‖val z‖ • (direction z : ℂ) = val z := congrArg val (radius_direction z)
  rw [← direction_of_mem_radialInterval hz]
  exact hrec.symm

theorem norm_lt_one_of_mem_spoke {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val z‖ < 1 := by
  obtain ⟨r, hr, hr1, he⟩ := hz
  rw [he, norm_smul, Real.norm_eq_abs, abs_of_pos hr, Circle.norm_coe, mul_one]
  exact hr1

theorem mem_spoke_direction {z : WheelWithoutHub} (hz : ‖val z‖ < 1) :
    z ∈ spoke (direction z) :=
  ⟨‖val z‖, z.property.1, hz, (congrArg val (radius_direction z)).symm⟩

theorem eq_of_mem_spoke {u v : Circle} {z : WheelWithoutHub} (hu : z ∈ spoke u)
    (hv : z ∈ spoke v) : u = v :=
  (direction_of_mem_radialInterval hu).symm.trans (direction_of_mem_radialInterval hv)

/-- A point on a spoke is at Euclidean distance at most `(1 - r) + ‖u - 1‖` from `1`. -/
theorem norm_sub_one_le {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val z - 1‖ ≤ (1 - ‖val z‖) + ‖(u : ℂ) - 1‖ := by
  have h1 := norm_lt_one_of_mem_spoke hz
  calc ‖val z - 1‖ = ‖(‖val z‖ - 1) • (u : ℂ) + ((u : ℂ) - 1)‖ := by
        congr 1
        rw [sub_smul, one_smul, ← val_of_mem_spoke hz]
        abel
    _ ≤ ‖(‖val z‖ - 1) • (u : ℂ)‖ + ‖(u : ℂ) - 1‖ := norm_add_le _ _
    _ = (1 - ‖val z‖) + ‖(u : ℂ) - 1‖ := by
        rw [norm_smul, Circle.norm_coe, mul_one, Real.norm_eq_abs, abs_of_neg (by linarith)]
        ring

/-- The point of radius `r` in direction `u`. -/
noncomputable def pt (u : Circle) (r : ℝ) (h0 : 0 < r) (h1 : r ≤ 1) : WheelWithoutHub :=
  radius u ⟨r, h0, h1⟩

theorem val_pt (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r ≤ 1) :
    val (pt u r h0 h1) = r • (u : ℂ) := rfl

theorem norm_pt (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r ≤ 1) : ‖val (pt u r h0 h1)‖ = r := by
  rw [val_pt, norm_smul, Real.norm_eq_abs, abs_of_pos h0, Circle.norm_coe, mul_one]

theorem pt_mem_spoke (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r < 1) :
    pt u r h0 h1.le ∈ spoke u :=
  ⟨r, h0, h1, rfl⟩

/-! ### Reparametrising one spoke -/

/-- A homeomorphism of the line fixing every point outside `(A, B)`, `0 < A < B < 1`. -/
structure Data where
  /-- The homeomorphism. -/
  φ : ℝ ≃ₜ ℝ
  /-- The left end. -/
  A : ℝ
  /-- The right end. -/
  B : ℝ
  fixed : FixedOff φ A B
  pos : 0 < A
  lt : A < B
  lt_one : B < 1

namespace Data

variable (D : Data) (u : Circle)

/-- The inverse homeomorphism. -/
noncomputable def symm : Data := ⟨D.φ.symm, D.A, D.B, D.fixed.symm, D.pos, D.lt, D.lt_one⟩

theorem symm_symm : D.symm.symm = D := rfl

theorem φ_lt {t : ℝ} (ht : t < D.B) : D.φ t < D.B := by
  by_contra! h'
  have h2 : D.φ t = t := D.φ.injective (D.fixed (D.φ t) (Or.inr h'))
  rw [h2] at h'
  linarith

theorem φ_mem {t : ℝ} (h0 : 0 < t) (h1 : t < 1) : 0 < D.φ t ∧ D.φ t < 1 := by
  rcases le_or_gt t D.A with h | h
  · rw [D.fixed t (Or.inl h)]
    exact ⟨h0, h1⟩
  · rcases le_or_gt D.B t with h' | h'
    · rw [D.fixed t (Or.inr h')]
      exact ⟨h0, h1⟩
    · exact ⟨D.pos.trans (D.fixed.gt h), (D.φ_lt h').trans D.lt_one⟩

open Classical in
/-- The map of the wheel reparametrising the spoke in direction `u`. -/
noncomputable def liftFun (z : WheelWithoutHub) : WheelWithoutHub :=
  if hz : z ∈ spoke u then
    pt u (D.φ ‖val z‖) (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).1
      (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).2.le
  else z

variable {u}

theorem val_liftFun_of_mem {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    val (D.liftFun u z) = D.φ ‖val z‖ • (u : ℂ) := by
  rw [liftFun, dite_eq_left hz]
  rfl

theorem liftFun_of_not_mem {z : WheelWithoutHub} (hz : z ∉ spoke u) : D.liftFun u z = z := by
  rw [liftFun, dite_eq_right hz]

theorem liftFun_mem_spoke {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    D.liftFun u z ∈ spoke u := by
  have h := D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)
  exact ⟨_, h.1, h.2, D.val_liftFun_of_mem hz⟩

theorem norm_liftFun_of_mem {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val (D.liftFun u z)‖ = D.φ ‖val z‖ := by
  rw [D.val_liftFun_of_mem hz, norm_smul, Real.norm_eq_abs,
    abs_of_pos (show 0 < D.φ ‖val z‖ from (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).1),
    Circle.norm_coe, mul_one]

theorem liftFun_of_le {z : WheelWithoutHub} (h : ‖val z‖ ≤ D.A ∨ D.B ≤ ‖val z‖) :
    D.liftFun u z = z := by
  by_cases hz : z ∈ spoke u
  · apply val_injective
    rw [D.val_liftFun_of_mem hz, D.fixed _ h]
    exact (val_of_mem_spoke hz).symm
  · exact D.liftFun_of_not_mem hz

/-- The map either fixes a point or moves it within the spoke, between the radii `A` and `B`. -/
theorem liftFun_eq_or (z : WheelWithoutHub) :
    D.liftFun u z = z ∨ (z ∈ spoke u ∧ D.A < ‖val z‖ ∧ ‖val z‖ < D.B ∧
      D.liftFun u z ∈ spoke u ∧ D.A < ‖val (D.liftFun u z)‖) := by
  by_cases h : ‖val z‖ ≤ D.A ∨ D.B ≤ ‖val z‖
  · exact Or.inl (D.liftFun_of_le h)
  · push Not at h
    by_cases hz : z ∈ spoke u
    · refine Or.inr ⟨hz, h.1, h.2, D.liftFun_mem_spoke hz, ?_⟩
      rw [D.norm_liftFun_of_mem hz]
      exact D.fixed.gt h.1
    · exact Or.inl (D.liftFun_of_not_mem hz)

variable (u)

/-- The closed set where the map may move points. -/
def core : Set WheelWithoutHub := {z | direction z = u ∧ D.A ≤ ‖val z‖ ∧ ‖val z‖ ≤ D.B}

theorem isClosed_core : IsClosed (D.core u) :=
  (isClosed_eq continuous_direction continuous_const).inter
    ((isClosed_le continuous_const continuous_val.norm).inter
      (isClosed_le continuous_val.norm continuous_const))

theorem core_subset : D.core u ⊆ spoke u := by
  rintro z ⟨hd, -, hB⟩
  have := mem_spoke_direction (hB.trans_lt D.lt_one)
  rwa [hd] at this

theorem liftFun_of_not_core {z : WheelWithoutHub} (h : z ∉ D.core u) : D.liftFun u z = z := by
  by_cases hz : z ∈ spoke u
  · apply D.liftFun_of_le
    by_contra! hc
    exact h ⟨direction_of_mem_radialInterval hz, hc.1.le, hc.2.le⟩
  · exact D.liftFun_of_not_mem hz

theorem continuousOn_liftFun : ContinuousOn (D.liftFun u) (spoke u) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have hc : Continuous fun z : spoke u ↦ pt u (D.φ ‖val z.val‖)
      (D.φ_mem z.val.property.1 (norm_lt_one_of_mem_spoke z.property)).1
      (D.φ_mem z.val.property.1 (norm_lt_one_of_mem_spoke z.property)).2.le :=
    (continuous_radius u).comp (Continuous.subtype_mk
      (D.φ.continuous.comp (continuous_val.norm.comp continuous_subtypeVal)) _)
  refine hc.congr fun z ↦ ?_
  change _ = D.liftFun u z.val
  rw [liftFun, dite_eq_left z.property]

theorem continuous_liftFun : Continuous (D.liftFun u) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  by_cases hc : z ∈ D.core u
  · exact (D.continuousOn_liftFun u).continuousAt
      ((isOpen_spoke u).mem_nhds (D.core_subset u hc))
  · refine continuousAt_id.congr ?_
    filter_upwards [(D.isClosed_core u).isOpen_compl.mem_nhds hc] with w hw
    exact (D.liftFun_of_not_core u hw).symm

theorem symm_liftFun_liftFun (z : WheelWithoutHub) : D.symm.liftFun u (D.liftFun u z) = z := by
  by_cases hz : z ∈ spoke u
  · apply val_injective
    rw [D.symm.val_liftFun_of_mem (D.liftFun_mem_spoke hz), D.norm_liftFun_of_mem hz]
    change D.φ.symm (D.φ ‖val z‖) • (u : ℂ) = val z
    rw [Homeomorph.symm_apply_apply]
    exact (val_of_mem_spoke hz).symm
  · rw [D.liftFun_of_not_mem hz, D.symm.liftFun_of_not_mem hz]

/-- The homeomorphism of the wheel reparametrising the spoke in direction `u`. -/
noncomputable def lift : WheelWithoutHub ≃ₜ WheelWithoutHub where
  toFun := D.liftFun u
  invFun := D.symm.liftFun u
  left_inv := D.symm_liftFun_liftFun u
  right_inv := D.symm.symm_liftFun_liftFun u
  continuous_toFun := D.continuous_liftFun u
  continuous_invFun := D.symm.continuous_liftFun u

end Data

/-! ### The main argument -/

theorem tendsto_one_div_add {c : ℝ} :
    Tendsto (fun k : ℕ ↦ 1 / ((k : ℝ) + c)) atTop (𝓝 0) :=
  (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).inv_tendsto_atTop.congr
    fun _ ↦ (one_div _).symm

/-- The directions of the spokes carrying the points of `L`. -/
noncomputable def dir (k : ℕ) : Circle := Circle.exp (1 / ((k : ℝ) + 2))

theorem dir_ne_one (k : ℕ) : dir k ≠ 1 := by
  intro h
  have h1 : ((dir k : Circle) : ℂ).im = 0 := by rw [h]; simp
  rw [dir, Circle.coe_exp, Complex.exp_ofReal_mul_I_im] at h1
  have hk := k.cast_nonneg (α := ℝ)
  have : 0 < Real.sin (1 / ((k : ℝ) + 2)) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by
    have := Real.pi_gt_three
    rw [div_lt_iff₀ (by positivity)]
    nlinarith)
  linarith

theorem tendsto_dir : Tendsto (fun k ↦ ((dir k : Circle) : ℂ)) atTop (𝓝 1) := by
  have h : Tendsto dir atTop (𝓝 1) := by
    rw [← Circle.exp_zero]
    exact (Circle.exp.continuous.tendsto 0).comp tendsto_one_div_add
  exact (continuous_subtypeVal.tendsto 1).comp h

/-- TBE-OP-6016: composition of homeomorphisms of the wheel without its hub is not continuous
for the compact-open topology. -/
theorem op6016 : ¬ CompactOpenQuestions.CompactOpenGroupWheelWithoutHub := by
  change ¬ CompactOpenHomeoGroup WheelWithoutHub
  set x : WheelWithoutHub := rim 1 with hx
  have hx1 : val x = 1 := by
    change ((1 : ℝ) • ((1 : Circle) : ℂ)) = 1
    simp
  have hxn : ‖val x‖ = 1 := by rw [hx1, norm_one]
  set d : ℕ → ℝ := fun k ↦ 1 / ((k : ℝ) + 4) with hd
  have hd0 : ∀ k, 0 < d k := fun k ↦ by positivity
  have hd1 : ∀ k, d k ≤ 1 / 4 := fun k ↦ by
    rw [hd]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith [k.cast_nonneg (α := ℝ)])
  have hr0 : ∀ k, 0 < 1 - d k := fun k ↦ by linarith [hd1 k]
  have hr1 : ∀ k, 1 - d k < 1 := fun k ↦ by linarith [hd0 k]
  let p : ℕ → WheelWithoutHub := fun k ↦ pt (dir k) (1 - d k) (hr0 k) (hr1 k).le
  have hp : Tendsto p atTop (𝓝 x) := by
    rw [_root_.tendsto_nhds]
    intro s hs hxs
    obtain ⟨W, hW, hxW, hWs⟩ := exists_euclidean_nhds_of_rim hs x hxn hxs
    have hv : Tendsto (fun k ↦ val (p k)) atTop (𝓝 (val x)) := by
      rw [hx1]
      have h1 : Tendsto (fun k ↦ 1 - d k) atTop (𝓝 1) := by
        have h := (tendsto_const_nhds (x := (1 : ℝ))).sub (tendsto_one_div_add (c := 4))
        rw [sub_zero] at h
        exact h
      have h := h1.smul tendsto_dir
      rw [one_smul] at h
      exact h
    exact mem_of_superset (hv (hW.mem_nhds hxW)) fun k hk ↦ hWs hk
  let U : Set WheelWithoutHub := {z | 1 / 2 < ‖val z‖}
  have hU : IsOpen U := isOpen_lt continuous_const continuous_val.norm
  have hLU : insert x (range p) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · change 1 / 2 < ‖val x‖
      rw [hxn]
      norm_num
    · change 1 / 2 < ‖val (pt (dir k) (1 - d k) (hr0 k) (hr1 k).le)‖
      rw [norm_pt]
      linarith [hd1 k]
  refine not_compactOpenHomeoGroup_of_comp_escape x hp.isCompact_insert_range hU hLU ?_
  intro K V hK hV hxV
  obtain ⟨W, hW, hxW, hWV⟩ := exists_euclidean_nhds_of_rim hV x hxn hxV
  rw [hx1] at hxW
  obtain ⟨ε0, hε0, hball⟩ := Metric.isOpen_iff.1 hW 1 hxW
  obtain ⟨ε, hε, hε2, hεε0⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ ε ≤ ε0 :=
    ⟨min ε0 (1 / 2), lt_min hε0 (by norm_num), min_le_right _ _, min_le_left _ _⟩
  have hnear : ∀ z : WheelWithoutHub, ‖val z - 1‖ < ε → z ∈ V := fun z hz ↦
    hWV (hball (by rw [mem_ball, dist_eq_norm]; linarith))
  -- the part of `K` away from the rim lies in finitely many spokes
  let K' := K ∩ {z : WheelWithoutHub | ‖val z‖ ≤ 1 - ε / 8}
  have hK' : IsCompact K' := hK.inter_right (isClosed_le continuous_val.norm continuous_const)
  obtain ⟨F, hF⟩ := hK'.elim_finite_subcover (fun v : Circle ↦ spoke v) isOpen_spoke
    fun z hz ↦ mem_iUnion.2 ⟨direction z, mem_spoke_direction (by
      have : ‖val z‖ ≤ 1 - ε / 8 := hz.2
      linarith)⟩
  -- the spoke
  have e1 : ∀ᶠ k in atTop, ‖((dir k : Circle) : ℂ) - 1‖ < ε / 2 := by
    filter_upwards [tendsto_dir.eventually (ball_mem_nhds 1 (half_pos hε))] with k hk
    simpa [dist_eq_norm] using hk
  have e2 : ∀ᶠ k in atTop, dir k ∉ F := by
    have : ∀ v ∈ F, ∀ᶠ k in atTop, dir k ≠ v := fun v _ ↦ by
      by_cases hv : v = 1
      · exact Eventually.of_forall fun k ↦ hv ▸ dir_ne_one k
      · have h : Tendsto dir atTop (𝓝 1) := by
          rw [← Circle.exp_zero]
          exact (Circle.exp.continuous.tendsto 0).comp tendsto_one_div_add
        exact h.eventually_ne (Ne.symm hv)
    filter_upwards [(eventually_all_finset F).2 this] with k hk hkF
    exact hk _ hkF rfl
  have e3 : ∀ᶠ k in atTop, d k < ε / 16 :=
    tendsto_one_div_add.eventually (eventually_lt_nhds (by positivity))
  obtain ⟨k, hk1, hk2, hk3⟩ := (e1.and (e2.and e3)).exists
  have hdk := hd0 k
  -- the first reparametrisation, near the rim
  have hRf : 0 < ε / 4 - d k / 2 := by linarith
  have hvf : ‖(1 - d k) - (1 - ε / 4)‖ < ε / 4 - d k / 2 := by
    rw [Real.norm_eq_abs, abs_of_pos (by linarith)]
    linarith
  let DF : Data := ⟨_, _, _, (fixedOff_push (1 - ε / 4) hRf _ hvf).symm, by linarith,
    by linarith, by linarith⟩
  -- the second reparametrisation, away from the rim
  have hRg : 0 < 1 / 2 - ε / 8 := by linarith
  have hvg : ‖(1 - ε / 4) - 1 / 2‖ < 1 / 2 - ε / 8 := by
    rw [Real.norm_eq_abs, abs_of_pos (by linarith)]
    linarith
  let DG : Data := ⟨_, _, _, (fixedOff_push (1 / 2) hRg _ hvg).symm, by linarith,
    by linarith, by linarith⟩
  set u := dir k
  refine ⟨DF.lift u, DG.lift u, ?_, ?_, p k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    change DF.liftFun u y = y ∨ y ∈ V ∧ DF.liftFun u y ∈ V
    rcases DF.liftFun_eq_or y with h | ⟨hy, hA, -, hfy, hfA⟩
    · exact Or.inl h
    · have hA' : DF.A = 1 - ε / 4 - (ε / 4 - d k / 2) := rfl
      refine Or.inr ⟨hnear _ ?_, hnear _ ?_⟩
      · linarith [norm_sub_one_le hy]
      · linarith [norm_sub_one_le hfy]
  · -- `g` fixes `K`
    intro y hyK
    left
    change DG.liftFun u y = y
    rcases DG.liftFun_eq_or y with h | ⟨hy, -, hB, -, -⟩
    · exact h
    · exfalso
      have hB' : DG.B = 1 / 2 + (1 / 2 - ε / 8) := rfl
      have hyK' : y ∈ K' := ⟨hyK, by change ‖val y‖ ≤ 1 - ε / 8; linarith⟩
      obtain ⟨v, hvF, hyv⟩ := mem_iUnion₂.1 (hF hyK')
      exact hk2 ((eq_of_mem_spoke hy hyv) ▸ hvF)
  · -- the composite sends `p k` out of `U`
    have hpk : p k ∈ spoke u := pt_mem_spoke u (hr0 k) (hr1 k)
    have hf : ‖val (DF.liftFun u (p k))‖ = 1 - ε / 4 := by
      rw [DF.norm_liftFun_of_mem hpk, norm_pt]
      change (push (1 - ε / 4) hRf _ hvf).symm (1 - d k) = 1 - ε / 4
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    have hg : ‖val (DG.liftFun u (DF.liftFun u (p k)))‖ = 1 / 2 := by
      rw [DG.norm_liftFun_of_mem (DF.liftFun_mem_spoke hpk), hf]
      change (push (1 / 2) hRg _ hvg).symm (1 - ε / 4) = 1 / 2
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hUk
    change 1 / 2 < ‖val (DG.liftFun u (DF.liftFun u (p k)))‖ at hUk
    rw [hg] at hUk
    exact lt_irrefl _ hUk

end TopologyByExample.OpenProblems.Solutions.WheelWithoutHubCompactOpen
