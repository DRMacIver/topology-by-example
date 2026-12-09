/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.BaseDyn
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Arcs

/-!
# The continuum `X` and its self-map without periodic points

Fix a compact metric space `H` with a self-map `r` and a continuous map `w` from the punctured
set `E ∖ {e}` of the base to `H`, intertwining `r` with the base map `gmap` where both sides make
sense. Over every arc `s ↦ arc s a` of the base we place a copy of `H`, shrunk to a point at the
end `dEnd a`; at the end `eEnd a` the copies over different arcs with the same end are glued along
the single point `w (eEnd a)`. Instead of forming a quotient, we realise this space directly as the
image `X` of the map
`Φ (z, s, a) = (arc s a, (1 - s) • ι z, ρ (z, s, a))` on `H × [0, 1] × A`, where `ι` embeds `H` in
`ℕ → ℝ` (distances to a dense sequence) and `ρ` is a signed, scaled distance to `w (eEnd a)`
separating the two arcs with a common end. The points identified by `Φ` are classified exactly
(`Φ_eq_iff`).

The map `F` doubles each arc as the base map does: its left half is sent along `gm a` with `r` on
the fibre, its right half along `gp a`, with the fibre collapsed onto `w (eEnd (gp a))`. The map
`Φ ∘ F` is continuous and respects the identifications, so it descends to a continuous self-map
`fbar` of `X` (`descend` is the general tool, `Φ` being a quotient map onto `X`). The first
coordinate `baseProj : X → Base` semiconjugates `fbar` to `gmap`; since `gmap` has no periodic
points except `e` and the fibre over `e` is a copy of `H` on which `fbar` acts by `r`, the map
`fbar` has no periodic points as soon as `r` has none (`fbar_no_periodic`).

The construction follows P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §§2-3, re-parametrised without quotients; the
re-parametrisation is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Compactness of `A` -/

/-- The set `A` is closed in the base. -/
theorem ms_isClosed_A : IsClosed A :=
  isClosed_eq (continuous_subtypeVal.comp ((continuous_apply 0).comp continuous_subtypeVal))
    continuous_const

instance ms_compactSpace_A : CompactSpace A :=
  isCompact_iff_compactSpace.mp ms_isClosed_A.isCompact

/-! ### Ends and sides -/

