/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.InjectivePathConcat
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# A KC, locally arc connected space that is not Hausdorff (TBE-OP-8692)

The space is the one-point compactification of `E = ℕ → ℝ` with the product topology.

* `E` is first countable and Hausdorff, so its one-point compactification is KC.
* A compact neighbourhood of `0` in `E` would contain a line `c ↦ c • eₙ` in a coordinate `n`
  outside a finite set, which is unbounded in that coordinate; so `E` is not locally compact and
  `∞` cannot be separated from `0`.
* Near a point of `E`, products of balls in finitely many coordinates are convex, hence arc
  connected (segments are injective paths).
* A neighbourhood of `∞` is `{∞} ∪ (E \ K)` with `K` compact and closed. From a point `y ∉ K`, the
  ray that moves only coordinate `m` stays out of `K` once `m` avoids a finite set of coordinates
  determining a neighbourhood of `y` missing `K`, and it tends to `∞` because `K` is bounded in
  coordinate `m`. Two such rays in different coordinates, chosen away from a coordinate where
  their starting points differ, meet only at `∞`; joining them gives an injective path.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8692

open TopologyByExample.InjectivePathConcat

/-- The countable power of the real line. -/
abbrev E : Type := ℕ → ℝ

/-! ### Rays to infinity -/

/-- The ray from `y` moving coordinate `m` by `t`. -/
def ray (y : E) (m : ℕ) (t : ℝ) : E := Function.update y m (y m + t)

theorem ray_apply_of_ne {y : E} {m i : ℕ} (h : i ≠ m) (t : ℝ) : ray y m t i = y i :=
  Function.update_of_ne h _ _

theorem ray_apply_self (y : E) (m : ℕ) (t : ℝ) : ray y m t m = y m + t :=
  Function.update_self _ _ _

theorem continuous_ray (y : E) (m : ℕ) : Continuous (ray y m) :=
  continuous_const.update m (continuous_const.add continuous_id)

/-- The reparametrisation `[0, 1) → [0, ∞)`. -/
noncomputable def stretch (s : ℝ) : ℝ := s / (1 - s)

/-- The ray from `y` in coordinate `m`, parametrised by the unit interval and ending at `∞`. -/
noncomputable def rayFun (y : E) (m : ℕ) (s : I) : OnePoint E :=
  if (s : ℝ) = 1 then ∞ else ↑(ray y m (stretch s))

theorem continuous_rayFun (y : E) (m : ℕ) : Continuous (rayFun y m) := by
  refine continuous_iff_continuousAt.2 fun s ↦ ?_
  by_cases hs : (s : ℝ) = 1
  · have hs1 : s = 1 := Subtype.ext hs
    subst hs1
    have hval : rayFun y m 1 = ∞ := by simp [rayFun]
    rw [ContinuousAt, hval]
    refine (hasBasis_nhds_infty).tendsto_right_iff.2 fun C ⟨_, hCk⟩ ↦ ?_
    obtain ⟨B, hB⟩ := (hCk.image (continuous_apply m)).bddAbove
    set R : ℝ := max (B - y m) 0 + 1 with hR
    have hRpos : 0 < R := by positivity
    have hc : R / (R + 1) < 1 := by
      rw [div_lt_one (by linarith)]
      linarith
    filter_upwards [(continuous_subtypeVal.tendsto (1 : I)).eventually (lt_mem_nhds hc)]
      with s hs'
    by_cases h1 : (s : ℝ) = 1
    · simp [rayFun, h1]
    · refine Or.inl ⟨ray y m (stretch s), fun hC ↦ ?_, by simp [rayFun, h1]⟩
      have hle := hB ⟨_, hC, rfl⟩
      simp only [ray_apply_self] at hle
      have hs1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 h1
      have hpos : 0 < 1 - (s : ℝ) := by linarith
      have hstr : R < stretch s := by
        rw [stretch, lt_div_iff₀ hpos]
        rw [div_lt_iff₀ (by linarith)] at hs'
        linarith
      have : B - y m ≤ max (B - y m) 0 := le_max_left _ _
      linarith
  · have hopen : IsOpen {t : I | (t : ℝ) ≠ 1} :=
      (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl
    have heq : (fun t : I ↦ (↑(ray y m (stretch t)) : OnePoint E)) =ᶠ[𝓝 s] rayFun y m := by
      filter_upwards [hopen.mem_nhds hs] with t ht
      simp [rayFun, ht]
    refine ContinuousAt.congr ?_ heq
    refine continuous_coe.continuousAt.comp ((continuous_ray y m).continuousAt.comp ?_)
    exact continuousAt_subtypeVal.div (continuousAt_const.sub continuousAt_subtypeVal)
      (sub_ne_zero.2 (Ne.symm hs))

/-- The ray from `y` in coordinate `m`, as a path ending at `∞`. -/
noncomputable def rayPath (y : E) (m : ℕ) : Path (↑y : OnePoint E) ∞ where
  toFun := rayFun y m
  continuous_toFun := continuous_rayFun y m
  source' := by simp [rayFun, ray, stretch]
  target' := by simp [rayFun]

theorem rayFun_eq_infty {y : E} {m : ℕ} {s : I} : rayFun y m s = ∞ ↔ s = 1 := by
  constructor
  · intro h
    by_contra hs
    have hs' : (s : ℝ) ≠ 1 := fun h' ↦ hs (Subtype.ext h')
    simp [rayFun, hs'] at h
  · rintro rfl
    simp [rayFun]

theorem rayPath_injective (y : E) (m : ℕ) : Function.Injective (rayPath y m) := by
  intro s t hst
  change rayFun y m s = rayFun y m t at hst
  by_cases hs : (s : ℝ) = 1
  · exact (Subtype.ext hs).trans (rayFun_eq_infty.1 (hst ▸ rayFun_eq_infty.2 (Subtype.ext hs))).symm
  by_cases ht : (t : ℝ) = 1
  · exact absurd (rayFun_eq_infty.1 (hst.symm ▸ rayFun_eq_infty.2 (Subtype.ext ht) :
      rayFun y m s = ∞)) fun h ↦ hs (congrArg Subtype.val h)
  simp only [rayFun, hs, ht, ite_false] at hst
  have := congrFun (OnePoint.coe_injective hst) m
  simp only [ray_apply_self, add_right_inj, stretch] at this
  have hs1 : 0 < 1 - (s : ℝ) := by linarith [lt_of_le_of_ne s.property.2 hs]
  have ht1 : 0 < 1 - (t : ℝ) := by linarith [lt_of_le_of_ne t.property.2 ht]
  rw [div_eq_div_iff hs1.ne' ht1.ne'] at this
  exact Subtype.ext (by linarith)

/-- A point outside a closed set has a neighbourhood, determined by finitely many coordinates,
missing the set. -/
theorem exists_finite_avoid {K : Set E} (hK : IsClosed K) {y : E} (hy : y ∉ K) :
    ∃ J : Set ℕ, J.Finite ∧ ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ K := by
  have h := hK.isOpen_compl.mem_nhds hy
  rw [nhds_pi, Filter.mem_pi] at h
  obtain ⟨J, hJ, t, ht, hsub⟩ := h
  refine ⟨J, hJ, fun z hz ↦ hsub fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact mem_of_mem_nhds (ht i)

/-- A ray in a coordinate outside such a finite set stays out of the closed set. -/
theorem rayFun_mem {U : Set (OnePoint E)} (hU : ∞ ∈ U) {y : E} {J : Set ℕ}
    (hJ : ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ (((↑) : E → OnePoint E) ⁻¹' U)ᶜ) {m : ℕ}
    (hm : m ∉ J) (s : I) : rayFun y m s ∈ U := by
  by_cases hs : (s : ℝ) = 1
  · simpa [rayFun, hs] using hU
  · simp only [rayFun, hs, ite_false]
    have := hJ (ray y m (stretch s)) fun i hi ↦ ray_apply_of_ne (fun (h : i = m) ↦ hm (h ▸ hi)) _
    simpa using this

/-! ### The space -/

/-- Every neighbourhood of `∞` that is open is arc connected. -/
theorem injectivelyPathConnectedSpace_of_infty {U : Set (OnePoint E)} (hUo : IsOpen U)
    (hU : ∞ ∈ U) :
    TopologyByExample.InjectivelyPathConnectedSpace U := by
  have hK : IsClosed (((↑) : E → OnePoint E) ⁻¹' U)ᶜ := ((isOpen_iff_of_mem hU).1 hUo).1
  have havoid : ∀ y : E, (y : OnePoint E) ∈ U → ∃ J : Set ℕ, J.Finite ∧
      ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ (((↑) : E → OnePoint E) ⁻¹' U)ᶜ :=
    fun y hy ↦ exists_finite_avoid hK (by simpa using hy)
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  induction p using OnePoint.rec with
  | infty =>
    induction q using OnePoint.rec with
    | infty => exact (hpq rfl).elim
    | coe b =>
      obtain ⟨J, hJ, hJb⟩ := havoid b hq
      obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
      refine ⟨toSub (p := ⟨(∞ : OnePoint E), hp⟩) (q := ⟨(b : OnePoint E), hq⟩) (rayPath b m).symm
        (fun s ↦ rayFun_mem hU hJb hm _), toSub_injective _ ?_⟩
      exact (rayPath_injective b m).comp symm_involutive.injective
  | coe a =>
    induction q using OnePoint.rec with
    | infty =>
      obtain ⟨J, hJ, hJa⟩ := havoid a hp
      obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
      exact ⟨toSub (p := ⟨(a : OnePoint E), hp⟩) (q := ⟨(∞ : OnePoint E), hq⟩) (rayPath a m)
        (fun s ↦ rayFun_mem hU hJa hm _), toSub_injective _ (rayPath_injective a m)⟩
    | coe b =>
      have hab : a ≠ b := fun h ↦ hpq (by subst h; rfl)
      obtain ⟨j, hj⟩ : ∃ j, a j ≠ b j := by
        by_contra h
        push Not at h
        exact hab (funext h)
      obtain ⟨Ja, hJa, hJa'⟩ := havoid a hp
      obtain ⟨Jb, hJb, hJb'⟩ := havoid b hq
      obtain ⟨m, hm⟩ := (hJa.insert j).infinite_compl.nonempty
      obtain ⟨m', hm'⟩ := (hJb.insert j).infinite_compl.nonempty
      have hm1 : m ∉ Ja := fun h ↦ hm (Or.inr h)
      have hm2 : m ≠ j := fun h ↦ hm (Or.inl h)
      have hm1' : m' ∉ Jb := fun h ↦ hm' (Or.inr h)
      have hm2' : m' ≠ j := fun h ↦ hm' (Or.inl h)
      let γ := (rayPath a m).trans (rayPath b m').symm
      have hγU : ∀ s, γ s ∈ U := by
        intro s
        simp only [γ, Path.trans_apply]
        split_ifs
        · exact rayFun_mem hU hJa' hm1 _
        · exact rayFun_mem hU hJb' hm1' _
      refine ⟨toSub (p := ⟨(a : OnePoint E), hp⟩) (q := ⟨(b : OnePoint E), hq⟩) γ hγU,
        toSub_injective _ ?_⟩
      refine injective_trans _ _ (rayPath_injective a m)
        ((rayPath_injective b m').comp symm_involutive.injective) fun s t hst ↦ ?_
      change rayFun a m s = rayFun b m' (σ t) at hst
      by_cases hs : (s : ℝ) = 1
      · have hs1 : s = 1 := Subtype.ext hs
        refine ⟨hs1, ?_⟩
        have h1 : rayFun b m' (σ t) = ∞ := hst ▸ rayFun_eq_infty.2 hs1
        have := rayFun_eq_infty.1 h1
        rw [← symm_zero] at this
        exact symm_involutive.injective this
      · by_cases ht : ((σ t : I) : ℝ) = 1
        · exact absurd (rayFun_eq_infty.1 (hst ▸ rayFun_eq_infty.2 (Subtype.ext ht))) fun h ↦
            hs (congrArg Subtype.val h)
        · simp only [rayFun, hs, ht, ite_false] at hst
          have := congrFun (OnePoint.coe_injective hst) j
          rw [ray_apply_of_ne (Ne.symm hm2), ray_apply_of_ne (Ne.symm hm2')] at this
          exact (hj this).elim

/-- Products of finitely many coordinate balls are arc connected. -/
theorem injectivelyPathConnectedSpace_pi {J : Set ℕ} {x : E} {ε : ℕ → ℝ} :
    TopologyByExample.InjectivelyPathConnectedSpace
      (((↑) : E → OnePoint E) '' J.pi fun i ↦ Metric.ball (x i) (ε i)) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨_, a, ha, rfl⟩ := p
  obtain ⟨_, b, hb, rfl⟩ := q
  have hab : b - a ≠ 0 := sub_ne_zero.2 fun h ↦ hpq (by subst h; rfl)
  let γ : Path (↑a : OnePoint E) ↑b :=
    { toFun := fun s ↦ ↑(a + (s : ℝ) • (b - a))
      continuous_toFun := continuous_coe.comp (by fun_prop)
      source' := by simp
      target' := by simp }
  refine ⟨toSub γ (fun s ↦ ⟨_, fun i hi ↦ ?_, rfl⟩), toSub_injective _ ?_⟩
  · simpa using (convex_ball (x i) (ε i)).add_smul_sub_mem (ha i hi) (hb i hi) s.property
  · intro s t hst
    have h := OnePoint.coe_injective hst
    simp only [add_right_inj] at h
    exact Subtype.ext (smul_left_injective ℝ hab h)

/-- The one-point compactification of `E` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (OnePoint E) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty => exact ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedSpace_of_infty hU hx⟩
  | coe x =>
    have h : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x := (hU.preimage continuous_coe).mem_nhds hx
    rw [nhds_pi, Filter.mem_pi] at h
    obtain ⟨J, hJ, t, ht, hsub⟩ := h
    have hε : ∀ i, ∃ ε > 0, Metric.ball (x i) ε ⊆ t i := fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose ε hεpos hεt using hε
    refine ⟨_, isOpen_image_coe.2 (isOpen_set_pi hJ fun i _ ↦ Metric.isOpen_ball),
      ⟨x, fun i _ ↦ Metric.mem_ball_self (hεpos i), rfl⟩, ?_, injectivelyPathConnectedSpace_pi⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hsub fun i hi ↦ hεt i (hz i hi)

/-- The one-point compactification of `E` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint E) := by
  intro _
  have : LocallyCompactSpace E := OnePoint.locallyCompactSpace_of_onePoint
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (0 : E)
  rw [nhds_pi, Filter.mem_pi] at hKn
  obtain ⟨J, hJ, t, ht, hsub⟩ := hKn
  obtain ⟨n, hn⟩ := hJ.infinite_compl.nonempty
  obtain ⟨B, hB⟩ := (hK.image (continuous_apply n)).bddAbove
  have hmem : (Pi.single n (B + 1) : E) ∈ K := hsub fun i hi ↦ by
    rw [Pi.single_eq_of_ne (fun (h : i = n) ↦ hn (h ▸ hi))]
    exact mem_of_mem_nhds (ht i)
  have := hB ⟨_, hmem, rfl⟩
  simp at this
  linarith

/-- TBE-OP-8692 has a positive answer. -/
theorem curated100Frontier8692 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8692 :=
  have : KCSpace (OnePoint E) := TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable
  ⟨OnePoint E, inferInstance, this, .of_kcSpace locallyInjectivelyPathConnectedSpace, not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8692