/-- The end `eEnd a` of the arc through `a ≠ a0`, as a point of `E ∖ {e}`. -/
def eEndPt (a : A) (ha : a ≠ a0) : {y : Base // y ∈ E ∧ y ≠ e} :=
  ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e ha⟩

@[simp] theorem eEndPt_val (a : A) (ha : a ≠ a0) : (eEndPt a ha).val = eEnd a := rfl

/-- Points `eEndPt` with equal ends are equal. -/
theorem eEndPt_congr {a a' : A} (ha : a ≠ a0) (ha' : a' ≠ a0) (h : eEnd a = eEnd a') :
    eEndPt a ha = eEndPt a' ha' :=
  Subtype.ext h

/-- A thread with the same end as a thread `a ≠ a0` is not `a0` either. -/
theorem ne_a0_of_eEnd_eq {a a' : A} (ha : a ≠ a0) (h : eEnd a = eEnd a') : a' ≠ a0 := by
  rintro rfl
  exact eEnd_ne_e ha (h.trans (eEnd_eq_e_iff.mpr rfl))

/-- The sign `±1` of the side of a thread. -/
def sideSign (a : A) : ℝ := if side a then 1 else -1

/-- The sign of a side has absolute value `1`. -/
theorem abs_sideSign (a : A) : |sideSign a| = 1 := by
  unfold sideSign
  split_ifs <;> simp

/-- Two threads on different sides have opposite signs. -/
theorem sideSign_eq_neg {a a' : A} (h : side a ≠ side a') : sideSign a' = -sideSign a := by
  unfold sideSign
  cases ha : side a <;> cases ha' : side a' <;> simp_all

variable {H : Type} [MetricSpace H]

/-! ### The separating coordinate `ρ` -/

variable (r : C(H, H)) (w : C({y : Base // y ∈ E ∧ y ≠ e}, H))

open scoped Classical in
/-- The separating coordinate: for `a ≠ a0`, the distance from `z` to `w (eEnd a)`, scaled by
`1 - s` and by `2 ^ (-i0 (eEnd a))`, with the sign of the side of `a`; zero at `a = a0`. -/
def ρ (p : H × unitInterval × A) : ℝ :=
  if h : p.2.2 = a0 then 0
  else sideSign p.2.2 * dist p.1 (w (eEndPt p.2.2 h)) * (1 - (p.2.1 : ℝ)) *
    (1 / 2) ^ i0 (eEnd p.2.2)

/-- `ρ` away from `a0`. -/
theorem ρ_of_ne {z : H} {s : unitInterval} {a : A} (h : a ≠ a0) :
    ρ w (z, s, a) = sideSign a * dist z (w (eEndPt a h)) * (1 - (s : ℝ)) *
      (1 / 2) ^ i0 (eEnd a) := by
  simp only [ρ, h, ↓reduceDIte]

/-- `ρ` vanishes over `a0`. -/
theorem ρ_a0 (z : H) (s : unitInterval) : ρ w (z, s, a0) = 0 := by
  simp only [ρ, ↓reduceDIte]

/-- `ρ` vanishes at the parameter `1`. -/
theorem ρ_one (z : H) (a : A) : ρ w (z, 1, a) = 0 := by
  by_cases h : a = a0
  · subst h
    exact ρ_a0 w z 1
  · rw [ρ_of_ne w h]
    simp

/-- `ρ` vanishes at the glueing point `w (eEnd a)`. -/
theorem ρ_eq_zero_of_eq {z : H} {s : unitInterval} {a : A} (h : a ≠ a0)
    (hz : z = w (eEndPt a h)) : ρ w (z, s, a) = 0 := by
  rw [ρ_of_ne w h, hz, dist_self]
  ring

variable [CompactSpace H]

/-- The bound `|ρ| ≤ diam H · 2 ^ (-i0 (eEnd a))`. -/
theorem abs_ρ_le {z : H} {s : unitInterval} {a : A} (h : a ≠ a0) :
    |ρ w (z, s, a)| ≤ Metric.diam (univ : Set H) * (1 / 2) ^ i0 (eEnd a) := by
  have hs0 : 0 ≤ 1 - (s : ℝ) := by linarith [s.property.2]
  have hs1 : 1 - (s : ℝ) ≤ 1 := by linarith [s.property.1]
  have hd : dist z (w (eEndPt a h)) ≤ Metric.diam (univ : Set H) :=
    Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ _) (mem_univ _)
  have hc : (0 : ℝ) < (1 / 2) ^ i0 (eEnd a) := by positivity
  rw [ρ_of_ne w h, abs_mul, abs_mul, abs_mul, abs_sideSign, abs_of_nonneg dist_nonneg,
    abs_of_nonneg hs0, abs_of_pos hc, one_mul]
  have h1 : dist z (w (eEndPt a h)) * (1 - (s : ℝ)) ≤ Metric.diam (univ : Set H) :=
    (mul_le_of_le_one_right dist_nonneg hs1).trans hd
  exact mul_le_mul_of_nonneg_right h1 hc.le

/-- The function `ρ` on the open part `a ≠ a0`, written on the subtype. -/
private def ρOff (q : H × unitInterval × {a : A // a ≠ a0}) : ℝ :=
  sideSign q.2.2.val * dist q.1 (w (eEndPt q.2.2.val q.2.2.property)) * (1 - (q.2.1 : ℝ)) *
    (1 / 2) ^ i0 (eEnd q.2.2.val)

omit [CompactSpace H] in
private theorem continuous_ρOff : Continuous (ρOff w) := by
  have hsg : Continuous fun b : {a : A // a ≠ a0} ↦ sideSign b.val :=
    (isLocallyConstant_side.comp fun t : Bool ↦ if t then (1 : ℝ) else -1).continuous
  have hpw : Continuous fun b : {a : A // a ≠ a0} ↦ (1 / 2 : ℝ) ^ i0 (eEnd b.val) :=
    (isLocallyConstant_i0.comp fun n : ℕ ↦ (1 / 2 : ℝ) ^ n).continuous
  have hW : Continuous fun b : {a : A // a ≠ a0} ↦ w (eEndPt b.val b.property) :=
    w.continuous.comp ((continuous_eEnd.comp continuous_subtypeVal).subtype_mk _)
  unfold ρOff
  have h22 : Continuous fun q : H × unitInterval × {a : A // a ≠ a0} ↦ q.2.2 :=
    continuous_snd.comp continuous_snd
  exact (((hsg.comp h22).mul (continuous_fst.dist (hW.comp h22))).mul
    (continuous_const.sub (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)))).mul
    (hpw.comp h22)

/-- `ρ` is continuous. -/
theorem continuous_ρ : Continuous (ρ w) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨z, s, a⟩
  by_cases ha : a = a0
  · subst ha
    rw [ContinuousAt, ρ_a0, Metric.tendsto_nhds]
    intro ε hε
    set D := Metric.diam (univ : Set H)
    have hD : 0 ≤ D := Metric.diam_nonneg
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (D + 1) by positivity)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    have hev : ∀ᶠ q : H × unitInterval × A in 𝓝 (z, s, a0), q.2.2 ≠ a0 → n ≤ i0 (eEnd q.2.2) :=
      ((continuous_snd.comp continuous_snd).tendsto (z, s, a0)).eventually (eventually_le_i0 n)
    filter_upwards [hev] with q hq
    obtain ⟨z', s', a'⟩ := q
    by_cases ha' : a' = a0
    · subst ha'
      rw [ρ_a0, dist_self]
      exact hε
    · rw [Real.dist_eq, sub_zero]
      have h1 := abs_ρ_le w (z := z') (s := s') ha'
      have h2 : (1 / 2 : ℝ) ^ i0 (eEnd a') ≤ (1 / 2) ^ n :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (hq ha')
      have h3 : (1 / 2 : ℝ) ^ n * (D + 1) < ε := (lt_div_iff₀ (by positivity)).mp hn
      have h4 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
      nlinarith
  · have hU : IsOpen {b : A | b ≠ a0} := isOpen_ne
    have hemb : IsOpenEmbedding
        (Prod.map (id : H → H) (Prod.map (id : unitInterval → unitInterval)
          (Subtype.val : {b : A // b ≠ a0} → A))) :=
      IsOpenEmbedding.id.prodMap (IsOpenEmbedding.id.prodMap hU.isOpenEmbedding_subtypeVal)
    have heq : ρ w ∘ Prod.map id (Prod.map id Subtype.val) = ρOff w := by
      funext ⟨z', s', b⟩
      exact ρ_of_ne w b.property
    have hc : ContinuousAt (ρ w ∘ Prod.map id (Prod.map id Subtype.val))
        ((z, s, ⟨a, ha⟩) : H × unitInterval × {b : A // b ≠ a0}) := by
      rw [heq]
      exact (continuous_ρOff w).continuousAt
    exact hemb.continuousAt_iff.mp hc

/-! ### The embedding `ι` -/

variable [Nonempty H]

/-- The embedding of `H` in `ℕ → ℝ` by the distances to a dense sequence. -/
def ι (z : H) : ℕ → ℝ := fun k ↦ dist z (TopologicalSpace.denseSeq H k)

/-- `ι` is continuous. -/
theorem continuous_ι : Continuous (ι : H → ℕ → ℝ) :=
  continuous_pi fun _ ↦ continuous_id.dist continuous_const

/-- `ι` is injective. -/
theorem ι_injective : Function.Injective (ι : H → ℕ → ℝ) := by
  intro z z' h
  have key : (fun u ↦ dist z u) = fun u ↦ dist z' u :=
    (TopologicalSpace.denseRange_denseSeq H).equalizer (continuous_const.dist continuous_id)
      (continuous_const.dist continuous_id) (funext fun k ↦ congrFun h k)
  have hz := congrFun key z
  simp only [dist_self] at hz
  exact (dist_eq_zero.mp hz.symm).symm

/-- `ι` is a closed embedding. -/
theorem isClosedEmbedding_ι : IsClosedEmbedding (ι : H → ℕ → ℝ) :=
  continuous_ι.isClosedEmbedding ι_injective

/-! ### The map `Φ` and the space `X` -/

/-- The parametrisation `Φ (z, s, a) = (arc s a, (1 - s) • ι z, ρ (z, s, a))`. -/
def Φ (p : H × unitInterval × A) : Base × (ℕ → ℝ) × ℝ :=
  (arc p.2.1 p.2.2, (1 - (p.2.1 : ℝ)) • ι p.1, ρ w p)

/-- `Φ` is continuous. -/
theorem continuous_Φ : Continuous (Φ w) :=
  (continuous_arc.comp continuous_snd).prodMk
    (((continuous_const.sub (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))).smul
      (continuous_ι.comp continuous_fst)).prodMk (continuous_ρ w))

/-- `Φ` at the parameter `1`: the end `dEnd a`, with vanishing other coordinates. -/
theorem Φ_one (z : H) (a : A) : Φ w (z, 1, a) = (dEnd a, 0, 0) := by
  simp only [Φ, ρ_one, Set.Icc.coe_one, sub_self, zero_smul]
  rfl

/-- `Φ` at the parameter `0`. -/
theorem Φ_zero (z : H) (a : A) : Φ w (z, 0, a) = (eEnd a, ι z, ρ w (z, 0, a)) := by
  simp only [Φ, Set.Icc.coe_zero, sub_zero, one_smul]
  rfl

/-- Over two threads `b, b' ≠ a0` with the same end, the glueing points coincide. -/
theorem Φ_glue {b b' : A} (hb : b ≠ a0) (hb' : b' ≠ a0) (h : eEnd b = eEnd b') :
    Φ w (w (eEndPt b hb), 0, b) = Φ w (w (eEndPt b' hb'), 0, b') := by
  rw [Φ_zero, Φ_zero, ρ_eq_zero_of_eq w hb rfl, ρ_eq_zero_of_eq w hb' rfl,
    eEndPt_congr hb hb' h, h]

/-- The continuum: the image of `Φ`. -/
abbrev X : Type := Set.range (Φ w)

instance compactSpace_X : CompactSpace (X w) :=
  isCompact_iff_compactSpace.mp (isCompact_range (continuous_Φ w))

instance nontrivial_X : Nontrivial (X w) := by
  obtain ⟨z⟩ := ‹Nonempty H›
  refine ⟨⟨⟨Φ w (z, 0, a0), _, rfl⟩, ⟨Φ w (z, 1, a0), _, rfl⟩, fun h ↦ ?_⟩⟩
  have h1 := congrArg (fun x : X w ↦ ((x.val.1.val 0 : unitInterval) : ℝ)) h
  simp only [Φ, arc_coord_zero, Set.Icc.coe_zero, Set.Icc.coe_one] at h1
  exact zero_ne_one h1

example : T2Space (X w) := inferInstance
example : TopologicalSpace.MetrizableSpace (X w) := inferInstance

/-- `Φ` as a continuous map onto `X`. -/
def Φx : C(H × unitInterval × A, X w) :=
  ⟨fun p ↦ ⟨Φ w p, p, rfl⟩, (continuous_Φ w).subtype_mk _⟩

@[simp] theorem Φx_val (p : H × unitInterval × A) : (Φx w p).val = Φ w p := rfl

/-- `Φx` is surjective. -/
theorem Φx_surjective : Function.Surjective (Φx w) := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

/-- `Φx` identifies exactly the points identified by `Φ`. -/
theorem Φx_eq_iff {p p' : H × unitInterval × A} : Φx w p = Φx w p' ↔ Φ w p = Φ w p' :=
  Subtype.ext_iff

/-- `Φx` is a quotient map (a continuous surjection from a compact space onto a Hausdorff
space). -/
theorem isQuotientMap_Φx : IsQuotientMap (Φx w) :=
  (Φx w).continuous.isClosedMap.isQuotientMap (Φx w).continuous (Φx_surjective w)

/-- A continuous map on `H × [0, 1] × A` constant on the fibres of `Φ` descends to `X`. -/
def descend {Y : Type*} [TopologicalSpace Y] (g : C(H × unitInterval × A, Y))
    (hg : ∀ p p', Φ w p = Φ w p' → g p = g p') : C(X w, Y) where
  toFun x := g (Classical.choose (Φx_surjective w x))
  continuous_toFun := by
    rw [(isQuotientMap_Φx w).continuous_iff]
    convert g.continuous using 1
    funext p
    exact hg _ _ (congrArg Subtype.val (Classical.choose_spec (Φx_surjective w (Φx w p))))

/-- The defining property of `descend`. -/
theorem descend_Φx {Y : Type*} [TopologicalSpace Y] (g : C(H × unitInterval × A, Y))
    (hg : ∀ p p', Φ w p = Φ w p' → g p = g p') (p : H × unitInterval × A) :
    descend w g hg (Φx w p) = g p :=
  hg _ _ (congrArg Subtype.val (Classical.choose_spec (Φx_surjective w (Φx w p))))

/-! ### The identifications made by `Φ` -/

/-- The points identified by `Φ`: equal points; any two points at the parameter `1` over threads
with the same end `dEnd`; and at the parameter `0`, the glueing point `w (eEnd a)` over two
distinct threads `a ≠ a0` with the same end `eEnd`. -/
theorem Φ_eq_iff {z z' : H} {s s' : unitInterval} {a a' : A} :
    Φ w (z, s, a) = Φ w (z', s', a') ↔
      (z, s, a) = (z', s', a') ∨ (s = 1 ∧ s' = 1 ∧ dEnd a = dEnd a') ∨
      (s = 0 ∧ s' = 0 ∧ z = z' ∧ a ≠ a' ∧ eEnd a = eEnd a' ∧
        ∃ h : a ≠ a0, z = w (eEndPt a h)) := by
  constructor
  · intro h
    simp only [Φ, Prod.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    have hss : s = s' := by
      apply Subtype.ext
      have := congrArg (fun x : Base ↦ ((x.val 0 : unitInterval) : ℝ)) h1
      simpa only [arc_coord_zero] using this
    subst hss
    have hz : (1 - (s : ℝ)) ≠ 0 → z = z' := fun hne ↦
      ι_injective (smul_right_injective _ hne h2)
    rcases eq_or_lt_of_le s.property.2 with hs1 | hs1
    · have hs : s = 1 := Subtype.ext hs1
      subst hs
      exact Or.inr (Or.inl ⟨rfl, rfl, h1⟩)
    rcases eq_or_lt_of_le s.property.1 with hs0 | hs0
    · have hs : s = 0 := Subtype.ext hs0.symm
      subst hs
      have hzz := hz (by simp)
      subst hzz
      by_cases haa : a = a'
      · exact Or.inl (by rw [haa])
      have ha : a ≠ a0 := by
        rintro rfl
        exact haa ((eEnd_eq_e_iff.mp (h1.symm.trans (eEnd_eq_e_iff.mpr rfl)))).symm
      have he : eEnd a = eEnd a' := h1
      have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
      refine Or.inr (Or.inr ⟨rfl, rfl, rfl, haa, he, ha, ?_⟩)
      rw [ρ_of_ne w ha, ρ_of_ne w ha', ← eEndPt_congr ha ha' he, ← he,
        sideSign_eq_neg (side_ne ha he haa)] at h3
      have hc : (0 : ℝ) < (1 / 2) ^ i0 (eEnd a) := by positivity
      have hsg : sideSign a ≠ 0 := by
        intro h0
        have := abs_sideSign a
        rw [h0, abs_zero] at this
        exact zero_ne_one this
      have hd : sideSign a * dist z (w (eEndPt a ha)) * (1 / 2) ^ i0 (eEnd a) = 0 := by
        simp only [Set.Icc.coe_zero, sub_zero, mul_one] at h3
        linarith
      rcases mul_eq_zero.mp hd with hd | hd
      · rcases mul_eq_zero.mp hd with hd | hd
        · exact absurd hd hsg
        · exact dist_eq_zero.mp hd
      · exact absurd hd hc.ne'
    · have hzz := hz (by linarith)
      subst hzz
      exact Or.inl (by rw [arc_inj_of_pos_of_lt_one hs0 hs1 h1])
  · rintro (h | ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, rfl, -, he, ha, hz⟩)
    · rw [h]
    · rw [Φ_one, Φ_one]
      exact congrArg (fun y ↦ (y, (0 : ℕ → ℝ), (0 : ℝ))) h
    · have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
      have hz' : z = w (eEndPt a' ha') := by rw [hz, eEndPt_congr ha ha' he]
      rw [Φ_zero, Φ_zero, ρ_eq_zero_of_eq w ha hz, ρ_eq_zero_of_eq w ha' hz', he]

/-! ### The map `F` and the self-map `fbar` of `X` -/

/-- The map doubling the arcs: the left half of the arc through `a` goes along `gm a`, with `r`
on the fibre; the right half goes along `gp a`, with the fibre collapsed onto the glueing point
`w (eEnd (gp a))`. -/
def F (p : H × unitInterval × A) : H × unitInterval × A :=
  if h : (p.2.1 : ℝ) ≤ 1 / 2 then (r p.1, ⟨2 * p.2.1, two_mul_mem_of_le _ h⟩, gm p.2.2)
  else (w (eEndPt (gp p.2.2) (gp_ne_a0 _)),
    ⟨2 - 2 * p.2.1, two_sub_two_mul_mem_of_ge _ (not_le.mp h).le⟩, gp p.2.2)

omit [CompactSpace H] [Nonempty H] in
/-- `F` on the left half. -/
theorem F_of_le {z : H} {s : unitInterval} {a : A} (h : (s : ℝ) ≤ 1 / 2) :
    F r w (z, s, a) = (r z, ⟨2 * s, two_mul_mem_of_le _ h⟩, gm a) := by
  simp only [F, h, ↓reduceDIte]

omit [CompactSpace H] [Nonempty H] in
/-- `F` on the right half. -/
theorem F_of_gt {z : H} {s : unitInterval} {a : A} (h : ¬(s : ℝ) ≤ 1 / 2) :
    F r w (z, s, a) = (w (eEndPt (gp a) (gp_ne_a0 _)),
      ⟨2 - 2 * s, two_sub_two_mul_mem_of_ge _ (not_le.mp h).le⟩, gp a) := by
  simp only [F, h, ↓reduceDIte]

omit [CompactSpace H] [Nonempty H] in
/-- `F` at the parameter `0`. -/
theorem F_zero (z : H) (a : A) : F r w (z, 0, a) = (r z, 0, gm a) := by
  rw [F_of_le r w (by simp)]
  congr 2
  exact Subtype.ext (by simp)

omit [CompactSpace H] [Nonempty H] in
/-- `F` at the parameter `1`. -/
theorem F_one (z : H) (a : A) :
    F r w (z, 1, a) = (w (eEndPt (gp a) (gp_ne_a0 _)), 0, gp a) := by
  rw [F_of_gt r w (by simp; norm_num)]
  congr 2
  exact Subtype.ext (by simp)

private theorem projIcc_eq {t : ℝ} (ht : t ∈ unitInterval) :
    (Set.projIcc (0 : ℝ) 1 zero_le_one t : unitInterval) = ⟨t, ht⟩ :=
  Set.projIcc_of_mem _ ht

private theorem projIcc_eq_one {t : ℝ} (ht : t = 1) :
    (Set.projIcc (0 : ℝ) 1 zero_le_one t : unitInterval) = 1 := by
  subst ht
  exact Set.projIcc_right _

/-- `Φ ∘ F` is continuous. -/
theorem continuous_Φ_F : Continuous fun p ↦ Φ w (F r w p) := by
  set L : H × unitInterval × A → Base × (ℕ → ℝ) × ℝ := fun p ↦
    Φ w (r p.1, Set.projIcc (0 : ℝ) 1 zero_le_one (2 * p.2.1), gm p.2.2)
  set R : H × unitInterval × A → Base × (ℕ → ℝ) × ℝ := fun p ↦
    Φ w (w (eEndPt (gp p.2.2) (gp_ne_a0 _)), Set.projIcc (0 : ℝ) 1 zero_le_one (2 - 2 * p.2.1),
      gp p.2.2)
  have hs : Continuous fun p : H × unitInterval × A ↦ (p.2.1 : ℝ) :=
    continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)
  have ha : Continuous fun p : H × unitInterval × A ↦ p.2.2 := continuous_snd.comp continuous_snd
  have hL : Continuous L :=
    (continuous_Φ w).comp ((r.continuous.comp continuous_fst).prodMk
      ((continuous_projIcc.comp (continuous_const.mul hs)).prodMk (continuous_gm.comp ha)))
  have hR : Continuous R :=
    (continuous_Φ w).comp
      ((w.continuous.comp ((continuous_eEnd.comp (continuous_gp.comp ha)).subtype_mk _)).prodMk
      ((continuous_projIcc.comp (continuous_const.sub (continuous_const.mul hs))).prodMk
        (continuous_gp.comp ha)))
  have heq : (fun p ↦ Φ w (F r w p)) = fun p ↦ if (p.2.1 : ℝ) ≤ 1 / 2 then L p else R p := by
    funext ⟨z, s, a⟩
    by_cases h : (s : ℝ) ≤ 1 / 2
    · rw [F_of_le r w h]
      simp only [h, ↓reduceIte]
      simp only [L]
      rw [projIcc_eq (two_mul_mem_of_le s h)]
    · rw [F_of_gt r w h]
      simp only [h, ↓reduceIte]
      simp only [R]
      rw [projIcc_eq (two_sub_two_mul_mem_of_ge s (not_le.mp h).le)]
  rw [heq]
  refine Continuous.if_le hL hR hs continuous_const ?_
  rintro ⟨z, s, a⟩ (h : (s : ℝ) = 1 / 2)
  simp only [L, R]
  rw [projIcc_eq_one (by rw [h]; norm_num), projIcc_eq_one (by rw [h]; norm_num), Φ_one, Φ_one,
    dEnd_gm, dEnd_gp]

omit [CompactSpace H] [Nonempty H] in
/-- With the intertwining `r ∘ w = w ∘ gmap`, the image under `r` of the glueing point over `b` is
the glueing point over `gm b`. -/
theorem r_glue
    (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
      r (w y) = w ⟨gmap y.val, hy⟩)
    {b : A} (hb : b ≠ a0) :
    r (w (eEndPt b hb)) = w (eEndPt (gm b) (mt gm_eq_a0_iff.mp hb)) := by
  have hy : gmap (eEndPt b hb).val ∈ E ∧ gmap (eEndPt b hb).val ≠ e := by
    rw [eEndPt_val, ← eEnd_gm]
    exact ⟨eEnd_mem_E _, eEnd_ne_e (mt gm_eq_a0_iff.mp hb)⟩
  rw [hrw _ hy]
  congr 1
  exact Subtype.ext (eEnd_gm b).symm

/-- `Φ ∘ F` is constant on the fibres of `Φ`. -/
theorem Φ_F_eq_of_Φ_eq
    (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
      r (w y) = w ⟨gmap y.val, hy⟩)
    {p p' : H × unitInterval × A} (h : Φ w p = Φ w p') : Φ w (F r w p) = Φ w (F r w p') := by
  obtain ⟨z, s, a⟩ := p
  obtain ⟨z', s', a'⟩ := p'
  rcases (Φ_eq_iff w).mp h with hp | ⟨rfl, rfl, hd⟩ | ⟨rfl, rfl, rfl, -, he, ha, hz⟩
  · rw [hp]
  · rw [F_one, F_one]
    apply Φ_glue
    rw [eEnd_gp, eEnd_gp, hd]
  · have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
    have hz' : z = w (eEndPt a' ha') := by rw [hz, eEndPt_congr ha ha' he]
    rw [F_zero, F_zero]
    conv_lhs => rw [hz]
    conv_rhs => rw [hz']
    rw [r_glue r w hrw ha, r_glue r w hrw ha']
    apply Φ_glue
    rw [eEnd_gm, eEnd_gm, he]

variable (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
  r (w y) = w ⟨gmap y.val, hy⟩)

/-- The self-map of `X` induced by `F`. -/
def fbar : C(X w, X w) :=
  descend w ⟨fun p ↦ Φx w (F r w p), (continuous_Φ_F r w).subtype_mk _⟩
    fun _ _ h ↦ Subtype.ext (Φ_F_eq_of_Φ_eq r w hrw h)

/-- The defining property of `fbar`: `fbar ∘ Φx = Φx ∘ F`. -/
theorem fbar_Φx (p : H × unitInterval × A) : fbar r w hrw (Φx w p) = Φx w (F r w p) :=
  descend_Φx w _ _ p

/-! ### The projection to the base and periodic points -/

/-- The projection of `X` to the base (the first coordinate). -/
def baseProj : C(X w, Base) := ⟨fun x ↦ x.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The projection of `Φx (z, s, a)` is `arc s a`. -/
theorem baseProj_Φx (p : H × unitInterval × A) : baseProj w (Φx w p) = arc p.2.1 p.2.2 := rfl

/-- The projection semiconjugates `fbar` to the base map. -/
theorem baseProj_fbar (x : X w) : baseProj w (fbar r w hrw x) = gmap (baseProj w x) := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective w x
  rw [fbar_Φx, baseProj_Φx, baseProj_Φx]
  by_cases h : (s : ℝ) ≤ 1 / 2
  · rw [F_of_le r w h]
    exact (gmap_arc_of_le a h).symm
  · rw [F_of_gt r w h]
    exact (gmap_arc_of_ge a (not_le.mp h).le).symm

/-- On the fibre over `e`, `fbar` acts by `r`. -/
theorem fbar_iterate_a0 (n : ℕ) (z : H) :
    (fbar r w hrw)^[n] (Φx w (z, 0, a0)) = Φx w (r^[n] z, 0, a0) := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply, fbar_Φx, F_zero, gm_eq_a0_iff.mpr rfl, ih,
      ← Function.iterate_succ_apply]

/-- If `r` has no periodic points, neither has `fbar`. -/
theorem fbar_no_periodic (hr : ∀ n, 0 < n → ∀ z, r^[n] z ≠ z) :
    ∀ n, 0 < n → ∀ x, (fbar r w hrw)^[n] x ≠ x := by
  intro n hn x hx
  have hsemi : Function.Semiconj (baseProj w) (fbar r w hrw) gmap := fun x ↦
    baseProj_fbar r w hrw x
  have hproj : gmap^[n] (baseProj w x) = baseProj w x := by rw [← (hsemi.iterate_right n) x, hx]
  have he := eq_e_of_iterate_gmap_eq hn hproj
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective w x
  obtain ⟨hs, rfl⟩ := arc_eq_e_iff.mp he
  have hs' : s = 0 := Subtype.ext hs
  subst hs'
  rw [fbar_iterate_a0] at hx
  have h2 := congrArg (fun x : X w ↦ x.val.2.1) hx
  simp only [Φx_val, Φ, Set.Icc.coe_zero, sub_zero, one_smul] at h2
  exact hr n hn z (ι_injective h2)

end TopologyByExample.TreeLike.PeriodicPointFree
